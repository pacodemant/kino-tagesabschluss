import 'package:flutter/material.dart';

/// Eingabefeld für geheime Schlüssel (API-Keys) in den Einstellungen
/// (seit Run 517). Standardmäßig verdeckt wie ein Passwort; das
/// Augen-Symbol rechts schaltet zwischen verdeckt und lesbar um.
/// Beim Verlassen der Einstellungen ist der Key wieder verdeckt, weil
/// der Zustand nur im Widget lebt.
class KeyEingabefeld extends StatefulWidget {
  const KeyEingabefeld({
    super.key,
    required this.controller,
    required this.labelText,
    required this.onChanged,
    this.focusNode,
    this.helperText,
    this.isDense = false,
    this.onEditingComplete,
  });

  final TextEditingController controller;
  final String labelText;
  final VoidCallback onChanged;
  final FocusNode? focusNode;
  final String? helperText;
  final bool isDense;
  final VoidCallback? onEditingComplete;

  @override
  State<KeyEingabefeld> createState() => _KeyEingabefeldState();
}

class _KeyEingabefeldState extends State<KeyEingabefeld> {
  bool _lesbar = false;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      obscureText: !_lesbar,
      autocorrect: false,
      enableSuggestions: false,
      decoration: InputDecoration(
        labelText: widget.labelText,
        helperText: widget.helperText,
        isDense: widget.isDense,
        suffixIcon: IconButton(
          tooltip: _lesbar ? 'Key verdecken' : 'Key anzeigen',
          icon: Icon(_lesbar ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _lesbar = !_lesbar),
        ),
      ),
      onChanged: (_) => widget.onChanged(),
      onEditingComplete: widget.onEditingComplete,
    );
  }
}
