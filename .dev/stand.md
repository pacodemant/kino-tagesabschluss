# Projektstand Kassenabrechnung

Stand: 14.12.2026 · Run 528b7 · gepflegt von Claude Code

Einstieg für jede Session. Oben die Lage auf einen Blick, darunter
die Details. Claude hält diese Datei nach jedem Schritt aktuell.

---

## ▶ Lage

- **Ziel:** Go-Live SB, AT, CO am **Montag, 4.1.2027** (mit Yannick
  vereinbart, siehe .dev/flurbocash stuff/fragen_yannick_nov3mi.md).
- **App:** für den Go-Live fertig (Phase 1, Runs 508–514). Es fehlen
  nur Dinge von außen: Live-Zugangsdaten + Server von Yannick, Handys
  für AT/CO.
- **Test-App (GitHub Pages):** Build läuft (zuletzt grün: Run 524e,
  4.12.), Version 0.9.177. Ab Run 525 wird nur lokal committet, nicht
  gepusht: Paco testet die Audit-Fixes erst auf dem iPhone, dann ein
  gemeinsamer Push (Paco-Wunsch 10.12.). Sicherung der lokalen
  Commits auf GitHub: Branch backup-dez (löst keinen Build aus).

## ▶ Fahrplan bis zum Go-Live (mit Paco 10.12.)

Kritischer Pfad: Yannicks Live-Daten + Server -> Release auf seinem
Server (Ziel 28.12.) -> Handys umstellen. Ohne AT/CO-Handys startet
am 4.1. nur SB, AT/CO bleiben auf Papier, bis die Handys da sind
(Entscheidung bis ca. 30.12.; die Test-App kann nur in die Sandbox).

- **bis 13.12.:** Paco testet Runs 525–528 (möglichst auch auf dem
  SB-Android), dann "push". Paco fragt Schulungstermine AT/CO an.
  Claude: Entwurf Bedienungsanleitung (.dev/bedienungsanleitung.md).
- **14.–20.12.:** Anleitung fertig (Screenshots per Playwright, A4,
  gleicher Text in die In-App-Hilfe = Code-Run, braucht "go").
  18.12. Frist Yannick; ohne Antwort am Mo 21.12. anrufen und
  zusätzlich klären: (a) A2 "erst archivieren, dann speichern"
  umgesetzt? (b) Wer prüft in der 1. Woche jeden Morgen in FC, ob
  je Standort genau eine Abrechnung für den Vortag da ist? (c) 7.3
  Ansprechpartner vor Ort, Rundmail, Mello abgestimmt? (d) 2.9
  Trinkgeld per Karte: Regel für die MA (CO weist es anders aus als
  AT). Erste Schulungen möglich.
- **21.–27.12.:** Release-Build neue Adresse + QR-Code (V3, "go"),
  Browser-Test CORS von der neuen Adresse, D1 (Sandbox als Mangel).
- **28.12.–3.1.:** SB-Handy umstellen (tagsüber, Checkliste), AT/CO
  einrichten sobald da (vor Ort: TID, KK-Haken, Wechselgeld-Soll,
  Getränkeliste). Anleitung ausgedruckt an alle drei Kassen.
  Letzte Schulungen spätestens 3.1.
- **Mo 4.1.:** erste echte Abrechnung, Papier parallel. Paco vor
  Ort in AT oder CO, sonst telefonisch erreichbar.
  **Di 5.1.:** mit Yannick in FC prüfen. 1. Woche täglich
  Morgenkontrolle, Papier bis eine Woche fehlerfrei.
- **Januar:** Pro -> Leseschlüssel -> Release geholt -> Repo privat;
  Kino-eigener Anthropic-Key.

**Persönliche Einweisung** (Paco macht die Schulung, 7.3):
3 Personen CO · 3 Personen AT (Namen und Termine nur lokal:
secrets/einweisung_namen.md). SB läuft
über Weitergabe, Mello nicht nötig. Am besten während einer echten
Abendschicht: MA rechnet selbst mit der App ab, Papier wie gewohnt,
auf Pacos Testhandy mit Test-App, Standort AT bzw. CO, Versand in
die Sandbox (Sandbox-IDs AT 3, CO 6 vorhanden). 30–45 Min: eine
Abrechnung komplett, einmal bewusst "manuell eingeben", danach
"was tun, wenn" (Senden klappt nicht, WLAN, vergessen, wen
anrufen). Anleitung dalassen. Die sechs sind danach Ansprechpersonen
für neue MA. Termine: Dienstpläne AT/CO nötig, Zeitraum ca. 15.12.
bis 3.1.

