import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/domain/ungesendete_abrechnungen.dart';
import 'package:kino_bar_app/models/tagesabschluss_final.dart';

// Run 525 (Audit A3): ungesendete Abrechnungen früherer Tage.

TagesabschlussFinal _eintrag(DateTime datum, {DateTime? gesendetAm}) {
  return TagesabschlussFinal(
    kinoId: 'kino_01',
    kinoName: 'Test-Kino',
    datum: datum,
    createdAt: datum.add(const Duration(hours: 23)),
    gesendetAm: gesendetAm,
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
}

List<DateTime> _tage(List<TagesabschlussFinal> liste) =>
    liste.map((TagesabschlussFinal e) => e.datum).toList();

void main() {
  // Mittwoch 10.12.2026, 14 Uhr -> Abrechnungstag 10.12.
  final DateTime jetzt = DateTime(2026, 12, 10, 14);

  test('ungesendeter Vortag wird gefunden', () {
    final List<TagesabschlussFinal> ergebnis =
        UngesendeteAbrechnungen.fruehererTage(
      <TagesabschlussFinal>[_eintrag(DateTime(2026, 12, 9))],
      jetzt: jetzt,
    );
    expect(_tage(ergebnis), <DateTime>[DateTime(2026, 12, 9)]);
  });

  test('gesendeter Vortag wird nicht gemeldet', () {
    final List<TagesabschlussFinal> ergebnis =
        UngesendeteAbrechnungen.fruehererTage(
      <TagesabschlussFinal>[
        _eintrag(DateTime(2026, 12, 9), gesendetAm: DateTime(2026, 12, 9, 23)),
      ],
      jetzt: jetzt,
    );
    expect(ergebnis, isEmpty);
  });

  test('heutiger Tag zählt nicht, auch nachts vor 5 Uhr', () {
    final List<TagesabschlussFinal> verlauf = <TagesabschlussFinal>[
      _eintrag(DateTime(2026, 12, 10)),
    ];
    expect(
      UngesendeteAbrechnungen.fruehererTage(verlauf, jetzt: jetzt),
      isEmpty,
    );
    // 11.12. um 3 Uhr gehört noch zum Abrechnungstag 10.12.
    expect(
      UngesendeteAbrechnungen.fruehererTage(
        verlauf,
        jetzt: DateTime(2026, 12, 11, 3),
      ),
      isEmpty,
    );
    // Ab 5 Uhr ist der 10.12. ein früherer Tag.
    expect(
      _tage(
        UngesendeteAbrechnungen.fruehererTage(
          verlauf,
          jetzt: DateTime(2026, 12, 11, 5),
        ),
      ),
      <DateTime>[DateTime(2026, 12, 10)],
    );
  });

  test('nur die letzten 7 Tage, neueste zuerst, über den Monatswechsel', () {
    final DateTime anfangDezember = DateTime(2026, 12, 3, 12);
    final List<TagesabschlussFinal> ergebnis =
        UngesendeteAbrechnungen.fruehererTage(
      <TagesabschlussFinal>[
        _eintrag(DateTime(2026, 11, 25)), // 8 Tage zurück: zu alt
        _eintrag(DateTime(2026, 11, 26)), // genau 7 Tage: noch drin
        _eintrag(DateTime(2026, 12, 2)),
      ],
      jetzt: anfangDezember,
    );
    expect(_tage(ergebnis), <DateTime>[
      DateTime(2026, 12, 2),
      DateTime(2026, 11, 26),
    ]);
  });

  test('Sende-Zeitraum (Run 526): heute und 7 Tage zurück, älter nicht', () {
    final DateTime jetztAnfang = DateTime(2026, 12, 3, 12);
    expect(
      UngesendeteAbrechnungen.imSendeZeitraum(
        DateTime(2026, 12, 3),
        jetzt: jetztAnfang,
      ),
      isTrue,
    );
    expect(
      UngesendeteAbrechnungen.imSendeZeitraum(
        DateTime(2026, 11, 26),
        jetzt: jetztAnfang,
      ),
      isTrue,
    );
    expect(
      UngesendeteAbrechnungen.imSendeZeitraum(
        DateTime(2026, 11, 25),
        jetzt: jetztAnfang,
      ),
      isFalse,
    );
  });
}
