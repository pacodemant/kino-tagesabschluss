import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt3_seite.dart';

/// Run 523 (V1c): Bei ausgeschaltetem Dev-Modus entfernt Schritt 3 das
/// automatisch gesetzte `testdaten Datum Uhrzeit` aus dem Kommentar,
/// damit es nicht in eine echte Abrechnung geht.
void main() {
  String bereinigt(String text) =>
      TagesabschlussSchritt3Seite.ohneTestdatenKennzeichen(text);

  test('Automatisches Kennzeichen mit eigenem Text dahinter: nur der '
      'eigene Text bleibt', () {
    expect(
      bereinigt('testdaten 3.12. Do. 12:34 Kasse stimmt'),
      'Kasse stimmt',
    );
  });

  test('Nur das automatische Kennzeichen: Kommentar wird leer', () {
    expect(bereinigt('testdaten 13.1. Mo. 09:05'), '');
  });

  test('Selbst getipptes "testdaten" ohne Zeitstempel bleibt stehen', () {
    expect(
      bereinigt('testdaten mit Paco abgesprochen'),
      'testdaten mit Paco abgesprochen',
    );
  });
}
