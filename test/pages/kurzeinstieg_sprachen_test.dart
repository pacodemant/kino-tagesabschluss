import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/pages/kurzeinstieg_seite.dart';

/// Run 518a: Sprachmenü der Hilfe-Seite — nur lateinische und kyrillische
/// Sprachen (keine Schrift von Google nötig), Flaggen aus der App-Schrift
/// "Flaggen", Hinweis auf maschinelle Übersetzung.
void main() {
  Future<void> oeffneSprachmenue(WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: KurzeinstiegSeite()));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
  }

  testWidgets('Sprachmenü: 10 Sprachen in der festgelegten Reihenfolge', (
    WidgetTester tester,
  ) async {
    await oeffneSprachmenue(tester);

    const List<String> erwartet = <String>[
      'Deutsch',
      'English',
      'Français',
      'Türkçe',
      'Italiano',
      'Українська',
      'Русский',
      'Español',
      'Português',
      'Polski',
    ];
    final List<String> angezeigt = tester
        .widgetList<ListTile>(find.byType(ListTile))
        .map((ListTile t) => ((t.title! as Text).data!))
        .toList();
    expect(angezeigt, erwartet);
    expect(find.text('हिन्दी'), findsNothing);
  });

  testWidgets('Flaggen nutzen die mitgelieferte Schrift "Flaggen"', (
    WidgetTester tester,
  ) async {
    await oeffneSprachmenue(tester);

    for (final ListTile t in tester.widgetList<ListTile>(
      find.byType(ListTile),
    )) {
      final Text flagge = t.leading! as Text;
      expect(flagge.style?.fontFamily, 'Flaggen', reason: flagge.data);
    }
  });

  testWidgets('Hinweis "bald verfügbar" ohne Übersetzungs-Hinweis', (
    WidgetTester tester,
  ) async {
    await oeffneSprachmenue(tester);
    await tester.tap(find.text('Русский'));
    await tester.pumpAndSettle();

    expect(find.text('Скоро'), findsOneWidget);
    expect(find.text('Понятно'), findsOneWidget);
    // Run 518b: der Hinweis gehört erst in die übersetzte Hilfe.
    expect(find.textContaining('Автоматический перевод'), findsNothing);
  });

  testWidgets('Kleiner Bildschirm: Menü scrollt bis zur letzten Sprache', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await oeffneSprachmenue(tester);

    expect(find.text('Polski').hitTestable(), findsNothing);
    await tester.scrollUntilVisible(
      find.text('Polski'),
      100,
      scrollable: find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.text('Polski'));
    await tester.pumpAndSettle();
    expect(find.text('Wkrótce'), findsOneWidget);
  });
}
