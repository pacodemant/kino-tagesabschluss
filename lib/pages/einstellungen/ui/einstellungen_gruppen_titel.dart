import 'package:flutter/material.dart';

/// Run 522: Einheitliche Überschrift einer Gruppe im Admin-Bereich der
/// Einstellungen ("Einrichtung", "Flurbocash", "Test & Diagnose").
/// Ab der zweiten Gruppe steht eine Trennlinie darüber.
class EinstellungenGruppenTitel extends StatelessWidget {
  const EinstellungenGruppenTitel(
    this.text, {
    super.key,
    this.mitTrennlinie = true,
  });

  final String text;
  final bool mitTrennlinie;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (mitTrennlinie) const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            text.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
              color: Colors.grey.shade700,
            ),
          ),
        ),
      ],
    );
  }
}
