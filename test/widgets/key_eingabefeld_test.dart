import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/widgets/key_eingabefeld.dart';

// Run 517: Key-Felder in den Einstellungen per Augen-Symbol lesbar.
void main() {
  bool istVerdeckt(WidgetTester tester) =>
      tester.widget<EditableText>(find.byType(EditableText)).obscureText;

  testWidgets(
      'Key ist zuerst verdeckt, Auge zeigt ihn, zweites Tippen verdeckt '
      'ihn wieder', (WidgetTester tester) async {
    final TextEditingController controller =
        TextEditingController(text: 'geheim-123');
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: KeyEingabefeld(
          controller: controller,
          labelText: 'API-Key',
          onChanged: () {},
        ),
      ),
    ));

    expect(istVerdeckt(tester), isTrue);

    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();
    expect(istVerdeckt(tester), isFalse);
    expect(find.text('geheim-123'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off));
    await tester.pump();
    expect(istVerdeckt(tester), isTrue);
  });

  testWidgets('Eingabe meldet Änderung (Key wird gespeichert)',
      (WidgetTester tester) async {
    int aufrufe = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: KeyEingabefeld(
          controller: TextEditingController(),
          labelText: 'API-Key',
          onChanged: () => aufrufe++,
        ),
      ),
    ));

    await tester.enterText(find.byType(TextField), 'neu');
    expect(aufrufe, 1);
  });
}
