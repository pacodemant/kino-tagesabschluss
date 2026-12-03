import 'package:flutter/material.dart';
import 'package:kino_bar_app/widgets/key_eingabefeld.dart';

class EinstellungenBelegscanSection extends StatelessWidget {
  const EinstellungenBelegscanSection({
    super.key,
    required this.anthropicApiKeyController,
    required this.onAnthropicApiKeyGeaendert,
  });

  final TextEditingController anthropicApiKeyController;
  final VoidCallback onAnthropicApiKeyGeaendert;

  @override
  Widget build(BuildContext context) {
    // Run 522: eigene graue Überschrift und Farbband entfernt; das Feld
    // steht in der Gruppe "Einrichtung", der Zweck im Hilfetext.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Run 520: Feld "Service-URL" (alter Weg über den Cloudflare-
        // Worker) entfernt, der Scan braucht nur noch den Key.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          // Run 516: verdeckt wie der Flurbocash-Key; seit Run 517 per
          // Augen-Symbol lesbar schaltbar.
          child: KeyEingabefeld(
            controller: anthropicApiKeyController,
            // Run 524: "Belegscan" davor (Paco).
            labelText: 'Belegscan Anthropic API-Key',
            helperText: 'Ein Key für alle Standorte',
            onChanged: onAnthropicApiKeyGeaendert,
          ),
        ),
      ],
    );
  }
}
