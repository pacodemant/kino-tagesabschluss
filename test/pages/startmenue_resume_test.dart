import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kino_bar_app/models/kino.dart';
import 'package:kino_bar_app/pages/startmenue_seite.dart';
import 'package:kino_bar_app/utils/datums_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Run 523 (V1a): Kommt die App aus dem Hintergrund zurück, prüft das
/// Startmenü den Gesendet-Haken neu (vorher blieb der vom Vortag stehen).
void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = Directory.systemTemp.createTempSync('hive_startmenue_');
    Hive.init(tempDir.path);
    await Hive.openBox('box_tagesabschluesse');
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  testWidgets('Haken von heute verschwindet nach Rückkehr in die App, '
      'wenn der Tag inzwischen gewechselt hat', (WidgetTester tester) async {
    final Kino kino = KinoRepository.nachId('kino_01')!;
    SharedPreferences.setMockInitialValues(<String, Object>{
      'sende_bestaetigung_datum_kino_01': DatumsHelper.logischesIsoDatum(),
    });
    await tester.pumpWidget(MaterialApp(home: StartmenueSeite(kino: kino)));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    // Tagwechsel, während die App im Hintergrund liegt: Der gespeicherte
    // Haken gehört jetzt zu "gestern".
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setString('sende_bestaetigung_datum_kino_01', '2000-01-01');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.check_circle), findsNothing);
  });
}
