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

  testWidgets('Sprachmenü: 10 Sprachen in der festgelegten Reihenfolge',
      (WidgetTester tester) async {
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

  testWidgets('Flaggen nutzen die mitgelieferte Schrift "Flaggen"',
      (WidgetTester tester) async {
    await oeffneSprachmenue(tester);

    for (final ListTile t in tester.widgetList<ListTile>(
      find.byType(ListTile),
    )) {
      final Text flagge = t.leading! as Text;
      expect(flagge.style?.fontFamily, 'Flaggen', reason: flagge.data);
    }
  });

  testWidgets('Hinweis "bald verfügbar" mit Übersetzungs-Hinweis',
      (WidgetTester tester) async {
    await oeffneSprachmenue(tester);
    await tester.tap(find.text('Русский'));
    await tester.pumpAndSettle();

    expect(find.text('Скоро'), findsOneWidget);
    expect(
      find.text('Автоматический перевод – возможны небольшие ошибки.'),
      findsOneWidget,
    );
    expect(find.text('Понятно'), findsOneWidget);
  });
}
