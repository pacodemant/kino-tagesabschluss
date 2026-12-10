/// Run 528 (Audit B1): Abgleich der Kartenarten vom Beleg-Scan mit den
/// Kartenart-Zeilen in Schritt 2 und Summenregel für "Weiter".
class KartenartAbgleich {
  const KartenartAbgleich._();

  /// Klein, ohne Leerzeichen, Bindestriche und Punkte: "VPAY", "V Pay"
  /// und "V-Pay" sind gleich. Vorher fiel "VPAY" (wie manche Terminals
  /// drucken) durch und der Betrag verschwand still aus der Tabelle.
  static String _normalisiert(String text) =>
      text.toLowerCase().replaceAll(RegExp(r'[^a-z0-9äöüß]'), '');

  /// Ob die Kartenart [belegArt] vom Beleg zur Zeile [configName] gehört
  /// (Teilstring in beide Richtungen wie bisher, z. B. "Lastschrift" ->
  /// "SEPA Lastschrift", "Visa Debit" -> "Visa").
  static bool passt(String configName, String belegArt) {
    final String c = _normalisiert(configName);
    final String b = _normalisiert(belegArt);
    if (c.isEmpty || b.isEmpty) return false;
    return b.contains(c) || c.contains(b);
  }

  /// Ob die Beträge der Kartenart-Zeilen eines Belegs zusammen den
  /// EC-Gesamtbetrag ergeben. Ohne Umsatz (0 €) gibt es nichts zu prüfen.
  /// Dieselbe Regel prüft ApiUploadService beim Senden — vor Run 528 fiel
  /// ein Unterschied erst dort auf.
  static bool summePasst({
    required int ecGesamtCent,
    required Iterable<int?> zeilenBetraegeCent,
  }) {
    if (ecGesamtCent <= 0) return true;
    final int summe = zeilenBetraegeCent.fold<int>(
      0,
      (int s, int? betrag) => s + (betrag ?? 0),
    );
    return summe == ecGesamtCent;
  }
}
