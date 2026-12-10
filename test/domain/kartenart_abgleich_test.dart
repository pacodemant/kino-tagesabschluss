import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/domain/kartenart_abgleich.dart';

// Run 528 (Audit B1).

void main() {
  group('KartenartAbgleich.passt', () {
    test('Schreibweisen ohne Leerzeichen/Bindestrich passen', () {
      expect(KartenartAbgleich.passt('V Pay', 'VPAY'), isTrue);
      expect(KartenartAbgleich.passt('V Pay', 'V-Pay'), isTrue);
      expect(KartenartAbgleich.passt('MasterCard', 'MASTERCARD'), isTrue);
    });

    test('Teilstring in beide Richtungen wie bisher', () {
      expect(KartenartAbgleich.passt('SEPA Lastschrift', 'Lastschrift'),
          isTrue);
      expect(KartenartAbgleich.passt('Visa', 'Visa Debit'), isTrue);
      expect(KartenartAbgleich.passt('Girocard', 'girocard kontaktlos'),
          isTrue);
    });

    test('fremde Kartenarten und leere Namen passen nicht', () {
      expect(KartenartAbgleich.passt('Girocard', 'electronic cash'), isFalse);
      expect(KartenartAbgleich.passt('Visa', 'Amex'), isFalse);
      expect(KartenartAbgleich.passt('Maestro', 'Mastercard'), isFalse);
      expect(KartenartAbgleich.passt('Visa', '  '), isFalse);
    });
  });

  group('KartenartAbgleich.summePasst', () {
    test('Summe gleich Gesamtbetrag', () {
      expect(
        KartenartAbgleich.summePasst(
          ecGesamtCent: 30000,
          zeilenBetraegeCent: <int?>[20000, 10000, null],
        ),
        isTrue,
      );
    });

    test('fehlender Betrag (z. B. verschwundene Kartenart) fällt auf', () {
      expect(
        KartenartAbgleich.summePasst(
          ecGesamtCent: 30000,
          zeilenBetraegeCent: <int?>[20000],
        ),
        isFalse,
      );
      expect(
        KartenartAbgleich.summePasst(
          ecGesamtCent: 30000,
          zeilenBetraegeCent: <int?>[],
        ),
        isFalse,
      );
    });

    test('ohne Umsatz nichts zu prüfen', () {
      expect(
        KartenartAbgleich.summePasst(
          ecGesamtCent: 0,
          zeilenBetraegeCent: <int?>[],
        ),
        isTrue,
      );
    });
  });
}