| Wer     | Standort | Termin | erledigt |
| ------- | -------- | ------ | -------- |
| CO 1    | CO       |        |          |
| CO 2    | CO       |        |          |
| CO 3    | CO       |        |          |
| AT 1    | AT       |        |          |
| AT 2    | AT       |        |          |
| AT 3    | AT       |        |          |

## ▶ Was ich von dir brauche

- **Bedienungsanleitung gegenlesen** (offen seit 10.12.):
  .dev/bedienungsanleitung.md. Ton, Inhalt, Lücken; dazu die
  offenen Fragen am Ende der Datei.
- **Schulungstermine AT/CO** (offen seit 10.12.): Dienstpläne
  besorgen, Termine in die Tabelle oben.

1. **GitHub Pro abschließen** (entschieden 2.12., Paco richtet ein).
   Spätestens bevor das Repo privat wird (Phase 3, Januar); vorher
   kostet es nur Geld. Danach in den Repo-Einstellungen prüfen, dass
   Pages weiterläuft (Claude prüft mit).
2. **Streichkandidaten** (siehe Pakete, unten): "streichen ok" oder
   sagen, welche bleiben sollen. Nicht eilig.
3. **Audit-Fixes auf dem iPhone testen** (Runs ab 525, lokal, nicht
   gepusht). Testschritte stehen im jeweiligen Bericht. Danach sagst
   du "push", und ich lade alles auf einmal hoch.
4. **Persönliche Frage 6.6 im öffentlichen Repo** (gefunden 4.12.
   beim Sessions-Aufräumen): Gesundheitsangabe steht seit Run 504
   (3.11.) in fragen_yannick.md + fragen_yannick_nov3mi.md auf GitHub.
   Entscheidung: neutral umformulieren ("go 6.6") oder lassen bis
   Repo privat. Historie bleibt bis zum Privatmachen sichtbar.

## ▶ Was ich als Nächstes mache

- Fahrplan oben abarbeiten; jetzt: Anleitung nach deinem
  Gegenlesen fertig machen (Screenshots).
- Paket V4: A3, A6, A1, B1 fertig (lokal). Wartet auf Pacos
  iPhone-Test, dann Push. Danach die übrigen Funde; D1 kurz vor dem
  Go-Live.
- Bei jedem Session-Start: Yannick-Mail und Build prüfen.

## ▶ Wir warten auf

- Yannick: Live-URL, Live-API-Keys SB/AT/CO, location_id SB + AT,
  Server kassenabrechnung.c137-prime.de, CORS-Freigabe, WLAN-Antwort,
  Handy-Modelle, Termin 5.1. (Mail am 4.12. gesendet, bis ca. 18.12.)
- Smartphones für AT und CO: Modell und Termin unbekannt.
- Mail an Yannick vom 4.12. im Wortlaut: .dev/flurbocash stuff/
  mail_yannick_2026-12-04.md

## ▶ Weitere offene Fäden (nicht App-Code)

- **Angebot ans Kino** (Vergütung/Lizenz): offen seit 3.11. Grundlagen
  in .dev/verkauf/ und fragen_yannick.md 6.x, teils widersprüchlich.
  Braucht eine eigene Sitzung mit dir; kein Termin.

## ▶ Pakete (nächste Runs nach dem Go-Live)

TODO.md ist am 1.12. gegen Code und Git geprüft worden (Run 515b):
19 Punkte waren erledigt oder überholt und stehen jetzt in
TODO_ERLEDIGT.md, 64 sind offen. Die offenen sind hier zu Paketen
gebündelt (1 Paket = meist 1 Run). Titel in "…" = Punkt in TODO.md.

### Vor dem Go-Live

- **V1 Sendestatus-Lücken** – ERLEDIGT Run 523 (Details: CHANGELOG).
- **V2 Belegscan-Key + Admin-PIN aufs Handy** – ERLEDIGT Runs 516–524
  (Details: CHANGELOG).
