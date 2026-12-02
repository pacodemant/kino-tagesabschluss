import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/models/beleg_scan_ergebnis.dart';
import 'package:kino_bar_app/models/flurbocash_zuordnung.dart';
import 'package:kino_bar_app/models/kino.dart';
import 'package:kino_bar_app/models/tagesabschluss_final.dart';
import 'package:kino_bar_app/services/api_upload_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ApiUploadService.settlementsBody', () {
    TagesabschlussFinal abrechnung({
      int ecUmsatzGesamtCent = 0,
      List<ZahlungsartErgebnis>? zahlungsartenAufschluesselung,
      String? terminalId,
      String? anmerkung,
      List<String>? ecBelegeLabels,
      List<String>? ecBelegeFotosBase64,
      List<String>? ecBelegeFotosMediaTypen,
    }) {
      return TagesabschlussFinal(
        kinoId: 'kino_01',
        kinoName: 'Schauburg',
        datum: DateTime(2026, 8, 16),
        createdAt: DateTime(2026, 8, 16, 23, 0),
        scheineCent: 10000,
        loseMuenzenCent: 0,
        rollenCent: 0,
        umschlaegeCent: 0,
        kassenbestandGesamtCent: 10000,
        wechselgeldSollwertCent: 0,
        barBestandAbzglWechselgeldCent: 10000,
        kinoSollCent: 5000,
        bistroSollCent: 0,
        ausgabenCent: 0,
        ecBelegeCent: <int>[ecUmsatzGesamtCent],
        ecUmsatzGesamtCent: ecUmsatzGesamtCent,
        gesamtSollCent: 5000,
        gesamtIstCent: 5000,
        differenzGesamtCent: 0,
        differenzAnfangsbestandCent: 0,
        terminalId: terminalId,
        zahlungsartenAufschluesselung: zahlungsartenAufschluesselung,
        anmerkung: anmerkung,
        ecBelegeLabels: ecBelegeLabels,
        ecBelegeFotosBase64: ecBelegeFotosBase64,
        ecBelegeFotosMediaTypen: ecBelegeFotosMediaTypen,
      );
    }

    test('kein EC-Umsatz und keine Aufschlüsselung → leeres terminals-Array',
        () {
      final Map<String, dynamic> body =
          ApiUploadService.settlementsBody(abrechnung());

      final List<dynamic> settlements =
          body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      expect(settlement['terminals'], <Map<String, dynamic>>[]);
    });

    test(
        'EC-Umsatz > 0 ohne Aufschlüsselung → wirft Exception mit '
        'Betrag in der Meldung', () {
      expect(
        () => ApiUploadService.settlementsBody(
          abrechnung(ecUmsatzGesamtCent: 4500),
        ),
        throwsA(
          predicate(
            (Object e) =>
                e is Exception && e.toString().contains('45,00 €'),
          ),
        ),
      );
    });

    test('EC-Umsatz > 0 mit Aufschlüsselung → Kartenart-Mapping unverändert',
        () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 3000,
          terminalId: '12345',
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000),
            ZahlungsartErgebnis(art: 'Visa', betragCent: 1000),
          ],
        ),
      );

      final List<dynamic> settlements =
          body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final List<dynamic> terminals = settlement['terminals'] as List<dynamic>;
      final Map<String, dynamic> terminal =
          terminals.single as Map<String, dynamic>;

      expect(terminal['tid'], '12345');
      expect(terminal['girocard'], 2000);
      expect(terminal['visa'], 1000);
      expect(terminal['mastercard'], 0);
    });

    int summeAllerKartenfelderCent(Map<String, dynamic> body) {
      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final List<dynamic> terminals =
          settlement['terminals'] as List<dynamic>;
      int summe = 0;
      for (final dynamic t in terminals) {
        final Map<String, dynamic> terminal = t as Map<String, dynamic>;
        for (final String feld in <String>[
          'girocard',
          'lastschrift',
          'mastercard',
          'visa',
          'maestro',
          'vpay',
        ]) {
          summe += terminal[feld] as int;
        }
      }
      return summe;
    }

    test(
        'Fix Bug 1: Kartenart in Großschreibung (z.B. KI-Scan liefert '
        '"MASTERCARD") wird jetzt trotzdem erkannt', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 3000,
          terminalId: '12345',
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(art: 'MASTERCARD', betragCent: 3000),
          ],
        ),
      );

      expect(summeAllerKartenfelderCent(body), 3000);
    });

    test(
        'Fix Bug 1: Kartenart mit umgebendem Leerzeichen (z.B. " Girocard" '
        'aus KI-Scan) wird jetzt trotzdem erkannt', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 2000,
          terminalId: '12345',
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(art: ' Girocard', betragCent: 2000),
          ],
        ),
      );

      expect(summeAllerKartenfelderCent(body), 2000);
    });

    test(
        'Fix Bug 1: Echte unbekannte Kartenart (z.B. "Amex") wirft jetzt '
        'eine Exception statt den Betrag stillschweigend zu verlieren', () {
      expect(
        () => ApiUploadService.settlementsBody(
          abrechnung(
            ecUmsatzGesamtCent: 3000,
            terminalId: '12345',
            zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
              ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000),
              // "Amex" ist keine im Kino akzeptierte Kartenart, ergo
              // nicht im Mapping — realistisch, falls die Beleg-Scan-KI
              // trotzdem eine Zeile dafür erkennt.
              ZahlungsartErgebnis(art: 'Amex', betragCent: 1000),
            ],
          ),
        ),
        throwsA(
          predicate(
            (Object e) => e is Exception && e.toString().contains('Amex'),
          ),
        ),
      );
    });

    test(
        'Fix Bug 2: Summe der Kartenart-Aufschlüsselung weicht von '
        'ecUmsatzGesamtCent ab → wirft jetzt eine Exception', () {
      // ecUmsatzGesamtCent kommt aus der Summe der Beleg-Gesamtbeträge
      // (ecBelegeCent), zahlungsartenAufschluesselung ist eine davon
      // unabhängige zweite Datenquelle (siehe
      // tagesabschluss_finalisieren_usecase.dart). Beide können
      // auseinanderlaufen, z.B. wenn ein Beleg-Betrag nachträglich in
      // Schritt 2 manuell korrigiert wird, ohne die Kartenart-Zeilen
      // anzupassen.
      expect(
        () => ApiUploadService.settlementsBody(
          abrechnung(
            ecUmsatzGesamtCent: 5000,
            terminalId: '12345',
            zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
              ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000),
            ],
          ),
        ),
        throwsA(
          predicate(
            (Object e) =>
                e is Exception &&
                e.toString().contains('50,00 €') &&
                e.toString().contains('20,00 €'),
          ),
        ),
      );
    });

    test('Kontrolltest: mehrere Terminals (TIDs) werden korrekt getrennt',
        () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 4000,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000, tid: 'A'),
            ZahlungsartErgebnis(art: 'Visa', betragCent: 2000, tid: 'B'),
          ],
        ),
      );

      final List<dynamic> settlements =
          body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final List<dynamic> terminals =
          settlement['terminals'] as List<dynamic>;

      expect(terminals.length, 2);
      final Map<String, dynamic> terminalA = terminals.firstWhere(
        (dynamic t) => (t as Map<String, dynamic>)['tid'] == 'A',
      ) as Map<String, dynamic>;
      final Map<String, dynamic> terminalB = terminals.firstWhere(
        (dynamic t) => (t as Map<String, dynamic>)['tid'] == 'B',
      ) as Map<String, dynamic>;
      expect(terminalA['girocard'], 2000);
      expect(terminalB['visa'], 2000);
    });

    test(
        'Bug (gefunden beim Testen, 2026-08-27): zwei Belege MIT '
        'identischer TID werden NICHT mehr zu einer Zeile summiert, '
        'sondern als zwei separate terminals[]-Einträge übertragen '
        '(Yannick-Antwort, fragen_yannick.md Frage 2.1) — jeder Beleg '
        'behält dabei sein eigenes Foto', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 4000,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(
                art: 'Girocard', betragCent: 2000, tid: '54017635', belegIndex: 0),
            ZahlungsartErgebnis(
                art: 'Girocard', betragCent: 2000, tid: '54017635', belegIndex: 1),
          ],
          ecBelegeLabels: <String>['54017635', '54017635'],
          ecBelegeFotosBase64: <String>['', '/9j/4AAQSkZJRg=='],
          ecBelegeFotosMediaTypen: <String>['', 'image/jpeg'],
        ),
      );

      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final List<dynamic> terminals =
          settlement['terminals'] as List<dynamic>;

      expect(terminals.length, 2);
      for (final dynamic t in terminals) {
        expect((t as Map<String, dynamic>)['tid'], '54017635');
      }
      final Map<String, dynamic> mitFoto = terminals.firstWhere(
        (dynamic t) =>
            (t as Map<String, dynamic>).containsKey('receipt_photo'),
      ) as Map<String, dynamic>;
      final Map<String, dynamic> ohneFoto = terminals.firstWhere(
        (dynamic t) =>
            !(t as Map<String, dynamic>).containsKey('receipt_photo'),
      ) as Map<String, dynamic>;
      expect(mitFoto['receipt_photo'], '/9j/4AAQSkZJRg==');
      expect(mitFoto['girocard'], 2000);
      expect(ohneFoto['girocard'], 2000);
    });

    test(
        'Alt-Daten ohne belegIndex (vor Run 399a3 gespeichert, z. B. '
        'erneuter Versand aus dem Verlauf): Fallback-Gruppierung nach '
        'TID bleibt wie zuvor erhalten (summiert zu einer Zeile)', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 4000,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000, tid: '54017635'),
            ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000, tid: '54017635'),
          ],
        ),
      );

      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final List<dynamic> terminals =
          settlement['terminals'] as List<dynamic>;

      expect(terminals.length, 1);
      expect(
        (terminals.single as Map<String, dynamic>)['girocard'],
        4000,
      );
    });

    test('Kontrolltest: cash_total entspricht 1:1 '
        'barBestandAbzglWechselgeldCent', () {
      final TagesabschlussFinal a = abrechnung();
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(a);
      final List<dynamic> settlements =
          body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      expect(settlement['cash_total'], a.barBestandAbzglWechselgeldCent);
    });

    test('anmerkung vorhanden → "note" wird 1:1 mitgeschickt', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(anmerkung: 'Anfangsbestand krumm'),
      );
      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      expect(settlement['note'], 'Anfangsbestand krumm');
    });

    test('keine anmerkung → "note" fehlt im settlement (kein leerer String)',
        () {
      final Map<String, dynamic> body =
          ApiUploadService.settlementsBody(abrechnung());
      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      expect(settlement.containsKey('note'), isFalse);
    });

    test('sent_at entspricht dem übergebenen Zeitpunkt als ISO8601', () {
      final DateTime jetzt = DateTime(2026, 8, 26, 14, 30);
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(),
        jetzt: jetzt,
      );
      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      expect(settlement['sent_at'], jetzt.toIso8601String());
    });

    test(
        'receipt_photo/receipt_media_type werden dem Terminal mit '
        'passender TID zugeordnet', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 2000,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000, tid: '12345'),
          ],
          ecBelegeLabels: <String>['12345'],
          ecBelegeFotosBase64: <String>['/9j/4AAQSkZJRg=='],
          ecBelegeFotosMediaTypen: <String>['image/png'],
        ),
      );
      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final Map<String, dynamic> terminal =
          (settlement['terminals'] as List<dynamic>).single
              as Map<String, dynamic>;
      expect(terminal['receipt_photo'], '/9j/4AAQSkZJRg==');
      expect(terminal['receipt_media_type'], 'image/png');
    });

    test(
        'kein Beleg-Foto für die TID → receipt_photo/receipt_media_type '
        'fehlen im Terminal', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 2000,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000, tid: '12345'),
          ],
        ),
      );
      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final Map<String, dynamic> terminal =
          (settlement['terminals'] as List<dynamic>).single
              as Map<String, dynamic>;
      expect(terminal.containsKey('receipt_photo'), isFalse);
      expect(terminal.containsKey('receipt_media_type'), isFalse);
    });

    test(
        'Run 474 (Fund vom 19.09.): TID mit führendem Leerzeichen geht ohne '
        'Leerzeichen in den Body und besteht die TID-Prüfung', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 2000,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(
              art: 'Girocard',
              betragCent: 2000,
              tid: ' 60561997',
              belegIndex: 0,
            ),
          ],
        ),
      );

      final List<String> tids = ApiUploadService.tidsAusSettlementsBody(body);
      expect(tids, <String>['60561997']);
      expect(
        ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
          tids,
          const Kino(id: 'kino_01', name: 'Schauburg', kuerzel: 'SB'),
          const <String>['60561994', '60561996', '60561997'],
        ),
        isEmpty,
      );
    });

    test(
        'Run 474: Alt-Daten ohne belegIndex mit Leerzeichen-TID behalten ihr '
        'Beleg-Foto (Foto-Zuordnung über die bereinigte TID)', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(
          ecUmsatzGesamtCent: 2000,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(
              art: 'Girocard',
              betragCent: 2000,
              tid: '60561997 ',
            ),
          ],
          ecBelegeLabels: <String>['60561997 '],
          ecBelegeFotosBase64: <String>['/9j/4AAQSkZJRg=='],
          ecBelegeFotosMediaTypen: <String>['image/jpeg'],
        ),
      );

      final List<dynamic> settlements = body['settlements'] as List<dynamic>;
      final Map<String, dynamic> settlement =
          settlements.single as Map<String, dynamic>;
      final Map<String, dynamic> terminal =
          (settlement['terminals'] as List<dynamic>).single
              as Map<String, dynamic>;
      expect(terminal['tid'], '60561997');
      expect(terminal['receipt_photo'], '/9j/4AAQSkZJRg==');
    });
  });

  group('ApiUploadService.ensureBody', () {
    test('location_id und Datum werden unverändert/korrekt übernommen', () {
      final TagesabschlussFinal a = TagesabschlussFinal(
        kinoId: 'kino_01',
        kinoName: 'Schauburg',
        datum: DateTime(2026, 8, 22),
        createdAt: DateTime(2026, 8, 22, 23, 0),
        scheineCent: 0,
        loseMuenzenCent: 0,
        rollenCent: 0,
        umschlaegeCent: 0,
        kassenbestandGesamtCent: 0,
        wechselgeldSollwertCent: 0,
        barBestandAbzglWechselgeldCent: 0,
        kinoSollCent: 0,
        bistroSollCent: 0,
        ausgabenCent: 0,
        ecBelegeCent: const <int>[],
        ecUmsatzGesamtCent: 0,
        gesamtSollCent: 0,
        gesamtIstCent: 0,
        differenzGesamtCent: 0,
        differenzAnfangsbestandCent: 0,
      );

      final Map<String, dynamic> body = ApiUploadService.ensureBody(a, 9);

      expect(body['location_id'], 9);
      expect(body['date'], '2026-08-22');
    });
  });

  group('ApiUploadService location_id (Run 493)', () {
    test('Modell: Sandbox- und Live-IDs laut Yannick-Mails', () {
      int? id(String kinoId, bool live) => ApiUploadService.standardLocationId(
        KinoRepository.nachId(kinoId),
        live: live,
      );
      expect(id('kino_01', false), 1); // SB
      expect(id('kino_03', false), 3); // AT
      expect(id('kino_05', false), 4); // BT
      expect(id('kino_02', false), 5); // GO
      expect(id('kino_04', false), 6); // CO
      expect(id('kino_02', true), 3);
      expect(id('kino_04', true), 5);
      expect(id('kino_01', true), isNull);
      expect(id('kino_03', true), isNull);
      expect(id('kino_05', true), isNull);
    });

    test('Override > Modell > null, ungültiger Override zählt nicht', () {
      final Kino? go = KinoRepository.nachId('kino_02');
      final Kino? sb = KinoRepository.nachId('kino_01');
      expect(
        ApiUploadService.loeseLocationIdAuf(
          override: '9',
          kino: go,
          live: true,
        ),
        9,
      );
      expect(
        ApiUploadService.loeseLocationIdAuf(override: '', kino: go, live: true),
        3,
      );
      expect(
        ApiUploadService.loeseLocationIdAuf(
          override: '0',
          kino: go,
          live: false,
        ),
        5,
      );
      expect(
        ApiUploadService.loeseLocationIdAuf(
          override: null,
          kino: sb,
          live: true,
        ),
        isNull,
      );
    });

    test('Sandbox-Override wirkt im Livemodus nicht', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'flurbocash_location_id_kino_01': '1',
        ApiUploadService.liveModusPrefKey('kino_01'): true,
        ApiUploadService.liveModusPrefKey('kino_04'): true,
      });
      expect(await ApiUploadService.ladeLocationId('kino_01'), isNull);
      expect(await ApiUploadService.ladeLocationId('kino_04'), 5);

      SharedPreferences.setMockInitialValues(<String, Object>{
        'flurbocash_location_id_kino_01': '1',
        'flurbocash_location_id_live_kino_01': '7',
        ApiUploadService.liveModusPrefKey('kino_01'): true,
      });
      expect(await ApiUploadService.ladeLocationId('kino_01'), 7);
    });

    test('Live ohne Live-URL: Upload bricht vor dem Netzwerk ab (493a)',
        () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        ApiUploadService.apiUploadUrlPrefKey: 'https://sandbox.example',
        ApiUploadService.liveModusPrefKey('kino_04'): true,
      });
      expect(ApiUploadService.uploadUrlPrefKey(live: false), 'api_upload_url');
      expect(
        ApiUploadService.uploadUrlPrefKey(live: true),
        'api_upload_url_live',
      );
      await expectLater(
        ApiUploadService.upload(
          TagesabschlussFinal(
            kinoId: 'kino_04',
            kinoName: 'Cinema Ostertor',
            datum: DateTime(2026, 10, 16),
            createdAt: DateTime(2026, 10, 16, 23, 0),
            scheineCent: 0,
            loseMuenzenCent: 0,
            rollenCent: 0,
            umschlaegeCent: 0,
            kassenbestandGesamtCent: 0,
            wechselgeldSollwertCent: 0,
            barBestandAbzglWechselgeldCent: 0,
            kinoSollCent: 0,
            bistroSollCent: 0,
            ausgabenCent: 0,
            ecBelegeCent: const <int>[],
            ecUmsatzGesamtCent: 0,
            gesamtSollCent: 0,
            gesamtIstCent: 0,
            differenzGesamtCent: 0,
            differenzAnfangsbestandCent: 0,
          ),
        ),
        throwsA(
          predicate((Object e) => e.toString().contains('Livesystem')),
        ),
      );
    });

    test('Schalter gilt je Kino (493b): CO live, GO bleibt Sandbox',
        () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        ApiUploadService.liveModusPrefKey('kino_04'): true,
      });
      expect(await ApiUploadService.ladeLiveModus('kino_04'), isTrue);
      expect(await ApiUploadService.ladeLiveModus('kino_02'), isFalse);
      expect(await ApiUploadService.ladeLocationId('kino_04'), 5); // Live
      expect(await ApiUploadService.ladeLocationId('kino_02'), 5); // Sandbox
    });

    test('ohne Schalter gilt Sandbox', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      expect(await ApiUploadService.ladeLiveModus('kino_04'), isFalse);
      expect(await ApiUploadService.ladeLocationId('kino_04'), 6);
    });
  });

  group('ApiUploadService.pruefeTerminalIdsGegenKonfiguration', () {
    const Kino schauburg = Kino(id: 'kino_01', name: 'Schauburg', kuerzel: 'SB');
    // Seit Run 488: die in den Einstellungen des Geräts eingetragenen TIDs.
    const List<String> konfiguration = <String>['54017635'];

    test('bekannte, registrierte TID → keine Warnung', () {
      expect(
        ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
          <String>['54017635'],
          schauburg,
          konfiguration,
        ),
        isEmpty,
      );
    });

    test(
        'TID eines anderen Standorts (z.B. Beleg von Cinema Ostertor unter '
        'Schauburg gesendet) → Warnung mit Kino-Name und erwarteten TIDs, '
        'aber KEINE Exception (Referenzliste ist laut TODO.md unbestätigt)',
        () {
      final List<String> warnungen =
          ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
        <String>['54017639'],
        schauburg,
        konfiguration,
      );

      expect(warnungen, hasLength(1));
      expect(warnungen.single, contains('54017639'));
      expect(warnungen.single, contains('Schauburg'));
      expect(warnungen.single, contains('54017635'));
    });

    test('leere TID trotz EC-Umsatz → Warnung', () {
      final List<String> warnungen =
          ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
        <String>[''],
        schauburg,
        konfiguration,
      );

      expect(warnungen, hasLength(1));
    });

    test(
        'Gerät ohne eingetragene TIDs (Run 488, noch nicht konfiguriert) '
        '→ keine Abgleich-Warnung, damit nach der Umstellung nichts '
        'blockiert; leere TID trotz EC-Umsatz warnt weiterhin', () {
      const Kino gondel = Kino(id: 'kino_02', name: 'Gondel', kuerzel: 'GO');
      expect(
        ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
          <String>['12345'],
          gondel,
          const <String>[],
        ),
        isEmpty,
      );
      expect(
        ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
          <String>[''],
          gondel,
          const <String>[],
        ),
        hasLength(1),
      );
    });

    test('unbekanntes Kino (kino == null) → keine Warnung statt Absturz',
        () {
      expect(
        ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
          <String>['54017635'],
          null,
          konfiguration,
        ),
        isEmpty,
      );
    });
  });

  group('ApiUploadService.tidsAusSettlementsBody', () {
    test('extrahiert alle TIDs aus einem gebauten settlementsBody()', () {
      final Map<String, dynamic> body = <String, dynamic>{
        'settlements': <Map<String, dynamic>>[
          <String, dynamic>{
            'cash_total': 0,
            'terminals': <Map<String, dynamic>>[
              <String, dynamic>{'tid': 'A'},
              <String, dynamic>{'tid': 'B'},
            ],
          },
        ],
      };

      expect(
        ApiUploadService.tidsAusSettlementsBody(body),
        <String>['A', 'B'],
      );
    });
  });

  group('ApiUploadService.sendeSignatur (Run 401, ohne Fotos seit Run 495)',
      () {
    // tagesabschluss_schritt3_seite.dart nutzt ApiUploadService.
    // sendeSignatur() für den "gesendet"-Vergleich — die Tests hier sichern
    // genau die Eigenschaften, auf die sich dieser Vergleich verlässt.
    TagesabschlussFinal abrechnung({
      int barBestandAbzglWechselgeldCent = 10000,
      int differenzAnfangsbestandCent = 0,
      int ecUmsatzGesamtCent = 0,
      List<ZahlungsartErgebnis>? zahlungsartenAufschluesselung,
      String? anmerkung,
      List<String>? ecBelegeLabels,
      List<String>? ecBelegeFotosBase64,
    }) {
      return TagesabschlussFinal(
        kinoId: 'kino_01',
        kinoName: 'Schauburg',
        datum: DateTime(2026, 8, 16),
        createdAt: DateTime(2026, 8, 16, 23, 0),
        scheineCent: 10000,
        loseMuenzenCent: 0,
        rollenCent: 0,
        umschlaegeCent: 0,
        kassenbestandGesamtCent: 10000,
        wechselgeldSollwertCent: 0,
        barBestandAbzglWechselgeldCent: barBestandAbzglWechselgeldCent,
        kinoSollCent: 5000,
        bistroSollCent: 0,
        ausgabenCent: 0,
        ecBelegeCent: <int>[ecUmsatzGesamtCent],
        ecUmsatzGesamtCent: ecUmsatzGesamtCent,
        gesamtSollCent: 5000,
        gesamtIstCent: 5000,
        differenzGesamtCent: 0,
        differenzAnfangsbestandCent: differenzAnfangsbestandCent,
        zahlungsartenAufschluesselung: zahlungsartenAufschluesselung,
        anmerkung: anmerkung,
        ecBelegeLabels: ecBelegeLabels,
        ecBelegeFotosBase64: ecBelegeFotosBase64,
      );
    }

    String signatur(TagesabschlussFinal a, {DateTime? jetzt}) =>
        ApiUploadService.sendeSignatur(a, jetzt: jetzt);

    TagesabschlussFinal mitFoto(String? foto, {int betragCent = 2000}) =>
        abrechnung(
          ecUmsatzGesamtCent: betragCent,
          zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
            ZahlungsartErgebnis(
              art: 'Girocard',
              betragCent: betragCent,
              tid: '12345',
            ),
          ],
          ecBelegeLabels: <String>['12345'],
          ecBelegeFotosBase64: foto == null ? null : <String>[foto],
        );

    test(
        'Belegfoto steckt nicht in der Signatur (localStorage-Überlauf, '
        'Run 495), geht aber weiterhin an Flurbocash', () {
      const String foto = '/9j/4AAQSkZJRg==';
      final String s = signatur(mitFoto(foto));
      expect(s.contains('receipt_photo'), isFalse);
      expect(s.contains('receipt_media_type'), isFalse);
      expect(s.contains(foto), isFalse);
      expect(
        jsonEncode(ApiUploadService.settlementsBody(mitFoto(foto))),
        contains(foto),
      );
    });

    test(
        'anderes oder fehlendes Foto bei gleichen Zahlen → gleiche '
        'Signatur (keine "Korrektur nötig"-Meldung)', () {
      expect(signatur(mitFoto('AAAA')), signatur(mitFoto('BBBB')));
      expect(signatur(mitFoto('AAAA')), signatur(mitFoto(null)));
    });

    test('Kommentar geändert → Signatur ändert sich (geht als note an FC)',
        () {
      expect(
        signatur(abrechnung(anmerkung: 'alt')),
        isNot(signatur(abrechnung(anmerkung: 'neu'))),
      );
    });

    test(
        'gleiche Daten, unterschiedlicher Sendezeitpunkt → identische '
        'Signatur (sent_at darf einen Vergleich nicht verfälschen)', () {
      final TagesabschlussFinal a = abrechnung();
      expect(
        signatur(a, jetzt: DateTime(2026, 8, 16, 20, 0)),
        signatur(a, jetzt: DateTime(2026, 8, 17, 9, 30)),
      );
    });

    test(
        'nur Differenz im Anfangsbestand geändert → Signatur bleibt '
        'gleich (Feld geht nie an Flurbocash)', () {
      expect(
        signatur(abrechnung(differenzAnfangsbestandCent: 0)),
        signatur(abrechnung(differenzAnfangsbestandCent: 500)),
      );
    });

    test('Bargeldbestand geändert → Signatur ändert sich', () {
      expect(
        signatur(abrechnung(barBestandAbzglWechselgeldCent: 10000)),
        isNot(
          signatur(abrechnung(barBestandAbzglWechselgeldCent: 12000)),
        ),
      );
    });

    test('Kartenart-Betrag geändert → Signatur ändert sich', () {
      final TagesabschlussFinal a = abrechnung(
        ecUmsatzGesamtCent: 2000,
        zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
          ZahlungsartErgebnis(art: 'Girocard', betragCent: 2000),
        ],
      );
      final TagesabschlussFinal b = abrechnung(
        ecUmsatzGesamtCent: 1500,
        zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
          ZahlungsartErgebnis(art: 'Girocard', betragCent: 1500),
        ],
      );
      expect(signatur(a), isNot(signatur(b)));
    });

    test(
        'EC-Umsatz ohne Kartenart-Aufschlüsselung (unvollständige Daten) → '
        'wirft nicht, wird von _sendeSignatur() als Sentinel behandelt '
        '(Absturzschutz, siehe tagesabschluss_schritt3_seite.dart)', () {
      // settlementsBody() selbst wirft hier bewusst (siehe Test oben bei
      // "EC-Umsatz > 0 ohne Aufschlüsselung") — dieser Test dokumentiert
      // nur, dass der Aufrufer (die Seite) das abfangen muss, nicht dass
      // settlementsBody() selbst sich anders verhält.
      expect(
        () => ApiUploadService.settlementsBody(
          abrechnung(ecUmsatzGesamtCent: 1000),
        ),
        throwsException,
      );
    });
  });

  group('Flurbocash settlement_number (Run 476/477)', () {
    TagesabschlussFinal abrechnung() {
      return TagesabschlussFinal(
        kinoId: 'kino_01',
        kinoName: 'Schauburg',
        datum: DateTime(2026, 9, 24),
        createdAt: DateTime(2026, 9, 24, 18, 0),
        scheineCent: 10000,
        loseMuenzenCent: 0,
        rollenCent: 0,
        umschlaegeCent: 0,
        kassenbestandGesamtCent: 10000,
        wechselgeldSollwertCent: 0,
        barBestandAbzglWechselgeldCent: 10000,
        kinoSollCent: 0,
        bistroSollCent: 0,
        ausgabenCent: 0,
        ecBelegeCent: const <int>[2000],
        ecUmsatzGesamtCent: 2000,
        gesamtSollCent: 0,
        gesamtIstCent: 0,
        differenzGesamtCent: 0,
        differenzAnfangsbestandCent: 0,
        zahlungsartenAufschluesselung: <ZahlungsartErgebnis>[
          ZahlungsartErgebnis(art: 'girocard', betragCent: 2000, tid: 'A1'),
        ],
      );
    }

    Map<String, dynamic> settlement(Map<String, dynamic> body) =>
        (body['settlements'] as List<dynamic>).single as Map<String, dynamic>;

    test('erster Versand des Tages -> kein settlement_number (neu anlegen)',
        () {
      final Map<String, dynamic> body =
          ApiUploadService.settlementsBody(abrechnung());
      expect(settlement(body).containsKey('settlement_number'), isFalse);
    });

    test('Korrektur -> settlement_number der gemerkten Abrechnung', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(),
        korrekturVon: const FlurbocashZuordnung(
          reportId: 73,
          settlementNummer: 2,
          tids: <String>['A1'],
        ),
      );
      expect(settlement(body)['settlement_number'], 2);
      expect(settlement(body)['terminals'] as List<dynamic>, hasLength(1));
    });

    test(
        'Korrektur: beim letzten Versand gesendete, jetzt fehlende TID -> '
        'mit 0-Beträgen mitgeschickt (FC-Upsert)', () {
      final Map<String, dynamic> body = ApiUploadService.settlementsBody(
        abrechnung(),
        korrekturVon: const FlurbocashZuordnung(
          reportId: 73,
          settlementNummer: 1,
          tids: <String>['A1', 'B2'],
        ),
      );
      final List<dynamic> terminals =
          settlement(body)['terminals'] as List<dynamic>;
      expect(terminals, hasLength(2));
      final Map<String, dynamic> weg = terminals
          .cast<Map<String, dynamic>>()
          .singleWhere((Map<String, dynamic> t) => t['tid'] == 'B2');
      for (final String art in <String>[
        'girocard',
        'lastschrift',
        'mastercard',
        'visa',
        'maestro',
        'vpay',
      ]) {
        expect(weg[art], 0);
      }
      expect(weg.containsKey('receipt_photo'), isFalse);
    });

    test('zuordnungAusAntwort liest settlement_number aus FC-Antwort', () {
      final Map<String, dynamic> body =
          ApiUploadService.settlementsBody(abrechnung());
      // Echte Sandbox-Antwort vom 2026-09-24 (gekürzt).
      final Map<String, dynamic> antwort = <String, dynamic>{
        'report_id': 73,
        'settlements': <dynamic>[
          <String, dynamic>{'settlement_number': 2, 'cash_total': 45770},
        ],
        'entered_total_cents': 154700,
      };
      final FlurbocashZuordnung? z = ApiUploadService.zuordnungAusAntwort(
        reportId: 73,
        gesendeterBody: body,
        antwort: antwort,
      );
      expect(z?.reportId, 73);
      expect(z?.settlementNummer, 2);
      expect(z?.tids, <String>['A1']);
    });

    test(
        'zuordnungAusAntwort: Antwort ohne Nummer -> gesendete Nummer, '
        'ohne beide -> null', () {
      final Map<String, dynamic> korrektur = ApiUploadService.settlementsBody(
        abrechnung(),
        korrekturVon:
            const FlurbocashZuordnung(reportId: 73, settlementNummer: 3),
      );
      expect(
        ApiUploadService.zuordnungAusAntwort(
          reportId: 73,
          gesendeterBody: korrektur,
          antwort: <String, dynamic>{'report_id': 73},
        )?.settlementNummer,
        3,
      );
      expect(
        ApiUploadService.zuordnungAusAntwort(
          reportId: 73,
          gesendeterBody: ApiUploadService.settlementsBody(abrechnung()),
          antwort: null,
        ),
        isNull,
      );
    });

    test('FlurbocashZuordnung übersteht toJson/fromJson', () {
      final FlurbocashZuordnung? z = FlurbocashZuordnung.fromJson(
        jsonDecode(
          jsonEncode(
            const FlurbocashZuordnung(
              reportId: 73,
              settlementNummer: 2,
              tids: <String>['A1'],
            ).toJson(),
          ),
        ),
      );
      expect(z?.reportId, 73);
      expect(z?.settlementNummer, 2);
      expect(z?.tids, <String>['A1']);
      expect(FlurbocashZuordnung.fromJson('kaputt'), isNull);
    });

    test(
        'ladeTagesZuordnung: gemerkt pro Kino + Abrechnungstag, anderer '
        'Tag oder anderes Kino -> null', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'flurbocash_settlement_kino_01_2026_09_24': jsonEncode(
          const FlurbocashZuordnung(reportId: 73, settlementNummer: 2)
              .toJson(),
        ),
      });
      final FlurbocashZuordnung? heute = await ApiUploadService
          .ladeTagesZuordnung('kino_01', DateTime(2026, 9, 24));
      expect(heute?.settlementNummer, 2);
      expect(
        await ApiUploadService.ladeTagesZuordnung(
          'kino_01',
          DateTime(2026, 9, 25),
        ),
        isNull,
      );
      expect(
        await ApiUploadService.ladeTagesZuordnung(
          'kino_02',
          DateTime(2026, 9, 24),
        ),
        isNull,
      );
    });

    test(
        'istUnbekannteSettlementNummer (Run 478): nur FC-Text "settlement N '
        'does not exist" -> true', () {
      expect(
        ApiUploadService.istUnbekannteSettlementNummer(
          Exception(
            'Übertragung fehlgeschlagen: Ungültige Daten oder Terminal-ID '
            'unbekannt. (settlement 2 does not exist; omit '
            'settlement_number to create a new settlement)',
          ),
        ),
        isTrue,
      );
      expect(
        ApiUploadService.istUnbekannteSettlementNummer(
          Exception('(maximum of 4 settlements per day reached)'),
        ),
        isFalse,
      );
      expect(
        ApiUploadService.istUnbekannteSettlementNummer(
          Exception('(unknown tid)'),
        ),
        isFalse,
      );
    });

    test(
        'tagWurdeKorrigiert (Run 479): true nur bei gespeichertem '
        'korrigiert-Flag, Flag übersteht toJson/fromJson', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'flurbocash_settlement_kino_01_2026_09_26': jsonEncode(
          const FlurbocashZuordnung(
            reportId: 77,
            settlementNummer: 1,
            korrigiert: true,
          ).toJson(),
        ),
        'flurbocash_settlement_kino_01_2026_09_27': jsonEncode(
          const FlurbocashZuordnung(reportId: 78, settlementNummer: 1)
              .toJson(),
        ),
      });
      expect(
        await ApiUploadService.tagWurdeKorrigiert(
          'kino_01',
          DateTime(2026, 9, 26),
        ),
        isTrue,
      );
      expect(
        await ApiUploadService.tagWurdeKorrigiert(
          'kino_01',
          DateTime(2026, 9, 27),
        ),
        isFalse,
      );
      expect(
        await ApiUploadService.tagWurdeKorrigiert(
          'kino_01',
          DateTime(2026, 9, 28),
        ),
        isFalse,
      );
    });
  });
}
