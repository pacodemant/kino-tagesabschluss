import 'dart:convert';

import 'package:hive_ce/hive.dart';
import 'package:kino_bar_app/models/tagesabschluss_final.dart';
import 'package:kino_bar_app/services/storage_persist_service.dart';
import 'package:kino_bar_app/storage/sende_protokoll.dart';
import 'package:kino_bar_app/utils/beleg_foto_komprimierung.dart';
import 'package:kino_bar_app/utils/datums_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LokalerSpeicher {
  static const String aktivesKinoIdKey = 'activeCinemaId';

  static Future<String?> ladeAktiveKinoId() async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getString(aktivesKinoIdKey);
  }

  static Future<void> speichereAktiveKinoId(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setString(aktivesKinoIdKey, kinoId);
  }

  static const String standortModusKey = 'standort_modus';

  /// Liefert die fest eingestellte Kino-ID des Geräts, oder null bei
  /// "Alle" (Standard: Kinoauswahl bleibt für den MA sichtbar).
  static Future<String?> ladeStandortModus() async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getString(standortModusKey);
  }

  static Future<void> speichereStandortModus(String? kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    if (kinoId == null) {
      await speicher.remove(standortModusKey);
    } else {
      await speicher.setString(standortModusKey, kinoId);
    }
  }

  static Future<int> ladeWechselgeldSollwertCent(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getInt('change_target_cents_$kinoId') ?? 0;
  }

  static Future<void> speichereWechselgeldSollwertCent(
    String kinoId,
    int cent,
  ) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setInt('change_target_cents_$kinoId', cent);
  }

  /// Lädt einen JSON-kodierten String aus der Hive-Box [boxName] unter
  /// [key] und dekodiert ihn per [parse]. Liefert null wenn kein Wert
  /// vorhanden oder der Inhalt nicht dekodierbar ist.
  static Future<T?> _ladeJson<T>(
    String boxName,
    String key,
    T Function(dynamic rohJson) parse,
  ) async {
    final Box<dynamic> box = Hive.box(boxName);
    final String? rohwert = box.get(key) as String?;
    if (rohwert == null) {
      return null;
    }
    try {
      return parse(jsonDecode(rohwert));
    } catch (_) {
      return null;
    }
  }

  /// Kodiert [daten] als JSON und speichert es in der Hive-Box [boxName]
  /// unter [key].
  static Future<void> _speichereJson(
    String boxName,
    String key,
    Object daten,
  ) async {
    final Box<dynamic> box = Hive.box(boxName);
    await box.put(key, jsonEncode(daten));
  }

  static Future<Map<String, dynamic>?> ladeGetraenkeMengen(
    String kinoId,
  ) async {
    final String key =
        'getraenke_mengen_${kinoId}_${DatumsHelper.logischesIsoDatum()}';
    return _ladeJson(
      'box_getraenke_mengen',
      key,
      (dynamic v) => v as Map<String, dynamic>,
    );
  }

  static Future<void> speichereGetraenkeMengen(
    String kinoId,
    Map<String, dynamic> daten,
  ) async {
    final String key =
        'getraenke_mengen_${kinoId}_${DatumsHelper.logischesIsoDatum()}';
    await _speichereJson('box_getraenke_mengen', key, daten);
  }

  static Future<List<String>> ladeGetraenkeliste(String kinoId) async {
    final List<String>? geparst = await _ladeJson(
      'box_getraenkeliste',
      'getraenkeliste_$kinoId',
      (dynamic v) =>
          (v as List<dynamic>).map((dynamic e) => e as String).toList(),
    );
    return geparst ?? <String>[];
  }

  static Future<void> speichereGetraenkeliste(
    String kinoId,
    List<String> liste,
  ) async {
    await _speichereJson(
      'box_getraenkeliste',
      'getraenkeliste_$kinoId',
      liste,
    );
  }

  /// Speichert eine finale Tagesabrechnung im eigenen Key-Namespace je Kino.
  static Future<void> speichereFinalenTagesabschluss(
    TagesabschlussFinal abschluss,
  ) async {
    final Box<dynamic> box = Hive.box('box_tagesabschluesse');
    final String key = finaleTagesabschluesseKey(abschluss.kinoId);
    final String? rohwert = box.get(key) as String?;

    final List<Map<String, dynamic>> vorhandeneAbschluesse =
        <Map<String, dynamic>>[];
    if (rohwert != null) {
      try {
        final List<dynamic> geparst = jsonDecode(rohwert) as List<dynamic>;
        for (final dynamic eintrag in geparst) {
          if (eintrag is Map<String, dynamic>) {
            vorhandeneAbschluesse.add(eintrag);
          }
        }
      } catch (_) {
        // Bei defektem Inhalt wird ab hier sauber neu gespeichert.
      }
    }

    vorhandeneAbschluesse.add(_tagesabschlussJsonFuerVerlauf(abschluss));
    final List<Map<String, dynamic>> bereinigt =
        _ohneAbgelaufeneBestaetigteEintraege(vorhandeneAbschluesse);
    await box.put(key, jsonEncode(bereinigt));
    await SendeProtokoll.eintragen(
      'Verlauf: neuer Eintrag angelegt (createdAt '
      '${abschluss.createdAt.toIso8601String()}, Einträge gesamt '
      '${bereinigt.length})',
    );
    await StoragePersistService.requestIfNeeded();
  }

  /// Verlauf-Aufbewahrung (Run 452): Einträge älter als
  /// [_verlaufAufbewahrungTage] Tage werden entfernt — aber NUR, wenn sie
  /// bereits bestätigt an Flurbocash gesendet wurden (gesendetAm gesetzt).
  /// Ein noch nicht bestätigter Versand (roter Warn-Haken, Run 448) bleibt
  /// unabhängig vom Alter bestehen, bis er bestätigt ist, damit dabei
  /// keine Buchungsdaten verloren gehen, die eventuell noch erneut
  /// gesendet werden müssen (Paco-Entscheidung 2026-09-17).
  static const int _verlaufAufbewahrungTage = 10;

  static List<Map<String, dynamic>> _ohneAbgelaufeneBestaetigteEintraege(
    List<Map<String, dynamic>> eintraege,
  ) {
    final DateTime grenze = DateTime.now().subtract(
      const Duration(days: _verlaufAufbewahrungTage),
    );
    return eintraege.where((Map<String, dynamic> eintrag) {
      final TagesabschlussFinal geparst = TagesabschlussFinal.fromJson(
        eintrag,
      );
      final bool bestaetigtGesendet = geparst.gesendetAm != null;
      final bool abgelaufen = geparst.datum.isBefore(grenze);
      return !(bestaetigtGesendet && abgelaufen);
    }).toList();
  }

  /// Wie [TagesabschlussFinal.toJson], aber die Belegfotos werden für die
  /// lokale Verlaufs-Ablage komprimiert (Run 451, [BelegFotoKomprimierung])
  /// — das Original bleibt in [abschluss] selbst unverändert und wird
  /// weiterhin unkomprimiert für den Versand an Flurbocash verwendet, da
  /// diese Funktion ausschließlich beim Schreiben in den Verlauf läuft.
  static Map<String, dynamic> _tagesabschlussJsonFuerVerlauf(
    TagesabschlussFinal abschluss,
  ) {
    final Map<String, dynamic> json = abschluss.toJson();
    final List<String>? fotos = abschluss.ecBelegeFotosBase64;
    if (fotos == null || fotos.isEmpty) {
      return json;
    }
    final List<String> mediaTypenOriginal =
        abschluss.ecBelegeFotosMediaTypen ?? <String>[];
    final List<String> komprimierteFotos = <String>[];
    final List<String> komprimierteMediaTypen = <String>[];
    for (int i = 0; i < fotos.length; i++) {
      final String original = fotos[i];
      final String komprimiert =
          BelegFotoKomprimierung.komprimiereFuerVerlauf(original);
      komprimierteFotos.add(komprimiert);
      final String urspruenglicherTyp =
          i < mediaTypenOriginal.length ? mediaTypenOriginal[i] : 'image/jpeg';
      komprimierteMediaTypen.add(
        identical(komprimiert, original) ? urspruenglicherTyp : 'image/jpeg',
      );
    }
    json['ecBelegeFotosBase64'] = komprimierteFotos;
    json['ecBelegeFotosMediaTypen'] = komprimierteMediaTypen;
    return json;
  }

  /// Ersetzt die zuletzt erstellte finale Tagesabrechnung desselben
  /// Kalendertags. Gibt es fuer den Tag mehrere Eintraege (z.B. Bar Tabak
  /// mit zwei Abrechnungen/Tag), bleiben die uebrigen erhalten — es wird
  /// gezielt nur der juengste (per createdAt) ersetzt.
  static Future<void> ersetzeFinalenTagesabschluss(
    TagesabschlussFinal abschluss,
  ) async {
    final Box<dynamic> box = Hive.box('box_tagesabschluesse');
    final String key = finaleTagesabschluesseKey(abschluss.kinoId);
    final String? rohwert = box.get(key) as String?;

    final List<Map<String, dynamic>> gleicherTag = <Map<String, dynamic>>[];
    final List<Map<String, dynamic>> andereTage = <Map<String, dynamic>>[];
    if (rohwert != null) {
      try {
        final List<dynamic> geparst = jsonDecode(rohwert) as List<dynamic>;
        for (final dynamic eintrag in geparst) {
          if (eintrag is Map<String, dynamic>) {
            final TagesabschlussFinal bestehend =
                TagesabschlussFinal.fromJson(eintrag);
            final bool gleichenTag = DatumsHelper.istGleicherKalendertag(
              bestehend.datum,
              abschluss.datum,
            );
            if (gleichenTag) {
              gleicherTag.add(eintrag);
            } else {
              andereTage.add(eintrag);
            }
          }
        }
      } catch (_) {
        // Bei defektem Inhalt wird neu gespeichert.
      }
    }

    Map<String, dynamic>? ersetzter;
    if (gleicherTag.isNotEmpty) {
      gleicherTag.sort(
        (Map<String, dynamic> a, Map<String, dynamic> b) =>
            TagesabschlussFinal.fromJson(a).createdAt.compareTo(
                  TagesabschlussFinal.fromJson(b).createdAt,
                ),
      );
      ersetzter = gleicherTag.removeLast();
    }

    final List<Map<String, dynamic>> aktualisiert =
        _ohneAbgelaufeneBestaetigteEintraege(<Map<String, dynamic>>[
      ...andereTage,
      ...gleicherTag,
      _tagesabschlussJsonFuerVerlauf(abschluss),
    ]);
    await box.put(key, jsonEncode(aktualisiert));

    String ersetztInfo = 'kein Vorgänger';
    if (ersetzter != null) {
      final TagesabschlussFinal alt = TagesabschlussFinal.fromJson(ersetzter);
      ersetztInfo = 'Vorgänger createdAt '
          '${alt.createdAt.toIso8601String()}, war gesendet: '
          '${alt.gesendetAm != null ? 'JA (Markierung geht verloren)' : 'nein'}';
    }
    await SendeProtokoll.eintragen(
      'Verlauf: Eintrag ersetzt (neu createdAt '
      '${abschluss.createdAt.toIso8601String()}; $ersetztInfo)',
    );
  }

  /// Laedt alle finalen Tagesabschluesse fuer ein Kino (neueste zuerst).
  static Future<List<TagesabschlussFinal>> ladeFinaleTagesabschluesse(
    String kinoId,
  ) async {
    final Box<dynamic> box = Hive.box('box_tagesabschluesse');
    final String key = finaleTagesabschluesseKey(kinoId);
    final String? rohwert = box.get(key) as String?;
    if (rohwert == null) {
      return <TagesabschlussFinal>[];
    }

    try {
      final List<dynamic> geparst = jsonDecode(rohwert) as List<dynamic>;
      final List<TagesabschlussFinal> abschluesse = <TagesabschlussFinal>[];
      for (final dynamic eintrag in geparst) {
        if (eintrag is Map<String, dynamic>) {
          abschluesse.add(TagesabschlussFinal.fromJson(eintrag));
        }
      }
      abschluesse.sort(
        (TagesabschlussFinal a, TagesabschlussFinal b) =>
            b.createdAt.compareTo(a.createdAt),
      );
      return abschluesse;
    } catch (_) {
      return <TagesabschlussFinal>[];
    }
  }

  /// Laedt die finalen Tagesabschluesse eines Kinos fuer die Anzeige
  /// (Verlauf, Startseite): pro Kalendertag bleibt nur der zuletzt erstellte
  /// Eintrag (per createdAt) uebrig, aeltere Eintraege desselben Tages
  /// (z.B. liegengebliebene Testdaten-Laeufe oder mehrfach korrigierte
  /// Abrechnungen) werden ausgeblendet. Fuer die Duplikat-/Ueberschreib-
  /// Logik beim Speichern selbst weiterhin die ungefilterte
  /// `ladeFinaleTagesabschluesse()` verwenden, nicht diese Methode.
  static Future<List<TagesabschlussFinal>>
      ladeFinaleTagesabschluesseNeuesteProTag(String kinoId) async {
    final List<TagesabschlussFinal> alle =
        await ladeFinaleTagesabschluesse(kinoId);
    final Map<String, TagesabschlussFinal> neuesterProTag =
        <String, TagesabschlussFinal>{};
    for (final TagesabschlussFinal eintrag in alle) {
      final String tag = DatumsHelper.isoDatum(eintrag.datum);
      final TagesabschlussFinal? bisheriger = neuesterProTag[tag];
      if (bisheriger == null ||
          eintrag.createdAt.isAfter(bisheriger.createdAt)) {
        neuesterProTag[tag] = eintrag;
      }
    }
    final List<TagesabschlussFinal> gefiltert =
        neuesterProTag.values.toList();
    gefiltert.sort(
      (TagesabschlussFinal a, TagesabschlussFinal b) =>
          b.createdAt.compareTo(a.createdAt),
    );
    return gefiltert;
  }

  /// Laedt die finalen Tagesabschluesse eines Kinos, die dem aktuellen
  /// logischen Tag (5-Uhr-Knick) zugeordnet sind (neueste zuerst) — pro
  /// Kalendertag maximal ein Eintrag, siehe
  /// `ladeFinaleTagesabschluesseNeuesteProTag()`.
  static Future<List<TagesabschlussFinal>> ladeHeutigeFinaleTagesabschluesse(
    String kinoId,
  ) async {
    final List<TagesabschlussFinal> alle =
        await ladeFinaleTagesabschluesseNeuesteProTag(kinoId);
    return alle
        .where(
          (TagesabschlussFinal a) =>
              DatumsHelper.isoDatum(a.datum) == DatumsHelper.logischesIsoDatum(),
        )
        .toList();
  }

  /// Key fuer alle finalen Tagesabschluesse eines Kinos.
  static String finaleTagesabschluesseKey(String kinoId) {
    return 'final/$kinoId/closures';
  }

  static Future<bool> ladeLinkshaenderModus() async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getBool('linkshaender_modus') ?? false;
  }

  static Future<void> speichereLinkshaenderModus(bool wert) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setBool('linkshaender_modus', wert);
  }

  /// Feld im Schritt-2-Entwurf mit den Belegfotos (Base64, je Beleg-Index).
  static const String _schritt2FotosFeld = 'ecBelegeFotosBase64';

  /// Zuletzt geschriebene Fotoliste je Kino — erspart das erneute
  /// Schreiben unveränderter Fotos (Run 496).
  static final Map<String, List<String>> _schritt2FotosGeschrieben =
      <String, List<String>>{};

  /// Speichert den Schritt-2-Entwurf fuer ein Kino.
  ///
  /// Seit Run 496 liegen die Belegfotos unter einem eigenen Key
  /// ([schritt2FotosKey]) und werden nur geschrieben, wenn sich die
  /// Fotoliste geändert hat. Schritt 2 speichert den Entwurf bei jedem
  /// Tastendruck; vorher wurden dabei jedes Mal alle Fotos (mehrere MB)
  /// neu kodiert und geschrieben — auf Android spürbar langsam.
  static Future<void> speichereSchritt2Entwurf(
    String kinoId,
    Map<String, dynamic> daten,
  ) async {
    final Map<String, dynamic> ohneFotos = Map<String, dynamic>.of(daten);
    final Object? fotosRoh = ohneFotos.remove(_schritt2FotosFeld);
    if (fotosRoh is List) {
      final List<String> fotos =
          fotosRoh.map((dynamic f) => f?.toString() ?? '').toList();
      if (!_gleicheFotos(_schritt2FotosGeschrieben[kinoId], fotos)) {
        _schritt2FotosGeschrieben[kinoId] = fotos;
        await _speichereJson(
          'box_schritt2_entwuerfe',
          schritt2FotosKey(kinoId),
          fotos,
        );
      }
    }
    await _speichereJson(
      'box_schritt2_entwuerfe',
      schritt2EntwurfKey(kinoId),
      ohneFotos,
    );
  }

  /// Vergleich per [identical] je Eintrag: Schritt 2 reicht unveränderte
  /// Fotos als dieselben String-Objekte weiter, ein inhaltlicher
  /// Vergleich mehrerer MB ist dafür nicht nötig.
  static bool _gleicheFotos(List<String>? alt, List<String> neu) {
    if (alt == null || alt.length != neu.length) return false;
    for (int i = 0; i < neu.length; i++) {
      if (!identical(alt[i], neu[i])) return false;
    }
    return true;
  }

  /// Laedt den Schritt-2-Entwurf fuer ein Kino, oder null wenn keiner vorhanden.
  /// Die separat gespeicherten Fotos (Run 496) werden wieder unter
  /// 'ecBelegeFotosBase64' eingesetzt; ältere Entwürfe mit Fotos im
  /// Entwurf selbst bleiben lesbar.
  static Future<Map<String, dynamic>?> ladeSchritt2Entwurf(
    String kinoId,
  ) async {
    final Map<String, dynamic>? entwurf = await _ladeJson(
      'box_schritt2_entwuerfe',
      schritt2EntwurfKey(kinoId),
      (dynamic v) => v as Map<String, dynamic>,
    );
    if (entwurf == null) return null;
    final List<String>? fotos = await _ladeJson(
      'box_schritt2_entwuerfe',
      schritt2FotosKey(kinoId),
      (dynamic v) =>
          (v as List<dynamic>).map((dynamic f) => f?.toString() ?? '').toList(),
    );
    if (fotos != null) {
      entwurf[_schritt2FotosFeld] = fotos;
      _schritt2FotosGeschrieben[kinoId] = fotos;
    }
    return entwurf;
  }

  static String schritt2EntwurfKey(String kinoId) =>
      'entwurf_schritt2_$kinoId';

  static String schritt2FotosKey(String kinoId) =>
      'entwurf_schritt2_fotos_$kinoId';

  /// Löscht den Schritt-2-Entwurf für ein Kino (inkl. Fotos).
  static Future<void> loescheSchritt2Entwurf(String kinoId) async {
    final Box<dynamic> box = Hive.box('box_schritt2_entwuerfe');
    await box.delete(schritt2EntwurfKey(kinoId));
    await box.delete(schritt2FotosKey(kinoId));
    _schritt2FotosGeschrieben.remove(kinoId);
  }

  /// Speichert den Schritt-3-Entwurf (aktuell nur der Kommentar/die
  /// Anmerkung, seit Run 441 von Schritt 2 nach Schritt 3 verschoben)
  /// fuer ein Kino.
  static Future<void> speichereSchritt3Entwurf(
    String kinoId,
    Map<String, dynamic> daten,
  ) async {
    await _speichereJson(
      'box_schritt3_entwuerfe',
      schritt3EntwurfKey(kinoId),
      daten,
    );
  }

  /// Laedt den Schritt-3-Entwurf fuer ein Kino, oder null wenn keiner vorhanden.
  static Future<Map<String, dynamic>?> ladeSchritt3Entwurf(
    String kinoId,
  ) async {
    return _ladeJson(
      'box_schritt3_entwuerfe',
      schritt3EntwurfKey(kinoId),
      (dynamic v) => v as Map<String, dynamic>,
    );
  }

  static String schritt3EntwurfKey(String kinoId) =>
      'entwurf_schritt3_$kinoId';

  /// Löscht den Schritt-3-Entwurf für ein Kino.
  static Future<void> loescheSchritt3Entwurf(String kinoId) async {
    final Box<dynamic> box = Hive.box('box_schritt3_entwuerfe');
    await box.delete(schritt3EntwurfKey(kinoId));
  }

  /// Speichert die Signatur der zuletzt erfolgreich an die Buchhaltung
  /// gesendeten Abrechnung eines Kinos (für den "Gesendet"-Haken in
  /// Schritt 3, überlebt Navigation weg von der Seite) sowie separat das
  /// logische Sendedatum (seit Run 402 — die Signatur selbst enthält seit
  /// Run 401 kein Datumsfeld mehr, siehe _sendeSignatur() in
  /// tagesabschluss_schritt3_seite.dart, wird aber für den "heute
  /// gesendet"-Haken im Startmenü gebraucht).
  ///
  /// [zeitpunkt] (seit Run 465) ist der tatsächliche Sendezeitpunkt; er
  /// wird gebraucht, um beim erneuten Öffnen von Schritt 3 den dabei
  /// neu angelegten Verlaufseintrag mit der ursprünglichen Sendezeit als
  /// gesendet zu markieren (siehe [markiereAlsGesendetFallsSignaturPasst]).
  static Future<void> speichereSendeBestaetigung(
    String kinoId,
    String signatur, {
    required String isoDatum,
    DateTime? zeitpunkt,
  }) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setString(_sendeBestaetigungKey(kinoId), signatur);
    await speicher.setString(_sendeBestaetigungDatumKey(kinoId), isoDatum);
    if (zeitpunkt != null) {
      await speicher.setString(
        _sendeBestaetigungZeitKey(kinoId),
        zeitpunkt.toIso8601String(),
      );
    } else {
      await speicher.remove(_sendeBestaetigungZeitKey(kinoId));
    }
  }

  /// Sendezeitpunkt der zuletzt gespeicherten Sende-Bestätigung, oder null
  /// (nie gesendet oder vor Run 465 gespeichert).
  static Future<DateTime?> ladeSendeBestaetigungZeit(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    final String? roh = speicher.getString(_sendeBestaetigungZeitKey(kinoId));
    return roh == null ? null : DateTime.tryParse(roh);
  }

  /// Markiert den Verlaufseintrag [createdAt] als gesendet, wenn die
  /// gespeicherte Sende-Signatur zur [aktuelleSignatur] passt UND heute
  /// (logischer Tag [heutigesIsoDatum]) gesendet wurde. Hintergrund
  /// (Run 465): Öffnet man Schritt 3 nach dem Senden erneut, legt der
  /// Auto-Save einen neuen bzw. ersetzten Verlaufseintrag ohne
  /// gesendetAm an, obwohl die identischen Daten bereits gesendet sind.
  /// Die Signatur bleibt die einzige Wahrheit: geänderte Daten -> kein
  /// Treffer -> "Noch nicht gesendet" bleibt korrekt.
  static Future<bool> markiereAlsGesendetFallsSignaturPasst({
    required String kinoId,
    required DateTime createdAt,
    required String aktuelleSignatur,
    required String heutigesIsoDatum,
    DateTime? jetzt,
  }) async {
    final String? gespeicherteSignatur = await ladeSendeBestaetigung(kinoId);
    final String? gespeichertesDatum = await ladeSendeBestaetigungDatum(kinoId);
    if (gespeicherteSignatur == null ||
        gespeicherteSignatur != aktuelleSignatur ||
        gespeichertesDatum != heutigesIsoDatum) {
      return false;
    }
    final DateTime zeitpunkt =
        await ladeSendeBestaetigungZeit(kinoId) ?? jetzt ?? DateTime.now();
    await SendeProtokoll.eintragen(
      'Nachmarkieren: Signatur passt, ursprüngliche Sendezeit '
      '${zeitpunkt.toIso8601String()} übernommen',
    );
    return markiereAlsGesendet(kinoId, createdAt, zeitpunkt);
  }

  /// Lädt die gespeicherte Sende-Signatur eines Kinos, oder null wenn
  /// noch nie erfolgreich gesendet wurde.
  static Future<String?> ladeSendeBestaetigung(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getString(_sendeBestaetigungKey(kinoId));
  }

  /// Lädt das separat gespeicherte logische Sendedatum eines Kinos, oder
  /// null wenn noch nie erfolgreich gesendet wurde (siehe
  /// [speichereSendeBestaetigung]).
  static Future<String?> ladeSendeBestaetigungDatum(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getString(_sendeBestaetigungDatumKey(kinoId));
  }

  static String _sendeBestaetigungKey(String kinoId) =>
      'sende_bestaetigung_$kinoId';

  static String _sendeBestaetigungDatumKey(String kinoId) =>
      'sende_bestaetigung_datum_$kinoId';

  static String _sendeBestaetigungZeitKey(String kinoId) =>
      'sende_bestaetigung_zeit_$kinoId';

  /// Merkt sich, dass ein Versandversuch eines Kinos an diesem logischen
  /// Datum NICHT als erfolgreich bestätigt werden konnte (echter
  /// Fehlschlag oder Browser-Antwort nicht lesbar, siehe
  /// ApiUploadService.isCorsArtFehler) — Gegenstück zu
  /// [speichereSendeBestaetigung], für den roten Warn-Haken im Startmenü
  /// (Run 448). Vorher wurde der Ambiguität-Fall fälschlich wie ein
  /// Erfolg behandelt, siehe CHANGELOG Run 448.
  static Future<void> markiereVersandNichtBestaetigt(
    String kinoId, {
    required String isoDatum,
  }) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setString(
      _versandNichtBestaetigtDatumKey(kinoId),
      isoDatum,
    );
  }

  /// Löscht den Warn-Status aus [markiereVersandNichtBestaetigt], z. B.
  /// sobald ein späterer Versandversuch tatsächlich bestätigt wurde.
  static Future<void> loescheVersandNichtBestaetigt(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.remove(_versandNichtBestaetigtDatumKey(kinoId));
  }

  /// Lädt das gespeicherte Datum aus [markiereVersandNichtBestaetigt],
  /// oder null wenn der letzte Versuch bestätigt war oder es noch keinen
  /// Versuch gab.
  static Future<String?> ladeVersandNichtBestaetigtDatum(
    String kinoId,
  ) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    return speicher.getString(_versandNichtBestaetigtDatumKey(kinoId));
  }

  /// Run 523 (V1b): Sendestatus nach erfolgreichem "Erneut senden" aus
  /// dem Verlauf für den Abrechnungstag [isoDatum]. Ist das der heutige
  /// logische Tag, gibt es den grünen Haken im Startmenü wie nach
  /// Schritt 3 (vorher fehlte er). Ein roter Warn-Status wird nur
  /// gelöscht, wenn er zu genau diesem Tag gehört — ein Erfolg für einen
  /// alten Tag löscht nicht den Fehlversuch von heute.
  static Future<void> vermerkeVersandAusVerlauf(
    String kinoId, {
    required String isoDatum,
    required String signatur,
    required DateTime zeitpunkt,
    String? heutigesIsoDatum,
  }) async {
    if (isoDatum ==
        (heutigesIsoDatum ?? DatumsHelper.logischesIsoDatum())) {
      await speichereSendeBestaetigung(
        kinoId,
        signatur,
        isoDatum: isoDatum,
        zeitpunkt: zeitpunkt,
      );
    }
    if (await ladeVersandNichtBestaetigtDatum(kinoId) == isoDatum) {
      await loescheVersandNichtBestaetigt(kinoId);
    }
  }

  static String _versandNichtBestaetigtDatumKey(String kinoId) =>
      'versand_nicht_bestaetigt_datum_$kinoId';

  /// Löscht die gespeicherte Sende-Signatur eines Kinos (z. B. wenn die
  /// zugehörige Abrechnung wieder gelöscht wird — siehe
  /// [loescheFinalenTagesabschluss]).
  static Future<void> loescheSendeBestaetigung(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.remove(_sendeBestaetigungKey(kinoId));
    await speicher.remove(_sendeBestaetigungDatumKey(kinoId));
    await speicher.remove(_sendeBestaetigungZeitKey(kinoId));
  }

  static Map<String, dynamic> _schritt1StandardWerte(String kinoId) {
    switch (kinoId) {
      case 'kino_03':
        return <String, dynamic>{
          'stueckzahlen': <String, dynamic>{
            'note_100': 0, 'note_50': 8, 'note_20': 7, 'note_10': 30,
            'note_5': 14,
            'roll_2e': 1, 'roll_1e': 1, 'roll_50c': 1, 'roll_20c': 1,
            'roll_10c': 1, 'roll_5c': 0, 'roll_2c': 0, 'roll_1c': 0,
          },
          'loseMuenzenNachArtCent': <String, dynamic>{
            'coin_2e': 1400, 'coin_1e': 1800, 'coin_50c': 700,
            'coin_20c': 680, 'coin_10c': 290,
            'coin_5c': 150, 'coin_2c': 80, 'coin_1c': 30,
          },
          'umschlaege': <dynamic>[
            <String, dynamic>{'label': '', 'amountCents': 0},
            <String, dynamic>{'label': '', 'amountCents': 0},
            <String, dynamic>{'label': '', 'amountCents': 0},
          ],
        };
      case 'kino_04':
        return <String, dynamic>{
          'stueckzahlen': <String, dynamic>{
            'note_100': 0, 'note_50': 1, 'note_20': 6, 'note_10': 9,
            'note_5': 11,
            'roll_2e': 2, 'roll_1e': 1, 'roll_50c': 1, 'roll_20c': 1,
            'roll_10c': 1, 'roll_5c': 0, 'roll_2c': 0, 'roll_1c': 0,
          },
          'loseMuenzenNachArtCent': <String, dynamic>{
            'coin_2e': 2200, 'coin_1e': 2900, 'coin_50c': 1550,
            'coin_20c': 360, 'coin_10c': 390,
            'coin_5c': 150, 'coin_2c': 80, 'coin_1c': 30,
          },
          'umschlaege': <dynamic>[
            <String, dynamic>{'label': '', 'amountCents': 0},
            <String, dynamic>{'label': '', 'amountCents': 0},
            <String, dynamic>{'label': '', 'amountCents': 0},
          ],
        };
      default:
        return <String, dynamic>{
          'stueckzahlen': <String, dynamic>{
            'note_100': 1, 'note_50': 13, 'note_20': 17, 'note_10': 65,
            'note_5': 20,
            'roll_2e': 5, 'roll_1e': 8, 'roll_50c': 1, 'roll_20c': 1,
            'roll_10c': 1, 'roll_5c': 0, 'roll_2c': 0, 'roll_1c': 0,
          },
          'loseMuenzenNachArtCent': <String, dynamic>{
            'coin_2e': 6400, 'coin_1e': 5400, 'coin_50c': 1900,
            'coin_20c': 1340, 'coin_10c': 390,
            'coin_5c': 150, 'coin_2c': 80, 'coin_1c': 30,
          },
          'umschlaege': <dynamic>[
            <String, dynamic>{'label': 'Couverts', 'amountCents': 380},
            <String, dynamic>{'label': '', 'amountCents': 0},
            <String, dynamic>{'label': '', 'amountCents': 0},
          ],
        };
    }
  }

  static Future<Map<String, dynamic>?> ladeAutoFillSchritt1(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    final String? rohwert = speicher.getString('dev_autofill_schritt1_$kinoId');
    if (rohwert == null) {
      return _schritt1StandardWerte(kinoId);
    }
    try {
      return jsonDecode(rohwert) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  static Future<void> speichereAutoFillSchritt1(
    String kinoId,
    Map<String, dynamic> daten,
  ) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setString('dev_autofill_schritt1_$kinoId', jsonEncode(daten));
  }

  static Map<String, dynamic> _schritt2StandardWerte(String kinoId) {
    switch (kinoId) {
      case 'kino_03':
        return <String, dynamic>{
          'kinoSollCent': 69000,
          'bistroSollCent': 25990, // +10,60 Rolle/Kupfer (491b)
          'ausgabenCent': 0,
          'ecBelegCent': 38160,
          'differenzAnfangsbestandCent': 0,
          'zahlungsartenNamen': <String>['Girocard', 'MasterCard', 'Visa'],
          'zahlungsartenBetragCent': <int>[25000, 8000, 5160],
        };
      case 'kino_04':
        return <String, dynamic>{
          'kinoSollCent': 22610, // +2,60 Kupfer (491b)
          'bistroSollCent': 0,
          'ausgabenCent': 0,
          'ecBelegCent': 7750,
          'differenzAnfangsbestandCent': 0,
          'zahlungsartenNamen': <String>['Girocard'],
          'zahlungsartenBetragCent': <int>[7750],
        };
      default:
        return <String, dynamic>{
          'kinoSollCent': 110000,
          'bistroSollCent': 56090, // +34,60 Rollen/Kupfer (491b)
          'ausgabenCent': 0,
          'ecBelegCent': 57820,
          'differenzAnfangsbestandCent': 0,
          'zahlungsartenNamen': <String>['Girocard', 'MasterCard', 'Visa'],
          'zahlungsartenBetragCent': <int>[40000, 12000, 5820],
        };
    }
  }

  static Future<Map<String, dynamic>?> ladeAutoFillSchritt2(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    final String? rohwert = speicher.getString('dev_autofill_schritt2_$kinoId');
    if (rohwert == null) {
      return _schritt2StandardWerte(kinoId);
    }
    try {
      final Map<String, dynamic> geladen = jsonDecode(rohwert) as Map<String, dynamic>;
      // Reparatur für Altstände (vor Run 419 gespeichert, siehe dortiger
      // Bug): _speichereAutoFillSchritt2() in einstellungen_seite.dart
      // konnte zahlungsartenNamen/-BetragCent beim Speichern der übrigen
      // Felder verlieren, da es dafür keine eigene UI gibt. Ohne dieses
      // Nachfüllen bleibt ein bereits kaputter Stand dauerhaft kaputt,
      // weil der Run-419-Merge-Schritt beim nächsten Speichern nichts zum
      // Übernehmen findet.
      if (geladen['zahlungsartenNamen'] == null) {
        final Map<String, dynamic> standard = _schritt2StandardWerte(kinoId);
        geladen['zahlungsartenNamen'] = standard['zahlungsartenNamen'];
        geladen['zahlungsartenBetragCent'] = standard['zahlungsartenBetragCent'];
      }
      return geladen;
    } catch (_) {
      return null;
    }
  }

  static Future<void> speichereAutoFillSchritt2(
    String kinoId,
    Map<String, dynamic> daten,
  ) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setString('dev_autofill_schritt2_$kinoId', jsonEncode(daten));
  }

  /// Übernimmt zahlungsartenNamen/zahlungsartenBetragCent unverändert aus
  /// [bestehend] in [neu], falls dort vorhanden. Die Einstellungen-Seite
  /// hat für diese beiden Felder keine eigenen Eingabefelder (siehe
  /// _baueAutoFillInhalt() in einstellungen_seite.dart) und würde sie beim
  /// Speichern der übrigen Schritt-2-Auto-Fill-Werte sonst stillschweigend
  /// verlieren (Bug, gemeldet 2026-09-03: Auto-Fill auf der Umsätze-Seite
  /// füllte auf Geräten, auf denen schon einmal über die
  /// Einstellungen-Seite gespeichert wurde, keine Kartenarten mehr, nur
  /// noch den Gesamtbetrag).
  static Map<String, dynamic> autoFillSchritt2MitBestehendenZahlungsarten(
    Map<String, dynamic> neu,
    Map<String, dynamic>? bestehend,
  ) {
    return <String, dynamic>{
      ...neu,
      if (bestehend?['zahlungsartenNamen'] != null)
        'zahlungsartenNamen': bestehend!['zahlungsartenNamen'],
      if (bestehend?['zahlungsartenBetragCent'] != null)
        'zahlungsartenBetragCent': bestehend!['zahlungsartenBetragCent'],
    };
  }

  static Future<Map<String, dynamic>?> ladeWechselgeldZaehlEntwurf(
    String kinoId,
  ) async {
    return _ladeJson(
      'box_wechselgeld_entwuerfe',
      _wechselgeldZaehlEntwurfKey(kinoId),
      (dynamic v) => v as Map<String, dynamic>,
    );
  }

  static Future<void> speichereWechselgeldZaehlEntwurf(
    String kinoId,
    Map<String, dynamic> daten,
  ) async {
    await _speichereJson(
      'box_wechselgeld_entwuerfe',
      _wechselgeldZaehlEntwurfKey(kinoId),
      daten,
    );
  }

  static Future<void> loescheWechselgeldZaehlEntwurf(String kinoId) async {
    final Box<dynamic> box = Hive.box('box_wechselgeld_entwuerfe');
    await box.delete(_wechselgeldZaehlEntwurfKey(kinoId));
  }

  static String _wechselgeldZaehlEntwurfKey(String kinoId) =>
      'wechselgeld_zaehlen_entwurf_${kinoId}_${DatumsHelper.logischesIsoDatum()}';

  /// Markiert den Verlaufseintrag mit passendem [createdAt] (identifiziert
  /// die konkrete Abrechnung, auch wenn mehrere desselben Kalendertags
  /// existieren) als erfolgreich an Flurbocash gesendet. Liefert true, wenn
  /// ein passender Eintrag gefunden und markiert wurde (Run 464, vorher
  /// stilles void — ein fehlender Treffer blieb unsichtbar).
  static Future<bool> markiereAlsGesendet(
    String kinoId,
    DateTime createdAt,
    DateTime zeitpunkt,
  ) async {
    final Box<dynamic> box = Hive.box('box_tagesabschluesse');
    final String key = finaleTagesabschluesseKey(kinoId);
    final String? rohwert = box.get(key) as String?;
    if (rohwert == null) {
      await SendeProtokoll.eintragen(
        'Verlauf markieren: NICHT gefunden (Verlauf leer/kein Schlüssel), '
        'gesucht createdAt ${createdAt.toIso8601String()}',
      );
      return false;
    }

    final List<Map<String, dynamic>> aktualisiert = <Map<String, dynamic>>[];
    final List<String> vorhandeneCreatedAt = <String>[];
    bool gefunden = false;
    try {
      final List<dynamic> geparst = jsonDecode(rohwert) as List<dynamic>;
      for (final dynamic eintrag in geparst) {
        if (eintrag is Map<String, dynamic>) {
          final TagesabschlussFinal bestehend =
              TagesabschlussFinal.fromJson(eintrag);
          vorhandeneCreatedAt.add(bestehend.createdAt.toIso8601String());
          if (bestehend.createdAt.isAtSameMomentAs(createdAt)) {
            gefunden = true;
            aktualisiert.add(bestehend.mitGesendetAm(zeitpunkt).toJson());
          } else {
            aktualisiert.add(eintrag);
          }
        }
      }
    } catch (_) {
      await SendeProtokoll.eintragen(
        'Verlauf markieren: NICHT möglich (Verlauf nicht lesbar)',
      );
      return false;
    }

    // Ein Eintrag kann durch das gerade gesetzte gesendetAm neu für die
    // Aufbewahrungs-Bereinigung (Run 452) infrage kommen, z. B. wenn er
    // vorher lange als "nicht bestätigt" liegen geblieben war.
    final List<Map<String, dynamic>> bereinigt =
        _ohneAbgelaufeneBestaetigteEintraege(aktualisiert);
    await box.put(key, jsonEncode(bereinigt));
    await SendeProtokoll.eintragen(
      gefunden
          ? 'Verlauf markieren: gefunden, als gesendet gesetzt (createdAt '
              '${createdAt.toIso8601String()})'
          : 'Verlauf markieren: NICHT gefunden, gesucht createdAt '
              '${createdAt.toIso8601String()}, vorhanden: '
              '${vorhandeneCreatedAt.join(', ')}',
    );
    return gefunden;
  }

  /// Löscht die finale Tagesabrechnung eines bestimmten Kalendertags.
  static Future<void> loescheFinalenTagesabschluss(
    String kinoId,
    DateTime datum,
  ) async {
    final Box<dynamic> box = Hive.box('box_tagesabschluesse');
    final String key = finaleTagesabschluesseKey(kinoId);
    final String? rohwert = box.get(key) as String?;
    if (rohwert == null) {
      return;
    }

    final List<Map<String, dynamic>> aktualisiert = <Map<String, dynamic>>[];
    try {
      final List<dynamic> geparst = jsonDecode(rohwert) as List<dynamic>;
      for (final dynamic eintrag in geparst) {
        if (eintrag is Map<String, dynamic>) {
          final TagesabschlussFinal bestehend =
              TagesabschlussFinal.fromJson(eintrag);
          final bool gleichenTag = DatumsHelper.istGleicherKalendertag(
            bestehend.datum,
            datum,
          );
          if (!gleichenTag) {
            aktualisiert.add(eintrag);
          }
        }
      }
    } catch (_) {
      return;
    }

    await box.put(key, jsonEncode(aktualisiert));
  }

  /// Entfernt abgeschlossene Tagesabrechnungen, deren Kalendertag mehr als
  /// [maxAlterTage] zurueckliegt (Datenschutz). Schreibt nur, wenn sich
  /// tatsaechlich etwas geaendert hat.
  static Future<void> bereinigeAlteTagesabschluesse(
    String kinoId, {
    int maxAlterTage = 30,
  }) async {
    final Box<dynamic> box = Hive.box('box_tagesabschluesse');
    final String key = finaleTagesabschluesseKey(kinoId);
    final String? rohwert = box.get(key) as String?;
    if (rohwert == null) {
      return;
    }

    final DateTime grenze =
        DateTime.now().subtract(Duration(days: maxAlterTage));
    final List<Map<String, dynamic>> aktualisiert = <Map<String, dynamic>>[];
    bool geaendert = false;
    try {
      final List<dynamic> geparst = jsonDecode(rohwert) as List<dynamic>;
      for (final dynamic eintrag in geparst) {
        if (eintrag is Map<String, dynamic>) {
          final TagesabschlussFinal bestehend =
              TagesabschlussFinal.fromJson(eintrag);
          if (bestehend.datum.isBefore(grenze)) {
            geaendert = true;
          } else {
            aktualisiert.add(eintrag);
          }
        }
      }
    } catch (_) {
      return;
    }

    if (geaendert) {
      await box.put(key, jsonEncode(aktualisiert));
    }
  }

  static Future<bool> istErstesSchritt1OeffnenHeute(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    final String? gespeichert =
        speicher.getString('schritt1_letztesOeffnen_$kinoId');
    final String heute = DatumsHelper.isoDatum(DateTime.now());
    return gespeichert != heute;
  }

  static Future<void> speichereSchritt1OeffnungsDatum(String kinoId) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    final String heute = DatumsHelper.isoDatum(DateTime.now());
    await speicher.setString('schritt1_letztesOeffnen_$kinoId', heute);
  }

  static Future<String?> ladeMitarbeiterName() async {
    final Box<dynamic> box = Hive.box('box_einstellungen');
    return box.get('mitarbeiter_name') as String?;
  }

  static Future<void> speichereMitarbeiterName(String name) async {
    final Box<dynamic> box = Hive.box('box_einstellungen');
    await box.put('mitarbeiter_name', name);
  }
}
