Fehler-Audit vor dem Go-Live am 4.1.2027 (stand.md, Punkt "Fehler-Audit").
NUR LESEN: keinen Code ändern, nichts committen, kein Run, kein "go"
nötig. Einzige erlaubte Datei: .dev/audit_2026-12.md (neu anlegen und
nach JEDEM Bereich ergänzen, damit bei Kontext-Zusammenfassung nichts
verloren geht). Session-Start aus CLAUDE.md kurz halten, keine
Rückfragen stellen, Paco schläft.

Bereiche in dieser Reihenfolge, jeden vollständig lesen:
 a) Senden/Sendestatus/Flurbocash (doppelt, verloren, falscher
    Status, Erneut senden, Korrektur, gemerkte Settlement-Nummer)
 b) Beträge und Summen (Bargeld, Wechselgeld, Entnahme, Übertrag,
    Schwund, Rundung, Komma-Eingaben)
 c) Speichern/Entwurf/Tageswechsel (5-Uhr-Knick, Reset, Hintergrund,
    volle Speicher, Standortwechsel)
 d) Rest (Belegscan, PIN, Einstellungen, Update-Mechanismus)

Je Fund: datei.dart:zeile, konkreter Ablauf, Schaden im Echtbetrieb
(hoch/mittel/klein), belegt oder vermutet. Bei jedem Fund dasselbe
Muster per grep im ganzen Code suchen. "flutter test" einmal laufen
lassen, Ergebnis notieren.

Bewusst so entschieden, NICHT melden (Details in der Memory):
- Reset löscht flurbocash_settlement_* nicht ("Korrektur senden?"
  danach ist gewollt)
- Gemerkte Settlement-Nummer kann ins Leere zeigen, wenn in FC
  gelöscht (bekannt)
- Kein Mailversand als Fallback
- Perso-Getränke-Kachel nur bei CO ausgeblendet
- Caveat-Font Soll/Ist, keine Hervorhebung großer Differenzen,
  kleine Tap-Targets, Getränkefeld bei Filter "nur benötigte"
  nicht antippbar, Stückelung ohne Verlassen-Warnung
- Alle SnackBars orange
- Anthropic-Key und Admin-PIN liegen pro Gerät (gewollt)
- Wechselgeldentnahme-Schalter standardmäßig aus
- Begriff "Schwund buchen" statt Stundung

Am Ende in .dev/audit_2026-12.md: zuerst Top 10 nach Schaden, dann der
Rest nach Bereich. Zeilen max. 80 Zeichen, auf Deutsch.
