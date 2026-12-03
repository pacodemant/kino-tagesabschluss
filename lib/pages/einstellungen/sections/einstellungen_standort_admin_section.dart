import 'package:flutter/material.dart';
import 'package:kino_bar_app/models/kino.dart';

class EinstellungenStandortAdminSection extends StatelessWidget {
  const EinstellungenStandortAdminSection({
    super.key,
    required this.standortModusKinoId,
    required this.onStandortModusGeaendert,
  });

  final String? standortModusKinoId;
  final ValueChanged<String?> onStandortModusGeaendert;

  @override
  Widget build(BuildContext context) {
    // Run 522: ohne eigene Hintergrundfarbe (Gruppen statt Farbbänder);
    // "Admin-Status halten" steht jetzt unter "Test & Diagnose".
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Text('Standort', style: TextStyle(fontSize: 16)),
              DropdownButton<String?>(
                value: standortModusKinoId,
                items: <DropdownMenuItem<String?>>[
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('Alle'),
                  ),
                  for (final Kino kino in KinoRepository.kinos)
                    DropdownMenuItem<String?>(
                      value: kino.id,
                      child: Text(kino.name),
                    ),
                ],
                onChanged: onStandortModusGeaendert,
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(
            'Bei fester Auswahl entfällt für den Mitarbeiter '
            'die Kinoauswahl und der Button "Kino wechseln".',
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