- **V3 Umzug** (= Phase 3 unten): Release für die neue Adresse.
  NEU gefunden: Der QR-Code unten im Startmenü und in der Kinoauswahl
  (assets/images/qr_webapp_github.png) zeigt auf die GitHub-Adresse,
  muss auf die neue Adresse umgestellt werden.

- **V4 Audit-Fixes ohne Yannick** (Audit 4./5.12., Liste in
  .dev/audit_2026-12.md; Reihenfolge mit Paco 10.12. festgelegt):
  A3 ERLEDIGT Run 525 (Startmenü meldet ungesendete Vortage) · A6
  ERLEDIGT Run 526 (Verlauf-Senden nur mit Schalter, älter als 7
  Tage nur Admin) · A1 ERLEDIGT Run 527 (Zeitlimit bricht Upload
  wirklich ab, PUT 180 s) · B1 ERLEDIGT Run 528 (Kartenart-Abgleich,
  Summe schon bei "Weiter") · D1 Sandbox als Mangel (erst kurz vor
  dem Go-Live). Danach die
  übrigen Funde (Paco 10.12.: "die verbleibenden danach"). C1 als
  Regel in die Kurzanleitung, Code-Fix vorher mit Paco besprechen.
  A2 wartet auf Yannick.

### Nach dem Go-Live (Vorschlag Reihenfolge)

- **N1 Sendestatus & Kommentar:** Vermerke im Kommentar bei
  Verbindungsabbruch, Offline-Hinweis Belegscan "manuell eingeben",
  Datumsprüfung im Scan-Popup, Audit B4 + C3.
- **N2 Robustheit Speicher:** Audit B1/B2/B3/B5, globale
  Fehlerbehandlung, toter Hive-Code Getränkeliste, try/catch
  Zahlungsarten.
- **N3 Verlauf:** JSON-Knopf, Unterkategorien klappbar, Kartenarten
  pro Beleg, Verlauf löschen (Dev), "Kommentar nach Öffnen von
  Schritt 3 im Verlauf?" (Fund Run 512). Dazu Audit C4 Aufbewahrung
  (braucht deine Entscheidung: wie lange bleiben Einträge?).
- **N4 Bar Tabak + Gondel:** zwei Startseiten-Buttons, 2-Settlement-
  Logik, Hinweis "2. Abrechnung Soll niedriger", Gondel-Abrechnung.
- **N5 Kino SOLL:** Getränke am Kino-Terminal, MA-Hinweis Schritt 2
  (Klärung mit Mello nötig).
- **N6 Technik:** Flutter-Version im GitHub-Build anheben, Tests für
  Seiten ohne Test (Audit G2), später Architektur (EC-Beleg-Klasse,
  Schritt-2-Logik auslagern).
- **Irgendwann:** Hilfe (Videos, Sprachen), Roadmap-Ideen, kleine
  Text-/Optik-Punkte.

### Streichkandidaten (deine Entscheidung, nicht eilig)

- "Duplikat-Button" – Zweck ist auch dir unklar.
- "Remote-Konfigurationsdashboard" + "Admin-Dashboard Kino-IT" –
  gegen die Linie "Konfiguration von Hand am Handy".
- "Abschluss-Export PDF/Teilen" – Daten gehen ohnehin an Flurbocash.
- "Echte TIDs in Kommentar und Tests" – erledigt sich durch das
  private Repo.
- "Android-Build: AGP zu alt" + "CocoaPods entfernen" – betreffen nur
  native Testbuilds, nicht die PWA.

## ▶ Verlauf (neueste oben)

- 14.12. Run 528b7: Lokale Commits auf Branch backup-dez gesichert,
  Namen der Einzuweisenden aus dieser Datei entfernt (Repo ist
  öffentlich). Fassung A liegt jetzt auch als Canva-Design (Ordner
  "Kassenapp"), Importfehler dort korrigiert.

- 11.12. Run 528b5/b6: Word-Datei probiert, in Pages leer -> wieder
  entfernt. Paco nutzt Affinity; Design-Weg wird geklärt.

