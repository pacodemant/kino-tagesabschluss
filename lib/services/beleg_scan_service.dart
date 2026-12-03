import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:kino_bar_app/models/beleg_scan_ergebnis.dart';
import 'package:kino_bar_app/utils/beleg_foto_komprimierung.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BelegScanException implements Exception {
  BelegScanException(this.message, {this.fuerNutzer = false});

  final String message;

  /// Run 520: true = [message] ist ein Hinweis für die Mitarbeiter
  /// (Einrichtung, Key, Guthaben, Netz) und wird in Schritt 2 so
  /// angezeigt. false = Beleg nicht lesbar, Schritt 2 zeigt dann den
  /// allgemeinen "Scan nicht lesbar"-Hinweis. Vorher erkannte Schritt 2
  /// das am Textanfang; seit Run 516 passte das nicht mehr, und alle
  /// Hinweise erschienen als "Scan nicht lesbar".
  final bool fuerNutzer;

  @override
  String toString() => 'BelegScanException: $message';
}

class BelegScanService {
  BelegScanService._();

  /// Anthropic-Schlüssel dieses Geräts (Einstellungen → Belegscan). Seit
  /// Run 516 geht der Scan damit direkt an Anthropic. Run 520: Der alte
  /// Weg über den Cloudflare-Worker (Service-URL, Pref
  /// 'belegscan_service_url') ist entfernt; ein dort noch gespeicherter
  /// Wert wird nicht mehr gelesen.
  static const String anthropicKeyPrefKey = 'anthropic_api_key';

  static final Uri anthropicUrl =
      Uri.parse('https://api.anthropic.com/v1/messages');

