import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:kino_bar_app/services/beleg_scan_service.dart';
import 'package:kino_bar_app/utils/beleg_foto_komprimierung.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Deckt die Fehlerpfade von BelegScanService.scan() ab — http.post() ist
/// direkt aufgerufen, es gibt ohne den Test-Seam httpPostUeberschreibung
/// keine Stelle, an der ein Test den Netzwerk-Call abfangen könnte.
void main() {
  XFile fakeBild() => XFile.fromData(
        Uint8List.fromList(<int>[1, 2, 3]),
        mimeType: 'image/jpeg',
      );

  String anthropicAntwortMitText(String text) => jsonEncode(
        <String, dynamic>{
          'content': <dynamic>[
            <String, dynamic>{'text': text},
          ],
        },
      );

  String anthropicAntwort(Map<String, dynamic> belegJson) =>
      anthropicAntwortMitText(jsonEncode(belegJson));

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{
      BelegScanService.anthropicKeyPrefKey: 'test-key',
    });
  });

  tearDown(() {
    // Seam immer zurücksetzen — sonst könnte ein vergessener Fake aus
    // diesem Test einen späteren Test (oder im schlimmsten Fall einen
    // echten Lauf in derselben Isolate) beeinflussen.
    BelegScanService.httpPostUeberschreibung = null;
    BelegScanService.zeitlimit = const Duration(seconds: 60);
  });

  test('Dienst antwortet nicht -> Zeitlimit, Hinweis auf manuelle Eingabe '
      '(Run 513)', () async {
    BelegScanService.zeitlimit = const Duration(milliseconds: 200);
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) =>
            Completer<http.Response>().future;

    await expectLater(
      BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>().having(
          (BelegScanException e) => e.message,
          'message',
          contains('manuell eingeben'),
        ),
      ),
    );
  });

  test(
      'Ohne Key -> BelegScanException mit Hinweis auf den Anthropic-Key, '
      'als Hinweis für die Mitarbeiter (Run 516/520)', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    expect(
      () => BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>()
            .having(
              (BelegScanException e) => e.message,
              'message',
              contains('Anthropic-Key eintragen'),
            )
            .having((BelegScanException e) => e.fuerNutzer, 'fuerNutzer',
                isTrue),
      ),
    );
  });

  test(
      'Mit Anthropic-Key: Anfrage geht direkt an Anthropic, mit Key und '
      'Browser-Header, nicht an den Worker (Run 516)', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'belegscan_service_url': 'https://worker.example/scan',
      BelegScanService.anthropicKeyPrefKey: '  test-key  ',
    });
    Uri? ziel;
    Map<String, String>? kopf;
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async {
      ziel = url;
      kopf = headers;
      return http.Response(
        anthropicAntwort(<String, dynamic>{'kein_terminal_beleg': false}),
        200,
      );
    };

    await BelegScanService.scan(fakeBild());

    expect(ziel, Uri.parse('https://api.anthropic.com/v1/messages'));
    expect(kopf!['x-api-key'], 'test-key');
    expect(kopf!['anthropic-dangerous-direct-browser-access'], 'true');
    expect(kopf!['anthropic-version'], isNotEmpty);
  });

  test(
      'Alte Service-URL ohne Key wird ignoriert: kein Aufruf, Hinweis auf '
      'den Key (Run 520)', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'belegscan_service_url': 'https://worker.example/scan',
    });
    var aufgerufen = false;
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async {
      aufgerufen = true;
      return http.Response('{}', 200);
    };

    await expectLater(
      BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>().having(
          (BelegScanException e) => e.message,
          'message',
          contains('Anthropic-Key eintragen'),
        ),
      ),
    );
    expect(aufgerufen, isFalse);
    expect(await BelegScanService.istEingerichtet(), isFalse);
  });

  test('Key ungültig (401) -> verständlicher Hinweis (Run 516)', () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response('{"type":"error"}', 401);

    await expectLater(
      BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>()
            .having(
              (BelegScanException e) => e.message,
              'message',
              contains('Anthropic-Key ungültig'),
            )
            // Run 520: Schritt 2 zeigt den Text, nicht "Scan nicht lesbar".
            .having((BelegScanException e) => e.fuerNutzer, 'fuerNutzer',
                isTrue),
      ),
    );
  });

  for (final ({String fall, int status, String body}) limit
      in <({String fall, int status, String body})>[
    (
      fall: 'eigenes Monatslimit (400)',
      status: 400,
      body: '{"type":"error","error":{"type":"invalid_request_error",'
          '"message":"You have reached your specified API usage limits. '
          'You will regain access on 2027-01-01 at 00:00 UTC."}}',
    ),
    (
      fall: 'Workspace-Limit (400)',
      status: 400,
      body: '{"type":"error","error":{"type":"invalid_request_error",'
          '"message":"You have reached your specified workspace API usage '
          'limits."}}',
    ),
    (
      fall: 'Obergrenze der Stufe (429)',
      status: 429,
      body: '{"type":"error","error":{"type":"rate_limit_error",'
          '"message":"You have reached your API usage limits",'
          '"details":{"error_code":"enforced_spend_limit_reached"}}}',
    ),
  ]) {
    test('${limit.fall} -> Hinweis "Monatslimit erreicht" (Run 521)',
        () async {
      BelegScanService.httpPostUeberschreibung =
          (Uri url, Map<String, String> headers, String body) async =>
              http.Response(limit.body, limit.status);

      await expectLater(
        BelegScanService.scan(fakeBild()),
        throwsA(
          isA<BelegScanException>()
              .having(
                (BelegScanException e) => e.message,
                'message',
                contains('Monatslimit für den Belegscan erreicht'),
              )
              .having((BelegScanException e) => e.fuerNutzer, 'fuerNutzer',
                  isTrue),
        ),
      );
    });
  }

  test('Guthaben leer -> Hinweis "Guthaben aufgebraucht" (Run 516)',
      () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response(
              '{"type":"error","error":{"type":"invalid_request_error",'
              '"message":"Your credit balance is too low"}}',
              400,
            );

    await expectLater(
      BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>().having(
          (BelegScanException e) => e.message,
          'message',
          contains('Guthaben aufgebraucht'),
        ),
      ),
    );
  });

  test(
      'Erfolgsfall: gueltige Antwort wird zu BelegScanErgebnis geparst, '
      'Foto wird unveraendert zurueckgegeben', () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response(
              anthropicAntwort(<String, dynamic>{
                'kein_terminal_beleg': false,
                'terminal_id': '12345678',
                'gesamt_betrag_cent': 5000,
                'zahlungsarten': <dynamic>[
                  <String, dynamic>{'art': 'girocard', 'betrag_cent': 5000},
                ],
              }),
              200,
            );

    final ({
      dynamic ergebnis,
      String fotoBase64,
      String fotoMediaType,
    }) resultat = await BelegScanService.scan(fakeBild());

    expect(resultat.ergebnis.terminalId, '12345678');
    expect(resultat.ergebnis.gesamtBetragCent, 5000);
    expect(resultat.fotoMediaType, 'image/jpeg');
  });

  test(
      'Erfolgsfall mit Markdown-Codeblock (```json ... ```) um die '
      'Antwort wird trotzdem korrekt geparst', () async {
    const Map<String, dynamic> belegJson = <String, dynamic>{
      'kein_terminal_beleg': false,
    };
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response(
              anthropicAntwortMitText(
                '```json\n${jsonEncode(belegJson)}\n```',
              ),
              200,
            );

    final ({
      dynamic ergebnis,
      String fotoBase64,
      String fotoMediaType,
    }) resultat = await BelegScanService.scan(fakeBild());

    expect(resultat.ergebnis.keinTerminalBeleg, isFalse);
  });

  test(
      'Netzwerkfehler (httpPostUeberschreibung wirft) -> BelegScanException '
      '"Keine Internetverbindung"', () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            throw Exception('Failed to fetch');

    expect(
      () => BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>().having(
          (BelegScanException e) => e.message,
          'message',
          contains('Keine Internetverbindung'),
        ),
      ),
    );
  });

  test(
      'HTTP-Fehlercode (z.B. 500) -> BelegScanException mit Statuscode in '
      'der Meldung', () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response('Internal Server Error', 500);

    expect(
      () => BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>().having(
          (BelegScanException e) => e.message,
          'message',
          contains('HTTP 500'),
        ),
      ),
    );
  });

  test(
      'Antwort ohne erkennbares JSON (reiner Fliesstext) -> '
      'BelegScanException "nicht eindeutig erkennbar"', () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response(
              anthropicAntwortMitText('Kein Beleg auf dem Foto erkennbar.'),
              200,
            );

    expect(
      () => BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>()
            .having(
              (BelegScanException e) => e.message,
              'message',
              contains('nicht eindeutig erkennbar'),
            )
            // Run 520: unlesbar -> allgemeiner Hinweis in Schritt 2.
            .having((BelegScanException e) => e.fuerNutzer, 'fuerNutzer',
                isFalse),
      ),
    );
  });

  test(
      'Kaputtes JSON innerhalb der Antwort -> BelegScanException '
      '"nicht eindeutig lesbar"', () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response(
              jsonEncode(<String, dynamic>{
                'content': <dynamic>[
                  <String, dynamic>{'text': '{"kaputt": '},
                ],
              }),
              200,
            );

    expect(
      () => BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>().having(
          (BelegScanException e) => e.message,
          'message',
          contains('nicht eindeutig lesbar'),
        ),
      ),
    );
  });

  test(
      'Run 500: während des Scans wird das Foto schon für den Verlauf '
      'vorbereitet (Schritt 3 muss nicht mehr rechnen)', () async {
    BelegFotoKomprimierung.leereCache();
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) async =>
            http.Response(
              anthropicAntwort(<String, dynamic>{
                'kein_terminal_beleg': false,
                'terminal_id': '12345678',
                'gesamt_betrag_cent': 5000,
                'zahlungsarten': <dynamic>[],
              }),
              200,
            );
    final ({
      dynamic ergebnis,
      String fotoBase64,
      String fotoMediaType,
    }) resultat = await BelegScanService.scan(fakeBild());
    expect(BelegFotoKomprimierung.istVorbereitet(resultat.fotoBase64), isTrue);
  });

  test(
      'Run 500: Netzwerkfehler während der Vorbereitung -> weiterhin '
      'BelegScanException "Keine Internetverbindung"', () async {
    BelegScanService.httpPostUeberschreibung =
        (Uri url, Map<String, String> headers, String body) =>
            Future<http.Response>.error(Exception('offline'));
    await expectLater(
      BelegScanService.scan(fakeBild()),
      throwsA(
        isA<BelegScanException>().having(
          (BelegScanException e) => e.message,
          'message',
          contains('Keine Internetverbindung'),
        ),
      ),
    );
  });
}
