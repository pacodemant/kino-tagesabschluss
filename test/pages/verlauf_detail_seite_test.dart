import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/models/tagesabschluss_final.dart';
import 'package:kino_bar_app/pages/verlauf_detail_seite.dart';
import 'package:kino_bar_app/services/admin_session.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Erzeugt echte, dekodierbare PNG-Bytes (1x1 Pixel) zur Laufzeit —
/// keine hartkodierten Fake-Bytes, damit Image.memory im Test denselben
/// Decode-Pfad durchläuft wie mit einem echten Beleg-Foto.
Future<Uint8List> _tinyPngBytes() async {
  final ui.PictureRecorder recorder = ui.PictureRecorder();
  final Canvas canvas = Canvas(recorder);
  canvas.drawRect(
    const Rect.fromLTWH(0, 0, 1, 1),
    Paint()..color = const Color(0xFFFF0000),
  );
  final ui.Image image = await recorder.endRecording().toImage(1, 1);
  final ByteData? byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);
  return byteData!.buffer.asUint8List();
}

void main() {
  TagesabschlussFinal abschluss({
    List<String>? ecBelegeFotosBase64,
    List<String>? ecBelegeFotosMediaTypen,
    List<String>? ecBelegeLabels,
    DateTime? gesendetAm,
    int kassenbestandGesamtCent = 10000,
    int barBestandAbzglWechselgeldCent = 10000,
  }) {
    return TagesabschlussFinal(
      kinoId: 'kino_01',
      kinoName: 'Schauburg',
      datum: DateTime(2026, 8, 26),
      createdAt: DateTime(2026, 8, 26, 22, 0),
      scheineCent: 10000,
      loseMuenzenCent: 0,
      rollenCent: 0,
      umschlaegeCent: 0,
      kassenbestandGesamtCent: kassenbestandGesamtCent,
      wechselgeldSollwertCent: 0,
      barBestandAbzglWechselgeldCent: barBestandAbzglWechselgeldCent,
      kinoSollCent: 5000,
      bistroSollCent: 0,
      ausgabenCent: 0,
      ecBelegeCent: const <int>[2000],
      ecUmsatzGesamtCent: 2000,
      gesamtSollCent: 5000,
      gesamtIstCent: 5000,
      differenzGesamtCent: 0,
      differenzAnfangsbestandCent: 0,
      ecBelegeLabels: ecBelegeLabels,
      ecBelegeFotosBase64: ecBelegeFotosBase64,
      ecBelegeFotosMediaTypen: ecBelegeFotosMediaTypen,
      gesendetAm: gesendetAm,
    );
  }

  testWidgets(
      '"Bargeld"-Kachel zeigt im Titelbereich den bereinigten '
      'Bar-Bestand, nicht den ungekürzten Kassenbestand (Run 408)',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: VerlaufDetailSeite(
          abschluss: abschluss(
            kassenbestandGesamtCent: 105770,
            barBestandAbzglWechselgeldCent: 55770,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('557,70 €'), findsOneWidget);
    expect(find.text('1.057,70 €'), findsNothing);
  });

  testWidgets(
      'Sende-Button zeigt "Jetzt senden" bei einem noch nie gesendeten '
      'Eintrag (gesendetAm == null, Run 407)', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: VerlaufDetailSeite(abschluss: abschluss())),
    );
    await tester.pumpAndSettle();
    // Seit Run 487 (Übertrag-Kachel) liegt der Button unterhalb der
    // Testfläche — die ListView baut ihn erst nach dem Scrollen.
    await tester.scrollUntilVisible(find.text('Jetzt senden'), 200);

    expect(find.text('Jetzt senden'), findsOneWidget);
    expect(find.text('Erneut senden'), findsNothing);
  });

  testWidgets(
      'Sende-Button zeigt "Erneut senden" bei einem bereits gesendeten '
      'Eintrag (gesendetAm gesetzt, Run 407)', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: VerlaufDetailSeite(
          abschluss: abschluss(gesendetAm: DateTime(2026, 8, 26, 23, 0)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // Seit Run 487 (Übertrag-Kachel) liegt der Button unterhalb der
    // Testfläche — die ListView baut ihn erst nach dem Scrollen.
    await tester.scrollUntilVisible(find.text('Erneut senden'), 200);

    expect(find.text('Erneut senden'), findsOneWidget);
    expect(find.text('Jetzt senden'), findsNothing);
  });

  testWidgets(
      '"Ergebnis"-Kachel ist initial aufgeklappt, ohne Antippen sichtbar '
      '(Run 404)', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: VerlaufDetailSeite(abschluss: abschluss())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Gesamt SOLL'), findsOneWidget);
  });

  testWidgets(
      'kein Beleg-Foto vorhanden → keine Miniatur, Seite rendert ohne Fehler',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: VerlaufDetailSeite(abschluss: abschluss())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Beleg 1'), findsNothing);
  });

  testWidgets(
      'Beleg-Foto vorhanden → Miniatur mit TID-Label wird angezeigt und '
      'öffnet beim Antippen die Vollbild-Ansicht', (WidgetTester tester) async {
    // dart:ui-Bilderzeugung braucht einen echten Async-Roundtrip
    // (Rasterizer) — die Fake-Uhr von flutter_test treibt das nicht von
    // selbst voran, daher runAsync() statt einfachem await.
    final Uint8List? bytes = await tester.runAsync(_tinyPngBytes);
    expect(bytes, isNotNull);
    final String base64Foto = base64Encode(bytes!);

    await tester.pumpWidget(
      MaterialApp(
        home: VerlaufDetailSeite(
          abschluss: abschluss(
            ecBelegeLabels: <String>['12345'],
            ecBelegeFotosBase64: <String>[base64Foto],
            ecBelegeFotosMediaTypen: <String>['image/png'],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // "Umsätze"-Kachel aufklappen, damit die Miniatur im Widget-Baum landet.
    await tester.tap(find.text('Umsätze'));
    await tester.pumpAndSettle();

    expect(find.text('12345'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);

    await tester.tap(find.text('12345'));
    await tester.pumpAndSettle();

    expect(find.byType(InteractiveViewer), findsOneWidget);
    expect(find.text('12345'), findsWidgets); // AppBar-Titel der Vollbild-Seite
  });

  testWidgets(
      '"Korrigiert"-Badge (Run 479): nur wenn der Tag korrigiert UND der '
      'Eintrag gesendet ist', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'flurbocash_settlement_kino_01_2026_08_26': jsonEncode(
        <String, dynamic>{
          'reportId': 70,
          'settlementNummer': 1,
          'korrigiert': true,
        },
      ),
    });
    await tester.pumpWidget(
      MaterialApp(
        home: VerlaufDetailSeite(
          abschluss: abschluss(gesendetAm: DateTime(2026, 8, 26, 22, 5)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Korrigiert'), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        home: VerlaufDetailSeite(
          key: UniqueKey(),
          abschluss: abschluss(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Korrigiert'), findsNothing);
    expect(find.text('Noch nicht gesendet'), findsOneWidget);
  });

  testWidgets(
      '"Gesendet"-Badge (Run 506): nur bei gesendetAm, schließt "Noch nicht '
      'gesendet" aus, steht neben "Korrigiert"', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'flurbocash_settlement_kino_01_2026_08_26': jsonEncode(
        <String, dynamic>{
          'reportId': 70,
          'settlementNummer': 1,
          'korrigiert': true,
        },
      ),
    });
    await tester.pumpWidget(
      MaterialApp(
        home: VerlaufDetailSeite(
          abschluss: abschluss(gesendetAm: DateTime(2026, 8, 26, 22, 5)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Gesendet'), findsOneWidget);
    expect(find.text('Korrigiert'), findsOneWidget);
    expect(find.text('Noch nicht gesendet'), findsNothing);

    await tester.pumpWidget(
      MaterialApp(
        home: VerlaufDetailSeite(
          key: UniqueKey(),
          abschluss: abschluss(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Gesendet'), findsNothing);
    expect(find.text('Noch nicht gesendet'), findsOneWidget);
  });

  // Run 526 (Audit A6): Senden aus dem Verlauf beachtet den Schalter und
  // das Alter des Eintrags. Der Testeintrag ist vom 26.08.2026, also
  // älter als 7 Tage.
  Future<void> tippeJetztSenden(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: VerlaufDetailSeite(abschluss: abschluss())),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Jetzt senden'), 200);
    await tester.tap(find.text('Jetzt senden'));
    await tester.pumpAndSettle();
  }

  testWidgets('Schalter "Flurbocash-Anbindung" aus: kein Versand (Run 526)',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'dev_api_upload_aktiv': false,
    });
    AdminSession.entsperrt = true;
    addTearDown(() => AdminSession.entsperrt = false);
    await tippeJetztSenden(tester);
    expect(find.text('Senden ist ausgeschaltet'), findsOneWidget);
    expect(find.text('Erneut senden?'), findsNothing);
  });

  testWidgets('alter Eintrag ohne Admin: kein Versand (Run 526)',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'dev_api_upload_aktiv': true,
    });
    AdminSession.entsperrt = false;
    await tippeJetztSenden(tester);
    expect(find.text('Abrechnung zu alt'), findsOneWidget);
    expect(find.text('Erneut senden?'), findsNothing);
  });

  testWidgets('alter Eintrag mit Admin: Sende-Rückfrage kommt (Run 526)',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'dev_api_upload_aktiv': true,
    });
    AdminSession.entsperrt = true;
    addTearDown(() => AdminSession.entsperrt = false);
    await tippeJetztSenden(tester);
    expect(find.text('Abrechnung zu alt'), findsNothing);
    expect(find.text('Erneut senden?'), findsOneWidget);
  });
}