- 11.12. Run 528b3: Fassung B auch als PDF ("Anleitung Kassenapp KURZ
  (Fassung B).pdf" in .dev/anleitung/). Grauschleier auf den Screenshots
  (Schatten, nur in der Mac-Vorschau sichtbar) entfernt, Fassung A neu
  gerendert. Paco vergleicht A und B.

- 11.12. Run 528b: Pacos Anleitung (PDF vom September) als Fassung A
  nachgebaut, aktualisiert, neue Screenshots (scripts/anleitung/, PDF
  jetzt in .dev/anleitung/), 3 Seiten. Fassung B (.dev/bedienungsanleitung.md)
  mit Pacos Antworten aktualisiert. Paco vergleicht A und B.

- 10.12. Run 528a: Fahrplan bis zum Go-Live + Plan Einweisung AT/CO
  in diese Datei, Entwurf der neuen Bedienungsanleitung
  (.dev/bedienungsanleitung.md). Lage: keine neue Yannick-Mail.

- 10.12. Run 528: Audit B1 umgesetzt (Kartenart-Abgleich ohne
  Leerzeichen, unbekannte Kartenart bleibt erhalten, Summe bei
  "Weiter"). Lokal, nicht gepusht.
- 10.12. Run 527: Audit A1 umgesetzt (Zeitlimit bricht FC-Anfrage
  wirklich ab, PUT 180 s). Lokal, nicht gepusht.
- 10.12. Run 526: Audit A6 umgesetzt (Verlauf-Senden: Schalter,
  7-Tage-Fenster, älter nur Admin). Lokal, nicht gepusht.
- 10.12. Run 525: Audit A3 umgesetzt (Startmenü meldet ungesendete
  Abrechnungen der letzten 7 Tage). Paco "go" für den Plan V4, nicht
  pushen bis zum iPhone-Test. Audit-Datei mitcommittet.
- 4./5.12. Fehler-Audit (nur lesen): 23 Funde, Top 10 oben in
  .dev/audit_2026-12.md. flutter test 387 grün.
- 4.12. Run 524f: Doku-Run stand.md/TODO.md entdoppelt (Paco "go").
  Mail-Entwurf nach .dev/flurbocash stuff/mail_yannick_2026-12-04.md,
  Abschnitt "Nach dem Go-Live (bewusst zurückgestellt)" aufgelöst
  (Fund Run 512 jetzt in TODO.md + Paket N3), V1/V2 gekürzt,
  erledigte Paco-Aufgaben raus. TODO.md: Wartet-Block nur noch
  Verweis hierher, Kopf ohne Run-Nummer (AGENTS.md angepasst), A1
  Worker nach TODO_ERLEDIGT.md. Verlauf blieb, ist komplett jünger
  als 2 Wochen.
- 4.12. Run 524e: Mail an Yannick gesendet (Paco). Ab jetzt bei jedem
  Session-Start auf Antwort prüfen; erbeten bis ca. 18.12.
- 4.12. Run 524d: Mail-Entwurf: Grund für github.io in der Sandbox,
  WLAN-Frage gekürzt (Paco). Klargestellt per Yannick-Mail 15.7.: Das
  öffentliche WLAN "Bremer Filmkunsttheater" kam nicht an die Sandbox
  (Hotspot ging), Kasse muss ins "Schauburg-AP".
- 4.12. Run 524c: PIN auf beiden Handys (SB + Paco). Key-Rotation:
  Paco verzichtet vorerst. Mail-Fragen (github.io, WLAN, no-cache,
  CORS) erklärt.
- 3.12. Run 524b: Paco-Test: eigene PIN 1929 auf einem Handy
  festgelegt, funktioniert.
- 3.12. Run 524a: Start-PIN 1234, damit Paco 1929 als eigene PIN
  festlegen kann.
- 3.12. Run 524 ("go PIN"): Admin-PIN je Gerät (Start-PIN nur zum
  Festlegen, "PIN vergessen?" löscht PIN + Keys). Paket V2 damit
  komplett. Key-Feld heißt "Belegscan Anthropic API-Key" (Paco).
- 3.12. Run 523 ("go V1"): Paket V1 Sendestatus-Lücken erledigt (Haken
  nach Rückkehr aus Hintergrund, "Erneut senden" im Verlauf, testdaten-
  Kommentar bei Dev-Modus aus). Paco hat den Worker bei Cloudflare
  gelöscht, Belegscan danach getestet: läuft. Als Nächstes: "go PIN".
- 3.12. Run 522a: Mail-Entwurf: Absatz Kino-Anthropic-Konto ohne
  Anleitung und ohne Hilfe-Angebot (Paco: Yannick ist ITler).
- 3.12. Run 522: Einstellungen übersichtlicher (Paco-Nebenprompt):
  Admin-Bereich in Gruppen Einrichtung / Flurbocash / Test & Diagnose,
  Reset-Knopf mit Abstand ganz unten. Nur Layout, keine Funktion.
- 3.12. Run 521: Belegscan meldet erreichtes Monatslimit verständlich.
  Anthropic kennt nur Monatslimits, kein Tageslimit (Doku 3.12.);
  Einrichtung des Kino-Kontos überlässt Paco Yannick.
- 3.12. Run 520 ("go URL"): Feld "Service-URL" und Worker-Weg aus der
  App entfernt; Belegscan nur noch mit Anthropic-Key. Mitgefunden und
  behoben: Seit Run 516 zeigte Schritt 2 bei Key ungültig/Guthaben
  leer/nicht eingerichtet/Zeitlimit fälschlich "Scan nicht lesbar".
- 3.12. Run 519b: Ein Anthropic-Key für alle Standorte (Paco); Mail
  und Checkliste angepasst. Service-URL-Feld entfernen = Rest von V2,
  wartet auf "go URL".
- 3.12. Run 519a: Mail-Entwurf: Absatz Kino-Konto Anthropic (3 Keys,
  ohne Eile). Live-Keys kommen per Mail (Paco, wie bisher).
- 3.12. Run 519 ("go Build"): deploy.yml in zwei Jobs (bauen, dann
  veröffentlichen). Ursache des Artefakt-Fehlers geklärt: Paket war
  hochgeladen, Paketliste < 1 s später noch nicht aktuell; erst seit
  25.11. (9 Fehler, vorher seit 1.9. keiner). Bei jedem Session-Start
  beobachten, ob der Fehler wiederkommt.
- 3.12. Run 518c: Build von 518b scheiterte wieder am Artefakt-Fehler
  (2. Mal nach 517). Neuer Commit als Abhilfe. Dauerhafte Lösung
  (Bauen/Veröffentlichen in zwei Jobs) wartet weiter auf Pacos OK.
- 3.12. Run 518b: Hinweis "maschinell übersetzt" aus dem "Bald
  verfügbar"-Dialog genommen, gehört erst in die übersetzte Hilfe
  (klein, grau, kursiv; in TODO "Hilfe-Übersetzung" notiert). Test:
  Menü scrollt auf kleinem Bildschirm. Mail Punkt 1 gestrafft.
- 3.12. Run 518a: Hilfe-Sprachmenü: 10 Sprachen (de en fr tr it uk ru
  es pt pl), Flaggen aus eigener Schrift in der App, Hinweis
  "maschinell übersetzt", Menü scrollbar (letzte Sprache war
  abgeschnitten). Jetzt lädt die App nirgends mehr etwas von Google.
  Mail-Entwurf gekürzt. Stash-Kopie gelöscht (Paco).
- 3.12. Run 518 ("go Google"): App lädt nichts mehr von Google
  (CanvasKit im Build, Roboto + Caveat in der App). Getestet: Browser
  mit gesperrtem Internet, E2E-Szenario grün, 369 Tests grün.
  Google-Zeile aus dem Mail-Entwurf entfernt. Rest: Hindi/Flaggen auf
  der Kurzeinstieg-Seite laden ihre Schrift weiter bei Bedarf von
  Google (selten, App läuft auch ohne).
- 3.12. Run 517c: Mail-Entwurf an Yannick geprüft und überarbeitet
  (Repo-Adresse fehlte, Holen/Ausliefern getrennt, CORS Test-App,
  WLAN-Adressen, Live-Test nur nach Absprache, Prüftermin 5.1.).
  Fund: App lädt CanvasKit + Schrift Caveat von Google (gstatic);
  Vorschlag lokal einbauen, wartet auf Paco. Offen intern: Release
  lokal (Flutter 3.50.1) oder per GitHub-Build (3.44.0) bauen.
- 3.12. Run 517b: Ablauf Umzug auf Yannicks Server mit Zeitpunkten in
  Phase 3 (nächtliches Holen, Umstellen nur tagsüber, kein Live-
  Testversand vor 4.1., Reihenfolge Pro/Schlüssel/privat). Lage
  3.12.: keine neue Yannick-Mail, Mail an ihn noch nicht raus.
- 2.12. Run 517a: Build von 517 scheiterte wieder ("No artifacts named
  github-pages", obwohl hochgeladen; Neustart scheitert dann an "2
  Artefakte"). Fix 515 also unvollständig. Abhilfe: neuer Commit statt
  Neustart. Dauerhafte Lösung wäre Bauen/Veröffentlichen in zwei
  getrennten Jobs (GitHub-Standardvorlage), braucht Pacos OK.
- 2.12. Run 517: Augen-Symbol an den Key-Feldern (Paco-Wunsch).
- 2.12. Run 516c: SB-Handy scannt direkt mit Anthropic-Key (Paco
  bestätigt). Key-Übertragung per icloud.com + Gboard-Textbearbeitung.
- 2.12. Run 516b: Schreibweise überall "Yannick" (Paco). Mail-Entwurf:
  Frage nach Live-location_ids SB/AT/BT, Bitte um no-cache. Mail ist
  aus Claudes Sicht fertig zum Senden.
- 2.12. Run 516a: Postfach-Prüfung korrigiert (Yannick mit ck; die
  Prüfung vom 1.12. hatte falsch gefiltert). Live-location_ids SB/AT
  weder in Notizen noch in Yannicks Mails, nur GO 3 und CO 5.
- 2.12. Run 516: Belegscan direkt vom Handy an Anthropic (Key in den
  Einstellungen), Worker nur noch Übergang. Paco richtet SB-Handy ein.
- 2.12. Run 515d: Entscheidung GitHub Pro (Test-App bleibt, Repo
  bleibt bei Paco, kein Umzug zu Yannick: Eigentum gehört ins Angebot).
- 2.12. Run 515c: Ablauf Variante (a) für Paco erklärt; Mail-Entwurf
  nennt das Release-Format; Frage Testumgebung nach Privatschaltung.
- 1.12. Run 515b: TODO.md geprüft und aufgeräumt (83 -> 64 offene
  Punkte), Pakete und Streichkandidaten oben.
- 1.12. Run 515: GitHub-Build-Fix (upload-pages-artifact v5). Datei
  zu stand.md umbenannt (vorher golive_plan.md), Projektleitung.
- 26.11. Runs 514a/b: Stichtag 4.1.2027 eingetragen, Anthropic-Limit
  erledigt. Paco richtet alle Handys selbst ein.
- 25.–26.11. Runs 508–514: Phase 1 (siehe Tabelle unten).

---

## Arbeitsvereinbarung

Go-Live (Paco, 25.11.2026):

- "go Plan, Variante a": Ein go gilt für alle Runs aus Phase 1 unten.
  Claude führt sie nacheinander aus, testet selbst (Unit-/Widget-Tests,
  E2E im Browser) und berichtet kurz.
- Was nur auf einem echten Handy prüfbar ist, sammelt Claude in der
  Liste "Handy-Test-Termin" unten, statt nach jedem Run zu fragen.
- Alles außerhalb dieses Plans fragt Claude weiterhin vorher
  (Standard-Lock aus AGENTS.md gilt sonst unverändert).
- Rückkehrpunkt vor dem Plan: Git-Tag `v0.9.161-r507`.

Projektleitung (Paco, 1.12.2026, "go Projekt"):

- Claude führt das ganze Projekt, nicht nur den Go-Live. Diese Datei
  ist der einzige Einstieg; oben steht immer die Lage auf einen Blick.
- Session-Start: Claude liest diese Datei, schaut nach Yannick-Mails
  und Build-Status und gibt Paco ZUERST die Lage in max. 10 Zeilen.
- Nach jedem Schritt: Kopf dieser Datei aktualisieren (Lage, Paco-
  Aufgaben mit "offen seit", nächster Schritt, Verlauf).
- Rollen (Run 524f): TODO.md = WAS es gibt (alle offenen Punkte mit
  Details). stand.md = WANN, WER, WORAUF wir warten (Lage, Pakete,
  Paco-Aufgaben). Wartet-auf-Yannick steht nur hier, nicht in
  TODO.md. Neue Funde kommen nach TODO.md, hier nur als Verweis in
  einem Paket.
- Verlauf unten: Einträge älter als 2 Wochen beim Session-Start
  löschen (stehen im CHANGELOG). Erledigte Pakete auf eine Zeile
  kürzen.

## Technische Leitplanken für diesen Plan

- **pubspec.lock und analysis_options.yaml NICHT committen.** Lokal
  läuft Flutter 3.50.1, der GitHub-Build (deploy.yml) nutzt 3.44.0.
  `flutter pub get` hebt die Lock-Datei lokal auf Pakete, die Dart
  ≥ 3.13 verlangen; committet würde der GitHub-Build vermutlich
  brechen. Bleiben lokal geändert, bis die Flutter-Version in
  deploy.yml bewusst angehoben wird (eigener Run, nicht vor Go-Live).
- Bis zum Umzug auf den Kino-Server läuft die App weiter über GitHub
  Pages, nur für Tests (Sandbox).

---

# Go-Live SB / AT / CO (Details)

## Phase 1 – Claude allein (Status)


| Run | Inhalt                                                                                                                                                                                                                             | Status                                    |
| --- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------- |
| 508 | Diese Plan-Datei, veraltete Doku korrigiert                                                                                                                                                                                        | erledigt                                  |
| 509 | App-Start ohne Internet: Abruf von Getränkeliste/Wechselgeld aus dem Repo entfällt (Werte werden live vor Ort von Hand eingetragen, mitgelieferte Liste bleibt Startwert). Behebt Audit D2.                                      | erledigt                                  |
| 510 | Sendeablauf an Flurbocash mit Tests absichern (Erstversand, Korrektur, Fehlerfälle), Audit G1 + Zeitlimit 90 s                                                                                                                    | erledigt (18 Tests, kein Fehler gefunden) |
| 511 | Online-Versand aus → App meldet NIE "gesendet" (Paco-Vorgabe 25.11.); dazu Hinweis, wenn ein Handy unvollständig eingerichtet ist                                                                                                | erledigt                                  |
| 512 | Sendestatus: kein rotes Icon während des Sendens; geänderter Kommentar nach dem Senden geht als Korrektur raus                                                                                                                   | erledigt                                  |
| 513 | API-Key-Feld in den Einstellungen verdeckt (wie Passwort); Zeitlimit beim Belegscan (hängt sonst endlos);~~echte Belegfotos aus .dev/ entfernen~~ entfällt (wirkungslos bei öffentlicher Historie, gelöst durch privates Repo) | erledigt                                  |
| 514 | Einrichtungs-Checkliste für die Handys (eine Seite, zum Abhaken vor Ort)                                                                                                                                                          | erledigt:`.dev/einrichtung_checkliste.md` |

## Hinweise für den Wiedereinstieg

- Browser-Test: `flutter build web --release --no-web-resources-cdn`,
  dann
  `cd scripts/e2e && npm test` (ca. 1,5 Min.). Seit Run 511 wieder
  vollständig grün. Achtung: einmal war build/web direkt nach dem Bauen
  verschwunden (Ursache unklar, evtl. VS Code); dann einfach neu bauen.
- flutter analyze: 114 Infos "material.dart deprecated" kommen nur von
  Flutter 3.50.1 lokal, nicht von uns. Ignorieren bis Flutter-Upgrade.

## Phase 2 – Paco (siehe oben "Was gerade gebraucht wird")

- [x]  Mail an Yannick gesendet (4.12.)
- [X]  Ausgabenlimit Anthropic gesetzt (Prepaid je 5 €, 26.11.)
- [X]  Hosting-Variante entschieden: (a) GitHub-Release, Yannicks Server
  holt die Releases mit Leseschlüssel (Paco, 25.11.)

## Phase 3 – nach Yannicks Antwort

Reihenfolge und Zeitpunkte (mit Paco besprochen 3.12.):

- [ ]  Live-Zugangsdaten da (kommen per Mail, Paco 3.12.): Live-URL,
  API-Keys SB/AT/CO,
  Live-location_id SB + AT (CO = 5 bekannt)
- [ ]  Yannick hat Server eingerichtet (kassenabrechnung.c137-prime.de)
  und die Adresse für Uploads freigegeben (CORS, Sandbox + Live)
- [ ]  Claude: Release-Build für die neue Adresse (neuer base-href),
  QR-Code im Footer auf neue Adresse, erstes GitHub-Release
  (braucht Pacos "go", geht nach außen)
- [ ]  Yannicks Server holt das Release (laut Vorschlag nachts): App
  ist frühestens am nächsten Morgen erreichbar. Gilt für jedes
  Update, jeder Fehler im Release kostet also einen Tag.
  Zielmarke: erstes Release läuft bis ca. 28.12. (Puffer
  Weihnachten).
- [ ]  Browser-Test ohne Handy: neue Adresse öffnen, Versand an die
  Sandbox -> prüft CORS. Erst danach Handys anfassen.
- [ ]  SB: Handy nach Checkliste umstellen, tagsüber vor Schichtbeginn,
  nie mitten in einer Abrechnung (neue Adresse = leerer Speicher;
  Entwurf, Verlauf, Keys, TIDs, Getränke, Wechselgeld bleiben in
  der alten App). Vorher alte Abrechnungen bestätigt gesendet.
- [ ]  KEIN Testversand ins Livesystem vor dem 4.1. ohne Absprache mit
  Yannick: jeder Versand legt eine echte Abrechnung an, Nr. 1
  eines Tages ist nicht löschbar (zumindest Sandbox). Der Test ist
  die erste echte Abrechnung am 4.1., parallel auf Papier, danach
  mit Yannick in Flurbocash prüfen.
- [ ]  AT, CO: sobald die Handys da sind, gleiche Checkliste
- [ ]  Zum Schluss, genau in dieser Reihenfolge: GitHub Pro aktiv ->
  Leseschlüssel für Yannick (Claude sagt Paco, wo klicken) ->
  Yannicks Server hat damit erfolgreich ein Release geholt -> erst
  dann Repo auf privat. Andersherum ist die Test-App (GitHub Pages)
  weg oder sein Server findet nichts mehr.

Unkritisch: Updates im Betrieb. Handy prüft höchstens 1x/Tag (Start
oder Rückkehr) und lädt nur im Startmenü/Kinoauswahl neu.

## Handy-Test-Termin (wird gesammelt)

- Run 518: App startet, Handschrift in Schritt 3 da (Paco, 3.12.). OK.
- Run 518a/b: Hilfe -> Weltkugel: 10 Flaggen sichtbar, Polski
  erreichbar, Dialog ohne Übersetzungs-Hinweis?
- Run 520: Einstellungen -> Belegscan: nur noch das Key-Feld? Ein
  Beleg-Scan funktioniert wie bisher?
- Run 524/524a: PIN 1929 auf beiden Handys festgelegt (Paco, 3./4.12.).
  OK.
  Auf JEDEM Handy einmal Einstellungen -> Admin: Start-PIN
  1234 eingeben, eigene PIN festlegen (gut merken!). Danach öffnet nur
  noch die eigene PIN. Nicht "PIN vergessen?" antippen, das löscht
  die Keys.
- Run 523: Startmenü mit grünem Haken, App in den Hintergrund, am
  nächsten Morgen (nach 5 Uhr) zurückholen: Haken weg?
- Run 522: Einstellungen -> Admin: drei Gruppen (Einrichtung,
  Flurbocash, Test & Diagnose) gut lesbar? Werte (Wechselgeld, TIDs,
  Keys, Schalter) noch alle wie vorher?
- Startmenü: Zeigt das SB-Handy "Handy nicht fertig eingerichtet"?
  Antippen, Liste notieren (sagt, was dort noch fehlt). (Run 511)
- Android: Schritt 3 senden mit schlechtem Netz – kommt nach spätestens
  90 s die Meldung statt endlosem Ladekreis? (Run 510)