  static Future<String> ladeAnthropicKey() async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getString(anthropicKeyPrefKey)?.trim() ?? '';
  }

  /// Ob der Belegscan auf diesem Gerät eingerichtet ist (Anthropic-Key).
  static Future<bool> istEingerichtet() async =>
      (await ladeAnthropicKey()).isNotEmpty;

  static const String _systemPrompt =
      'Du bist ein Belegscanner für Kassensysteme. '
      'Antworte IMMER und ausschließlich mit reinem JSON – '
      'kein Fließtext, keine Erklärungen, kein Satz außerhalb des JSON.\n'
      '\n'
      'Du bekommst ein Foto. Prüfe zuerst: Zeigt es einen EC-Terminal-Beleg\n'
      '(Kassenschnitt, Tagessaldo, Händler-Abschlussbeleg)?\n'
      '\n'
      'Wenn NEIN – antworte NUR mit diesem JSON:\n'
      '{"kein_terminal_beleg": true, "hinweis": "..."}\n'
      '\n'
      'Wenn JA – antworte NUR mit diesem JSON (keine Backticks, kein Markdown):\n'
      '{\n'
      '  "kein_terminal_beleg": false,\n'
      '  "terminal_id": "...",\n'
      '  "datum": "...",\n'
      '  "uhrzeit": "...",\n'
      '  "beleg_nr_von": "...",\n'
      '  "beleg_nr_bis": "...",\n'
      '  "zahlungsarten": [\n'
      '    { "art": "...", "betrag_cent": ... }\n'
      '  ],\n'
      '  "gesamt_betrag_cent": ...,\n'
      '  "trinkgeld_cent": ...,\n'
      '  "hinweis": null\n'
      '}\n'
      '\n'
      'Regeln:\n'
      '- Beträge immer in Cent (ganzzahlig, kein Komma, kein Punkt als Tausender).\n'
      '- Kartenarten auf Hauptart summieren: "girocard Online" und "girocard PIN"\n'
      '  werden zu einer Zeile "girocard" zusammengefasst. Gleiches gilt für\n'
      '  MasterCard, SEPA Lastschrift, Visa und alle weiteren Kartenarten.\n'
      '- Nur Kartenarten ausgeben die auf dem Beleg stehen.\n'
      '- Ist der Name einer Kartenart nicht vollständig lesbar, verdeckt\n'
      '  oder unklar: null für "art" setzen — Kartentyp niemals aus Layout,\n'
      '  Position oder Kontext erschließen oder vermuten.\n'
      '- Jeden Betrag ausschließlich der Kartenart zuordnen, die in derselben\n'
      '  Zeile/Position auf dem Beleg steht. Nicht anhand von Reihenfolge,\n'
      '  Erfahrungswerten oder Ähnlichkeit zu anderen Zeilen zuordnen — allein\n'
      '  die tatsächliche Zeilenposition auf dem Foto entscheidet, welcher\n'
      '  Betrag zu welcher Kartenart gehört.\n'
      '- Wenn ein Feld nicht lesbar oder nicht auf dem Beleg vorhanden ist: null.\n'
      '- Schätzen, Interpolieren und Ergänzen ist strikt verboten. Gib nur\n'
      '  Werte aus, die auf dem Foto zweifelsfrei und vollständig lesbar sind.\n'
      '  Ist ein Feld auch nur teilweise unleserlich, verdeckt, unscharf oder\n'
      '  abgeschnitten: null – auch wenn ein Wert plausibel erscheint.\n'
      '- gesamt_betrag_cent immer aus dem auf dem Beleg gedruckten\n'
      '  Gesamt-/Summenfeld ablesen, NIEMALS aus den einzelnen\n'
      '  zahlungsarten-Beträgen berechnen oder addieren — auch wenn beide\n'
      '  Werte übereinstimmen sollten.\n'
      '- "hinweis" NUR setzen wenn die Summe der einzelnen Zahlungsart-Beträge\n'
      '  rechnerisch NICHT mit gesamt_betrag_cent übereinstimmt: dann einen kurzen\n'
      '  deutschen Satz (max. 8 Wörter, keine Zahlen). In ALLEN anderen Fällen: null.\n'
      '  Keine visuellen Einschätzungen, keine Warnungen, kein Freitext in hinweis.\n'
      '- Manche Terminals drucken zusätzlich einen eigenen Trinkgeld-Posten,\n'
      '  auch wenn er nicht "Trinkgeld" heißt (z. B. "Tip", "Tips", "Trinkgeld\n'
      '  gesamt", "Gratuity"). Diesen Betrag NIEMALS als Zeile in\n'
      '  "zahlungsarten" ausgeben, sondern ausschließlich in "trinkgeld_cent".\n'
      '  Trinkgeld ist kein Teil von gesamt_betrag_cent und darf niemals in\n'
      '  den Summen-Abgleich für "hinweis" einbezogen werden. Kein Trinkgeld-\n'
      '  Posten auf dem Beleg: trinkgeld_cent auf null setzen.';

  /// Nur fuer Tests: ersetzt den echten Netzwerk-Call (http.post) durch
  /// eine Fake-Funktion, damit Fehlerfaelle in scan() (kein Netz,
  /// HTTP-Fehlercode, unlesbare Antwort) ohne echtes Netzwerk simulierbar
  /// sind — http.post ist sonst direkt aufgerufen, es gibt keine Stelle
  /// zum Abfangen. Im Normalbetrieb immer null, dann unveraendertes
  /// Verhalten.
  @visibleForTesting
  static Future<http.Response> Function(
    Uri url,
    Map<String, String> headers,
    String body,
  )? httpPostUeberschreibung;

  /// Höchstwartezeit für die KI-Antwort (seit Run 513, vorher ohne
  /// Limit: antwortete der Dienst nicht, blieb "in Arbeit …" endlos
  /// stehen). Ein Scan dauert üblicherweise 5–20 s.
  @visibleForTesting
  static Duration zeitlimit = const Duration(seconds: 60);

  static Future<http.Response> _echterHttpPost(
    Uri url,
    Map<String, String> headers,
    String body,
  ) =>
      http.post(url, headers: headers, body: body);

  /// Scannt [bild] per KI. Liefert neben dem geparsten [BelegScanErgebnis]
  /// auch das bereits für den KI-Call kodierte Foto (base64 + media_type)
  /// zurück, damit es ohne erneutes Einlesen an Flurbocash mitgeschickt
  /// werden kann (siehe ApiUploadService).
  static Future<
      ({
        BelegScanErgebnis ergebnis,
        String fotoBase64,
        String fotoMediaType,
      })> scan(XFile bild) async {
    final List<int> bytes = await bild.readAsBytes();
    final String base64Bild = base64Encode(bytes);
    final String mimeType = bild.mimeType ?? 'image/jpeg';

    final Map<String, dynamic> requestBody = <String, dynamic>{
      'model': 'claude-sonnet-4-6',
      'max_tokens': 1024,
      'system': _systemPrompt,
      'messages': <dynamic>[
        <String, dynamic>{
          'role': 'user',
          'content': <dynamic>[
            <String, dynamic>{
              'type': 'image',
              'source': <String, dynamic>{
                'type': 'base64',
                'media_type': mimeType,
                'data': base64Bild,
              },
            },
          ],
        },
      ],
    };

    // Run 516: Mit Key direkt an Anthropic (Browser-Aufruf, dafür der
    // "direct-browser-access"-Header). Run 520: einziger Weg.
    final String anthropicKey = await ladeAnthropicKey();
    if (anthropicKey.isEmpty) {
      throw BelegScanException(
          'Belegscan nicht eingerichtet – bitte in den Einstellungen den '
          'Anthropic-Key eintragen. Beträge bitte manuell eingeben.',
          fuerNutzer: true);
    }
    final Uri ziel = anthropicUrl;
    final Map<String, String> kopfzeilen = <String, String>{
      'content-type': 'application/json',
      'x-api-key': anthropicKey,
      'anthropic-version': '2026-10-21',
      'anthropic-dangerous-direct-browser-access': 'true',
    };
    final http.Response response;
    try {
      final Future<http.Response> anfrage =
          (httpPostUeberschreibung ?? _echterHttpPost)(
        ziel,
        kopfzeilen,
        jsonEncode(requestBody),
      )
        // Fehler erst beim await unten auswerten, nicht als "unbehandelt"
        // melden, falls die Anfrage während der Verkleinerung scheitert.
        ..ignore();
      // Run 500: Während die KI-Anfrage läuft, das Foto schon für den
      // Verlauf verkleinern (blockiert im Browser einige Sekunden). Kurz
      // warten, damit die Anfrage vorher wirklich abgeschickt ist; Schritt
      // 3 findet das Ergebnis dann fertig vor.
      await Future<void>.delayed(const Duration(milliseconds: 100));
      BelegFotoKomprimierung.komprimiereFuerVerlauf(base64Bild);
      response = await anfrage.timeout(zeitlimit);
    } on TimeoutException {
      throw BelegScanException(
          'Der Belegscan antwortet gerade nicht. Bitte nochmal versuchen '
          'oder die Beträge manuell eingeben.',
          fuerNutzer: true);
    } catch (_) {
      throw BelegScanException(
          'Keine Internetverbindung. Bitte Verbindung prüfen.',
          fuerNutzer: true);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      if (response.statusCode == 401) {
        throw BelegScanException(
            'Anthropic-Key ungültig – bitte in den Einstellungen prüfen. '
            'Beträge bitte manuell eingeben.',
            fuerNutzer: true);
      }
      // Prepaid-Guthaben leer (Anthropic meldet das als Fehler mit
      // "credit balance" im Text).
      if (response.body.toLowerCase().contains('credit balance')) {
        throw BelegScanException(
            'Belegscan-Guthaben aufgebraucht – bitte der Leitung Bescheid '
            'geben. Beträge bitte manuell eingeben.',
            fuerNutzer: true);
      }
      // Run 521: Monatslimit erreicht. Anthropic meldet ein selbst
      // gesetztes Limit (Console → Spend limits) mit HTTP 400 und
      // "You have reached your specified (workspace) API usage limits",
      // die Obergrenze der Stufe mit HTTP 429 und error_code
      // "enforced_spend_limit_reached" (Doku "Rate limits", 3.12.2026).
      final String fehlerText = response.body.toLowerCase();
      if (fehlerText.contains('reached your specified') ||
          fehlerText.contains('enforced_spend_limit_reached')) {
        throw BelegScanException(
            'Monatslimit für den Belegscan erreicht – bitte der Leitung '
            'Bescheid geben. Beträge bitte manuell eingeben.',
            fuerNutzer: true);
      }
      throw BelegScanException(
          'HTTP ${response.statusCode}: ${response.body}',
          fuerNutzer: true);
    }

    try {
      final Map<String, dynamic> responseJson =
          jsonDecode(response.body) as Map<String, dynamic>;
      final List<dynamic> content =
          responseJson['content'] as List<dynamic>;
      String text =
          (content[0] as Map<String, dynamic>)['text'] as String;
      final Match? block =
          RegExp(r'```(?:json)?\s*([\s\S]*?)\s*```').firstMatch(text);
      if (block != null) text = block.group(1)!;
      text = text.trim();
      if (!text.startsWith('{')) {
        throw BelegScanException(
            'Bitte erneut scannen – Beleg war nicht eindeutig erkennbar.');
      }
      final Map<String, dynamic> ergebnisJson =
          jsonDecode(text) as Map<String, dynamic>;
      return (
        ergebnis: BelegScanErgebnis.fromJson(ergebnisJson),
        fotoBase64: base64Bild,
        fotoMediaType: mimeType,
      );
    } on BelegScanException {
      rethrow;
    } on FormatException {
      throw BelegScanException(
          'Beleg war nicht eindeutig lesbar – bitte erneut scannen.');
    } catch (_) {
      throw BelegScanException(
          'Scan fehlgeschlagen – bitte erneut versuchen.');
    }
  }
}
