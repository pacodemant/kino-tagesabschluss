# CHANGELOG

Alle relevanten Änderungen am Projekt werden hier kurz dokumentiert.

Diese Datei enthält Run 270 bis zum aktuellen Run. Ältere Einträge
(Run 63–269) stehen in CHANGELOG_ARCHIV.md. Archivierung nach Bedarf
fortsetzen (z. B. wieder ab ~50–60 Runs), damit diese Datei nicht
unbegrenzt wächst — sie wird vor jedem Eintrag vollständig gelesen.

## Unreleased

- Run 528b7: Doku: Namen der Einzuweisenden aus .dev/stand.md
  entfernt, sie liegen nur noch lokal in secrets/. Sicherung der
  lokalen Commits auf dem Branch backup-dez. Kein App-Code außer
  Versionsstring. Nicht auf master gepusht.

- Run 528b6: Word-Weg für die Anleitung wieder entfernt (word.js,
  docx-Paket, .docx): In Pages erschien das Dokument leer (Paco).
  Lokal.

- Run 528b5: Anleitung Fassung A zusätzlich als Word-Datei zum
  Weiterbearbeiten in Pages/Word (scripts/anleitung/word.js liest
  anleitung.html, Bilder als exakte Ausschnitte; npm-Paket docx in
  scripts/anleitung/). Ergebnis in .dev/anleitung/. Lokal.

- Run 528b4: Anleitungs-PDFs liegen jetzt im Projektordner unter
  .dev/anleitung/ (per .gitignore nicht in Git) statt in ~/Downloads.
  Screenshots liegen lokal unter scripts/anleitung/shots/ (Paco). Lokal.

- Run 528b3: Anleitung: Fassung B (Kurzfassung) auch als PDF
  (scripts/anleitung/kurz.html, A4 hoch, 2 Seiten, kleine
  Screenshots je Schritt). Schatten um die Screenshots durch dünnen
  Rand ersetzt: Die Mac-Vorschau legte den Schatten als grauen
  Schleier über die Bilder, sodass sie nicht im App-Rosa erschienen
  (Paco). pdf.js nimmt jetzt die HTML-Datei als 2. Argument. Lokal.

- Run 528b2: Anleitung Fassung A, Schritt 3: zusätzlicher Ausschnitt
  mit Differenz, Kommentarfeld und Senden-Knopf (Paco). Lokal.

- Run 528b: Doku/Werkzeug: Bedienungsanleitung Fassung A (Pacos
  Anleitung nachgebaut, 3 Seiten A4 quer, neue Screenshots) und
  Fassung B (.dev/bedienungsanleitung.md) aktualisiert. Neu
  scripts/anleitung/: Screenshots einer SB-Abrechnung im Browser mit
  erfundenen TIDs und Testantworten für Flurbocash/Belegscan, PDF per
  Chrome. Kein App-Code außer Versionsstring. Lokal, nicht gepusht.

- Run 528a: Doku: Fahrplan bis zum Go-Live (4.1.2027) und Plan der
  persönlichen Einweisung AT/CO in .dev/stand.md; Entwurf der neuen
  Bedienungsanleitung (.dev/bedienungsanleitung.md, zum Gegenlesen).
  Kein App-Code außer Versionsstring. Lokal, nicht gepusht.

- Run 528: Kartenarten vom Beleg-Scan (Audit B1): Abgleich ohne
  Leerzeichen/Bindestriche ("VPAY" = "V Pay"); eine Kartenart ohne
  passende Zeile (z. B. "electronic cash", "Amex") wird zur Zeile
  "Unbekannte Kartenart" mit Auswahlliste statt still wegzufallen
  (Scan-Popup zeigt sie rot mit dem gedruckten Namen). "Weiter" in
  Schritt 2 prüft je Beleg: unbekannte Zeile ohne gewählte Kartenart
  und Summe der Kartenarten = EC-Betrag (vorher erst beim Senden).
  Regeln in lib/domain/kartenart_abgleich.dart mit Unit-Test. Lokal,
  nicht gepusht.

- Run 527: Flurbocash-Versand bricht beim Zeitlimit die Anfrage
  wirklich ab (Audit A1; http AbortableRequest -> AbortController im
  Browser), statt sie im Hintergrund weiterlaufen zu lassen. Damit
  legt erneutes Tippen nach einem abgebrochenen Foto-Upload keine
  zweite Abrechnung mehr an. PUT mit Belegfotos: Zeitlimit 180 s
  (ensure weiter 90 s). Restfall (Upload fertig, nur Antwort
  langsam) braucht eine Kennung auf FC-Seite. Lokal, nicht gepusht.

- Run 526: "Jetzt senden"/"Erneut senden" im Verlauf (Audit A6):
  sendet nicht mehr bei ausgeschalteter Flurbocash-Anbindung (Popup
  "Senden ist ausgeschaltet"); Einträge älter als 7 Tage nur noch mit
  entsperrtem Admin (Popup "Abrechnung zu alt"). Regel
  UngesendeteAbrechnungen.imSendeZeitraum, dasselbe 7-Tage-Fenster
  wie der Startmenü-Hinweis aus Run 525. Lokal, nicht gepusht.

- Run 525: Startmenü meldet nicht gesendete Abrechnungen der letzten
  7 Tage vor dem heutigen Abrechnungstag (Audit A3): rote Zeile
  "Abrechnung vom TT.MM. nicht gesendet – antippen" (eine -> deren
  Verlaufsseite mit "Jetzt senden", mehrere -> Verlauf). Nur bei
  eingeschalteter Flurbocash-Anbindung. Regel in
  lib/domain/ungesendete_abrechnungen.dart mit Unit-Test. Audit-Datei
  .dev/audit_2026-12.md ins Repo aufgenommen. Lokal committet, noch
  nicht gepusht (Paco testet erst auf dem iPhone).

- Run 524f2: Doku: Auftrag für das Fehler-Audit vor dem Go-Live in
  .dev/audit_auftrag.md abgelegt, stand.md verweist darauf.

- Run 524f: Doku: stand.md und TODO.md entdoppelt. Rollen: TODO.md =
  alle offenen Punkte, stand.md = Lage/Pakete/Wartet-auf. Mail an
  Yannick archiviert (.dev/flurbocash stuff/mail_yannick_2026-12-04.md),
  TODO-Kopfzeile ohne Run-Nummer (AGENTS.md angepasst), Audit A1
  (Worker) als erledigt nach TODO_ERLEDIGT.md.

- Run 524e: stand.md: Mail an Yannick gesendet (4.12.).

- Run 524d: Mail-Entwurf an Yannick: Grund für github.io in der
  Sandbox ergänzt, WLAN-Frage auf einen Satz gekürzt.

- Run 524c: stand.md: PIN auf beiden Handys, Key-Rotation vorerst nicht.

- Run 524b: Paco-Test vermerkt: eigene PIN 1929 funktioniert.

- Run 524a: Start-PIN ist jetzt 1234 (statt 1929), damit 1929 als
  eigene Geräte-PIN festgelegt werden kann (Paco).

- Run 524: Admin-PIN je Gerät statt fester PIN. Ohne eigene PIN fragt
  der Admin-Dialog die Start-PIN ab und lässt dann eine eigene PIN
  festlegen (zweimal eingeben). Danach gilt nur noch die eigene PIN.
  "PIN vergessen?" löscht PIN und alle Keys auf dem Handy, Verlauf und
  übrige Einstellungen bleiben. Key-Feld heißt jetzt "Belegscan
  Anthropic API-Key". 4 neue Tests.

- Run 523 (Paket V1): Sendestatus-Lücken geschlossen. a) Startmenü
  prüft den grünen Haken beim Zurückholen der App aus dem Hintergrund
  neu (Haken vom Vortag blieb stehen). b) "Erneut senden" im Verlauf
  setzt für die heutige Abrechnung den grünen Haken; Erfolg oder
  Fehlversuch für einen alten Tag ändert den Status von heute nicht
  mehr. c) Bei ausgeschaltetem Dev-Modus entfernt Schritt 3 das
  automatische "testdaten <Zeit>" aus dem Kommentar. 7 neue Tests.

- Run 522a: Mail-Entwurf an Yannick (stand.md): Absatz zum
  Kino-Anthropic-Konto ohne Einrichtungsschritte und Hilfe-Angebot.

- Run 522: Einstellungen – Admin-Bereich in drei Gruppen mit gleicher
  Überschrift (Einrichtung, Flurbocash, Test & Diagnose) statt
  wechselnder Farbbänder. "Admin-Status halten" zu den Test-Werkzeugen,
  roter Knopf "Heutige Abrechnung zurücksetzen" mit Abstand ganz unten.
  Alle Felder und Schalter unverändert.

- Run 521: Belegscan – bei erreichtem Anthropic-Monatslimit kommt
  "Monatslimit für den Belegscan erreicht – bitte der Leitung Bescheid
  geben" statt "HTTP 400" mit englischem Text. 3 neue Tests.

- Run 520: Belegscan nur noch mit Anthropic-Key; Feld "Service-URL"
  und Weg über den Cloudflare-Worker entfernt. Behoben: Seit Run 516
  erschien bei "Key ungültig", "Guthaben aufgebraucht", "nicht
  eingerichtet" und Zeitlimit fälschlich "Scan nicht lesbar"; jetzt
  kommt der passende Hinweis (BelegScanException.fuerNutzer).
  Tests angepasst, 373 grün.

- Run 519b: stand.md + Einrichtungs-Checkliste – ein gemeinsamer
  Anthropic-Key für alle Standorte (Paco). Kein App-Code geändert.

- Run 519a: stand.md – Mail-Entwurf an Yannick um das Kino-Konto für
  den Belegscan ergänzt. Kein App-Code geändert.

- Run 519: GitHub-Build – Bauen und Veröffentlichen in zwei getrennten
  Jobs (wie GitHubs Pages-Vorlage). Behebt "No artifacts named
  github-pages": Das Paket war hochgeladen, die Paketliste aber
  Sekundenbruchteile später noch nicht aktuell. Kein App-Code geändert.

- Run 518c: stand.md – Veröffentlichung von 518b scheiterte am
  Artefakt-Fehler; dieser Commit löst einen frischen Lauf aus. Kein
  App-Code geändert.

- Run 518b: Hilfe-Sprachmenü: Hinweis "maschinell übersetzt" nicht mehr
  im "Bald verfügbar"-Dialog, sondern vorgemerkt für die übersetzte
  Hilfe (TODO). Neuer Test: Menü scrollt auf kleinem Bildschirm bis zur
  letzten Sprache. Mail-Entwurf Punkt 1 gestrafft.

- Run 518a: Hilfe-Sprachmenü: Hindi raus, Russisch und Polnisch neu,
  Flaggen aus einer eigenen kleinen Schrift in der App (99 KB) statt
  von Google. Jeder Hinweis sagt, dass maschinell übersetzt wurde.
  Menü scrollbar, vorher war die letzte Sprache abgeschnitten. Neuer
  Widget-Test (3 Fälle), 372 Tests grün. Mail-Entwurf an Yannick
  gekürzt.

- Run 518: App lädt beim Start nichts mehr von Google: Grafik-Engine
  (CanvasKit) im Build, Schriften Roboto und Caveat in der App. Damit
  braucht die App im Kino-WLAN nur Yannicks Server, Flurbocash und
  Anthropic. Ausnahme: Hindi und Flaggen auf der Kurzeinstieg-Seite
  (Schrift wird bei Bedarf weiter von Google geladen). Browser-Test mit
  gesperrtem Internet: keine externe Anfrage, Szenario grün; 369 Tests
  grün (neu: test/flutter_test_config.dart).

- Run 517c: stand.md – Mail-Entwurf an Yannick geprüft und
  überarbeitet (Repo-Adresse, CORS Test-App, WLAN-Adressen, Live-Test
  nur nach Absprache, Prüftermin). Kein App-Code geändert.

- Run 517b: stand.md – Ablauf und Zeitpunkte für den Umzug auf
  Yannicks Server in Phase 3 (kein Live-Testversand vor dem 4.1.,
  Reihenfolge GitHub Pro / Leseschlüssel / Repo privat). Kein
  App-Code geändert.

- Run 517a: stand.md – Veröffentlichung von Run 517 scheiterte erneut
  am Artefakt-Fehler (Fix 515 unvollständig); dieser Commit löst einen
  frischen Lauf aus. Kein App-Code geändert.

- Run 517: Einstellungen – Flurbocash-API-Key und Anthropic-Key lassen
  sich per Augen-Symbol lesbar anzeigen und wieder verdecken (Paco-
  Wunsch). Standard bleibt verdeckt. 2 neue Widget-Tests.

- Run 516c: stand.md – SB-Handy scannt direkt mit Anthropic-Key (Paco
  live bestätigt, 2.12.). Offen: iPhone, Worker löschen, Key-Wechsel.
  Kein App-Code geändert.

- Run 516b: Schreibweise überall "Yannick" statt "Yannik" (Paco), auch
  Dateinamen: fragen_yannick.md, fragen_yannick_nov3mi.md. Nur Texte
  und Kommentare, kein App-Verhalten geändert. Mail-Entwurf in
  stand.md: Frage nach Live-location_ids SB/AT/BT, Bitte um
  Cache-Control no-cache.

- Run 516a: stand.md – Mail an Yannick am 2.12. angekündigt; Postfach-
  Prüfung vom 1.12. war falsch gefiltert (Yannick mit ck). Live-
  location_ids SB/AT weiter offen (nur GO 3, CO 5 bekannt). Kein
  App-Code geändert.

- Run 516: Belegscan direkt vom Handy an Anthropic (Paket V2, Teil 1;
  Paco 2.12.). Der Anthropic API-Key in den Einstellungen wird jetzt
  benutzt (Feld verdeckt); ohne Key läuft der Scan übergangsweise
  weiter über den Cloudflare-Worker. Eigene Hinweise bei ungültigem Key
  und leerem Guthaben. Startmenü-Hinweis: "Anthropic API-Key
  (Belegscan) fehlt". Checkliste angepasst. 5 neue Tests.

- Run 515d: stand.md – Paco-Entscheidung GitHub Pro (Test-App auf
  GitHub Pages bleibt nach Privatschaltung); Repo bleibt bei Paco,
  Eigentumsfrage gehört ins Angebot. Kein App-Code geändert.

- Run 515c: stand.md – Mail-Entwurf an Yannick nennt das Release-Format
  (kassenabrechnung-web.zip, Adresse ohne Unterordner); neue Paco-
  Frage: Test-App nach Privatschaltung nur mit GitHub Pro. Kein
  App-Code geändert.

- Run 515b: TODO.md gegen Code/Git/Yannick-Antworten geprüft. 19
  erledigte oder überholte Punkte nach TODO_ERLEDIGT.md ("Aufräumen
  Run 515b"), 64 offen. Offene Punkte in .dev/stand.md zu Paketen
  gebündelt (V1–V3 vor Go-Live, N1–N6 danach) plus Streichkandidaten.
  Neu gefunden: QR-Code im Footer zeigt auf GitHub-Adresse (Phase 3).
  Kein App-Code geändert.

- Run 515a: Projektleitung durch Claude (Paco, "go Projekt", 1.12.).
  .dev/golive_plan.md -> .dev/stand.md, oben Lage, Paco-Aufgaben,
  Warten auf, Pakete, Verlauf. CLAUDE.md: Session-Start liest stand.md
  und gibt zuerst die Lage in max. 10 Zeilen. Mail-Entwurf an Yannick
  nennt den 4.1.2027. Kein App-Code geändert.

- Run 515: GitHub-Build repariert. Seit 25.11. scheiterte das
  Veröffentlichen der Test-App oft ("No artifacts named github-pages",
  6 von 9 Builds); Ursache vermutlich der alte Upload-Baustein
  upload-pages-artifact@v3 neben deploy-pages@v5. Jetzt @v5 (Paco-
  Freigabe "ja Build", 1.12.). Keine Änderung am App-Verhalten.

- Run 514: Einrichtungs-Checkliste `.dev/einrichtung_checkliste.md`
  (Kassen-Handy für den Go-Live, zum Abhaken vor Ort). Startmenü-
  Hinweis nennt jetzt die Beschriftungen aus den Einstellungen
  ("Flurbocash-Anbindung", "Upload-URL" ...) und meldet zusätzlich
  einen eingeschalteten Dev-Modus (der schreibt "testdaten" in den
  Kommentar an FC). 1 neuer Test.

- Run 513: API-Key-Feld in den Einstellungen verdeckt (wie Passwort,
  ohne Autokorrektur/Vorschläge). Belegscan mit Zeitlimit 60 s (vorher
  endlos "in Arbeit …"), danach Hinweis "nochmal versuchen oder
  manuell eingeben". 1 neuer Test. Geplantes Entfernen der echten
  Belegfotos aus .dev/ entfällt: bei öffentlicher Git-Historie wirkungs-
  los, gelöst wird es durch das private Repo nach dem Umzug.

- Run 512: Sendestatus Schritt 3. Während des Sendens "Wird
  gesendet..." mit Ladekreis statt rotem Fehler-Icon (rot erst bei
  Fehlschlag). Kommentar nach dem Senden geändert: Haken verschwindet
  sofort, Button "Korrektur an Büro senden", Korrektur geht raus
  (vorher "bereits gesendet", Änderung ging verloren); beim Weitergehen
  zu Schritt 4 einmalige Erinnerung. 2 neue Widget-Tests.

- Run 511: Online-Versand aus -> nie mehr "gesendet" (Paco-Vorgabe
  25.11.). Schritt 3 setzt dann keine Sendebestätigung/keinen grünen
  Haken mehr, sondern zeigt "Nicht ans Büro gesendet" (nur auf dem
  Handy gespeichert, Leitung informieren), rotes Icon in Schritt 3 und
  auf der Startseite; Weg zu Schritt 4 bleibt frei, Erinnerung dort mit
  passendem Text. Neu: GeraeteEinrichtung.fehlendePunkte() und roter
  Hinweis "Handy nicht fertig eingerichtet – antippen" auf dem
  Startmenü (Versand aus, Adresse, API-Key, location_id, TIDs,
  Belegscan-Adresse). 5 neue Tests. Browser-Test scripts/e2e wieder
  vollständig lauffähig (an Oberfläche seit Run 492 angepasst).

- Run 510: Sendeablauf an Flurbocash abgesichert. Test-Einstieg
  `ApiUploadService.testClient` (Normalbetrieb unverändert), 18 neue
  Tests für den kompletten Ablauf upload() (Audit G1), kein Fehler
  gefunden. Neu: Zeitlimit 90 s je FC-Anfrage (vorher endloser
  Ladekreis bei hängendem Netz); danach dieselbe Meldung wie bei
  fehlendem Netz, Daten bleiben gespeichert, erneut senden möglich.

- Run 509: App-Start ohne Internet. Getränkelisten und Wechselgeld-
  beträge werden nicht mehr aus dem GitHub-Repo geholt (vorher bis zu
  4 Abrufe vor runApp() ohne Zeitlimit, Audit D2); leeres Gerät
  übernimmt die mitgelieferte Startliste, vorhandene (vor Ort
  eingetragene) Werte bleiben. Wechselgeld bekommt dafür
  config/wechselgeld.txt als Asset. Ungenutzte Update-Prüfung entfernt.
  4 neue Tests. Browser-Test (scripts/e2e) teilweise an die Oberfläche
  seit Run 492 angepasst (Reparatur läuft weiter).

- Run 508: Nur Doku. Go-Live-Plan `.dev/golive_plan.md` angelegt
  (Paco-Freigabe "go Plan, Variante a", 25.11.): Arbeitsvereinbarung,
  Phasen mit Status, Paco-Aufgaben, Mail-Entwurf an Yannick. Veraltete
  Doku korrigiert: TODO-Punkt "Mehrere Kassenschnitte gleicher TID"
  nach TODO_ERLEDIGT (Yannick 14.10.: ignorieren); PROJECT_CONTEXT
  Versionierung (app_version.dart), 5-Uhr- statt 4-Uhr-Knick, Bar Tabak,
  ApiUploadService. CLAUDE.md: Plan-Datei beim Session-Start lesen.
  Rückkehrpunkt-Tag v0.9.161-r507 gesetzt.

- Run 507: Stückelung Barumsatz: Kupfergeld wird nur noch bis zum
  Betrag angesetzt, der nach den Scheinen noch fehlt (wie beim Silber),
  der Rest des Kupfers bleibt im Wechselgeld. Vorher immer der gesamte
  Kupferbestand, die Überzahlung wurde durch Kappen auf 0 verschluckt
  (Fall von Paco: Rest 0,11 €, Kupfer 0,31 € -> Umschlag 0,20 € zu
  viel). Kupfer 0,00 € wird ausgegraut. Drei neue Widget-Tests
  (Kupfer > Rest, Kupfer < Rest, kein Rest).

- Run 506f: Nur Doku. Abgleich der Terminliste 11.11. mit Mails und
  Projektdateien, Funde in fragen_yannick.md und fragen_yannick_nov3mi.md
  eingetragen: 1.12 Smartphones (Mail 30.10., Yannick will je Standort
  ein Gerät, SB entscheidet er, Ticketleser-Hinweis, neue Teilfragen),
  2.9 Hinweis auf Pacos Mail 09.10. (Trinkgeld am Terminal eingeben,
  Teilfragen 1/5 nur bestätigen), 7.5 Verschiebung auch durch Paco
  (Mail 20.10., Run 495–500), 7.3 Teilfrage 3 (Yannick 08.09., Pacos
  Angebot 09.10.). 2.12-Prüfergebnis in der Hauptdatei nachgezogen.

- Run 506e: Nur Doku. Termin mit Yannick vom 04.11. auf 11.11.
  verschoben. fragen_yannick.md und fragen_yannick_nov3mi.md: neue Frage
  7.5 (neuer Stichtag für den Go-Live, der 02.11. aus 7.1 ist
  verstrichen). 1.10 (Live-Zugangsdaten) war fälschlich als
  beantwortet markiert, jetzt wieder offen und nach Teil 1 verschoben,
  ergänzt um die Live-URL/Port-666-Frage. 6.2 (Scheinselbständigkeit)
  auf die Terminliste, weil sie die Form des Angebots (6.1) bestimmt.
  Stand-Zeilen aktualisiert, 6.6-Anker an Pacos neue Überschrift
  angepasst.

- Run 506d: Nur Doku. Belegfoto zu Frage 2.9 (Trinkgeld an beiden
  Terminaltypen + Scan-Ergebnis) als .dev/flurbocash stuff/img/
  trinkgeld_belege.jpg abgelegt (verkleinert, 1600 px) und in
  fragen_yannick.md und fragen_yannick_nov3mi.md eingebunden.

- Run 506c: Nur Doku. fragen_yannick_nov3mi.md: die lockeren Fragen
  9.1 (Stufenlicht), 6.6 (Schlafstörungen) und 9.2 (Cineville) als
  Gesprächseinstieg nach oben gezogen (Inhaltsliste und Fragenteil).

- Run 506b: Nur Doku. Frage 2.9 (Trinkgeld) in fragen_yannick.md und
  fragen_yannick_nov3mi.md ergänzt: Belegbefund an beiden Terminal-
  typen ("davon Trinkgeld" enthalten vs. eigener Posten unter dem
  Saldo, unklar), Yannicks WhatsApp-Hinweis zur Versteuerung, bisherige
  Praxis (Betrag inkl. Trinkgeld, bar in die Trinkgeldschale) und neue
  Teilfrage 5 "Wo deklarieren – Kasse oder Terminal?".

- Run 506a: Nur Doku. Frage 2.10 (BT, zwei Abrechnungen pro Tag) aus
  der Terminliste fragen_yannick_nov3mi.md genommen (jetzt 9 Fragen):
  Paco klärt sie selbst anhand der BT-Abrechnungen. In
  fragen_yannick.md bleibt sie offen, mit Notiz.

- Run 506: Verlauf-Liste und Verlauf-Detail zeigen bei bestätigt
  gesendeten Einträgen (gesendetAm gesetzt) ein grünes Badge
  "Gesendet". Bisher hieß "kein Badge" = gesendet, das war missver-
  ständlich. Schließt "Noch nicht gesendet" aus, "Korrigiert" steht
  bei korrigierten Tagen zusätzlich daneben. Außerdem von Paco
  entfernt (nicht mehr benötigt): .dev/finale_codeueberpruefung.md,
  .dev/hilfetexte_kassenabrechnung.docx/.rtf. Test.

- Run 505: Schritt 3: Ist die Differenz kleiner als -30,00 € (genau
  -30,00 € zählt nicht), steht darunter in Rot "Großes Minus? Prüfe:
  Kellnerportemonnaie, Sonstiges (z. B. Umschläge mit Kleingeld),
  Scheine unter der Münzgeldkassette." Für alle Standorte (SB-Layout
  über rahmen(mitMinusHinweis: true)), nicht auf Übertrag-Seite und im
  Verlauf. Wechselgeldentnahme bewusst nicht im Text (zu lang). Tests.

- Run 504: Texte. Verlauf-Detail: Kachel "Ergebnis" heißt jetzt
  "Ergebnis/Differenz". "stunden/gestundet" durch "Schwund
  buchen/gebucht" ersetzt (Paco: Stundungen gibt es in der Abrechnung
  nicht, gemeint war immer Schwund): Pop-up "Alles erledigt?" in
  Schritt 1 ("• Schwund gebucht?"), Kurzeinstieg (Überblick +
  Schritt 1) und .dev/hilfetexte_kassenabrechnung.md (.docx/.rtf-
  Kopien nicht angepasst).

- Run 503b: Nur Doku. fragen_yannick.md: Antwort zu 2.7 ("nur
  Kinotickets, keine manuelle Eingabe") als Notiz mit unklarer Quelle
  gekennzeichnet (kam ohne Beleg in Run 486 in die Datei, Paco
  erinnert sich nicht daran), 2.12 offen formuliert. Neue Datei
  .dev/flurbocash stuff/fragen_yannick_nov3mi.md: nur die 8 Fragen für
  den Termin am 04.11., gleiches Schema und gleiche Nummern.

- Run 503a: .dev/flurbocash stuff/fragen_yannick.md aufgeräumt (nur
  Doku). Antworten vom Termin 14.10. als beantwortet nach Teil 2
  verschoben (1.9, 1.11, 2.1, 2.7, 2.11, 3.3, 7.1, 7.4, 8.1, 8.2),
  dazu Pacos Stand vom 03.11.: 1.10 (SB/AT/CO senden), 5.3 (überall
  "Schauburg-AP"), 7.2 (erst BT, dann GO), 7.3 (Schulung macht Paco).
  Neu: 2.12 Kinokassen-Terminal mit manueller Eingabe, 1.12 vorge-
  schlagene Smartphones, 8.3 eigene KI-API, 9.1 Stufenlicht Atlantis.
  Offene Fragen gruppiert für den Termin am 04.11. (15 offen, 36
  beantwortet).

- Run 503: SB, Zwischenlösung (für MA unsichtbar): Werden am
  Kino-Kartenterminal auch Getränke bezahlt, stecken diese doppelt im
  Gesamt SOLL (Kino SOLL über den Terminalbetrag + Bistro SOLL). Auf
  "Übertrag auf Umschlag" öffnet Antippen der grauen Zeile "davon
  Kartenterminal <TID>" einen Dialog "Karte laut Kinokasse"
  (Übernehmen/Zurücksetzen/Abbrechen). Der Betrag ersetzt den
  Terminalbetrag in Kino SOLL, Gesamt SOLL und Differenz, IST bleibt.
  Zeile heißt dann "davon Karte lt. Kinokasse". Beim Senden geht ein
  Vermerk in den Kommentar (sendeVermerke). Neues optionales JSON-Feld
  kinokasseKarteTerminalCent (Originalbetrag, nur bei Korrektur);
  Korrektur im Schritt-3-Entwurf, Verlaufseintrag wird nachgezogen.
  Tests.

- Run 502: EC-Unterkacheln (Schritt 2, mehrere Terminals) zeigen statt
  "Gerät X · TID …" zunächst "Beleg 1", "Beleg 2", … — die Gerätenummer
  gibt es nur in der App, nicht am Terminal. Sobald für eine Kachel
  etwas erfasst ist (Scan, 0,00 € von Hand, "Kein Beleg möglich"),
  steht dort "TID …", nach Scan mit grünem Haken. Ein Scan landet in
  der angetippten Kachel, auch wenn seine TID zu einer anderen noch
  leeren Kachel gehörte: die TIDs der beiden leeren Kacheln tauschen
  den Platz (Schritt2TerminalFelder.tidTauschen). "Beleg fehlt"-Dialog,
  Sende-Vermerke, Beträge und Rechenlogik unverändert.
- Run 501c: Run 501b zurückgenommen — Pop-up "Alles erledigt?" kommt
  wieder nur, solange am aktuellen Abrechnungstag (pro Kino) noch nicht
  mit "Ja, weiter" bestätigt wurde; nach dem 5-Uhr-Knick fragt es
  wieder (Tagesentwurf-Key wechselt). Nicht bei CO.
- Run 501b: Pop-up "Alles erledigt?" in Schritt 1 erscheint jetzt bei
  jedem Tippen auf "Umsätze eingeben", nicht mehr nur einmal pro Tag
  (vorher übersprungen, sobald im Tagesentwurf bestätigt). Key
  `personalgetraenkeGebot` bleibt unverändert im Entwurf. Nicht bei CO.
- Run 501a: Dev "Auto-Fill" in Schritt 1 setzt die Personalgetränke-
  Bestätigung nicht mehr auf true — das Pop-up "Alles erledigt?" lässt
  sich so auch nach Auto-Fill testen.
- Run 501: Personalgetränke-Kachel auf der Bargeld-Seite (Schritt 1)
  entfernt. Stattdessen erscheint beim Tippen auf "Umsätze eingeben
  (2/4)" einmal das Pop-up "Alles erledigt?" (Personalgetränke gebont?
  / Artikel gestundet? / Denk' ans Kellnerportemonnaie.) mit "Zurück"
  und "Ja, weiter". Bestätigung wird wie bisher der Haken unter
  `personalgetraenkeGebot` im Entwurf gespeichert (Key unverändert),
  danach keine erneute Frage. Button nicht mehr grau. CO weiterhin
  ohne. Rechenlogik unverändert.
- Run 500: Wechsel Schritt 2 -> 3 dauerte mit 3 Scans ca. 6 s (Paco,
  Android). Ursache gemessen: die Verkleinerung der Belegfotos für den
  Verlauf (package:image, im Browser im einzigen Dart-Thread) lief beim
  Öffnen von Schritt 3 — Chrome-Testmodus ca. 8,6 s je Foto. Jetzt
  läuft sie schon während des KI-Scans (Anfrage ist bereits
  unterwegs), das Ergebnis liegt in einem Speicher-Cache
  (BelegFotoKomprimierung, max. 12 Fotos); Schritt 3 schlägt nur nach
  (gemessen 0 ms statt ca. 26 s für 3 Fotos). Nach einem App-Neuladen
  zwischen Scan und Schritt 3 wird wie bisher beim Speichern gerechnet.
  Tests.

- Run 499: EC-Unterkacheln bleiben zu, außer die MA klappt sie auf:
  die Prüfung vor Schritt 3 öffnet nicht mehr vorab alle (nur noch den
  Beleg mit gefundenem Fehler), ebenso kein Aufklappen nach Scan oder
  beim Laden. Mülleimer in der Unterkachel eines eingetragenen
  Terminals setzt den Beleg auf den Anfangszustand zurück (TID bleibt),
  zusätzliche Belege werden weiter entfernt. Dialog "Beleg fehlt": je
  Terminal "manuell eingeben" (öffnet nur diese Unterkachel, Cursor im
  EC-Gesamtbetrag). Hinweis "Kein Beleg … Differenz kann deshalb höher
  ausfallen" jetzt auch in der Umschlag-Ansicht (SB, Verlauf) — fehlte
  in 498 bei SB. Umschlag-Zeile "· kein Beleg". Tests.

- Run 498: "Kein Beleg möglich" (Terminal kann keinen Kassenschnitt
  drucken). Der Dialog "Beleg fehlt" nennt jedes fehlende Terminal mit
  Häkchen "Kein Beleg möglich"; "Weiter" erst, wenn alle angehakt sind,
  "Zurück" bleibt in Schritt 2. Die Unterkachel zeigt danach "Kein Beleg
  möglich" mit "Aufheben", ein neuer Scan hebt es auf; Markierung im
  Schritt-2-Entwurf (`keinBelegMoeglichTids`). An Flurbocash: Terminal
  mit 0 in allen Kartenarten, ohne no_sales. Kommentar-Vermerke (auch
  der 495a-Vermerk "0,00 € von Hand") stehen nicht mehr im Kommentarfeld,
  sondern werden erst beim Senden an "note" angehängt
  (`sendeVermerke` im Abschluss). Schritt 3: Hinweis unter der
  Differenz. Nach "Eingaben löschen"/"Kartendaten löschen" wieder ein
  Feld je Terminal. Unit- und Widget-Tests.

- Run 497: EC-Kachel bei 2+ eingetragenen Terminals von Anfang an offen,
  je Terminal eine zugeklappte Unterkachel (Gerät + TID, Kamera orange
  bis ein Beleg erfasst ist), darunter immer "Weiteren Kassenschnitt
  hinzufügen". Nach einem Scan bleibt die Unterkachel zu (außer bei
  TID-Problem oder unlesbaren Beträgen), ebenso nach Neustart aus dem
  Entwurf. Dialog "Beleg fehlt" öffnet nur noch die EC-Kachel. Kopf-
  Kamera und Leer-Hinweis nur noch im 1-Beleg-Modus. Widget-Tests.

- Run 496: App-Geschwindigkeit, Teil 2. Schritt-2-Entwurf speichert die
  Belegfotos unter eigenem Key (`entwurf_schritt2_fotos_<kinoId>`) und
  nur, wenn sich ein Foto geändert hat; bisher wurden bei jedem
  Tastendruck alle Fotos mitgeschrieben. Alte Entwürfe bleiben lesbar.
  Messung (CPU 4x gedrosselt, 3 Scans): je Tastendruck r494 ~900 ms,
  r495a ~265 ms, r496 ~115 ms. Update-Prüfung (version.json) ohne
  24-h-Drossel, bei jedem Zurückkehren aus dem Hintergrund, plus eine
  Nachprüfung nach 5 s; Reload weiterhin nur auf Startmenü/Kinoauswahl.
  Unit-Tests ergänzt.

- Run 495a: Knopf "heute keine Umsätze" entfernt (Paco 2026-10-25:
  auch bei 0 € wird der Kassenschnitt gescannt). Ein Terminal gilt als
  "keine Umsätze", wenn 0,00 € als EC-Gesamtbetrag erfasst ist; der
  gescannte 0-€-Beleg geht jetzt mit Foto und no_sales an Flurbocash.
  Geht der Scan nicht, 0,00 € von Hand eintragen — Schritt 3 vermerkt
  das automatisch im Kommentar. Pflicht-Hinweis angepasst, Tests.

- Run 495: App-Geschwindigkeit, Teil 1. Belegfoto wird bei der
  Aufnahme verkleinert (pickImage maxWidth/maxHeight 2000, imageQuality
  85; Konstanten in BelegFotoKomprimierung), statt mehrere MB groß durch
  Scan, Entwurf, Signatur und Versand zu laufen. Sende-Signatur ohne
  Belegfotos (neu: ApiUploadService.sendeSignatur()), behebt den
  localStorage-Überlauf (QuotaExceededError), durch den der
  Gesendet-Status verloren ging. Unit-Tests ergänzt.

- Run 494: Audit nach versteckten Problemstellen (nur Analyse, kein
  App-Code). Neuer TODO-Abschnitt "Audit Run 494" (A–G: sensible Daten
  im Repo, verschluckte Fehler, Speicher, Netzwerk ohne Zeitlimit,
  doppelte Regeln, parallele Listen, Testabdeckung 35 %). Dazu
  Paco-Entscheidungen zu den Handnotizen (Signatur Variante B,
  Datumshinweis, kein "heute keine Umsätze", Löschen-Auswahl,
  Kommentar-Vermerk bei Ausfall, keine TIDs/Keys im Repo). Run 493d/
  493d2: Handnotizen-Analyse, Testdatei wieder entfernt.

- Run 493b: Schalter "Livesystem" je Kino statt geräteweit (Key
  `flurbocash_live_modus_<kinoId>`, ersetzt den erst in Run 493
  eingeführten `flurbocash_live_modus`), da der Umstieg laut Yannick je
  Standort erfolgt. Titel zeigt das Kürzel, z. B. "Livesystem (CO)".
  Wirkt auf Upload-URL und location_id. Unit-Tests angepasst/ergänzt.

- Run 493a: Schalter "Livesystem" wählt auch die Flurbocash-Upload-URL
  (Sandbox: bisheriger Key `api_upload_url`, Live: neuer Key
  `api_upload_url_live`, ohne Code-Fallback, derzeit leer). Feld heißt
  "Upload-URL (Sandbox)"/"(Live)" und wechselt beim Umschalten den
  Inhalt. Fehlermeldung nennt die Umgebung. Unit-Test.

- Run 493: Flurbocash-location_id fest im Kino-Modell, getrennt nach
  Sandbox/Live (`Kino.fcLocationIdSandbox`/`fcLocationIdLive`; Sandbox
  SB 1, AT 3, BT 4, GO 5, CO 6; Live GO 3, CO 5, SB/AT/BT noch offen).
  Neuer Admin-Schalter "Livesystem" in der Flurbocash-Kachel (Standard
  aus = Sandbox, Key `flurbocash_live_modus`). Das location_id-Feld ist
  jetzt ein optionaler Override je Umgebung (Sandbox: bisheriger Key,
  Live: neuer Key `flurbocash_location_id_live_<kinoId>`), damit ein
  alter Sandbox-Wert nicht ans Livesystem geht. Ohne gültige ID wird
  der Versand mit klarer Meldung blockiert statt location_id 0 zu
  senden. Interne App-IDs (kino_0x) bewusst unverändert. Unit-Tests.

- Run 492d: Kachel "Personalgetränke gebont? / Artikel gestundet? /
  Kellnerportemonnaie" von Schritt 2 als erste Kachel nach Schritt 1
  (Bargeld) verschoben, Wirkung gleich: "Umsätze eingeben" grau und
  gesperrt bis abgehakt (roter Rahmen + Meldung), nicht bei CO. Schritt 2
  ohne Kachel und ohne diese Sperre. Haken jetzt im Schritt-1-Entwurf
  (`personalgetraenkeGebot`), Dev-Auto-Fill Schritt 1 setzt ihn. Widget
  nach lib/widgets/personalgetraenke_kachel.dart (PersonalgetraenkeKachel),
  Test mitverschoben. Im Browser geprüft.

- Run 492c: Bargeld-Seite ohne Schalter "Kupfermünzen", 5/2/1-ct-Felder
  immer sichtbar (leere zählen jetzt im Dialog "Eingaben unvollständig"
  mit). "Wechselgeld prüfen" behält seinen Schalter (Parameter im
  gemeinsamen Widget optional). Im Browser geprüft.

- Run 492b: Zeile "Datum" im SB-Umschlag-Inhalt entfernt (steht schon im
  Kopf der Übertrag-Seite/Schritt 3 bzw. in der Verlauf-Titelleiste).
  Name-Rahmen nur noch, wenn ein Name vorhanden ist. Tests angepasst.

- Run 492a: Dev-Auto-Fill mit realistischeren Belegen: EC-Testsumme
  nach Gewichten 9:5:3(:2) auf die Terminals verteilt (SB: 306,12 /
  170,05 / 102,03 € statt 3x ~192,7 €) und je Beleg ein anderer
  Kartenmix (Girocard+MasterCard+Visa, Girocard+Maestro,
  Girocard+Visa+V Pay, Girocard+SEPA Lastschrift; Rest-Cent an
  Girocard). Unit-Tests angepasst/ergänzt, im Browser geprüft.

- Run 492: Alle eingetragenen Terminals sind Pflicht, Knopf "heute
  keine Umsätze" (ersetzt den Hinweis "Weiter ohne Beleg" aus Run 490).
  - Schritt 2: unter jedem Geräte-Feld ohne Beleg der Knopf "heute
    keine Umsätze" (an/aus, auch im Ein-Feld-Modus). Aktiv: Kachel grün,
    Titel "... keine Umsätze", Gesamtbetrag 0,00. Pflicht erfüllt durch
    Betrag ODER Knopf.
  - Weiter: fehlt beides, Sperre "Beleg fehlt" mit Geräteliste, nur OK;
    betroffene Kacheln werden aufgeklappt. Gelöschtes Geräte-Feld wird
    wieder angelegt. Ohne eingetragene TIDs keine Prüfung.
  - Neues Feld `keineUmsaetzeTids` (Entwurf, Schritt-3-Argumente,
    Usecase, TagesabschlussFinal-JSON; alte Einträge null). Der Usecase
    behält nur TIDs mit 0 € (später doch erfasster Beleg gilt).
  - Flurbocash: diese Terminals mit 0-Beträgen + "no_sales": true
    (freies Feld, Yannick sieht die Prüfung).
  - Umschlag/Schritt 3/Verlauf: "+ EC2 IST 0,00 €", grau "... · keine
    Umsätze".
  - Tests: Usecase-Filter, JSON neu/alt, Settlement-Body, Umschlag,
    Knopf. Im Browser: Sperre nennt alle 3 Geräte, nach "keine
    Umsätze" weiter, Schritt 3 + JSON (no_sales) geprüft.

- Run 491c: Schritt 3 zeigt bei SB die Felder des neuen SB-Umschlags
  (EC1–EC3 je Terminal mit Gesamtbetrag, BAR IST, Differenz, Datum),
  gleiche Quelle wie Übertrag-Seite und Verlauf
  (UebertragUmschlagInhalt). Andere Standorte unverändert. Name fehlt
  in Schritt 3 (steht dort noch nicht fest). Zwei Run-486-Tests auf
  das neue Layout umgestellt. Im Browser geprüft (Dev-Daten SB:
  EC1 192,74 / EC2 192,73 / EC3 192,73, Differenz 0,00 €).

- Run 491b: Dev-Testdaten Schritt 1 vollständiger: kleine Rollen (50/20/
  10 ct) und Kupfermünzen (5 ct 1,50 €, 2 ct 0,80 €, 1 ct 0,30 € =
  2,60 €, durch 10 ct teilbar) befüllt, Kupfer-Bereich wird beim
  Auto-Fill eingeblendet -> kein Dialog "Eingaben unvollständig" mehr.
  Mehrbetrag im Soll ausgeglichen (SB/GO/BT Bistro +34,60, AT Bistro
  +10,60, CO Kino +2,60), Kasse geht weiter auf. Beide Kopien der
  Testwerte (einstellungen_seite.dart, lokaler_speicher.dart). Geräte
  mit gespeicherten Dev-Werten: "Standard-Testwerte übernehmen".
  Im Browser geprüft (SB: Differenz 0,00 €).

- Run 491a: EC-Belege in Schritt 2 von Beleg 1 an oben (vorher neuester
  oben), also Platz 1 der Kachel "TIDs" zuerst — bewusst nicht nach
  Geräte-Nr. sortiert (Zuordnung Nr. -> Gerät steht noch nicht fest;
  Paco-Vorschlag SB: KK-Gerät = Nr. 1). Knopf "+ Weiteren Kassenschnitt
  hinzufügen" steht jetzt unter der Liste, neuer Beleg direkt darüber.

- Run 491: Dev-Auto-Fill Schritt 2 für mehrere Terminals.
  - EC-Testsumme wird auf alle in der Kachel "TIDs" eingetragenen
    Terminals verteilt (je Beleg als Girocard, Rest-Cent an Beleg 1),
    TIDs nur aus den Einstellungen (keine TIDs im Code). Ohne bzw. mit
    einem Terminal wie bisher ein Beleg inkl. Kartenarten-Aufteilung.
  - KK-Anteil wird vom Kino SOLL abgezogen (Ticket-Umsatz enthält ihn
    nicht, Run 486) -> Test-Kasse geht weiter auf.
  - Häkchen "Personalgetränke gebont?" wird mitgesetzt.
  - Einstellungen-Feld heißt jetzt "EC gesamt (auf TIDs verteilt)".
  - Im Browser geprüft (SB, 3 Terminals): 3 Belege / 578,20 €, Kino
    Soll 1.100,00 inkl. Kinokasse 192,73, Differenz 0,00 €.
    Unit-Test für die Aufteilung.

- Run 490: Eingabe nach Terminal-Anzahl des Standorts.
  - Kino.anzahlTerminals (SB 3, AT 1, CO 1, BT/GO vorerst 4, Paco
    2026-10-16: in SB/AT/CO nur noch neue Geräte). Kachel "TIDs" zeigt
    so viele Zeilen (mindestens die schon gespeicherten).
  - Schritt 2, neue Abrechnung ohne Entwurf von heute: ein EC-Feld je
    eingetragenem Terminal, TID vorausgefüllt, im Mehrbeleg-Modus
    zugeklappt; Titel "Gerät <Nr.> · TID …" statt "#<i> · TID …".
  - Scan: Beleg landet im noch leeren Feld seiner TID, egal welches
    Feld angetippt war (sonst wie bisher im angetippten Feld).
  - Weiter: fehlt der Beleg eines Geräts, Hinweis "Beleg fehlt" mit
    "Beleg erfassen" / "Weiter ohne Beleg" (Paco: nur Hinweis). Weiter
    ohne entfernt die leeren Felder (sonst Pflichtfeld-Fehler bzw.
    0-€-Terminal). Kopfzeile zählt leere Geräte-Felder nicht mit.
  - Regeln in schritt2_terminal_felder.dart (Unit-Tests). Im Browser
    geprüft: 3 Felder, Betrag nur bei Gerät 1, Hinweis nennt Gerät 2
    und 3, Schritt 3 mit EC 300 €. Scan-Zuordnung nur per Unit-Test
    (Kamera im Browser nicht auslösbar).

- Run 489: "Übertrag auf Umschlag" für SB im Layout des neuen SB-
  Umschlags (Foto Paco 2026-10-16), auf der Übertrag-Seite und in der
  Verlauf-Kachel. Andere Standorte unverändert (eigene Umschläge).
  - Neue gemeinsame Quelle lib/widgets/uebertrag_umschlag_inhalt.dart
    (Rahmen: Differenz im Anfangsbestand | KINO/BISTRO SOLL, Ausgaben,
    Gesamt SOLL | EC1–EC3 IST, BAR IST, Gesamt IST | Differenz | Name,
    Datum). Seite = je Rahmen eine Card, Kachel = Trennlinien.
  - EC1, EC2, … nach Platz der Terminals in der Kachel "TIDs" (nicht
    nach Scan-Reihenfolge), Summe aller Belege der TID, 0,00 € wenn
    keiner; darunter grau "Gerät <Nr.> · TID …". Beleg mit nicht
    eingetragener TID -> Zusatzzeile "+ EC IST". Ohne Terminals:
    Beleg-Reihenfolge; Summe passt nicht (alt): Sammelzeile.
  - Verlauf-Kachel bei Nicht-SB jetzt wie deren Übertrag-Seite (eine
    EC-Zeile) statt EC je Beleg aus Run 487.
  - Im Browser geprüft (Belege in Reihenfolge KK, 1, 2 gescannt ->
    EC1 = Gerät 1). Tests: Zuordnung nach Platz, fehlender Beleg = 0,
    fremde TID, ohne Terminals, Seite SB und AT; zwei Run-486-Tests an
    das SB-Layout angepasst.

- Run 488: TIDs nur noch in den Einstellungen (Yannick: keine TIDs im
  Code). config/terminal_ids.json und Asset-Eintrag entfernt.
  - Neue Kachel "TIDs" im Admin-Bereich (pro Kino): bis zu 4 Terminals
    mit Nr. (einstellig, Aufkleber am Gerät), TID und Häkchen "KK"
    (an der Kinokasse, höchstens eins). Key `terminals_<kinoId>`
    (JSON-Liste tid/nummer/kinokasse), jede Änderung sofort gespeichert.
  - Feld "TID Kinokasse" (Run 486) aus dem Flurbocash-Bereich entfernt;
    ein vorhandener Wert erscheint automatisch als KK-Terminal, der
    Alt-Key `kinokasse_tid_<kinoId>` wird beim ersten Speichern gelöscht.
  - TID-Prüfung (Scan-Popup, Weiter Schritt 2, Senden) und Dev-Auto-Fill
    nutzen die eingetragenen TIDs. Neu: Gerät ohne eingetragene TIDs
    prüft nicht (vorher blockierte eine leere Liste) — sonst wäre nach
    dem Update jedes Gerät bis zur Einrichtung blockiert. Leere TID
    trotz EC-Umsatz wird weiterhin abgelehnt.
  - Tests: Speichern/Laden, pro Kino, Migration Alt-Key, max. 4,
    Kachel-Eingabe + KK exklusiv, Prüfung ohne Konfiguration.

- Run 487: Verlauf-Detail bekommt die Kachel "Übertrag auf Umschlag"
  (zugeklappt, unter "Ergebnis"), damit ein vergessener Übertrag auch
  für vergangene Tage nachgetragen werden kann.
  - Neues Widget lib/widgets/uebertrag_umschlag_kachel.dart, rein
    lesend, Reihenfolge wie auf dem Papier-Umschlag: Differenz im
    Anfangsbestand, KINO/BISTRO SOLL, Ausgaben, Gesamt SOLL, EC IST je
    Beleg (EC1, EC2, …, TID grau darunter), BAR IST, Gesamt IST,
    Differenz, Name, Datum.
  - Fallback: passen die Einzelbelege nicht zur gespeicherten EC-Summe
    (alte Einträge), eine Sammelzeile "+ EC IST".
  - Kein Speicher-/JSON-Eingriff. Im Browser mit eingespielten
    Verlaufsdaten von vor Run 274, vor Run 486 und aktuell geprüft.
  - Tests: EC1–3 mit TID, Fallback, alter JSON-Eintrag in der echten
    Verlauf-Detailseite; 2 Sende-Button-Tests scrollen jetzt zum
    Button (liegt unter der neuen Kachel).

- Run 486a (tests): Widget-Tests für Run 486 mit simulierten SB-
  Terminalbelegen (60561994 300 €, 60561996 200 €, 60561997 250 €,
  Kino SOLL 1.000 €, Bistro 500 €, bar 1.000 €) statt Scan:
  Schritt 3, Übertrag-Seite und Verlauf-Detail zeigen Kino Soll
  1.250 € + "davon Karte Kinokasse 250 €", Differenz 0,00 € (ohne
  Einstellung +250 €); Einstellung eines anderen Kinos wirkt nicht;
  alter Eintrag ohne Feld unverändert. Kein App-Code geändert.

- Run 486: Kartenumsatz der Kinokasse im Kino SOLL des Übertrags.
  Hintergrund SB: Ein Terminal hängt direkt am Kino-Kassensystem, das
  damit bezahlte Tickets nicht im Ticket-Umsatz ausweist. Bisher
  musste der MA dessen Kartenumsatz selbst zum Kino SOLL addieren.
  - Neue Einstellung "TID Kinokasse" (Flurbocash-Bereich, pro Kino,
    Key `kinokasse_tid_<kinoId>`, leer = aus). TID bewusst nicht im
    Code (Yannick).
  - Schritt 2 unverändert: Kino SOLL = Ticket-Umsatz wie bisher.
  - Beim Finalisieren: Summe der EC-Belege mit dieser TID ->
    neues Feld `kinokasseKarteCent` (JSON, alte Einträge 0, also
    kein rückwirkender Effekt). Geht ins Gesamt SOLL und damit in die
    Differenz ein. Getter `kinoSollUebertragCent` = Kino SOLL +
    Kinokasse.
  - Anzeige Schritt 3, "Übertrag auf Umschlag" und Verlauf-Detail:
    Kino Soll inkl. Kinokasse, darunter grau "davon Karte Kinokasse"
    (nur wenn > 0).
  - Flurbocash unberührt (Kino SOLL wird nicht gesendet).
  - Tests: Summe/Gesamt SOLL/Differenz, mehrere Belege gleicher TID,
    fremde TID, leere Einstellung, JSON neu/alt.

- Run 485d: Pacos gesendete Mails an Yannick (Juni–Oktober 2026)
  mit fragen_yannick.md abgeglichen:
  - 2.1 dringend: Paco hatte am 27.08. selbst beobachtet, dass FC bei
    mehreren Belegen gleicher TID nur einen zeigt; Yannick: nur ein
    Kassenschnitt pro TID und Settlement. Neues TODO "Mehrere
    Kassenschnitte gleicher TID — Datenverlust bei FC".
  - Neue Fragen: 1.11 Geräte/Kamera/Android-Testgerät, 2.10 BT mit
    zwei Abrechnungen, 2.11 Storno am Terminal (aus 21.06.), 6.5
    Übergabe/Ausfallsicherheit, 7.3 Schulung/Ansprechpartner, 7.4
    App-Name (aus 21.06.). 8.1 um die Frage der Scan-Kosten ergänzt.
  - Neues TODO: Wechselgeldbestand für den Folgetag unverständlich
    (Rückmeldung Yannick 02.10.).
  - TODO.md: "Registrierte TIDs" und "Konfiguration der Geräte" waren
    beantwortet -> nach TODO_ERLEDIGT.md verschoben.

- Run 485c: fragen_yannick.md mit den übrigen 16 Yannick-Mails
  abgeglichen (Juni 2024 bis August 2026): 5.3 für SB beantwortet
  (WLAN "Schauburg-AP", 15.07.); 2.9 Trinkgeld als konkrete Fragen an
  Yannick formuliert (Terminals abschalten? Auszahlung? an FC mit/ohne
  Trinkgeld? Abgleich Kassen-SOLL?); 2.1 Hinweis, dass sich das Verhalten
  in der Sandbox selbst testen lässt; Hintergrund zu 2.2, 6.3 und 6.4
  ergänzt. CineVille-, Freikarten- und Betriebsrundmails ohne App-Bezug.

- Run 485b: fragen_yannick.md mit Yannicks Mails aus der Mail App
  abgeglichen (Thread "Start in SB", 26.08.–09.10.):
  - Datum korrigiert: Die Mail mit TIDs/IDs/Keys ist vom 08.10., nicht
    vom 14.10. (auch in CHANGELOG Run 485, PROJECT_CONTEXT,
    config/terminal_ids.json-Kommentar).
  - 1.2 (SB-TIDs "sind drin", 02.10.) und 2.4 (2xx erst nach dem
    Speichern, settlement_number immer dabei, Upsert) beantwortet.
  - 2.1 wieder offen: Mail 27.08. "Pro TID und Settlement kann es nur
    einen Kassenschnitt geben" widerspricht der Antwort vom 26.08.
  - Neu 2.8: 500 "settlement data was saved, but archiving the receipt
    photo failed" ohne settlement_number. Code geprüft: App wertet jede
    500 als Fehlschlag (api_upload_service.dart:639), erneutes Senden
    beim Erstversand legt dann eine zweite FC-Abrechnung an.
  - Neu 2.9: Trinkgeld auf dem Kassenschnitt (Yannick: "dürften keine
    auftauchen").
  - 1.8 um Yannicks Vorschläge ergänzt (GitHub-Release oder
    Container-Image statt SFTP, Adresse [appname].c137-prime.de),
    2.5/7.1/8.1 um Aussagen aus den Mails ergänzt.

- Run 485: Neue Zugangsdaten aus Yannicks Mail vom 08.10.2026.
  - config/terminal_ids.json: GO bekommt die vier TIDs 60561999,
    60562000, 60562001, 60562002 (vorher Platzhalter "XXXX"). Damit
    füllt Schritt 2 in der Gondel die TID automatisch vor und der
    TID-Abgleich beim Senden greift. Neue TIDs von AT/BT/CO von
    Yannick bestätigt; alte TIDs bleiben bewusst drin, bis die App an
    allen Standorten korrekt läuft (Paco-Entscheidung).
  - terminal_ids_config_service_test.dart: Platzhalter-Testfall heißt
    nicht mehr "GO", sondern nutzt ein künstliches Kürzel "XY" (der
    Test baut seine Map selbst, prüft weiter dasselbe Verhalten).
  - tagesabschluss_schritt2_seite.dart: nur Doc-Kommentar, der die
    Gondel als Platzhalter-Beispiel nannte.
  - .dev/flurbocash stuff/fragen_yannick.md: 1.2 bis auf SB beantwortet,
    1.3 beantwortet (location_id GO Sandbox 5/Live 3, CO Sandbox 6/
    Live 5), neue offene Frage 1.10 (Live-location_ids und Live-Keys
    für SB/AT/BT).
  - API-Keys für GO und CO nur in secrets/api_keys.txt (gitignored),
    nicht im Repo.

- Run 484: Neue Tests für BelegScanService.scan() (reine
  Testabdeckung, kein App-Verhalten geändert):
  - test/services/beleg_scan_service_test.dart (neu): 7 Tests für die
    Fehlerpfade des EC-Beleg-Scans — fehlende Service-URL, Erfolgsfall
    (inkl. Markdown-Codeblock ```json ... ``` um die KI-Antwort),
    Netzwerkfehler ("Keine Internetverbindung"), HTTP-Fehlercode,
    Antwort ohne erkennbares JSON und kaputtes JSON innerhalb der
    Antwort.
  - beleg_scan_service.dart: da `scan()` direkt `http.post` aufruft
    (keine Stelle zum Abfangen im Test), neuer statischer, im
    Normalbetrieb immer `null`er Test-Seam
    `httpPostUeberschreibung` (analog zu den Run-456-Seams in
    tagesabschluss_schritt3_seite.dart) plus die kleine private
    Wrapper-Methode `_echterHttpPost()` für den unveränderten
    Normalbetrieb.
- Run 483c: "+"-Chips zum Hinzufügen nicht gescannter Kartenarten
  (z. B. "+ Maestro") unter der Kartenarten-Tabelle entfernt, in beiden
  Modi. Weitere Kartenarten trägt man über "Belegdaten bearbeiten" ein,
  das alle Zeilen editierbar macht. Paco-Wunsch: EC-Kachel
  übersichtlicher.

- Run 483b: Link "Belegdaten bearbeiten" stand in den EC-Unterkacheln
  doppelt (Unterkachel + Kartenarten-Tabelle). In den Unterkacheln
  bleibt nur der Unterkachel-Link (schaltet zusätzlich die TID frei).
  Im Ein-Beleg-Modus bleibt der Tabellen-Link, dort ist er der einzige.
  Block "Scan-Metadaten" bewusst unverändert: Er erscheint nur im
  Dev-Modus, die MA sieht ihn nie.

- Run 483a: Titelzeile der EC-Unterkacheln in Schritt 2 heißt jetzt
  "#3 · TID 60561997" statt "Beleg 3 · Terminal: 6056…". Die TID wurde
  vorher wegen Platzmangel abgeschnitten (Paco-Fund). Ohne TID bleibt
  "Beleg 3".

- Run 483: Bugfix verrutschte Kartenart-Beträge. Auslöser: Yannick sah
  am 06.10.2026 bei allen drei Terminals MasterCard im Feld Lastschrift
  und Visa im Feld MasterCard, die Summe stimmte. Ursache (seit Run
  274f): Der Schritt-2-Entwurf speicherte die Kartenart-Beträge nur als
  Positionsliste. Nach dem Scan stehen die Zeilen in Beleg-Reihenfolge,
  beim Neuaufbau von Schritt 2 (zurück zu Schritt 1 und wieder vor,
  Schrittleisten-Sprung, PWA-Reload) wieder in Config-Reihenfolge, und
  die Beträge wurden nach Position zugewiesen. KI und FC waren nicht
  beteiligt. Neu: Speichern als {name, betragCent} pro Beleg unter
  `zahlungsartBetraegeNachName`, inkl. Reihenfolge
  (Schritt2ZahlungsartEntwurf). Das alte Format
  `zahlungsartBetragCentWerte` wird nur noch gelesen und nur für Belege
  ohne Scan übernommen, sonst verworfen. 4 neue Unit-Tests.

- Run 482a: Bestätigungsdialog vor dem Senden heißt bei einer
  Korrektur "Korrektur senden?" statt "Abrechnung senden?" (Schritt 3)
  bzw. statt "Erneut senden?" (Verlauf-Detail). Paco-Wunsch. Der
  Korrektur-Test aus Run 478 prüft den Titel mit.
- Run 482: Hinweis im Dialog "Du hast die Abrechnung bereits
  gesendet." (Schritt 3). Auslöser: Paco hat nach dem Senden
  Bistro-SOLL um 10 ct geändert und konnte nicht erneut senden. Das
  ist korrekt, denn SOLL-Werte gehen nicht an Flurbocash und die
  Sende-Signatur bleibt gleich. Die MA erfuhr aber nicht, dass nichts
  zu tun ist. Neuer Satz vor "Was möchtest du als nächstes tun?":
  "Deine Änderungen sind gespeichert – nochmal senden ist nicht
  nötig." Bewusst ohne Aufzählung der gesendeten Felder
  (Paco-Entscheidung: zu verwirrend für MA). 1 neuer Widget-Test
  (zweiter Tipp nach dem Versand -> Hinweis, kein zweiter Upload).
- Run 481 (tests): 3 seit 28.09. fehlschlagende Tests repariert
  (sende_nachmarkieren_test.dart 2x, sende_protokoll_test.dart
  "ersetze ..."). Ursache: festes Testdatum 18.09.2026 bei gesendeten
  Verlaufseinträgen. Die Verlauf-Aufbewahrung (Run 451/452, 10 Tage ab
  DateTime.now()) entfernte diese Einträge, sobald das Datum zu alt
  war. Die Tests laufen jetzt auf dem heutigen Tag (_tag/_am/_iso).
  Der reine Formattest für das SendeProtokoll behält sein festes
  Datum. Kein App-Code geändert, App-Verhalten war korrekt.
- Run 480: Hinweis bei FC-Antwort ohne Abrechnungsnummer. Antwortet
  Flurbocash mit 2xx, liefert aber keine settlement_number (kein JSON,
  204, geänderte Antwortstruktur), gilt der Versand weiterhin als
  erfolgreich. Bewusst kein Fehler, denn ein erneutes Senden ohne
  gemerkte Nummer würde bei FC eine zweite Abrechnung anlegen. Neu:
  eine Zeile im Sende-Protokoll und im Erfolgs-Popup (Schritt 3 und
  Verlauf-Detail) der Hinweis, eine spätere Korrektur für den Tag mit
  der IT abzustimmen. FlurbocashUploadErgebnis.ohneAbrechnungsnummer.
  fragen_yannick.md 2.4: Frage nach verlässlicher Empfangsbestätigung
  (2xx erst nach Speichern, Nummer immer in der Antwort) ergänzt.
  1 neuer Widget-Test, 1 bestehender um Negativ-Prüfung erweitert.
- Run 479: Badge "Korrigiert" im Verlauf (Paco-Entscheidung Variante 1
  statt eines zusätzlichen Verlaufseintrags pro Korrektur). Die pro
  Kino + Abrechnungstag gemerkte FlurbocashZuordnung bekommt das Flag
  `korrigiert`, gesetzt bei jedem Versand, für den der Tag schon eine
  bestätigte Abrechnung hatte (auch im Fallback "does not exist").
  Anzeige in Verlauf-Liste und -Detail neben "Heute", nur bei gesendeten
  Einträgen (sonst "Noch nicht gesendet"). Neue Farbe
  AppFarben.korrigiertBadgeHintergrund (Blaugrau), neues Widget
  KorrigiertBadge. Verlaufsliste: Titelzeile als Wrap statt Row, damit
  drei Badges auf schmalen Handys umbrechen statt überzulaufen. Nur
  Korrekturen ab r479 werden markiert (ältere hatten das Flag noch
  nicht). 2 neue Tests.
- Run 478: Korrektur für die MA sichtbar gemacht (Paco-Wunsch nach
  Retest Run 477 am 26.09., T1-T3 ok). Wurde für den Abrechnungstag
  schon bestätigt an FC gesendet und sind die Daten seitdem geändert,
  heißt der Button in Schritt 3 "Korrektur an Büro senden" (sonst
  unverändert "Abrechnung an Büro senden"). Das Erfolgs-Popup heißt bei
  einer Korrektur "Korrektur gesendet" ("... ersetzt die zuvor gesendete
  Abrechnung"), in Schritt 3 und im Verlauf "Erneut senden".
  FlurbocashUploadErgebnis.warKorrektur. Fallback: Lehnt FC die
  Korrektur mit "settlement N does not exist" ab (Paco kann in FC
  Abrechnungen löschen, außer Nr. 1), sendet upload() einmal ohne
  Nummer neu und merkt sich die neue Nummer (Sende-Protokoll-Zeile).
  Doku: "6-Uhr-Knick" -> "5-Uhr-Knick" (TODO.md, fragen_yannick.md,
  PROJECT_CONTEXT.md; der Code nutzt seit Run 402 einheitlich 5 Uhr).
  TODO: "Hinweis, wenn nicht alle Terminals erfasst wurden" (erst nach
  der Terminal-Einrichtung). 2 neue Tests.
- Run 477: Flurbocash-Korrektur neu aufgebaut. Paco-Test zu Run 476
  (24.09., 19:05/19:07): Korrektur legte trotzdem Nr. 3 an, weil der
  Auto-Save "testdaten"-Einträge nicht als vorhandene Abrechnung zählte,
  einen neuen statt ersetzten Verlaufseintrag anlegte und die Nummer
  dabei verloren ging. Neue Grundregel: pro Kino und Abrechnungstag
  (logischer Tag) EINE Abrechnung bei FC. Die bestätigte
  settlement_number (+ report_id + TIDs) wird nach dem Versand pro
  Kino + Tag in SharedPreferences gemerkt
  ("flurbocash_settlement_{kinoId}_{yyyy_mm_dd}", neben der report_id).
  Jeder weitere Versand für denselben Tag (Schritt 3 und Verlauf
  "Erneut senden") schickt sie mit, sofern die report_id gleich ist.
  Die Run-476-Kette (Feld am TagesabschlussFinal, Übernahme beim
  Ersetzen, Nachladen per createdAt) ist wieder entfernt. Die
  "testdaten"-Ausnahme im SpeichereTagesabschlussUsecase entfällt
  (Paco: Tests sollen sich wie der Echtbetrieb verhalten). Die
  Bestätigungsdialoge (Schritt 3 und Verlauf) zeigen bei einer Korrektur
  "... bereits gesendete Abrechnung ... wird ersetzt". Dev-Dialoge:
  "Call 1 / Tag anlegen (ensure)", "Call 2 / Abrechnung (settlements)".
  Bar Tabak (2 Abrechnungen/Tag) muss beim späteren Umbau (1./2.
  Abrechnung-Buttons) pro Abrechnung getrennt geführt werden.
- Run 476: Flurbocash-Korrektur per settlement_number. Anlass: Paco sah
  in der Sandbox-Antwort (2026-09-24) settlements[0].settlement_number
  (1. Versand -> 1, 2. Versand -> 2); bisher legte jeder Versand bei FC
  eine zusätzliche Abrechnung an. Neu: FlurbocashZuordnung (report_id,
  settlement_number, gesendete TIDs) als optionales Feld am
  TagesabschlussFinal (JSON-Key "flurbocashZuordnung", abwärtskompatibel).
  ApiUploadService.upload() liefert FlurbocashUploadErgebnis (ensure- und
  settlements-Antwort + Zuordnung); markiereAlsGesendet() speichert die
  Zuordnung am Verlaufseintrag. settlementsBody() schickt die Nummer mit,
  wenn der Abschluss eine Zuordnung für dieselbe report_id hat, und
  sendet dabei weggefallene TIDs mit 0-Beträgen (FC-Upsert).
  ersetzeFinalenTagesabschluss() übernimmt die Zuordnung vom ersetzten
  Eintrag; Schritt 3 lädt sie vor dem Versand per createdAt nach
  (wartet dafür auf den Auto-Save). Verlauf "Erneut senden" nutzt sie
  direkt. Sende-Signatur ignoriert settlement_number. Dev-Dialog
  "Server-Antwort anzeigen" zeigt jetzt beide Antworten (ensure +
  settlements). Nicht gelöst: Duplikat, wenn die Antwort verloren geht
  (braucht Leseweg bei FC). 10 neue Unit-Tests.
- Run 475: Einheitliche Betragsfelder + Wechselgeldentnahme-Texte.
  Paco-Wunsch: alle Betragsfelder sehen gleich aus (Länge + Höhe).
  Neu: BetragCentEingabefeld.standardBreite (172) und
  .standardSchriftgroesse (15, jetzt Default statt Pflichtparameter).
  Breite 172 für: lose Münzen (vorher 190), Sonstiges (172), S2-SOLL-/
  Beleg-Zeilen (190), S2-Ausgaben (155), S1-Wechselgeldentnahme und
  Notiz-Betrag der Wechselgeldprüfung (vorher volle Breite, jetzt
  rechtsbündig), EC-Scan-Bearbeitung Kartenart-Beträge + Gesamtbetrag
  (104, eigenes TextField: Schrift 13 -> 15, Rahmen rot wie die
  anderen, eigenes Padding entfernt). Anzahl-Felder (Scheine/Rollen)
  bleiben 140 breit, Schrift 16 -> 15. "Differenz im Anfangsbestand"
  bleibt 120 (Paco-Entscheidung). Schwebende Labels entfernt: Sonstiges
  ohne Label, S1-Entnahme Hinweis "Betrag", Grund-Feld Hinweis "Grund,
  z. B. Rollengeld-Vorschuss", Notiz-Betrag Hinweis "Betrag laut
  Notiz". Sonstiges-Betrag ohne "+"-Chip ("x" bleibt). Sonstiges-Label-
  Feld: kompaktes "x" wie bei den Ausgaben (vorher wuchs das Feld beim
  Tippen in die Höhe). Schalter heißt nur noch "Wechselgeldentnahme",
  Hilfetext endet mit "..., damit die Frühschicht am nächsten Tag
  Bescheid weiß." Höhen im Browser (E2E-Screenshots) geprüft: Label-
  und Betragsfeld bei Sonstiges gleich hoch. E2E-Szenario: Schalter-
  Text und x-Klickpunkte (195 -> 290) angepasst. Mitcommittet: Pacos
  AT-TID 60561998 in config/terminal_ids.json und fragen_yannick.md.
- Run 474a: Sende-Protokoll kürzt Fehlertexte erst ab 300 statt 80
  Zeichen (neu: SendeProtokoll.fehlerText, genutzt in Schritt 3 und
  Verlauf-Detail). Anlass: beim TID-Fehler vom 19.09. war der
  aufschlussreiche Teil "erwartet: ..." abgeschnitten. Das Popup für die
  MA kürzt weiterhin auf 120 Zeichen. Sichtbar im PIN-Admin-Bereich der
  Einstellungen. 2 neue Unit-Tests.
- Run 474: TID ohne Leerzeichen. Fund vom 19.09. (Schauburg, Handy):
  Versand scheiterte mit "TID-Pruefung fehlgeschlagen: TID 60561997 ist
  fuer Schauburg nicht als Terminal hinterlegt", obwohl die TID in
  config/terminal_ids.json steht. Ursache: eine per Hand getippte TID
  mit Leerzeichen (vermutlich " 60561997") wurde in Schritt 2 roh
  gespeichert; die Prüfungen dort trimmen (kein Rot, Weiter frei), der
  Versand verglich aber exakt. Fix: (a) neue Helferklasse TidEingabe
  (lib/utils/tid_eingabe.dart): Eingabesperre für Leerzeichen und
  unsichtbare Zeichen in beiden TID-Textfeldern von Schritt 2 (1-Beleg-
  und Mehrbeleg-Modus), Einfügen entfernt sie; (b) ApiUploadService
  bereinigt die TID beim Bauen des Bodys und bei der Foto-Zuordnung —
  das rettet auch bereits gespeicherte Abrechnungen und Verlauf-Einträge
  mit Leerzeichen-TID beim erneuten Senden; (c) ein gespeicherter Entwurf
  wird beim Laden bereinigt. Neue Unit-Tests (TidEingabe, 2 Tests in
  api_upload_service_test.dart).
- Run 473: Wechselgeldprüfung, Schichtbeginn. (a) Der Link "Aus Zählung
  von vorhin übernehmen" (samt Fragezeichen) erscheint nur noch, wenn der
  heutige Arbeitstag abgerechnet ist (Aufruf aus dem Tagesabschluss oder
  finaler Abschluss vorhanden). Morgens und bei einem eigenständigen
  Aufruf vor der Abrechnung fehlt er, weil es noch keine Zählung gibt.
  (b) Morgens wird ein liegengebliebener, nicht beendeter Entwurf der
  Abend-Prüfung (herkunft "abend") verworfen, die Felder sind leer
  (Spiegel zur bestehenden Abend-Regel aus Run 447/469a). Entwürfe ohne
  Markierung bleiben unangetastet. 5 neue Widget-Tests.
- Run 472: E2E-Test der Web-App im echten Browser (neu: scripts/e2e,
  Playwright, eigene package.json; pubspec unberührt). Spielt die gebaute
  Web-App in Chrome (Handy-Fenster) durch: Abrechnung Schritt 1 bis 4 mit
  Wechselgeldentnahme (Zahlen, Senden, Stückelung), Wechselgeldprüfung am
  selben Tag (Abend-Modus, Infokasten, "Wechselgeld stimmt!"), am nächsten
  Morgen (Browser-Uhr verstellt, Schalter statt Automatik) und nach dem
  Neuladen (echte IndexedDB). Jeder Schritt wird gegen den Seitentext
  geprüft, bei Fehlern Abbruch mit Screenshot. Aufruf: flutter build web
  --release, dann cd scripts/e2e && npm install && npm test (ca. 1,5
  Minuten). Kein Ersatz für einen Test auf einem echten Android-Gerät.
- Run 471b: Hilfetext der Wechselgeldentnahme (Schritt 1, Fragezeichen)
  leicht umformuliert: "Wenn Geld aus der Wechselgeldkasse entnommen
  wurde, um es morgen als Kleingeld wieder hineinzulegen. Wichtig: eine
  gut sichtbare Notiz darüber in die Wechselgeldkasse legen."
- Run 471a: Kurzeinstieg (In-App-Hilfe) ergänzt. Schritt 1: neuer
  Absatz "Wechselgeldentnahme" (Schalter, Betrag/Grund, Pflicht-Notiz in
  die Wechselgeldkasse); der Kupfermünzen-Absatz beschreibt jetzt den
  Schalter statt des alten Buttons. "Weitere Funktionen": der Punkt
  "Wechselgeld prüfen" erklärt die automatische Berücksichtigung nach der
  Abrechnung und den Morgen-Schalter "Notiz über Wechselgeldentnahme
  gefunden". Der Kupfermünzen-Screenshot (zeigte den alten Button) ist
  aus der Hilfe entfernt; die Bilddatei bleibt liegen, bis ein neuer
  Screenshot da ist.
- Run 471: Kupfermünzen (lose) auf den kompakten Schalter umgestellt.
  In Schritt 1 und Wechselgeldprüfung ersetzt der Schalter "Kupfermünzen
  (1, 2, 5 ct)" die beiden Buttons "hinzufügen/entfernen" (Baustein
  KompakterSchalterZeile). Aus = Kupferzeilen weg und Werte gelöscht;
  Rückfrage "Kupfermünzen verwerfen?" nur, wenn schon Werte eingetragen
  sind (Schritt 1 fragte vorher immer, die Prüfseite nie). Die
  Prüfseite speichert den Entwurf jetzt auch beim Ausschalten und prüft
  danach neu (vorher kamen gelöschte Kupferwerte nach einem Neuladen
  zurück). Schalter an ohne Werte wird nicht gespeichert (nach einem
  Neuladen aus). Tests: 2 Seiten-Tests; die Seiten-Tests nutzen jetzt
  Hive im Arbeitsspeicher (keine Datei-I/O).
- Run 470: Kupfer-Rollen (1/2/5 ct) aus der Oberfläche entfernt (Paco:
  kommen praktisch nie in die Wechselgeldkasse). Schritt 1 und
  Wechselgeldprüfung zeigen weder die Buttons "Kupfer-Rollen hinzufügen/
  entfernen" noch die Kupfer-Zeilen; die zugehörigen Parameter/Handler
  in Schritt1RollenInhalt, Gruppen-Orchestrierung und
  WechselgeldRollenSection sind entfallen. Nur Oberfläche: Modell,
  Verlauf, Finalisieren, Stückelungsvorschlag und Konfiguration bleiben
  unverändert. Alte Entwürfe mit Kupfer-Rollen-Werten werden beim Laden
  übersprungen (auch bei "Rollen übernehmen"), damit sie nicht unsichtbar
  weiterlaufen. Neuer Test in der Prüfseite. Kupfermünzen (lose) folgen
  in Run 471.
- Run 469b: Notiz-Hinweis in Schritt 1 (Bargeldzählung) ergänzt um
  "nach der Abrechnung": "Wechselgeldentnahme: Notiz mit Betrag und
  Grund nach der Abrechnung gut sichtbar in die Wechselgeldkasse
  legen." In der Wechselgeldprüfung bleibt der Wortlaut ohne Zusatz
  (dort ist die Abrechnung schon erfolgt).
- Run 469a: Wechselgeldprüfung, Nachbesserungen nach Pacos Test.
  (1) Abend-Erkennung: "Abend" gilt jetzt bei Aufruf aus der Abrechnung,
  im Abendzeitraum (ab 18 Uhr bis zum 5-Uhr-Knick, neu:
  DatumsHelper.istAbendzeitraum) ODER wenn für den heutigen Arbeitstag
  schon ein finaler Abschluss existiert (z. B. Test tagsüber, früh
  schließendes Kino). Die Wechselgeldentnahme kommt dann automatisch,
  der Morgen-Schalter entfällt; die Entscheidung gilt einmal beim Laden
  für die ganze Seite (auch für die Entwurf-Herkunft). Am nächsten
  Morgen (neuer Arbeitstag, kein Abschluss) gilt wieder der Morgen-
  Modus. (2) Notiz-Hinweis neu formuliert ("Wechselgeldentnahme: Notiz
  mit Betrag und Grund gut sichtbar in die Wechselgeldkasse legen."),
  gilt auch in Schritt 1 (gemeinsamer Baustein). (3) Neuer Infokasten
  ganz oben auf der Prüfseite bei berücksichtigter Wechselgeldentnahme:
  nennt die Entnahme und "nur noch X € müssen in der Wechselgeldkasse
  liegen" (Sollwert minus Entnahme), Wortlaut je nach Abend/Morgen.
  (4) Die Prüfseite nimmt optional eine Test-Uhrzeit (jetztFuerTest),
  die Seiten-Tests laufen dadurch zu jeder Uhrzeit. Stückelung
  unverändert (nutzt den schon bereinigten Barumsatz).
- Run 469: Wechselgeldprüfung berücksichtigt die Wechselgeldentnahme.
  Abend-Prüfung (aus der Abrechnung oder ab 18 Uhr): die Entnahme des
  heutigen finalen Abschlusses wird automatisch vom Sollwert abgezogen;
  Zusammenfassung zeigt die Zeile "Wechselgeldentnahme (Grund)" und den
  orangen Zettel-Hinweis (nur bei Betrag > 0). Morgen-Prüfung
  (Startseite, vor 18 Uhr): Schalter "Notiz über Wechselgeldentnahme
  gefunden" (Standard aus), bei "an" ein Betragsfeld; Schalterstand und
  Betrag werden im Zähl-Entwurf mitgespeichert (neue Schlüssel
  wechselgeldentnahmeAktiv/-Cent, alte Entwürfe bleiben lesbar). Ohne
  Schalter wird morgens nichts abgezogen. "Wechselgeld stimmt!" braucht
  jetzt einen wirksamen Sollwert > 0. Neuer Baustein zettel_hinweis.dart
  (auch von Schritt 1 genutzt). Tests: Regeln (Abend/Morgen/Sollwert),
  Seiten-Tests der Prüfseite (4 Fälle).
- Run 468a: Wechselgeldentnahme-Schalter optisch überarbeitet (Paco-
  Wunsch): Schalter steht jetzt VOR dem Text, Text kleiner (12,5) und
  nicht mehr fett, aktiver Schalter orange statt Standardfarbe. Der
  Zettel-Hinweis ist kleiner (13), nicht fett, mit orangem Hintergrund
  und dunkler Schrift, weil er für den MA des Folgetages wichtig ist.
- Run 468: Schritt 1: Wechselgeldentnahme hinter einem Schalter statt
  auskommentierter Kachel. Schalter "Es wurde Geld aus dem Wechselgeld-
  bestand entnommen (Wechselgeldentnahme)" mit Fragezeichen-Hilfe,
  Standard aus (muss bewusst aktiviert werden). Erst bei "an" erscheinen
  Betrag + Grund und ein roter Dauerhinweis "Zettel ... in die
  Wechselgeldkasse legen!". Ausschalten leert Betrag/Grund (Rückfrage,
  wenn schon Werte da sind). "Weiter" ist bei aktivem Schalter ohne
  Betrag/Grund blockiert. Schalterstand wird nicht separat gespeichert,
  sondern beim Laden aus Betrag/Grund abgeleitet. Neuer kompakter
  Schalter-Baustein (kompakter_schalter_zeile.dart), Regeln in
  wechselgeldentnahme_regeln.dart (mit Test). Begriff überall
  "Wechselgeldentnahme" (Verlauf, Übersicht, Validierungsmeldungen).
  Prüfseiten (Wechselgeldprüfung) folgen in Run 469.
- Run 467a: Schritt 1: Kachel "Entnahme aus der Wechselgeldkasse"
  vorübergehend auskommentiert (Paco-Wunsch: reale SB-Abrechnung heute
  soll nicht durch die neue Kachel irritieren). Widget-Aufruf samt
  Abstand und Import in tagesabschluss_schritt1_seite.dart auskommentiert,
  drei ungenutzte Handler/zwei Felder per "// ignore" markiert. Logik,
  Persistenz und Section-Datei unverändert — zum Reaktivieren Block und
  Import wieder einkommentieren.
- Run 467: Reiner Text-Fix (UX-Audit Fund 22): Der Button, der bei
  offener Tastatur zum nächsten Eingabefeld springt, hieß als einziges
  UI-Wort englisch "Next"/"next" und heißt jetzt "Weiter"
  (tagesabschluss_schritt1_seite.dart, tagesabschluss_schritt2_seite.
  dart, wechselgeld_pruefen_seite.dart, getraenke_auffuellen_seite.dart
  x2). Keine Logik geändert.
- Run 466: Schritt 2: Der Grund fürs Nicht-Weiterkommen bei offener
  Personalgetränke-Kachel ist jetzt sichtbar (UX-Audit Fund 13, statt
  des zunächst geplanten echten Deaktivierens des Buttons — das hätte
  die einzige Erklärung, die flüchtige SnackBar "Personalgetränke
  gebont?", entfernt):
  - Tippt die MA auf den (grauen) Weiter-Button, obwohl die Kachel
    nicht abgehakt ist, scrollt Schritt 2 nach oben und die Kachel
    bekommt einen roten Rahmen, bis sie abgehakt wird. SnackBar und
    Blockade unverändert. Zustand nicht persistiert.
  - schritt2_personalgetraenke_section.dart (Parameter hervorgehoben),
    schritt2_gruppen_orchestrierung.dart, tagesabschluss_schritt2_seite.
    dart (_personalgetraenkeHinweisAktiv).
  - Neuer Widget-Test: schritt2_personalgetraenke_section_test.dart
    (3 Fälle). Scroll-/Setstate-Verdrahtung in der Seite nicht
    automatisiert getestet.
  - Schritt 3 (Stückelung-Button) bewusst unverändert: dort ist das
    Verhalten laut Code-Kommentar ein Paco-Wunsch.
- Run 465a: Reine Dokumentation (kein App-Verhalten geändert): Pacos
  Test von Run 465 bestanden (Senden -> Schritt 3 erneut öffnen ->
  Verlauf ohne "Noch nicht gesendet"; Daten ändern -> bleibt
  ungesendet). TODO-Punkt von TODO.md nach TODO_ERLEDIGT.md verschoben.
- Run 465: Verlauf zeigt nach erneutem Öffnen von Schritt 3 nicht mehr
  fälschlich "Noch nicht gesendet" (Paco-Testfund 2026-09-18, Ursache
  per Sende-Protokoll aus Run 464 belegt: erneutes Öffnen von Schritt 3
  nach dem Senden legt per Auto-Save einen NEUEN Eintrag an — bei
  Anmerkung "testdaten", da diese im Usecase nicht mitzählen — bzw.
  ERSETZT den vorhandenen; beide ohne gesendetAm, obwohl die Sende-
  Signatur weiter passt und der Haken in Schritt 3/Startmenü gesetzt ist):
  - lokaler_speicher.dart: neue Methode markiereAlsGesendetFallsSignatur
    Passt(): markiert den aktuellen Verlaufseintrag als gesendet, wenn
    gespeicherte Sende-Signatur == aktuelle UND das Sendedatum der
    heutige logische Tag ist. Geänderte Daten -> kein Treffer ->
    "Noch nicht gesendet" bleibt korrekt (Signatur = einzige Wahrheit).
  - NEUER Persistenz-Key 'sende_bestaetigung_zeit_<kinoId>'
    (Sendezeitpunkt, ISO): speichereSendeBestaetigung() hat dafür den
    optionalen Parameter zeitpunkt; loescheSendeBestaetigung() räumt ihn
    mit auf; ladeSendeBestaetigungZeit() liest ihn. Fehlt er (Versand
    vor Run 465), wird beim Nachmarkieren "jetzt" verwendet.
  - tagesabschluss_schritt3_seite.dart: nach dem Auto-Save wird bei
    Signatur-Treffer nachmarkiert (_markiereVerlaufNachWiedereintritt);
    beim Senden wird derselbe Zeitpunkt für Bestätigung und
    markiereAlsGesendet() verwendet.
  - Bewusst NICHT Teil dieses Runs: im Testdaten-Fall entstehen
    weiterhin überzählige Kopien im Verlauf (nur noch korrekt als
    gesendet markiert).
  - Neue Tests: test/storage/sende_nachmarkieren_test.dart (7 Fälle:
    passt, Daten geändert, anderer Tag, nie gesendet, ohne Zeit,
    kein Eintrag, Key-Aufräumen). Die Verdrahtung in Schritt 3 hat
    keinen eigenen Widget-Test.
- Run 464: Sende-Protokoll als reine Diagnose (Paco-Testfund
  2026-09-18: Verlauf "Noch nicht gesendet", obwohl gesendet; Start-
  menü ✓, Schritt 3 ohne ✓; gesendet mit r458 ohne Dev-Modus, ein
  Verlaufseintrag). Kein Verhalten geändert, außer dass
  markiereAlsGesendet() jetzt bool statt void liefert:
  - storage/sende_protokoll.dart (neu): letzte 30 Ereignis-Zeilen in
    SharedPreferences ('sende_protokoll'), wirft nie. Hilfen kuerzel()
    (FNV-1a, plattformstabil) und beschreibeSignatur() (cash/note/
    terminals lesbar).
  - lokaler_speicher.dart: protokolliert "Verlauf: neuer Eintrag
    angelegt", "Verlauf: Eintrag ersetzt (Vorgänger war gesendet: JA/
    nein)" und "Verlauf markieren: gefunden / NICHT gefunden (mit
    vorhandenen createdAt)". Unbelegte Hypothese A (Wiedereintritt in
    Schritt 3 überschreibt gesendeten Eintrag) und C (Hive-Schreib-
    zugriff verloren) werden so unterscheidbar.
  - tagesabschluss_schritt3_seite.dart / verlauf_detail_seite.dart:
    protokollieren Versand ok/nicht bestätigt, Fehler des lokalen
    Sende-Merkers und (Schritt 3) beim Öffnen gespeicherte vs.
    aktuelle Signatur inkl. Ergebnis "passt/passt NICHT" — klärt den
    fehlenden Schritt-3-Haken.
  - einstellungen_seite.dart: Button "Sende-Protokoll anzeigen" im
    PIN-Admin-Bereich (Dialog, Text markierbar, "Leeren").
  - Neue Tests: test/storage/sende_protokoll_test.dart (9 Fälle).
  - Folge: Run 465 = gezielter Fix, sobald das Protokoll einen Fall
    zeigt.
- Run 463: Reine Dokumentation (kein App-Verhalten geändert): zwei
  Punkte aus der UX-Audit-Besprechung als TODO-Notiz aufgenommen
  (Paco-Entscheidung "vorerst so lassen"): Getränkeliste löschen ohne
  Rückfrage, hartcodierter Fallback-Kinoname "Schauburg". Beide unter
  "Kleine Fixes" in TODO.md.
- Run 462: Admin-Entsperrung (PIN) läuft automatisch am Tagesknick ab
  (Paco-Wunsch aus der UX-Audit-Besprechung, Fund 8):
  - services/admin_session.dart: statt einem dauerhaften bool merkt
    sich AdminSession den Geschäftstag (DatumsHelper.
    logischesIsoDatum(), Cutoff 5 Uhr) der Entsperrung. `entsperrt`
    vergleicht bei jedem Lesen mit dem aktuellen Geschäftstag — kein
    Timer, kein Lifecycle-Hook nötig; auch eine über Nacht offen
    gelassene PWA ist ab 5 Uhr wieder gesperrt. Getter/Setter
    `AdminSession.entsperrt` unverändert, Aufrufer (Einstellungen,
    Verlauf, Verlauf-Detail) brauchen keine Änderung.
  - Hinweis: Der Schalter "Admin-Status halten" steuert nur, ob das
    Admin-Panel in den Einstellungen aufgeklappt bleibt; er sperrt
    AdminSession nicht. Unverändert gelassen.
  - Neuer Unit-Test: test/services/admin_session_test.dart (5 Fälle,
    inkl. 4:59/5:00-Grenze und Entsperren nach Mitternacht).
- Run 461: Erstfokus in Schritt 2 landet nicht mehr auf dem optionalen
  Feld "Differenz im Anfangsbestand" (Cloud-UX-Audit, Fund 12):
  - schritt2_fokus_helper.dart, erstesLeeresFeld(): überspringt
    differenzAnfangsbestandFocusNode. Vorher war dieses (meist leere,
    optionale) Feld in der Fokus-Reihenfolge das erste und bekam beim
    Betreten der Seite den Fokus statt des Pflichtfelds Kino-SOLL.
  - Bewusst NICHT die Reihenfolge in fokusReihenfolge() geändert
    (ursprünglich so empfohlen): Sie entspricht der visuellen
    Reihenfolge auf der Seite (Differenz steht über Kino-SOLL); ein
    Umsortieren hätte Weiter/Enter in Sprüngen nach unten und wieder
    hoch laufen lassen. Die einfachere Lösung greift nur am Erstfokus.
  - Neuer Unit-Test: test/pages/tagesabschluss_schritt2/controller/
    schritt2_fokus_helper_test.dart (4 Fälle).
- Run 460: Vollständigkeitsprüfung in Schritt 1 ("Eingaben
  unvollständig"-Rückfrage vor Schritt 2) prüft jetzt auch Rollen und
  Umschlag-Beträge (Cloud-UX-Audit, Fund 6):
  - tagesabschluss_schritt1_seite.dart,
    _pruefeEingabenUndWeiterZuSchritt2(): bisher nur Scheine + lose
    Münzen — leer gelassene Rollen-Felder (gleicher Stückzahl-Mechanismus
    wie Scheine, Kupfer-Rollen nur wenn eingeblendet) und Umschlag-
    Einträge mit leerem Betragsfeld lösten keine Rückfrage aus und
    zählten stillschweigend als 0. Jetzt rot markiert + im Dialog
    gelistet + bei Bestätigung auf 0/"0,00" gesetzt, analog zu
    Scheinen/Münzen. Bewusst KEINE Prüfung auf "keine Umschläge
    vorhanden" (0 Einträge ist ein gültiger Normalfall).
  - Kein neuer Test: Logik steckt in einer privaten State-Methode
    einer großen Seite ohne bestehende Widget-Test-Infrastruktur für
    Schritt 1; Extraktion wäre ein Nebenbei-Refactor.
- Run 459: "Heutige Abrechnung zurücksetzen (Test)"-Button aus dem
  UX-Audit (unwiderruflich, aber bislang für jede MA ohne PIN
  erreichbar) hinter den PIN-Admin-Bereich verschoben:
  - einstellungen_seite.dart: Button ist jetzt Teil der
    `if (_devAufgeklappt) ...`-Liste in der Admin-Card statt
    freistehend neben "App neu laden". Funktion/Bestätigungsdialog
    unverändert, nur die Sichtbarkeit geändert.
- Run 458: Neuer Unit-Test für UpdateReloadGuard (reine Testabdeckung,
  kein App-Verhalten geändert):
  - test/services/update_reload_guard_test.dart (neu): prüft
    istAufSichererSeite (true auf Kinoauswahl/Startmenü, false auf
    einer Abrechnungs-Seite) sowie didPush/didPop/didReplace,
    insbesondere dass didPop auf previousRoute zurücksetzt statt auf
    die gerade gepoppte Route (genau das ist die Bedingung, mit der
    UpdateLifecycleWatcher einen Auto-Reload nicht mitten in der
    Abrechnung auslöst). Kein Widget-Pumping/Hive nötig, da die
    Klasse rein synchron ohne I/O arbeitet.
- Run 457: Verlauf zeigte "Noch nicht gesendet" trotz erfolgreichem
  Versand (Paco-Testfund 2026-09-18, Dev-Modus mit automatischem
  "testdaten HH:mm"-Zeitstempel im Kommentarfeld):
  - tagesabschluss_schritt3_seite.dart: _aktualisiereAbschlussVorschau()
    zog bei jedem Neuaufbau (z. B. jede Kommentaränderung, oder der
    automatische Testdaten-Zeitstempel-Refresh kurz vor dem Senden in
    _aktualisiereTestdatenZeitstempelVorVersand()) einen frischen
    DateTime.now()-Wert als createdAt der Abrechnung. Der Auto-Save
    persistiert den Verlaufseintrag aber nur einmal, mit dem createdAt
    vom allerersten Seitenaufbau. Driftete createdAt danach weiter,
    fand markiereAlsGesendet() (lokaler_speicher.dart, exakter
    createdAt-Abgleich) beim Senden keinen passenden Verlaufseintrag
    mehr und setzte gesendetAm nie — der Eintrag blieb trotz
    erfolgreichem Versand an Flurbocash dauerhaft auf "Noch nicht
    gesendet" stehen. Fix: neues Feld _erstellungszeitpunkt wird genau
    einmal beim Aufbau des State-Objekts gesetzt und danach für jedes
    _aktualisiereAbschlussVorschau() wiederverwendet statt bei jedem
    Aufruf neu DateTime.now() zu ziehen.
- Run 456: Neuer Widget-Test für die Sende-Orchestrierung in
  tagesabschluss_schritt3_seite.dart (_doApiUpload()) — reine
  Testabdeckung, kein App-Verhalten geändert:
  - test/pages/tagesabschluss_schritt3_seite_test.dart (neu): drei
    Szenarien als Regressionsschutz für frühere Produktiv-Bugs an
    genau dieser Stelle — Erfolgsfall, Netzwerkfehler-Fall (Run 448:
    Netzwerkfehler wurde früher fälschlich als "gesendet" verbucht)
    und lokaler-Merker-Fehler-Fall (Run 450/451: QuotaExceededError
    beim lokalen Speichern maskierte einen erfolgreichen Versand als
    Fehlschlag).
  - tagesabschluss_schritt3_seite.dart: da ApiUploadService.upload()
    direkt die statischen http.post/http.put-Funktionen aufruft und
    der echte Auto-Save/lokale Sende-Merker via LokalerSpeicher in
    echte Hive-Boxen schreibt, war beides ohne Test-Einstiegspunkt
    nicht simulierbar (ein Testversuch mit echtem Hive blockierte
    real 10 Minuten in tearDown). Drei neue, im Normalbetrieb immer
    `null`e Konstruktor-Parameter (uploadUeberschreibung,
    lokalerSendeMerkerUeberschreibung, autoSaveUeberschreibung)
    erlauben es Tests, diese drei Aufrufe gezielt zu ersetzen; der
    lokale-Sende-Merker-Block wurde dafür unverändert in eine eigene
    Methode _speichereLokalenSendeMerker() ausgelagert. Für echte
    Nutzer:innen ändert sich nichts (Parameter bleiben immer `null`).
- Run 455: Testdaten-Zeitstempel wird jetzt auch im Entwurf
  gespeichert (Paco-Testfund: nach dem Senden zurück zu Schritt 2 und
  wieder zu Schritt 3 zeigte das Anmerkungsfeld wieder die alte
  Öffnungszeit statt der gerade gesendeten Uhrzeit — der eigentliche
  Versand an Flurbocash war zu diesem Zeitpunkt bereits korrekt mit
  der Sendezeit raus, nur die spätere Anzeige beim Wiederkehren auf
  die Seite war betroffen):
  - tagesabschluss_schritt3_seite.dart:
    _aktualisiereTestdatenZeitstempelVorVersand() (Run 453/453a) rief
    nach dem Aktualisieren des Zeitstempels nie
    _speichereAnmerkungEntwurf() auf — der neue Zeitstempel landete
    nur im Arbeitsspeicher der Seite, nicht im lokalen Entwurf. Baut
    die Seite danach neu auf (z. B. Schritt 2 → Schritt 3), lud
    _ladeAnmerkungEntwurf() den alten, gespeicherten Zeitstempel
    wieder ein. Fix: Methode ruft jetzt zusätzlich
    _speichereAnmerkungEntwurf() auf.
- Run 454d: Kacheltitel auf "evtl. Entnahme Wechselgeldkasse"
  geändert (Paco-Edit direkt in der Datei, hier nur übernommen/
  committet).
- Run 454c: Kachel "Entnahme Wechselgeldkasse" einklappbar gemacht
  (Paco-Wunsch: seltener Sonderfall soll nicht zu viel Prominenz
  bekommen):
  - schritt1_wechselgeld_entnahme_section.dart: gleiches
    Einklappbar-Muster wie die anderen Schritt-1-Kacheln (Card +
    InkWell-Header mit Titel/Betragsvorschau/Pfeil-Icon, Inhalt nur
    sichtbar wenn aufgeklappt).
  - tagesabschluss_schritt1_seite.dart: neuer State
    _wechselgeldEntnahmeAufgeklappt, Default zugeklappt. Klappt
    automatisch auf, wenn ein Entwurf mit bereits gesetztem Betrag
    geladen wird, beim Zurücksetzen wieder zugeklappt, klappt bei
    einem Validierungsfehler (Betrag ohne Grund o.ä.) automatisch
    auf, bevor das betroffene Feld fokussiert wird (sonst wäre das
    Feld im zugeklappten Zustand gar nicht gebaut).
- Run 454b: Hilfetext-Korrektur zu Run 454/454a:
  - schritt1_wechselgeld_entnahme_section.dart: Hilfetext auf
    Text.rich(TextSpan(...)) umgestellt, damit der letzte Satz
    ("Wichtig: ...") fett und in Kino-Rot (AppFarben.appBarRot)
    hervorgehoben werden kann — reine Formatierung, kein
    Textwechsel.
- Run 454a: Testfeedback-Korrektur zu Run 454:
  - schritt1_wechselgeld_entnahme_section.dart: Hilfetext deutlich
    gekürzt (kein Beispielbetrag mehr, dafür Hinweis auf eine
    sichtbare Notiz in der Wechselgeldkasse).
  - schritt1_uebersicht_section.dart / verlauf_detail_seite.dart:
    Zeile "Entnahme Wechselgeldkasse" steht jetzt VOR "Wechselgeld"
    statt danach (Paco-Feedback: intuitiver in Rechenreihenfolge
    Kassenbestand → Entnahme → Wechselgeld → Barumsatz bereinigt).
  - Kein Code-Fix für den separat gemeldeten "Noch nicht gesendet"-
    Befund: Ursache liegt vermutlich in
    _aktualisiereTestdatenZeitstempelVorVersand() (schritt3_seite.dart),
    die im Dev-Modus kurz vor dem Versand _abschlussVorschau mit
    einem neuen createdAt neu aufbaut, nachdem der Auto-Save schon
    mit dem alten createdAt gespeichert hat — markiereAlsGesendet()
    findet dadurch keinen passenden Eintrag mehr. Unabhängig von
    Run 454, nicht in diesem Sub-Run behoben (siehe Bericht).
- Run 454: Entnahme aus der Wechselgeldkasse (z. B. Rollengeld-
  Vorschuss, wird am Folgetag zurückgelegt) kann jetzt in Schritt 1
  erfasst werden, ohne dass ein fälschlicher Fehlbetrag entsteht:
  - tagesabschluss_berechnung.dart: barumsatzBereinigtCent() bekommt
    neuen optionalen Parameter wechselgeldEntnahmeCent (Default 0),
    wird vor dem Sollwert-Abzug zum Kassenbestand addiert.
  - tagesabschluss_finalisieren_usecase.dart: neue Eingabefelder
    wechselgeldEntnahmeCent/-Grund, Validierung (Betrag und Grund
    müssen zusammen gesetzt oder beide leer sein, Betrag nicht
    negativ).
  - tagesabschluss_final.dart: neue optionale Felder
    wechselgeldEntnahmeCent/-Grund inkl. JSON (mit Grund-Text,
    anders als bei Umschlägen — deren Bezeichnung beim Speichern
    verlorengeht).
  - Neue Datei schritt1_wechselgeld_entnahme_section.dart: schlanke
    Eingabe-Card (Betrag + Pflicht-Grund) in Schritt 1, direkt über
    der Zusammenfassung.
  - schritt1_uebersicht_section.dart / schritt1_zusammenfassung.dart:
    neue Zeile "Entnahme Wechselgeldkasse" in der Zusammenfassung,
    nur sichtbar wenn ein Betrag gesetzt ist.
  - tagesabschluss_schritt1_seite.dart: neuer State (Controller,
    Persistenz im Entwurf via AbrechnungSpeicher, Reset bei
    "Eingaben löschen"), Validierungs-Gate vor "Weiter zu Schritt 2"
    (Betrag ohne Grund bzw. umgekehrt wird blockiert, Feld rot
    markiert + fokussiert).
  - tagesabschluss_schritt2_seite.dart, tagesabschluss_schritt3_seite.dart,
    main.dart: neue Felder durch die Argumente-Kette
    Schritt1 → Schritt2 → Schritt3 → Finalisieren-Usecase gereicht.
  - verlauf_detail_seite.dart: neue Zeile im Verlauf (Betrag + Grund).
  - Bewusst NICHT in api_upload_service.dart aufgenommen (Paco-
    Entscheidung: für Flurbocash/Buchhaltung uninteressant).
  - Tests ergänzt: tagesabschluss_berechnung_test.dart,
    tagesabschluss_finalisieren_usecase_test.dart.
  - Vor diesem Run Git-Tag `v0.9.104-r453a` als Rückkehrpunkt gesetzt
    (Paco-Wunsch, lauffähiger Stand vor der Änderung).
- Run 453a: Korrektur zu Run 453 (Paco-Testfeedback: T2/T3 schlugen
  fehl, Zeitstempel blieb weiterhin auf Öffnungszeit stehen, auch bei
  Flurbocash kam die Öffnungszeit an):
  - tagesabschluss_schritt3_seite.dart: RegExp
    `_testdatenZeitstempelMuster` erkannte den erzeugten Zeitstempel
    nie, da `DateFormat("EEE", 'de_DE')` den Wochentag MIT Punkt
    liefert (z. B. "Fr.", 3 Zeichen) — die RegExp erwartete aber genau
    2 Zeichen ohne Satzzeichen (`\w{2}`). Dadurch griff die Ersetzung
    in `_aktualisiereTestdatenZeitstempelVorVersand()` nie. Muster auf
    `[A-Za-zÄÖÜäöüß]+\.?` für den Wochentag korrigiert, mit Dart-
    Testskript gegen den tatsächlichen DateFormat-Output verifiziert.
- Run 453: Testdaten-Zeitstempel im Dev-Modus wird beim tatsächlichen
  Versand aktualisiert (Paco-Testfund: das Anmerkungsfeld wurde im
  Dev-Modus beim Öffnen der Seite mit "testdaten <Zeitpunkt>" befüllt,
  der Zeitstempel zeigte danach aber dauerhaft die Öffnungszeit statt
  der tatsächlichen Sendezeit):
  - tagesabschluss_schritt3_seite.dart: neue Methode
    `_aktualisiereTestdatenZeitstempelVorVersand()`, ersetzt per RegExp
    nur den bekannten Zeitstempel-Präfix direkt vor dem eigentlichen
    Versand (nach der Sende-Bestätigung, vor `_doApiUpload()`/der
    lokalen Sendebestätigung) — evtl. manuell angehängter Text bleibt
    dabei erhalten.
- Run 452: Trinkgeld-Erkennung beim Belegscan (neue Terminals erlauben
  Trinkgeld-Eingabe per Karte, taucht als eigener Posten auf dem
  Kassenschnitt auf, z. B. "Trinkgeld" oder "Tip"):
  - beleg_scan_service.dart: KI-Prompt um `trinkgeld_cent` erweitert,
    inkl. Regel, dass Trinkgeld-Varianten (Trinkgeld, Tip, Tips,
    Trinkgeld gesamt, Gratuity) erkannt, aber nie als
    `zahlungsarten`-Zeile ausgegeben werden und nie in
    `gesamt_betrag_cent` oder den `hinweis`-Summenabgleich einfließen.
  - beleg_scan_ergebnis.dart: `BelegScanErgebnis` um `trinkgeldCent`
    ergänzt, getrennt von `zahlungsarten`/`gesamtBetragCent` gehalten.
  - beleg_scan_bestaetigen_dialog.dart: neue, rein informative Zeile
    "Trinkgeld" unterhalb von "Gesamt laut Beleg" — nur sichtbar wenn
    ein Betrag > 0 erkannt wurde. Fließt nicht in Schritt 2, die
    Zahlungsarten-Tabelle oder den Flurbocash-Upload ein (bewusste
    Scope-Entscheidung: reine Anzeige, siehe Paco-Rückfrage im Run-Chat).
  - Run 451: Belegfoto-Kompression im Verlauf + Verlauf-Aufbewahrung
  auf 10 Tage begrenzt (Paco-Entscheidung 2026-09-17, Fortsetzung
  der Root-Cause-Analyse zu Run 450 — unkomprimierte, unbegrenzt
  archivierte Belegfotos in Hive/IndexedDB als plausibler Mitgrund
  für Speicherdruck auf dem Gerät):
  - Neu: `lib/utils/beleg_foto_komprimierung.dart`
    (`BelegFotoKomprimierung.komprimiereFuerVerlauf()`) — verkleinert
    ein Base64-Foto auf max. 1000px Kantenlänge und re-encoded es als
    JPEG (Qualität 70), nur wenn das Ergebnis tatsächlich kleiner ist
    als das Original (Fallback: Original unverändert). Nutzt das neu
    hinzugefügte Package `image: ^4.10.1` (pure Dart, funktioniert
    identisch auf Web/iOS/Android, keine Plattform-Channels nötig).
  - lokaler_speicher.dart: `speichereFinalenTagesabschluss()` und
    `ersetzeFinalenTagesabschluss()` komprimieren die Belegfotos ab
    sofort NUR für die lokale Verlaufs-Ablage
    (`_tagesabschlussJsonFuerVerlauf()`) — der an
    `ApiUploadService.upload()` übergebene Abschluss selbst bleibt
    unverändert in voller Auflösung, da Versand und Belegscan
    weiterhin die Original-Base64-Daten aus dem in-memory-Objekt
    lesen, nicht den in Hive gespeicherten (komprimierten) Wert.
    Ausdrücklicher Paco-Wunsch: Kompression darf den Versand/Scan
    nicht beeinträchtigen, nur die Verlaufs-Ablage.
  - lokaler_speicher.dart: neue Aufbewahrungsgrenze
    (`_ohneAbgelaufeneBestaetigteEintraege()`, 10 Tage) in
    `speichereFinalenTagesabschluss()`, `ersetzeFinalenTagesabschluss()`
    und `markiereAlsGesendet()` — ein Tagesabschluss-Eintrag wird nur
    gelöscht, wenn er ÄLTER als 10 Tage UND bereits bestätigt an
    Flurbocash gesendet ist (`gesendetAm` gesetzt). Ein noch nicht
    bestätigter Versand (roter Warn-Haken, Run 448) bleibt unabhängig
    vom Alter erhalten, bis er bestätigt ist — explizite
    Paco-Entscheidung nach Rückfrage, um keine Buchungsdaten eines
    offenen Versands zu verlieren.
  - Bestehende, bereits gespeicherte Alt-Einträge werden von der
    Kompression nicht rückwirkend erfasst (nur ab jetzt neu
    gespeicherte/ersetzte Einträge) — durch die 10-Tage-Grenze werden
    ältere, bereits bestätigte Alt-Einträge aber ohnehin bei der
    nächsten Speicherung entfernt.
  - Neue Tests: test/utils/beleg_foto_komprimierung_test.dart (4
    Tests: Verkleinerung, tatsächliche Größenreduktion, Fallback bei
    ungültiger Eingabe, kein unnötiges Vergrößern kleiner Fotos) und
    test/storage/lokaler_speicher_test.dart (4 neue Tests: Kompression
    beim Speichern + 3 Retention-Fälle: bestätigt+alt→gelöscht,
    unbestätigt+alt→erhalten, bestätigt+jung→erhalten).

- Run 450: Root-Cause-Fix "erfolgreicher Versand wird durch lokalen
  Schreibfehler fälschlich als fehlgeschlagen gemeldet" (Paco-
  Testfund 2026-09-16: MA sah "Versand fehlgeschlagen" mit
  QuotaExceededError beim Schreiben von
  "flutter.sende_bestaetigung_kino_01", obwohl die Abrechnung laut
  Flurbocash-Prüfung tatsächlich angekommen war — dadurch vermutlich
  auch der gemeldete Doppel-Versand):
  - tagesabschluss_schritt3_seite.dart, `_doApiUpload()`: Der
    erfolgreiche Netzwerk-Upload (`ApiUploadService.upload()`) und
    die anschließenden rein lokalen Bestätigungs-Merker
    (`LokalerSpeicher.speichereSendeBestaetigung()`,
    `markiereAlsGesendet()`, `loescheVersandNichtBestaetigt()`) lagen
    bisher im selben try/catch. Warf der lokale Merker eine Exception
    (z. B. QuotaExceededError bei vollem Browser-Speicher), landete
    der Code im "Versand nicht bestätigt"-Zweig, obwohl der Versand
    an Flurbocash bereits erfolgreich war. Die lokalen Merker-Aufrufe
    laufen jetzt in einem eigenen try/catch, der bei Fehlschlag nur
    loggt (`debugPrint`) — die MA sieht bei erfolgreichem Upload
    immer "Abrechnung gesendet", unabhängig davon, ob der lokale
    Merker klappt.
  - verlauf_detail_seite.dart, `_erneuthSenden()`: identischer Fix
    für den "Erneut senden"-Pfad aus dem Verlauf.
  - Root-Cause-Analyse (verifiziert, nicht vermutet): Verlaufsdaten
    inkl. Belegfotos liegen in Hive/IndexedDB
    (`storage_backend_js.dart`, eigenes, größeres Kontingent),
    der fehlgeschlagene Schreibvorgang dagegen in SharedPreferences/
    localStorage (`shared_preferences_web`, kleines, festes
    Kontingent) — technisch getrennt, ziehen aber aus demselben
    Geräte-Speicherbudget. Führte zusammen mit Run 451 zur
    Belegfoto-Kompression und Verlaufs-Aufbewahrungsgrenze.

- Run 449a2: TODO.md, Abschnitt "App-Update / PWA": neuer Punkt
  "App-Shell offline-fähig machen" mit niedriger Priorität
  eingetragen — dokumentiert das Offline-Thema aus der Run-449a-
  Diagnose (Flutter cacht seit 3.44.5 nicht mehr automatisch) inkl.
  einer für Yannick verständlichen Erklärung und Pacos Begründung, warum
  das aktuell keine hohe Priorität hat (alle beteiligten Systeme sowie
  die Ticketleser-Funktion derselben Smartphones brauchen ohnehin
  durchgehend Netz). Reine Doku-Änderung, kein App-Code betroffen.

- Run 449a: Testfeedback Paco zu Run 448/449 (Flugmodus-Test auf dem
  iPhone), 3 Korrekturen:
  - tagesabschluss_schritt3_seite.dart + verlauf_detail_seite.dart:
    Popup-Text für den nicht unterscheidbaren CORS-/Netzwerk-Fall
    war "zu kryptisch für MA" (sprach von "Antwort des Servers" und
    "nicht sicher unterscheidbar") — auf einfache Sprache
    umformuliert ("vermutlich keine Internetverbindung ... Eingaben
    sind gespeichert ... bitte später erneut senden"). Der
    Fehlschlag-Text zeigt die technische Fehlermeldung jetzt explizit
    als "(fürs Büro)" gekennzeichnet, nicht mehr direkt als erste
    Information.
  - tagesabschluss_schritt3_seite.dart: Bug behoben — der rote
    Warn-Haken (Run 448) ging beim erneuten Öffnen von "Übertrag auf
    Umschlag" verloren (wieder grauer Haken), weil _uploadVersucht
    reiner Session-State war und bei einer neuen Seiteninstanz wieder
    auf false startete, obwohl das Startmenü (liest den persistierten
    Status) weiterhin korrekt Rot zeigte. _initialisierenAsync() liest
    jetzt zusätzlich LokalerSpeicher.ladeVersandNichtBestaetigtDatum()
    und stellt _uploadVersucht bei Treffer wieder her — analog zur
    bereits bestehenden Signatur-Wiederherstellung für
    _abrechnungGesendet.
  - kurzeinstieg_seite.dart, Kachel "Die App": letzter Satz des ersten
    Absatzes ("Das dauert jetzt ein paar Sekunden...") auf Pacos
    Hinweis wieder entfernt — Dopplung, das Fotografieren wird weiter
    unten in der Hilfe bereits erklärt.

  Nicht umgesetzt, da eigenständiges, größeres Thema: Paco fragte, ob
  die App auch im Flugmodus (bis zum eigentlichen Sende-Schritt)
  starten/nutzbar sein sollte. Verifiziert (siehe Memory
  project_sw_update_deprecated): Flutter 3.44.5 generiert nur noch
  einen Aufräum-Service-Worker ohne Caching/Fetch-Handler (Flutter hat
  das Standard-Offline-Caching bewusst abgeschafft, offizielles Issue
  flutter/flutter#156910) — die PWA hat deshalb aktuell grundsätzlich
  KEIN Offline-Caching mehr, nicht spezifisch für diese App kaputt.
  Echte Offline-Fähigkeit würde einen selbst geschriebenen Service
  Worker (App-Shell-Precaching) erfordern — eigener, separat zu
  planender Architektur-Run, hier nur dokumentiert, nicht begonnen.

- Run 449: Kleinere Textkorrekturen, kein Logik-Fokus:
  - kurzeinstieg_seite.dart, Kachel "Die App", erster Absatz: Text zur
    Kartenart-Aufschlüsselung auf Pacos aktuellen Wortlaut angepasst
    ("Kassenschnitte der Terminals ... aus Fiskalgründen nach
    Kartenart aufgeschlüsselt" statt "Kartenzahlungsbelege ... nach
    Kartenart einzeln aufgeschlüsselt an die Buchhaltung gesendet"),
    Satzzeichen-Korrektur (Gedankenstrich vor "das erspart..." durch
    Punkt + neuen Satz ersetzt: "Das dauert jetzt ein paar Sekunden,
    erspart uns und der Buchhaltung eine Menge neue Tipperei.").
  - kurzeinstieg_seite.dart: Versionsstring (AppVersion.text) jetzt
    auch ganz unten auf der Hilfe-Seite zentriert, gleicher Stil wie
    im Startmenü (fehlte dort bisher komplett).

- Run 448: Root-Cause-Fix für Memory "Sendefehler als gesendet
  verbucht" — von Paco live per Flugmodus-Test auf dem iPhone
  reproduziert und bestätigt: `ApiUploadService.isCorsArtFehler()`
  (api_upload_service.dart:465) erkennt die generischen Browser-
  Fehlertexte ("Failed to fetch" u. Ä.), die sowohl bei einem
  CORS-blockierten Request (Server hat geantwortet, Browser darf die
  Antwort nur nicht lesen) als auch bei komplett fehlendem Netz
  (Flugmodus, WLAN weg) auftreten — Browser unterscheiden das
  absichtlich nicht (Sicherheitsgrenze), von uns aus nicht feststellbar.
  Bisher wurde ein Treffer als "wahrscheinlich doch gesendet" behandelt
  (`_apiUploadErledigt = true`, `markiereAlsGesendet()`), wodurch ein
  im Flugmodus nie gesendeter Tagesabschluss dauerhaft als gesendet
  galt UND ein erneuter Sendeversuch danach blockiert war ("Du hast
  die Abrechnung bereits gesendet", obwohl nie etwas rausging).
  - `tagesabschluss_schritt3_seite.dart` (`_doApiUpload()`) und
    `verlauf_detail_seite.dart` (`_erneuthSenden()`): dieser Fall wird
    jetzt wie ein echter Fehlschlag behandelt — kein
    `_apiUploadErledigt`/`markiereAlsGesendet()` mehr, Popup-Titel
    einheitlich "Versand nicht bestätigt" mit ehrlichem Hinweistext
    (statt "Senden nicht sicher bestätigt" ohne Hinweis auf nötigen
    erneuten Versand). Bewusster Trade-off: dadurch im (heute laut
    Memory seltenen) echten CORS-Fall ein möglicher Doppel-Eintrag bei
    Flurbocash statt wie bisher ein möglicherweise nie ankommender,
    aber als erledigt markierter Tagesabschluss.
  - `verlauf_detail_seite.dart`: echter Fehlschlag beim erneuten Senden
    zeigt jetzt ebenfalls ein Popup statt SnackBar (Konsistenz mit
    Schritt 3).
  - `lokaler_speicher.dart`: neues Feld-Trio
    `markiereVersandNichtBestaetigt`/`loescheVersandNichtBestaetigt`/
    `ladeVersandNichtBestaetigtDatum` (SharedPreferences, pro Kino +
    logisches Datum) als Gegenstück zu `speichereSendeBestaetigung` —
    plus 4 neue Tests in `lokaler_speicher_test.dart`. Wird beim
    "Heutige Abrechnung zurücksetzen"-Admin-Reset in
    `einstellungen_seite.dart` mit geleert.
  - Haken/Status-Icon (`tagesabschluss_schritt3_seite.dart` Senden-
    Button UND `startmenue_seite.dart` "Kassenabrechnung"-Button, dort
    neu): grün (bestätigt gesendet) / rot mit Warn-Icon (Paco-Wunsch:
    "knallrot" — versucht, nicht bestätigt) / kein bzw. helles Grau-
    Icon (nie versucht). Die dunkelgraue Zwischenstufe aus Run 447
    entfällt zugunsten von Rot, da es jetzt nur noch zwei inhaltliche
    Zustände gibt (bestätigt / nicht bestätigt).

- Run 447: Zugang zur Stückelung bei fehlgeschlagenem Flurbocash-
  Versand gelockert + Erinnerungs-Popups statt SnackBar; Wechselgeld-
  prüf-Seite leert sich jetzt auch bei eigenständigem Aufruf ab 18 Uhr:
  - `tagesabschluss_schritt3_seite.dart`: neuer Session-Status
    `_uploadVersucht` (true bei jedem Sendeversuch, unabhängig vom
    Ergebnis — anders als `_abrechnungGesendet`/`_apiUploadErledigt`,
    die bei einem echten Fehlschlag unverändert `false` bleiben und
    damit nicht von "nie versucht" zu unterscheiden waren). Der Button
    "Stückelung (4/4)" blockiert jetzt nur noch, wenn WIRKLICH nie
    versucht wurde zu senden; wurde versucht, aber nicht erfolgreich
    bestätigt, öffnet sich stattdessen ein Popup ("Versand nicht
    bestätigt … bitte später erneut versuchen") und führt danach
    trotzdem weiter zu Schritt 4.
  - Derselbe echte Fehlschlag beim Senden zeigt jetzt ebenfalls ein
    Popup statt nur einer SnackBar (analog zu Erfolg/CORS-Fallback aus
    Run 437), damit er nicht übersehen wird.
  - Haken neben "Abrechnung an Büro senden": grün bei bestätigtem
    Erfolg, sonst dunkleres Grau (`AppFarben.nichtGesendetBadgeHinter
    grund`) wenn immerhin versucht wurde, helleres Grau wenn nie
    versucht — bewusst kein Orange (Orange ist im Projekt als
    Führungsfarbe für Bedienelemente reserviert, siehe
    `app_farben.dart`, nicht als Warnfarbe).
  - `stueckelung_vorschlag_seite.dart`: neues Feld
    `versandNichtBestaetigt` in `StueckelungVorschlagArgumente`. Beim
    Verlassen der Seite ("… fertig.") erscheint in diesem Fall
    zusätzlich noch einmal dasselbe Erinnerungs-Popup, bevor es zurück
    zur Startseite geht — Paco-Wunsch: soll wirklich nicht übersehen
    werden.
  - `wechselgeld_pruefen_seite.dart`: neuer Getter `_istAbendZeit`
    (`DateTime.now().hour >= 18`). Ein Morgen-Entwurf ohne
    "abend"-Markierung wird jetzt nicht mehr nur beim Aufruf über den
    Tagesabschluss-Flow verworfen, sondern auch bei einem
    eigenständigen Aufruf dieser Seite ab 18 Uhr. Beim Speichern wird
    "herkunft" konsequent ebenfalls schon ab 18 Uhr als "abend"
    vermerkt (nicht nur bei `ausTagesabrechnung`), damit eine frisch
    abends eigenständig eingegebene Zählung beim nächsten Öffnen nicht
    fälschlich wieder als alter Morgen-Entwurf erkannt und gelöscht
    wird.
  - Bewusste Einschränkung: `_uploadVersucht` ist reiner Session-
    Status, nicht persistiert — nach einem Neuaufbau der Seite (z. B.
    Reload) gilt wieder "nie versucht", bis in der neuen Sitzung
    erneut gesendet wurde.

- Run 446a2: Portugiesisch (🇵🇹 Português) im Flaggen-Sprachmenü
  der Hilfe-Seite ergänzt (inkl. übersetztem "Bald verfügbar"-
  Hinweis und Button "Entendi") — fehlte in der ursprünglichen
  Liste aus Run 443, Auslöser war Pacos Hinweis. Italienisch war
  entgegen Pacos Eindruck bereits vorhanden (Run 443), keine
  Änderung dort nötig.

- Run 446a: Der Bestätigungsbutton im "Bald verfügbar"-Dialog
  (Sprachauswahl, Run 445) ist jetzt ebenfalls je Sprache übersetzt
  ("Anladım", "Зрозуміло", "Entendido", "Capito", "समझ गया", "Got
  it", "Compris") statt immer "Verstanden" zu zeigen — bewusste
  Ausnahme von Pacos sonstiger Vorgabe, Buttons deutsch zu lassen,
  da dieser Button Teil desselben übersetzten Hinweistexts ist.

- Run 446: Bug-Fix in Schritt 2 — sobald ein zweiter EC-Beleg
  hinzugefügt wurde ("2+-Beleg-Modus"), verschwand für ALLE Belege
  (auch den ersten) der Button, mit dem sich die Kartenarten-Zeilen
  manuell in den Bearbeitungsmodus schalten lassen
  (`zeigeKartenartenEditButton` war hart auf
  `_ecBelegController.length <= 1` gesetzt, eine Altlast aus der
  Zeit vor dem 2+-Beleg-Modus, siehe Run 341). Damit ließen sich
  Kartenarten und Beträge für zusätzliche Belege ohne Scan gar
  nicht mehr eintragen — jetzt immer sichtbar, unabhängig von der
  Belegzahl. Zusätzlich Umbenennung auf Pacos Wunsch: "Weiteren
  Beleg hinzufügen" heißt jetzt überall "Weiteren Kassenschnitt
  hinzufügen" (Button in `schritt2_ec_belege_kachel_section.dart`,
  Link in `tagesabschluss_schritt2_seite.dart`, sowie die
  zitierende Stelle im Hilfe-Text in `kurzeinstieg_seite.dart`).

- Run 445: Zwei Ergänzungen an der Hilfe-Seite
  (`kurzeinstieg_seite.dart`). Erstens: Der "Bald verfügbar"-Hinweis
  im Sprachauswahl-Sheet (Run 443) ist jetzt je Sprache übersetzt
  (`_Sprache` hat jetzt `hinweisTitel`/`hinweisText`) statt immer
  auf Deutsch angezeigt zu werden — Übersetzungen sind nicht
  muttersprachlich geprüft. Zweitens: Die Hilfe-Seite nutzt jetzt
  `TagesabschlussScaffold` statt eines einfachen `Scaffold` und
  bekommt dadurch automatisch den bestehenden `HausButton` im
  Footer (gleiche Komponente wie auf den Abrechnungsseiten) —
  vorher gab es keinen direkten Weg zurück zur Startseite außer
  dem normalen Zurück-Pfeil.

- Run 444: EC-Beleg-Sub-Kacheln (Schritt 2, 2+-Beleg-Modus,
  `schritt2_ec_beleg_sub_kacheln.dart`) zeigen den Titel "Beleg N"
  jetzt immer, auch nach erfolgreichem Scan (vorher wechselte der
  Titel dann komplett zu "Terminal: <ID>" und die Nummer verschwand
  — dadurch war auf einen Blick schwer zu erkennen, ob alle Belege
  durchnummeriert vorhanden sind). Nach Scan zusätzlich "· Terminal:
  <ID>" angehängt. Neue dezente Erfolgs-Markierung für vollständig
  erfasste Belege (Betrag vorhanden + lesbare Terminal-ID, keine
  Fehlermarkierung): kleines grünes Häkchen vor dem Titel plus
  leicht grünlicher statt grauer Kartenrand — Hintergrundfarbe
  unverändert, bewusst kein aufdringliches Signal. Auslöser: Pacos
  Wunsch nach besserer Vollständigkeits-Übersicht ohne den Fokus
  komplett auf die Erfolgsmarkierung zu lenken.

- Run 443a: Sprachauswahl-BottomSheet aus Run 443 zeigt jetzt oben
  zusätzlich die aktuell aktive Sprache (🇩🇪 Deutsch, mit grünem
  Häkchen und "Aktuell aktiv"-Untertitel, durch einen Trenner von
  den sieben Platzhalter-Sprachen abgesetzt) — bis eine echte
  Übersetzung existiert ist Deutsch die einzig tatsächlich
  verfügbare Sprache. Tap darauf schließt das Sheet nur, ohne
  "Bald verfügbar"-Dialog.

- Run 443: Flaggen-Sprachmenü auf der Hilfe-Seite eingebaut
  (`kurzeinstieg_seite.dart`) — Globus-Icon in der AppBar öffnet
  ein BottomSheet mit sieben Sprachen (Türkisch, Ukrainisch,
  Spanisch, Italienisch, Hindi, Englisch, Französisch), jeweils
  mit Flagge und Sprachname in eigener Schrift. Tap auf eine
  Sprache zeigt bisher nur den Hinweis "Bald verfügbar" (per
  `zeigeInfoDialog`) — reine UI-Vorbereitung, noch keine echte
  Übersetzung. Neuer TODO.md-Punkt unter Roadmap/Post-MVP für die
  eigentliche Übersetzungsarbeit.

- Run 442: Hinweis-Dialoge zu den Cent-Eingabefeldern auf der
  Bargeld-Seite (Schritt 1) ergänzt — betrifft "Münzgeld eingeben"
  (`schritt1_muenzen_lose_section.dart`) und "Sonstiges eingeben"
  (`schritt1_gruppen_orchestrierung.dart`, identischer Text an
  beiden Stellen). Vorher nur ein unkommentiertes Beispiel ("z.B.
  '340' für drei Euro und vierzig Cent"), jetzt zusätzlich explizit
  "ohne Komma – genau wie an den Kartenzahlungsterminals" sowie die
  Beruhigung, dass ein versehentlich getipptes Komma einfach
  ignoriert wird. Letzteres ist keine Vermutung: verifiziert über
  `FilteringTextInputFormatter.allow(RegExp('[0-9+]'))` in
  `betrag_cent_eingabefeld.dart` — Kommas werden dort bereits vor
  der Eingabe herausgefiltert, können also gar nicht erst im Feld
  landen. Auslöser: Pacos Frage, was bei einem versehentlichen
  Komma passiert.

- Run 441: Kommentarfeld ("Hinweis / Kommentar (optional)") von
  Schritt 2 nach Schritt 3 verschoben, dort jetzt direkt über dem
  "Abrechnung an Büro senden"-Button (Paco-Wunsch). Datei
  `schritt2_anmerkung_section.dart` nach
  `lib/pages/tagesabschluss_schritt3/sections/
  schritt3_anmerkung_section.dart` verschoben und Klasse in
  `Schritt3AnmerkungSection` umbenannt. Schritt 3 verwaltet das Feld
  jetzt komplett selbst (eigener State, Controller, FocusNode,
  Dev-Modus-Testdaten-Automatik — alles aus Schritt 2 hierher
  übernommen) und speichert Änderungen live in `_abschlussVorschau`,
  sodass sowohl der tatsächliche Versand als auch der bestehende
  "Gesendet"-Haken-Abgleich (Signatur-Vergleich) automatisch den
  jeweils aktuellen Kommentar berücksichtigen — ändert man den
  Kommentar nach dem Senden, verlangt die App wie bei anderen
  Feldern ein erneutes Senden. `TagesabschlussSchritt3Argumente.
  anmerkung` entfällt, Schritt 2 kennt das Feld nicht mehr.
  Neuer, eigener Zwischenspeicher `LokalerSpeicher.
  speichereSchritt3Entwurf/ladeSchritt3Entwurf/
  loescheSchritt3Entwurf` (Hive-Box `box_schritt3_entwuerfe`, in
  `main.dart` registriert; `_resetHeutigeAbrechnung()` in
  `einstellungen_seite.dart` räumt sie beim "Heutige Abrechnung
  zurücksetzen" mit auf) — analog zum bestehenden
  Schritt-2-Entwurf-Muster, damit ein noch nicht gesendeter
  Kommentar beim Verlassen von Schritt 3 nicht sofort verloren geht
  (bewusste Ausnahme von "keine neuen Speicher-Schlüssel ohne
  Grund", von Paco vorab abgesegnet). War ein eigener Branch/PR,
  unabhängig vom Hilfe-Ton-PR (Run 440er-Serie) entwickelt und lokal
  mit diesem zusammengeführt (Versionskonflikt 0.9.89 beim Merge
  aufgelöst).

- Run 440a5: Zwei Ergänzungen an kurzeinstieg_seite.dart nach Pacos
  Wunsch. Schritt 2: neuer Absatz am Ende verweist auf den
  "manuell eingeben"-Link links neben dem Foto-Button, falls das
  Scannen mal nicht klappt (z. B. kein Internet). "Die App"-Kachel:
  neuer dritter Absatz als allgemeine Beruhigung für den Fall, dass
  wirklich mal gar nichts klappen will ("Nichts geht dabei kaputt
  oder verloren … meldet euch einfach im Büro") — Formulierung ist
  Claudes eigener Vorschlag auf Pacos ausdrücklichen Wunsch hin
  ("Schlag was vor"), noch nicht von Paco final abgenommen.

- Run 440a4: Hilfe-Button auf der Startseite (startmenue_seite.dart)
  zeigt jetzt volles Rot statt der gedämpften 50%-Variante
  (appBarRotGedaempft entfernt, fällt jetzt auf den App-weiten
  ElevatedButton-Standard zurück, genau wie "Wechselgeld prüfen" und
  "Getränke auffüllen") — Auslöser: Paco empfand den Button als zu
  blass. Einstellungen/Verlauf bleiben bewusst unverändert gedämpft,
  das war nicht Teil der Anweisung. Weitere Textkorrekturen an
  kurzeinstieg_seite.dart: Schritt 2 fasst die beiden Foto-Sätze zu
  einem zusammen ("scharf und deutlich ist und wenn das der Fall
  ist, bestätigt das Foto"); Schritt 3 behält jetzt wieder den Satz
  "Das Ausfüllen des Abrechnungsumschlages wird weiterhin
  beibehalten" (in Run 440a3 versehentlich mitentfernt statt nur den
  zweiten Satz zu ersetzen) und der zweite Absatz ist jetzt aktiv
  formuliert ("müsst ihr die Abrechnung ans Büro senden" statt "ist
  es wichtig, dass … gesendet wird"). Funktional größere Änderung:
  Der Titel der gerade geöffneten Kachel bleibt jetzt oben fixiert
  sichtbar, sobald er beim Scrollen sonst aus dem Bildschirm
  wandern würde (neues `_KachelKopf`-Widget aus `_KlappAbschnitt`
  extrahiert und für einen fixierten Overlay-Balken wiederverwendet;
  `ScrollController` + Scroll-Listener vergleicht die
  Bildschirmposition des echten Kachel-Kopfes mit der des
  Scroll-Bereichs). Kein neues Package nötig, rein mit Flutter-
  Bordmitteln (Stack + Positioned) umgesetzt.

- Run 440a3: Weitere Hilfe-Seiten-Korrekturen nach Pacos Review.
  Schritt 1: Reihenfolge um den Kupfermünzen-Screenshot getauscht
  (Kupfermünzen-Absatz jetzt darüber, "Wenn ihr alles gezählt
  habt …" jetzt darunter). Schritt 2: "Dazu legt ihr die Belege …
  fotografiert jeden Beleg einzeln" (vorher Singular "den Beleg …
  fotografiert ihn", unpassend da mehrere Belege gemeint sind);
  "Für jeden weiteren Beleg tippt …" statt "Für weitere
  Kassenschnitt-Belege". Schritt 3: erster Absatz auf einen Satz
  reduziert ("Diese Seite zeigt die von der App errechneten
  Beträge an, die ihr einfach auf den Umschlag eintragt.", ersetzt
  zwei vorherige Sätze mit Überschneidung); zweiter Absatz in zwei
  Sätze aufgeteilt ("… ans Büro gesendet wird. Dazu tippt ihr auf
  den orangefarbenen Button.", vorher Doppelpunkt-Anschluss).
  Schritt 4: neuer dritter Absatz — optionaler Hinweis, nach der
  Abrechnung die Wechselgeldkasse gegenzuchecken (spiegelt den
  HelpButton-Text aus Run 440 auf wechselgeld_pruefen_seite.dart).
  Weitere Funktionen: kompletter Abschnitt jetzt in normaler
  Absatzschrift statt kursiv/grau (Fußnotenstil), damit er nicht
  mehr wie eine Randnotiz wirkt; Wechselgeld-prüfen-Bullet nennt
  jetzt konkret die zwei Anwendungsfälle (Frühschicht, Check nach
  Tagesabrechnung) statt "erklärt sich von selbst". Als Folge davon
  `_fussnotenStil` (jetzt ungenutzt) sowie der `stil`-Parameter von
  `_Absatz` entfernt (war nur noch nie mit einem anderen Wert als
  dem Default belegt) — reine Aufräumarbeit, durch die Stiländerung
  direkt notwendig geworden, keine eigenständige Änderung.

- Run 440a2: Weitere Korrekturen an der Hilfe-Seite nach Pacos
  Review von Run 440a. Hintergrund-Absatz in der "Die App"-Kachel
  entfernt (wiederholte Run 440a's ersten Absatz fast wörtlich,
  Steuer-/Finanzamt-Kontext hätte eher Druck aufgebaut statt Angst
  genommen). Erster Satz der Kachel direkter formuliert ("Die App
  soll euch … machen" statt "Der Hauptzweck der App ist, … zu
  machen") — passt jetzt zum direkten Anrede-Stil der übrigen
  Kacheln. In "0. Start" die vier Listenziffern fett gesetzt.
  Schritt-1-Sonstiges-Absatz umgestellt ("Eventuell vorhandene
  Umschläge … gebt ihr unter **Sonstiges** ein" statt "Unter
  Sonstiges gebt Ihr …"). Schritt-4-Text ergänzt: "der komplette,
  kurz vorher gezählte Stapel" statt nur "der komplette Stapel".
  Weitere-Funktionen-Bullet zu Getränke auffüllen erklärt jetzt,
  dass die Liste in Regal-Reihenfolge sortiert ist. Funktional neu:
  Jede Kachel scrollt beim Öffnen automatisch so, dass ihr Titel
  oben im sichtbaren Bereich steht (`_abschnittKeys` je Kachel +
  `Scrollable.ensureVisible` in `_umschalten()`), Auslöser war Pacos
  Wunsch nach besserer Orientierung beim Aufklappen langer Kacheln.

- Run 440a: Hilfe-Seite (`kurzeinstieg_seite.dart`) inhaltlich
  überarbeitet, zusätzlich zum Ton-Fix aus Run 440. Neue erste Kachel
  "Die App" (ohne Nummer, Index 0, alle Folgekacheln um eins nach
  hinten verschoben) erklärt Zweck und Hintergrund der App (neue
  Anforderung: Kartenzahlungsbelege künftig nach Kartenart
  aufgeschlüsselt an die Buchhaltung, das übernimmt die App per
  Beleg-Foto) sowie, dass die App größtenteils selbsterklärend ist
  und aktuell in der Testphase — Inhalt/Formulierung nach Pacos
  Vorlage, im Ton an die übrigen Kacheln angeglichen. Weitere
  Korrekturen laut Pacos Feedback: "Gutscheine" aus dem
  Sonstiges-Absatz (Schritt 1) entfernt (kam nur an dieser einen
  Stelle im Code vor); Kupfermünzen-Absatz erklärt jetzt den Zweck
  ("für die Stückelung des Bargelds für den Umschlag") statt nur
  "wird berücksichtigt"; Bargeld-zählen-Absatz nennt jetzt zusätzlich
  Kellnerportemonnaie (vereinheitlicht mit "0. Start", vorher
  "Kellnerbörse"), Personalgetränke bonieren und Produkte stunden;
  Umsätze-Absatz gestrafft ("Zunächst zieht ihr von allen
  Kartenterminals den Kassenschnitt."); "ans Büro gesendet" in
  Schritt 3 fett hervorgehoben; Übertrag-Absatz umformuliert ("Diese
  Seite zeigt an, was auf dem Umschlag einzutragen ist."); Stückelung
  ohne "stückelungsgerecht" und mit vereinfachtem Grün-Hinweis;
  Weitere-Funktionen-Bullet zu "Übertrag auf Umschlag" erklärt jetzt
  den Nutzen (Daten vor Abschluss noch mal prüfen, ohne erneut durch
  die Abrechnung swipen zu müssen). Kein Eingriff in die externe
  PDF-Anleitung — die ist dadurch jetzt an mehreren Stellen inhaltlich
  hinter der App-Hilfe zurück, Abgleich steht noch aus.

- Run 440: Ton der sechs Fragezeichen-Hilfetexte (`help_button.dart`-
  Einsätze in tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart, tagesabschluss_schritt3_seite.dart,
  stueckelung_vorschlag_seite.dart, wechselgeld_pruefen_seite.dart,
  getraenke_auffuellen_seite.dart) von Einzel-Anrede „du" auf Team-
  Anrede „ihr" umgestellt, damit sie zum bestehenden Ton der Hilfe-Seite
  (`kurzeinstieg_seite.dart`) und der externen PDF-Anleitung passen —
  Auslöser war Pacos erster /goal-Lauf zur Hilfe-Vereinheitlichung.
  Inhaltlich zusätzlich: Schritt-1-Text stellt jetzt korrekt klar, dass
  bei Scheinen/Rollen die Anzahl, bei losen Münzen/Sonstigem die
  Beträge einzutragen sind (vorher pauschal „Anzahl"). Schritt-2-Text
  weist jetzt auf die Beleg-Fotografierfunktion hin. Schritt-3-Text
  relativiert die Ursachenklärung bei Abweichungen mit „wenn möglich"
  statt sie als Pflichtschritt zu formulieren. Stückelungs- und
  Getränke-auffüllen-Texte wurden gekürzt (Detail zum Schein-Tausch
  bzw. Nachfüll-Erklärung entfernt, nach Pacos Einschätzung, dass das
  kaum genutzt/gebraucht wird bzw. selbsterklärend ist) — passend zu
  Pacos Wunsch, die Hilfe schlank zu halten und manche Details lieber
  entdecken zu lassen. Wechselgeld-Text jetzt als unverbindlicher,
  optionaler Gegencheck formuliert statt als Pflichtaufgabe.
  Zusätzlich der stets sichtbare Scan-Hinweistext in
  `schritt2_ec_belege_kachel_section.dart` („Beleg fehlt oder ist
  unlesbar? …") um den Hinweis ergänzt, dass ein unscharfes Foto
  einfach noch einmal aufgenommen werden kann, und ebenfalls auf
  „ihr"-Anrede umgestellt (vorher „Tippe"). Im
  Beleg-Scan-Bestätigungsdialog (`beleg_scan_bestaetigen_dialog.dart`)
  „du scannst" zu „ihr scannt" korrigiert. Kein Eingriff in
  `kurzeinstieg_seite.dart` oder die externe PDF-Anleitung nötig, da
  beide bereits die referenzierte „ihr"-Tonalität hatten.

- Run 439a2: Auf der Seite "Getränke auffüllen"
  (`getraenke_auffuellen_seite.dart`) sind die beiden Textlinks
  "nur benötigte anzeigen" / "alle anzeigen" und
  "Links-/Rechtshänder" jetzt als kompakte umrandete Buttons
  (`OutlinedButton`, abgerundet, schmales Padding) statt reiner
  Textlinks zu erkennen — die Unterstreichung der aktiven
  Händigkeits-Seite entfällt dabei, da diese Kennzeichnung als
  Fett-Text zusammen mit dem Button-Rahmen ausreicht.

- Run 439a: Drei Korrekturen zu Run 439 nach Pacos Testfeedback:
  (1) Es kann jetzt nur noch ein Abschnitt gleichzeitig offen sein —
  Öffnen eines anderen klappt den vorherigen automatisch zu
  (`KurzeinstiegSeite` jetzt StatefulWidget, `_KlappAbschnitt` von
  außen über `offen`/`onToggle` gesteuert statt eigenem State).
  (2) Titelzeile "Kassenabrechnung mit der Kassen-App" entfernt.
  (3) Neuer sechster Abschnitt "Weitere Funktionen" nach Schritt 4 mit
  der Erläuterung zu den Buttons Übertrag auf Umschlag, Wechselgeld
  prüfen und Getränke auffüllen — dieser Text stand bisher als
  Fußnote im Abschnitt "0. Start" und wurde dorthin verschoben statt
  dupliziert.

- Run 439: Die fünf Abschnitte der Hilfe-Seite (`kurzeinstieg_seite.dart`,
  0. Start, Schritt 1–4) sind jetzt einzeln auf-/zuklappbar (neues
  privates StatefulWidget `_KlappAbschnitt`, ersetzt das bisherige
  statische `_AbschnittUeberschrift`) und starten alle zugeklappt, damit
  man beim Öffnen sofort einen Überblick über alle Schritte hat statt
  einer langen Textwand. Screenshots und Texte selbst unverändert.

- Run 438: Hilfe-Seite (`kurzeinstieg_seite.dart`, hinter dem
  "Hilfe"-Button auf der Startseite) mit Pacos vollständiger Anleitung
  "Kassenabrechnung mit der Kassen-App" befüllt statt des bisherigen
  Platzhaltertexts ("Vorläufiger Hilfetext"). Enthält jetzt alle fünf
  Abschnitte (0. Start, Schritt 1–4) mit den zugehörigen Screenshots
  aus Pacos Anleitungs-PDF (8 Bilder, neu unter
  `assets/images/hilfe/`, in `pubspec.yaml` als Ordner eingetragen)
  sowie die Fußnote zu den Nice-to-have-Buttons (Übertrag auf
  Umschlag, Wechselgeld prüfen, Getränke auffüllen). Neue private
  Hilfswidgets `_AbschnittUeberschrift`, `_Screenshot` und `_Absatz`
  (Absatz mit `**Fett**`-Markdown-Auszeichnung) in derselben Datei.
  Verbesserungsvorschläge aus der vorherigen Session sind bewusst noch
  nicht eingearbeitet, folgen in einem späteren Run.

- Run 437: Sendebestätigung nach Flurbocash-Versand als Popup statt
  SnackBar (TODO.md-Punkt, jetzt in TODO_ERLEDIGT.md), ausgelöst durch
  Pacos Testfeedback zu Run 436. Betrifft `_doApiUpload()`
  (tagesabschluss_schritt3_seite.dart) und `_erneuthSenden()`
  (verlauf_detail_seite.dart), über den bereits vorhandenen
  `zeigeInfoDialog()`-Helfer (loeschen_dialog.dart). Zusätzlich der
  CORS-Fallback-Hinweis ("Empfang nicht bestätigbar") auf denselben
  Popup-Stil umgestellt, mit eigenem, vorsichtigerem Wortlaut ("Senden
  nicht sicher bestätigt") — Paco stufte diesen Zustand explizit als
  änderungsbedürftig ein. Echter Fehlschlag bleibt SnackBar.

- Run 436: Versand an Flurbocash in Schritt 3 wird jetzt abgewartet,
  bevor der "Was möchtest du als nächstes tun?"-Dialog erscheint
  (`tagesabschluss_schritt3_seite.dart`, `_zeigeAbschlussDialog()`,
  `_doApiUpload()` nicht mehr `.ignore()`t). Auslöser: Paco meldete,
  dass der Verlauf zweimal "noch nicht gesendet" zeigte, obwohl die
  Daten nachweislich korrekt bei Flurbocash lagen — und dass dieselbe
  Abrechnung (gleiche Werte, gleiche Beleg-Scans) doppelt bei
  Flurbocash auftauchte. Root-Cause-Diagnose: der Dialog bot sofort
  "Zurück zur Startseite" an, noch bevor
  `markiereAlsGesendet()`/`speichereSendeBestaetigung()` liefen. Beim
  Zurücknavigieren aufs Startmenü konnte u. a. der (mit Run 435
  entschärfte) automatische Update-Reload oder ein Schließen der Seite
  genau diesen Moment abschneiden — der Request war bei Flurbocash
  bereits angekommen und verarbeitet, lokal blieb `gesendetAm` aber
  dauerhaft `null`. Das verleitete dazu, dieselbe Abrechnung über
  "Erneut senden" im Verlauf ein zweites Mal zu schicken. Zusätzlich:
  bei einem echten Fehlschlag (kein CORS-Fallback) erscheint der "Was
  möchtest du als nächstes tun?"-Dialog jetzt nicht mehr — der hätte
  fälschlich "Zurück zur Startseite" angeboten, obwohl nichts gesendet
  wurde. Kein Änderung an `_erneuthSenden()`
  (`verlauf_detail_seite.dart`) nötig — dort war der Versand bereits
  awaited.

- Run 435: Update-Check nicht mehr per Dauer-Timer, sondern nur bei
  App-Start und beim Zurückkehren aus dem Hintergrund. Auslöser:
  Paco-Feedback nach der Diagnose zu "Verlauf zeigt fälschlich nicht
  gesendet" — die alte 20-Sekunden-Poll-Schleife
  (`sw_update_service_web.dart`, `initSwUpdateWatcher()`) konnte einen
  automatischen Seiten-Reload zu jeder Tageszeit auslösen, sobald
  irgendwann zuvor ein Update erkannt wurde UND die App gerade auf
  Kinoauswahl/Startmenü stand (`UpdateReloadGuard`) — auch abends
  mitten im Kassenabrechnungs-Ablauf, direkt nachdem man von Schritt 3
  zurück zum Startmenü navigiert. Neu: `sw_update_service_web.dart`
  bietet nur noch eine einmalige Prüfung
  (`pruefeUndWendeUpdateAnFallsBereit()`), aufgerufen von der neuen
  `lib/services/update_lifecycle_watcher.dart`
  (`UpdateLifecycleWatcher`, `WidgetsBindingObserver`) bei App-Start
  und bei jedem `AppLifecycleState.resumed`. Die eigentliche
  Update-Erkennung (`web/index.html`, `_checkForUpdate()`, max. 1x/Tag,
  ausgelöst bei `visibilitychange`) war bereits vorher korrekt
  gedrosselt und bleibt unverändert. Der bestehende "App neu
  laden"-Button in den Einstellungen (`reloadPage()`, unconditional)
  ist von dieser Änderung nicht betroffen.

- Run 434: Bestätigungsdialoge vor kritischen/destruktiven Aktionen
  ergänzt (6 von 7 Einzelstellen umgesetzt, Punkt 7 offen — siehe
  unten):
  1. Versand an Zentrale (tagesabschluss_schritt3_seite.dart,
     `_zeigeVersandBestaetigungsDialog()`): neuer Zusammenfassungs-
     dialog mit Gesamt SOLL/IST/Differenz VOR `_doApiUpload()`, mit
     Abbrechen/Senden. Nur bei Bestätigung wird tatsächlich gesendet.
  2. Kartendaten löschen (tagesabschluss_schritt2_seite.dart,
     `_loescheKartenDaten()`): gleicher Bestätigungsdialog-Aufbau wie
     beim Einzelbeleg-Löschen (schritt2_ec_beleg_sub_kacheln.dart).
  3. Kupfermünzen/-rollen entfernen (tagesabschluss_schritt1_seite.
     dart, `_entferneKupferLose()`/`_entferneKupferRollen()`):
     gleicher Bestätigungsdialog-Aufbau wie beim Umschlag-Löschen
     (schritt1_umschlaege_section.dart).
  4. "Jetzt senden"/"Erneut senden" (verlauf_detail_seite.dart,
     `_erneuthSenden()`): kurze Bestätigung ("Erneut senden?") über
     den zentralen `zeigeBestaetigungsDialog()`-Helfer, analog zu
     "Eintrag löschen" direkt darunter.
  5. Zweiter Umschlag ist jetzt anlegbar, sobald beim ersten die
     Bezeichnung gesetzt ist (statt erst ab Betrag > 0) —
     schritt1_umschlaege_section.dart, Bedingung des "Umschlag
     hinzufügen"-Buttons.
  6. "Ausgabe entfernen" bei Kino-Soll (schritt2_kino_soll_ausgaben_
     section.dart): gleicher Bestätigungsdialog-Aufbau wie bei den
     anderen Lösch-Aktionen.

  Punkt 7 (Verlassen-Dialog bei manueller Stückelungs-Verschiebung,
  stueckelung_vorschlag_seite.dart, analog zum Dialog in
  wechselgeld_pruefen_seite.dart:386-402) wurde NICHT umgesetzt:
  Die referenzierte Stelle in wechselgeld_pruefen_seite.dart ist kein
  "Verlassen mit ungespeicherten Änderungen?"-Dialog, sondern eine
  fachliche Prüfung ("Wechselgeld stimmt nicht" — Kassenbestand weicht
  vom Sollwert ab). stueckelung_vorschlag_seite.dart hat weder eine
  vergleichbare fachliche Prüfung noch persistiert die dortige manuelle
  Verschiebung (`_verschiebung`) irgendwohin — die Seite hat nur einen
  einzigen Ausgang (Button "Zurück zur Startseite", Zeile ~707) und
  kein PopScope/keine Zurück-Geste-Abfangung. Ein "ungespeicherte
  Änderungen"-Dialog hätte hier keine reale Grundlage. Nicht committet,
  wartet auf Rückmeldung von Paco.

- Run 433: Vorzeichen-Bug bei "Differenz im Anfangsbestand" behoben
  (tagesabschluss_schritt2_seite.dart, `_beiDifferenzAnfangsbestand
  Geaendert`). Ursache: Der Ziffern-Formatter des Feldes
  (betrag_cent_eingabefeld.dart) kennt kein Minuszeichen und entfernte
  es bei jeder echten Tastatur-Eingabe wieder aus der Anzeige, sobald
  nach dem ±-Toggle weitergetippt wurde — der intern gespeicherte und
  an Schritt 3 übergebene Wert blieb dabei zwar korrekt negativ, aber
  Anzeige und Wert liefen auseinander. Fix: Nach jeder Änderung wird
  die Anzeige, falls der Wert negativ ist, explizit aus
  `_differenzAnfangsbestandCent` (einzige Wahrheitsquelle) neu gesetzt
  — analog zum bereits bestehenden Vorgehen beim ±-Toggle selbst.
  Betrifft nur dieses Feld, keine Änderung an der geteilten
  Formatter-Logik in betrag_cent_eingabefeld.dart.

- Run 432: "+"-Additions-Chip auch bei "Kino SOLL"/"Gesamt SOLL" und
  "Bistro SOLL" (Schritt 2, tagesabschluss_schritt2_seite.dart)
  entfernt (`zeigeAdditionsButton: false` an den beiden
  `_baueEingabeZeile()`-Aufrufen), analog zu Run 431 (Ausgaben) und
  dem bereits zuvor so behandelten Feld "Differenz im
  Anfangsbestand". Reine Optik, keine Logikänderung — Additions-
  Syntax ("260+20") bleibt beim Tippen weiterhin möglich, nur der
  Chip zum Antippen verschwindet.

- Run 431: Ausgaben-Zeile in Schritt 2 (schritt2_kino_soll_ausgaben_
  section.dart) — Wertefeld war bei dreistelligen Beträgen (100 €+)
  zu eng. Zwei Änderungen, um dem Wertefeld intern mehr Platz zu
  geben: "+"-Additions-Chip im Betrag-Feld entfernt
  (`zeigeAdditionsButton: false`, Parameter existierte bereits an
  BetragCentEingabefeld); Abstand zwischen Betrag-Feld und
  Papierkorb-Button von 6px auf 2px reduziert (IconButton bringt
  durch sein eigenes Innenpolster ohnehin schon Abstand mit). Der
  "×"-Clear-Chip bleibt unverändert bestehen. Betrifft nur Ausgaben
  in Schritt 2, nicht die analoge Stelle bei "Sonstiges" in Schritt 1
  (Schritt1UmschlaegeSection) — dort nicht angefragt.

- Run 430d: Stückelung-Seite — +/- Knöpfe bei 20 €/10 € liegen jetzt
  mittig in der Lücke zwischen Geldeinheit-Bezeichnung (z. B.
  "20 €") und der Bedarf-Spalte, statt flächenbündig an der
  Bedarf-Spalte zu kleben. Umgesetzt über ein inneres Expanded +
  Center um die Knopf-Gruppe (kein fester Pixel-Versatz, passt sich
  automatisch an die tatsächlich verfügbare Lücke an).
  `stueckelung_vorschlag_seite.dart`.

- Run 430c: Wechselgeld-Hinweis in Schritt 4 (Stückelung) weiter
  verfeinert — nach "Für das Wechselgeld bleiben übrig:" folgt jetzt
  ein Zeilenumbruch, die Stückzahl-Liste danach ist fett gesetzt
  statt Fließtext in einer Zeile. `stueckelung_vorschlag_seite.dart`.

- Run 430b: Wechselgeld-Hinweis in Schritt 4 (Stückelung, nach
  Tausch von Zwanzigern/Zehnern über die +/- Knöpfe) auffälliger
  gestaltet — dünner oranger Rahmen, oranger Füllhintergrund
  (`AppFarben.stueckelungWechselgeldHintergrund`, orange.shade50) und
  größere Schrift (11px → 13px, ohne graue Textfarbe) statt reinem
  grauem Fließtext. `stueckelung_vorschlag_seite.dart`,
  `app_farben.dart`.

- Run 430a: Weiteres Testfeedback zu Run 430 (Hinweis "bereits
  gesendet"): Paco fand den SnackBar-Hinweis aus Run 430 nicht am
  richtigen Ort — die Bestätigung soll direkt im "Was möchtest du als
  nächstes tun?"-Dialog stehen, nicht in einem separaten SnackBar.
  `_zeigeAbschlussDialog()` (tagesabschluss_schritt3_seite.dart)
  erfasst jetzt `bereitsGesendetVorKlick` (= `_apiUploadErledigt` vor
  jeder Prüfung/Änderung in der Funktion) und zeigt, falls true, den
  Dialog-Titel "Du hast die Abrechnung bereits gesendet." mit der
  bisherigen Frage als `content` darunter; sonst unverändert nur der
  Titel "Was möchtest du als nächstes tun?". Der SnackBar-Zweig aus
  Run 430 entfällt dadurch ersatzlos.

- Run 430: Testfeedback zu Run 427 (Doppel-Versand-Schutz): der Klick
  auf "Abrechnung an Büro senden" ohne echten neuen Versand (weil
  `_apiUploadErledigt` schon vorher true war — entweder ein echter
  Versand in derselben Sitzung, oder der Signatur-Treffer beim
  Seitenaufbau aus Run 427) zeigte keinerlei Rückmeldung, bevor der
  "Was möchtest du als nächstes tun?"-Dialog aufging — wirkte für
  Paco wie ein Fehlschlag ohne Meldung. Neuer `else`-Zweig in
  `_zeigeAbschlussDialog()` (tagesabschluss_schritt3_seite.dart)
  zeigt jetzt `zeigeHinweisSnackBar(context, 'Bereits an Flurbocash
  gesendet ✓')` in genau diesem Fall. Wortlaut/Idee angelehnt an
  Pacos eigene Notiz in `.dev/flurbocash stuff/fragen_yannick.md`,
  Abschnitt 3.2 ("Du hast das schon geschickt") — dort noch offen
  gegenüber Yannick, betrifft aber nur die serverseitige
  Korrektur-Frage, nicht diese rein lokale UI-Rückmeldung.
  Bei derselben Gelegenheit totes Parallel-Datenmodell entfernt
  (bereits in einer früheren Code-Qualitäts-Diagnose als unbenutzt
  identifiziert, jetzt verifiziert und bereinigt): `EcTerminalErgebnis`
  (lib/models/ec_terminal_ergebnis.dart, komplett gelöscht) wurde in
  tagesabschluss_schritt2_seite.dart (`_baueEcTerminals()`, entfernt)
  gebaut und über `TagesabschlussSchritt3Argumente.ecTerminals`
  (Parameter + Feld entfernt) an Schritt 3 durchgereicht, dort aber
  nirgends gelesen — die tatsächlich an Flurbocash gesendeten
  Kartenbeträge kommen aus `TagesabschlussFinal.
  zahlungsartenAufschluesselung` (`ZahlungsartErgebnis`), nicht aus
  diesem Modell. Keine neuen Tests nötig (kein automatisierter Test
  für diesen Dialog-Zweig vorhanden; EcTerminalErgebnis war in
  keinem Test referenziert).

- Run 429a8: Stückelung-Seite — Korrektur zu 429a7, ausgelöst durch
  einen Screenshot von Paco: auf dem echten iPhone sah neben den
  +/- Knöpfen sichtbar noch Platz für eine Wechselgeld-Spalte aus,
  obwohl 429a7 sie mangels Platz komplett entfernt hatte. Ursache
  waren zwei echte Bugs in der Breitenmessung
  (_textBreite/_spaltenbreiten), nicht ein echtes Platzproblem:
  (1) die Messung hat nicht mit DefaultTextStyle.of(context).style
  gemischt (macht das echte Text-Widget aber selbst, siehe
  flutter/lib/src/widgets/text.dart), fehlende Schriftart/-größe
  aus dem Theme; (2) der verwendete context lag noch VOR dem
  Scaffold/Material von TagesabschlussScaffold, wodurch
  DefaultTextStyle.of(context) auf Flutters Debug-Fallback-Stil
  (48px fett, siehe DefaultTextStyle.fallback()) traf statt auf
  den echten 14px-Theme-Stil — beides zusammen ergab absurd große,
  falsche Breiten. Fix: _textBreite mischt jetzt mit
  DefaultTextStyle.of(context).style; die Breitenberechnung läuft
  jetzt in einem Builder innerhalb des Scaffolds (korrekter
  context). Mit beiden Fixes zeigt ein Regressionstest
  (stueckelung_vorschlag_seite_test.dart, läuft unter Android/
  Roboto-Typografie wie die echte PWA auf den Kino-Android-
  Smartphones) aber weiterhin einen Umbruch, sobald die
  Wechselgeld-Spalte zusätzlich zu Knöpfen + Bedarf + Vorh.
  eingebaut wird — das ist also doch ein echtes, jetzt sauber
  verifiziertes Platzproblem auf der eigentlichen Zielplattform
  (Android), auch wenn es auf Pacos iPhone (schmalere
  CupertinoSystemDisplay-Schrift) nicht auffällt. Ergebnis bleibt
  daher wie in 429a7: keine eigene Spalte, stattdessen der
  Hinweistext "Für das Wechselgeld bleiben übrig: ..." oberhalb
  der Tabelle. Die beiden Mess-Bugs sind trotzdem ein echter Fix
  (Bedarf/Vorh.-Spaltenbreiten sind jetzt korrekt statt zufällig
  durch einen Fallback-Stil beeinflusst).
- Run 429a7: Stückelung-Seite — Architektur-Korrektur (große Runde,
  auf Wunsch: "wo nicht zwingend nötig, keine festen Werte
  verwenden"). Die 3 an mehreren Stellen hart codierten
  Spaltenbreiten (Wechselgeld/Bedarf/Vorh., zuletzt 96/72/40 aus
  429a3) sind ersetzt durch eine einzige Methode
  (`_spaltenbreiten`), die die tatsächlich benötigte Breite je
  Spalte per `TextPainter` aus dem real angezeigten Text
  berechnet (inkl. `MediaQuery.textScalerOf` für
  Accessibility-Textgrößen) — Kopfzeile und alle Zeilentypen
  nutzen jetzt dieselben zwei berechneten Werte (`breiteBedarf`,
  `breiteVorh`) statt eigener Literale. Ein dabei neu geschriebener
  Regressionstest (test/pages/stueckelung_vorschlag_seite_test.dart,
  simuliert 390pt iPhone-Breite) deckte auf: selbst mit berechneten
  statt geratenen Breiten reicht der Platz neben den +/- Knöpfen
  (20 €/10 €-Zeile) nicht für eine eigene Wechselgeld-Spalte — die
  Bezeichnung brach weiterhin um (Beweis, kein Ratefehler diesmal:
  RenderFlex-Overflow bzw. dreifache Zeilenhöhe im Test). Daher
  fällt die Wechselgeld-Spalte komplett weg; die Information
  ("(N)" je Zeile) erscheint stattdessen als ein Satz oberhalb der
  Tabelle ("Für das Wechselgeld bleiben übrig: 1× 20 €, 27× 10 €."),
  sobald eine Verschiebung aktiv ist — dort gibt es keine Breiten-
  Konkurrenz mit den Knöpfen. Knopfbreite (44), Knopfabstand (22)
  und Knopfhöhe (18, aus 429a6) bleiben bewusst fest — das sind
  Tastflächen-Maße, kein Text, für die "aus Inhalt berechnen"
  nicht zutrifft. Kein Verhaltensunterschied für Nutzer ohne
  aktive Verschiebung.
- Run 429a6: Stückelung-Seite — _baueSteuerKnopf bekommt erneut
  eine feste Höhe, diesmal 18px (statt der falsch geschätzten
  40px aus 429a4). Wert stammt aus einer echten Nachmessung von
  Paco am aktuellen (korrekten) Chrome-Rendering: Breite:Höhe
  ≈ 12:5, also bei fester Breite 44px → Höhe ≈ 44 × 5/12 ≈ 18px.
  Feste width+height auf einem SizedBox erzwingen die Maße auch
  unter dem umgebenden IntrinsicHeight/CrossAxisAlignment.stretch
  (Flutter klemmt eingehende Constraints per BoxConstraints.
  enforce() auf die SizedBox-Werte) — Knopfgröße ist damit auf
  jeder Plattform identisch 44×18, unabhängig von
  plattformspezifischen Schrift-Metriken (siehe 429a4-Diagnose).
- Run 429a5: Stückelung-Seite — Rücknahme von 429a4 (feste
  Knopfhöhe 40px). Die feste Höhe machte die Knöpfe auch in
  Desktop Chrome quadratisch statt wie vorher rechteckig
  (die tatsächliche Zeilenhöhe war dort größer als 40, die
  Annahme "kaum sichtbarer Unterschied" aus der 429a4-Diagnose
  war falsch). _baueSteuerKnopf ist jetzt wieder byte-identisch
  zum Stand vor 429a4 (nur width: 44, Höhe wieder aus
  IntrinsicHeight/CrossAxisAlignment.stretch abgeleitet) — Chrome
  ist damit wieder exakt wie vor dem gesamten Knopf-Höhe-Umbau.
  Der ursprüngliche iPhone-Bug (Knöpfe dort quadratisch) ist
  dadurch wieder vorhanden; ein plattformunabhängiger Fix, der
  Chrome nicht verändert, ist noch offen (siehe Chat-Rückfrage).
- Run 429a4: Stückelung-Seite — Plus/Minus-Knöpfe (_baueSteuerKnopf,
  stueckelung_vorschlag_seite.dart) bekommen jetzt eine feste Höhe
  von 40px statt sich per IntrinsicHeight/CrossAxisAlignment.stretch
  an die Zeilenhöhe anzupassen. Ursache des gemeldeten Bugs
  (Knöpfe auf iPhone quadratisch, auf Desktop Chrome ok): die
  Zeilenhöhe wurde aus der intrinsischen Texthöhe abgeleitet, die
  je Plattform-Standardschrift unterschiedlich ausfällt (iOS nutzt
  laut Flutter-Typography 'CupertinoSystemDisplay', macOS
  '.AppleSystemUIFont' — unterschiedlicher Zeilenabstand). Feste
  Höhe macht die Knöpfe plattformunabhängig identisch groß.
- Run 429a3: Stückelung-Seite — Wechselgeld-Spaltenname von der
  Abkürzung "Wechselg." auf das ausgeschriebene Wort in Klammern
  "(Wechselgeld)" geändert (Klammer passend zum Format der Werte
  darunter, z. B. "(3)"), weiterhin rechtsbündig und weiterhin nur
  sichtbar bei aktiver Verschiebung. Spalte dafür auf 96px
  verbreitert. Im Gegenzug "Bedarf"-Spalte von 96 auf 72px
  verschmälert (war für den kurzen Kopftext unnötig breit, zwei-
  stellige Stückzahlen passen weiterhin). Hinweis: dieselbe
  72px-Spalte zeigt bei den Münzgeld-/Kupfergeld-Zeilen auch
  Euro-Summen (nicht nur "NN Stk.") — bei ungewöhnlich hohen
  Münzgeld-Summen im Test beobachten, ob der Betrag noch ohne
  Umbruch passt.
- Run 429a2: Stückelung-Seite — Korrektur zu 429a. Spaltenname
  "Wechselg." erscheint jetzt nur noch, wenn der MA tatsächlich an
  der 10er/20er-Aufteilung etwas verschoben hat (`_verschiebung !=
  0`, identisch zur Bedingung, unter der die Klammer-Werte in der
  Spalte selbst angezeigt werden) — vorher stand die Überschrift
  immer da, auch wenn die Spalte leer war. Außerdem Spalte von 40
  auf 64px verbreitert (Header, Wert-Spalte und der Leerraum-
  Platzhalter in den Betragszeilen einheitlich), damit "Wechselg."
  nicht umbricht; Ausrichtung bleibt rechtsbündig.
- Run 429a: Stückelung-Seite — bisher unbeschriftete Spalte (zeigt
  den Wechselgeld-Rest in Klammern, z. B. "(3)") mit "Wechselg."
  überschrieben, damit klar ist, was die Zahl bedeutet.
- Run 429: Ausgaben-Familie in Schritt 2 (Architektur-Run, erster
  Teil einer 2-Run-Serie): die 7 parallelen Listen
  (_ausgabenBetragController/_ausgabenLabelController/
  _ausgabenBetragFocusNode/_ausgabenLabelFocusNode/
  _ausgabenBetrageCent/_ausgabenLabels/_ausgabenIds) in
  tagesabschluss_schritt2_seite.dart durch eine einzige
  `List<AusgabenZeile>` ersetzt (neues Modell lib/pages/
  tagesabschluss_schritt2/models/ausgaben_zeile.dart). Bündelt Betrag,
  Label und deren Controller/FocusNodes pro Zeile in einem Objekt statt
  sie über 7 separate, nur per Index verknüpfte Listen synchron zu
  halten — vorher mussten Hinzufügen/Entfernen jeweils an bis zu 7
  Stellen von Hand angepasst werden (Risiko: Index-Verschiebung bei
  vergessener Liste). Zusätzlich dabei aufgelöst: die
  "Zeile hinzufügen/entfernen"-Logik war innerhalb der Datei selbst
  dupliziert (_ausgabeHinzufuegen()/_ausgabeEntfernen() vs. die
  Wachstums-/Schrumpf-Schleifen in _setzeAusgabenAnzahl()).
  Nach außen (Schritt2KinoSollUndAusgabenSection, Schritt2FokusHelper)
  unverändert: beide erhalten weiterhin dieselben 5 parallelen Listen,
  jetzt per `.map()` aus `_ausgaben` abgeleitet — keine Vertrags-
  änderung, kein Test/Sub-Widget musste angepasst werden. Persistenz-
  Format (JSON-Keys ausgabenBetraegeCent/ausgabenLabels/ausgabenCent
  in LokalerSpeicher.speichereSchritt2Entwurf) ebenfalls unverändert.
  Neu: Widget-Interaktionstest in test/pages/tagesabschluss_schritt2/
  sections/schritt2_kino_soll_ausgaben_section_test.dart — baut über
  eine kleine Test-Harness (_AusgabenTestHarness) echte Zeilen auf,
  tippt Text ein, entfernt Zeile 0 und prüft, dass Zeile 1s Wert
  korrekt nach vorne rutscht statt vertauscht/verloren zu werden.
  Kein automatisierter Test für die volle Seite (Entwurf-Laden/
  -Speichern, Auto-Fill) — deren Setup (SharedPreferences, Config-
  Services, Connectivity) wäre unverhältnismäßig aufwendig gegenüber
  dem Run-Fokus; hierfür bleibt Pacos manueller Test die maßgebliche
  Prüfung. Auslöser: Codebasis-Analyse identifizierte das Muster als
  "Parallel-Array-Antipattern" (siehe TODO.md), ursprünglich am
  2026-08-16 zurückgestellt, jetzt umgesetzt solange die App noch im
  Testeinsatz an der SB läuft statt im echten Produktivbetrieb (Paco-
  Entscheidung). Run 2 dieser Serie (EC-Beleg-Familie, deutlich größer:
  15 Listen statt 7, ~356 statt ~90 Fundstellen) folgt separat.

- Run 428: Verbliebene Hinweis-SnackBars in Schritt 2/3 auf den
  bereits bestehenden zeigeHinweisSnackBar()-Helfer
  (lib/widgets/hinweis_snackbar.dart, seit Run 374) umgestellt. 10
  Stellen in tagesabschluss_schritt2_seite.dart (4) und
  tagesabschluss_schritt3_seite.dart (6) hatten den
  ScaffoldMessenger/SnackBar-Boilerplate (orange Fokusfarbe als
  Hintergrund, dunkelrote Schrift) unabhängig vom Helfer nachgebaut —
  bereits am 2026-08-16 in einer Codebasis-Analyse als offener Punkt
  notiert (TODO.md, Abschnitt "Duplikat-/Abstraktions-Audit"), aber
  außerhalb des Zielbereichs von Run 374 bewusst nicht mitgezogen.
  Neu ergänzt: zeigeHinweisSnackBarRich() im selben File, für den
  einen Fall mit hervorgehobenem Teiltext (TID-Konfigurationsfehler
  beim EC-Beleg-Scan). Zwei der zehn Stellen (API-Upload-
  Fehlermeldung, JSON-Vorschau-Fehler) nutzten abweichend
  `duration: 8 Sekunden` statt der Standard-Dauer — unverändert
  übernommen. Rein technische Vereinfachung, kein UI-/Text-
  Unterschied für Anwender:innen.

- Run 427: Lücke geschlossen, durch die eine unveränderte Abrechnung
  bei einem Neuaufbau von Schritt 3 versehentlich ein zweites Mal an
  Flurbocash gesendet werden konnte. Auslöser: der beim Öffnen von
  Schritt 3 laufende Signatur-Abgleich (_sendeSignatur() vs. lokal
  gespeicherter Sende-Bestätigung, tagesabschluss_schritt3_seite.dart)
  setzte bei Übereinstimmung bisher nur `_abrechnungGesendet` (rein
  optisch: grüner Haken, Freischaltung "Weiter"-Button) — nicht aber
  `_apiUploadErledigt`, die einzige Sperre, die _doApiUpload() vor
  einem erneuten Netzwerk-Versand schützt. Wurde Schritt 3 für
  denselben Tag mit unveränderten Daten neu aufgebaut (z. B. erneuter
  Durchlauf durch Schritt 1-3 zur Kontrolle, "Ersetzen" bei der
  Mehrfach-Abrechnung-Abfrage), löste ein Klick auf "Abrechnung an
  Büro senden" trotz erkannt identischer Signatur einen echten
  zweiten API-Call aus. Fix: `_apiUploadErledigt` wird jetzt im
  selben Signatur-Treffer-Zweig mitgesetzt, sodass der Klick in
  diesem Fall direkt zum Dialog springt statt erneut zu senden.
  Bewusst unverändert: eine echte inhaltliche Änderung nach bereits
  erfolgtem Versand (Signatur weicht ab) löst weiterhin einen
  regulären (Korrektur-)Versand aus — das manuelle "Erneut senden"
  auf der Verlauf-Seite (verlauf_detail_seite.dart) ist ebenfalls
  unverändert, da dort bewusst und sichtbar ("Erneut senden"-Label)
  manuell ausgelöst wird. Die separate, größere Frage nach
  `settlement_number` bei Flurbocash (TODO.md, "'Erneut senden' →
  Korrektur-Call") ist davon unberührt und bleibt bewusst
  zurückgestellt.

- Run 426: Auf Schritt 1 (Kassensturz) wurden fehlende Eingaben
  bisher in zwei separaten, nacheinander erscheinenden Dialogen
  bemängelt (erst alle leeren Scheine, danach alle leeren losen
  Münzen). Auf Wunsch von Paco zu einem einzigen Dialog komprimiert:
  _pruefeEingabenUndWeiterZuSchritt2() in
  tagesabschluss_schritt1_seite.dart sammelt jetzt beide Gruppen
  vorab und zeigt einen AlertDialog mit Titel "Eingaben
  unvollständig", der die fehlenden Angaben lesbar nach "Scheine:"
  und "Münzen:" gruppiert auflistet. Bewusst unverändert: Münzrollen
  und "Sonstiges (Umschläge u.a.)" werden weiterhin nicht geprüft
  (wie bisher), kein harter Block (Korrigieren/Bestätigen wie
  gehabt), wechselgeld_pruefen_seite.dart bleibt unangetastet.

- Run 425: Vierter Aufräum-Run aus der Code-Qualitäts-Diagnose (Fund
  12, siehe Chat): der "gleicher Kalendertag"-Vergleich (Jahr/Monat/
  Tag, Uhrzeit ignoriert) war an 3 Stellen unabhängig als Jahr/Monat/
  Tag-Vergleich nachgebaut:
  SpeichereTagesabschlussUsecase._istGleicherKalendertag(),
  LokalerSpeicher.ersetzeFinalenTagesabschluss() und
  LokalerSpeicher.loescheFinalenTagesabschluss() — obwohl
  DatumsHelper in lib/utils/ laut eigener Doku bereits "einzige
  Quelle" für Datumslogik ist, deckte diese Regel dort bisher nicht
  ab. Jetzt eine Methode DatumsHelper.istGleicherKalendertag(), alle
  3 Stellen umgestellt, private Methode in
  SpeichereTagesabschlussUsecase entfernt. Reine Zentralisierung,
  Verhalten unverändert. Keine neuen Tests nötig — bestehende
  speichere_tagesabschluss_usecase_test.dart und
  lokaler_speicher_test.dart decken das Duplikat-/Ersetz-/
  Löschverhalten bereits ab.

- Run 424a: Direkte Anweisung ohne eigene Run-Nummer (Korrektur zu
  Run 424). Testfeedback: auf der "Übertrag auf Umschlag"-Seite
  stand für Cinema Ostertor (kino_04) weiterhin "Kino Soll" statt des
  in Schritt 2 bereits eingeführten "Gesamt SOLL" (dort gibt es für
  dieses Kino kein separates Bistro-Soll, das Kino-Soll-Feld
  enthält also schon die komplette SOLL-Summe). Beim Nachsehen war
  dieselbe hartcodierte Beschriftung an 3 weiteren Stellen vorhanden,
  die dieselbe Kino-Soll-Zeile anzeigen: Schritt3SollSection
  (tagesabschluss_schritt3_seite.dart/Schritt 3),
  verlauf_detail_seite.dart (Verlauf-Detailansicht, Abschnitt
  "Umsätze") und einstellungen_seite.dart (Auto-Fill-Testwerte-UI für
  Schritt 2). Alle 4 nutzen jetzt dieselbe Bedingung wie Schritt 2
  (Kino.hatBistro) und zeigen "Gesamt SOLL" statt "Kino Soll", wenn
  das Kino kein Bistro hat. Bekannter, bewusst in Kauf genommener
  Nebeneffekt: auf der Übertrag-Seite und in Schritt 3 steht direkt
  darunter zusätzlich eine separate, tatsächlich berechnete
  "= Gesamt Soll"-Zeile (Kino-Soll + Bistro-Soll − Ausgaben) — für
  Kinos ohne Bistro und mit Ausgaben ≠ 0 zeigen beide Zeilen
  dasselbe Label, aber unterschiedliche Beträge. War schon vor
  diesem Fix so angelegt (Kino-Soll-Zeile plus separate Summenzeile
  in derselben Karte), nur jetzt mit identischem statt
  unterschiedlichem Zeilen-Label — bei Bedarf gesondert ansehen.

- Run 424: Dritter Aufräum-Run aus der Code-Qualitäts-Diagnose (Fund 4,
  siehe Chat): "Cinema Ostertor (kino_04) hat kein Bistro" war als
  Literalvergleich `kinoId == 'kino_04'`/`!= 'kino_04'` an 8 Stellen
  in 5 Dateien dupliziert (tagesabschluss_schritt2_seite.dart,
  tagesabschluss_schritt3_seite.dart, uebertrag_umschlag_seite.dart,
  verlauf_detail_seite.dart, einstellungen_seite.dart) — bei einem
  neuen Kino ohne Bistro oder falls Cinema Ostertor später doch eins
  bekommt, hätte eine der 8 Stellen vergessen werden können. Jetzt
  neues Feld `Kino.hatBistro` (Model kino.dart, gleiches Muster wie
  hatGetraenke/hatWechselgeld) — default false, explizit true für
  Atlantis/Schauburg/Gondel/Bar Tabak. Alle 8 Stellen lesen jetzt
  `KinoRepository.nachId(kinoId)?.hatBistro` (bzw. lokale Getter
  `_hatBistro`/`_aktivesKinoHatBistro` in den beiden Dateien mit
  mehreren Vorkommen). Verhalten unverändert für alle 5 Kinos.
  Bewusst NICHT angefasst: 3 weitere `kinoId == 'kino_04'`-Vergleiche
  in tagesabschluss_schritt2_seite.dart (Personalgetränke-Kachel +
  "gebont"-Blockade) — das ist laut Run-372a-Historie eine eigene,
  bewusst separate Regel für Cinema Ostertor, keine Bistro-Frage;
  beide Regeln zufällig auf denselben Wert zusammenzufassen hätte ein
  stilles Kopplungsrisiko geschaffen, falls sie sich künftig
  auseinanderentwickeln. Ebenfalls offen: die 3 Kino-ID-Switch-Blöcke
  in einstellungen_seite.dart/lokaler_speicher.dart/
  getraenke_config_service.dart (Fund 3 aus der Diagnose) — größere
  Datenmodell-Umstrukturierung, eigener Architektur-Run. Keine neuen
  Tests nötig (keine automatisierten Tests für die betroffenen
  Widget-Bäume vorhanden, reine Verhaltensgleichheit per Konstruktion
  der Ersatzausdrücke).

- Run 423: Zweiter Aufräum-Run aus der Code-Qualitäts-Diagnose (Fund 1,
  siehe Chat): die sechs EC-Kartenarten
  (girocard/lastschrift/mastercard/visa/maestro/vpay) waren in
  api_upload_service.dart an drei unabhängigen Stellen innerhalb
  derselben Klasse hart codiert (_kartenartMapping-Zielwerte,
  _kartenfelder-Liste für die Summenprüfung, _terminalEintrag-
  JSON-Ausgabe) — eine neue Kartenart hätte an einer der drei
  Stellen vergessen werden können und wäre dann beim Versand bzw.
  bei der Summenprüfung stillschweigend verworfen worden bzw. hätte
  einen Fehler ausgelöst. Jetzt eine einzige Liste `_kartenarten`
  plus eine separate Alias-Map `_kartenartAliase` (für
  Scan-Varianten wie "SEPA Lastschrift"/"V Pay") als Quelle;
  Mapping, Summenprüfung und JSON-Ausgabe leiten sich davon ab. Die
  gesendete JSON-Struktur ist inhaltlich unverändert (nur die
  Feld-Reihenfolge von "vpay" hat sich innerhalb des Objekts
  verschoben, JSON-Objekte sind ungeordnet, Flurbocash und die
  Tests lesen per Schlüssel). Bewusst nicht mit angefasst: das
  separate, bereits als totes Parallel-Datenmodell identifizierte
  EcTerminalErgebnis (models/ec_terminal_ergebnis.dart) und die
  zugehörige Erzeugung in tagesabschluss_schritt2_seite.dart
  (_baueEcTerminals) — eigener Fund, eigener Run. Keine neuen
  Tests nötig, bestehende api_upload_service_test.dart (Kartenart-
  Erkennung, Summenprüfung, Alias-Varianten) deckt die Änderung ab.

- Run 422a: Direkte Anweisung ohne eigene Run-Nummer (Korrektur zu
  Run 422). Layout der Personalgetränke-Kachel umgestellt: statt
  Row(Text|Checkbox) + Column mit ungleichmäßigen Abständen jetzt
  Row(Column-mit-drei-Zeilen | Checkbox) — Checkbox durch die
  Standard-Center-Ausrichtung der Row vertikal über alle drei
  Zeilen zentriert, Abstand zwischen allen drei Zeilen einheitlich
  4px.

- Run 422: Personalgetränke-Kachel (Schritt 2) um zwei reine
  Hinweiszeilen ergänzt: "Artikel gestundet?" und "Denk' ans
  Kellnerportemonnaie." (letzte Zeile in Rot, `AppFarben.
  differenzNegativ`). Beide Zeilen sind reiner Text ohne eigene
  Checkbox/Logik — kein neuer State, keine Persistenz-Änderung.
  Weicht vom TODO-Punkt ab, der ursprünglich eine eigene Checkbox
  für "Schwund gebont?" vorsah — Paco wollte stattdessen nur
  Hinweistext.

- Run 421: Erster Aufräum-Run aus der Code-Qualitäts-Diagnose (siehe
  Chat, ausgelöst durch Run 416/419/420): Die SharedPreferences-Keys
  für die Flurbocash-Zugangsdaten pro Kino
  (`flurbocash_location_id_$kinoId`, `flurbocash_api_key_$kinoId`)
  waren als rohe String-Literale an 9 Stellen in 3 Dateien
  (api_upload_service.dart, einstellungen_seite.dart,
  tagesabschluss_schritt3_seite.dart) dupliziert — Tippfehler an
  einer der Stellen wären beim Kompilieren nicht aufgefallen und
  hätten Zugangsdaten stillschweigend auseinanderlaufen lassen,
  exakt das Muster von Run 416/419/420. Jetzt zentral in
  `ApiUploadService.locationIdPrefKey(kinoId)` und
  `apiKeyPrefKey(kinoId)`, alle 9 Aufrufstellen umgestellt. Die
  gespeicherten Key-Strings selbst sind unverändert (kein
  Storage-Contract-Bruch, bestehende Flurbocash-Zugangsdaten auf
  Geräten bleiben lesbar). Keine neuen Tests nötig — reine
  Zentralisierung ohne Verhaltensänderung, vorhandene
  api_upload_service_test.dart deckt die Lese-/Schreib-Pfade weiter ab.

- Run 420: Der Run-419-Fix (Merge beim Speichern) verhinderte nur
  künftigen Datenverlust, reparierte aber bereits vor Run 419
  kaputt gespeicherte Auto-Fill-Altstände nicht — auf Pacos iPhone
  fehlten die Kartenarten nach Run 419 weiterhin, weil der dort
  geladene "bestehende" Stand selbst schon keine zahlungsartenNamen
  mehr hatte (nichts zum Übernehmen). LokalerSpeicher.
  ladeAutoFillSchritt2() füllt beim Laden jetzt automatisch mit den
  Standard-Kartenarten des jeweiligen Kinos nach
  (_schritt2StandardWerte()), falls der gespeicherte Stand kein
  zahlungsartenNamen enthält — repariert jeden betroffenen Stand
  beim nächsten Laden, ohne dass Storage manuell zurückgesetzt
  werden muss. Macht damit auch den Run-419-Merge-Schritt wirksam,
  da "bestehend" ab jetzt nie mehr ohne Kartenarten geladen wird.
  2 neue Unit-Tests (kaputter Altstand wird nachgefüllt,
  vollständiger Stand bleibt unverändert).

- Run 419: Echte Ursache des Run-416-Bugs gefunden (der Timing-Fix
  dort war real, aber nicht die Ursache dieses konkreten Falls):
  EinstellungenSeite._speichereAutoFillSchritt2() (aufgerufen bei
  jeder Änderung eines der 5 Schritt-2-Auto-Fill-Felder oder beim
  Tippen auf "Standard-Testwerte setzen") schrieb eine neue
  SharedPreferences-Map mit nur diesen 5 Feldern — ohne
  zahlungsartenNamen/zahlungsartenBetragCent, für die es in dieser
  UI gar keine eigenen Eingabefelder gibt. Da
  LokalerSpeicher.speichereAutoFillSchritt2() ersetzt statt
  zusammenführt, gingen zuvor gespeicherte Kartenarten-Testdaten
  dabei dauerhaft verloren — betroffen ist nur das Gerät, auf dem
  einmal in den Einstellungen gespeichert wurde (SharedPreferences
  ist pro Plattform getrennter Speicher: native iOS-App
  NSUserDefaults, PWA localStorage der Browser-Origin — komplett
  unabhängig voneinander). Bis zum ersten Speichern liefert
  LokalerSpeicher._schritt2StandardWerte() vollständige
  Default-Kartenarten, danach nicht mehr. Fix: neue, öffentlich
  testbare LokalerSpeicher.autoFillSchritt2MitBestehendenZahlungsarten()
  führt die zuvor gespeicherten zahlungsartenNamen/-BetragCent beim
  Speichern unverändert fort; _speichereAutoFillSchritt2() lädt vor
  dem Schreiben den bestehenden Stand und nutzt diesen Helper.
  Zusätzlich 3 neue Unit-Tests in lokaler_speicher_test.dart
  (Merge-Logik direkt + Roundtrip über zwei Speichervorgänge).

- Run 416: Auto-Fill (DEV-Tools, Umsätze-Seite/Schritt 2) füllte nach
  einem Bug-Report (Kachel zeigte nur den Gesamtbetrag + Hinweis
  "Summe der Beträge stimmt nicht ...", Kartenarten fehlten; nach
  "Belegdaten bearbeiten" erschienen sie mit 0) manchmal keine
  Kartenarten-Beträge. Ursache: Race Condition zwischen dem
  asynchronen Laden von `config/zahlungsarten.json`
  (`ZahlungsartenConfigService.laden()`, im Web ein echter
  HTTP-Request statt eines gebündelten Assets) in `initState()` und
  dem Namensabgleich in `_autoFillDev()` — wurde Auto-Fill getippt,
  bevor der Request fertig war, war `_zahlungsartZeilen[0]` noch leer
  und der Abgleich lief komplett ins Leere, während der
  Gesamtbetrag unabhängig davon trotzdem gesetzt wurde. Auf
  installierten PWAs mit warmem Service-Worker-Cache kaum sichtbar,
  auf frischen Browser-Tabs ohne Cache deutlich wahrscheinlicher.
  Fix: `_autoFillDev()` wartet jetzt zusätzlich auf den bereits in
  `initState()` gestarteten Ladevorgang (neues Feld
  `_zahlungsartKonfigFuture`), bevor der Namensabgleich läuft.
  Betrifft nur den Dev-Auto-Fill-Button (Debug/Profile), kein
  Persistenz- oder API-Vertrag geändert.

- Run 414a3: Direkte Anweisung ohne eigene Run-Nummer (drei weitere
  Test-Rückmeldungen zu Run 414a2). t1 (Kachel bleibt beim
  Hinzufügen aufgeklappt) und t3 (Versand mit gültiger TID) ok, kein
  Änderungsbedarf.
  t2: Popup-Text weiter vereinfacht — der Satz "Bitte pruefen." am
  Ende der zugrunde liegenden Warnung
  (`ApiUploadService.pruefeTerminalIdsGegenKonfiguration()`) wird im
  Scan-Popup jetzt entfernt (neue lokale Hilfsfunktion
  `_ohneBittePruefen()` in `beleg_scan_bestaetigen_dialog.dart`), da
  er sich mit dem direkt folgenden Handlungssatz doppelt. Die anderen
  beiden Verwendungsstellen derselben Warnung (Weiter-Button-Dialog,
  Sende-Fehlermeldung) behalten "Bitte pruefen." — dort gibt es keinen
  Folgesatz, der die gleiche Information liefert.
  t3 (eigentlich ein neuer Fund, in der Nachricht als "t3" bezeichnet):
  Bei einer über "Weiter" blockierten, MANUELL eingetippten (nicht
  gescannten) TID gab es im Mehrbeleg-Modus keine Eingabemöglichkeit
  mehr, ohne explizit "Belegdaten bearbeiten" anzutippen — und auch
  dann keine farbliche Hervorhebung, da der bestehende
  "unleserlich"-Zustand nur auf ein LEERES Label reagierte, nicht auf
  ein vorhandenes, aber falsches. Fix, mehrteilig:
  1) Neues gecachtes Feld `_terminalIdsKonfiguration`
  (`TerminalIdsConfigService.laden()` einmalig in `initState()`),
  damit sich eine TID synchron (ohne erneuten Async-Aufruf) gegen die
  Konfiguration prüfen lässt — neue Methode
  `_tidPasstNichtZurKonfiguration(String tid)`.
  2) Neue Methode `_ecBelegHatTidProblem(int i)`: true bei leer/
  unleserlich nach Scan ODER (unabhängig vom Fokus) TID passt nicht
  zur Konfiguration. Steuert jetzt `ecBeleg0ZeigeReadModus` (1-Beleg-
  Modus) und den Zuklapp-Schutz in `_ecBelegHinzufuegen()` — bewusst
  NICHT fokus-abhängig, da sie mitentscheidet, OB überhaupt das
  editierbare statt das Lese-Widget gerendert wird; fokus-abhängig
  hätte das Feld genau beim Fokussieren (nach dem Fehler-Dialog)
  wieder auf Lese-Modus zurückspringen können.
  3) `_subKachelTidUnleserlich(int i)` (weiterhin für die reine rote
  Hervorhebung/Hint-Text zuständig) prüft den Konfig-Abgleich-Teil nur
  noch, wenn das TID-Feld NICHT fokussiert ist (Konvention aus
  Run 374: Prüfung bei Feld-Verlassen statt bei jedem Tastendruck) —
  sonst wäre jede unvollständige TID während des Tippens rot markiert
  gewesen. Der bestehende leer/unleserlich-Zweig (nach einem Scan)
  bleibt unabhängig vom Fokus weiterhin sofort rot, unverändert zu
  Run 414a/414a2.
  4) `_pruefePflichtfelderVorSchritt3()`: setzt bei einer blockierten
  TID im Mehrbeleg-Modus jetzt zusätzlich
  `_ecUnterkachelAufgeklappt[i]`/`_ecUnterkachelEditModus[i]` auf
  `true`, bevor der Fehler-Dialog erscheint — die Sub-Kachel ist damit
  beim Fokussieren garantiert aufgeklappt und editierbar (nicht nur im
  1-Beleg-Modus, der das bereits reaktiv über `_ecBelegHatTidProblem`
  regelt).
  Kein neues paralleles Array eingeführt — die Erkennung bleibt eine
  reine Ableitung aus vorhandenen Daten (Label + eine einmalig
  geladene Konfiguration), nicht ein zusätzlich mitzupflegender
  Pro-Beleg-Zustand; r414a3.

- Run 414a2: Direkte Anweisung ohne eigene Run-Nummer (drei
  Test-Rückmeldungen zu Run 414a).
  t1) Popup-Hinweistext vereinfacht auf Pacos vorgeschlagene Formulierung:
  '... Bitte nochmal scannen oder auf „übernehmen" tippen und die TID
  manuell eintragen.' (`beleg_scan_bestaetigen_dialog.dart`).
  t2) Echter Bug gefunden und behoben: `_ecBelegHinzufuegen()` klappte
  beim Hinzufügen eines weiteren EC-Belegs ausnahmslos ALLE
  bestehenden Sub-Kacheln zu (`_ecUnterkachelAufgeklappt[j] = false`
  für jedes j) — traf damit auch eine Kachel mit noch ungelöstem
  TID-Fehler aus Run 414a, deren Bearbeitungsmodus (roter Titel)
  dabei unverändert blieb, da die Sonderbehandlung dafür nur am
  Label-Inhalt hängt, nicht am Aufklapp-Status. Ergebnis: "zugeklappt,
  aber roter Titel", schwer bemerkbar. Fix: Kacheln mit
  `_subKachelTidUnleserlich(j) == true` werden vom Zuklappen jetzt
  ausgenommen, bleiben also sichtbar aufgeklappt. Rückfrage an Paco,
  ob die fehlerhafte Kachel zusätzlich unabhängig vom Index ganz oben
  einsortiert werden soll (Sub-Kacheln werden in
  `Schritt2EcBelegSubKacheln` bewusst in umgekehrter Reihenfolge
  gerendert, neuester Beleg zuerst) — Antwort: nicht nötig, "aufgeklappt
  bleiben" reicht.
  Zusätzlich (Pacos eigene "vielleicht"-Idee aus t2, bestätigt):
  Hint-Text im TID-Feld bei unleserlicher/fehlender TID von
  "Terminal-ID?" auf "TID eintragen" geändert — in beiden Widgets
  (`schritt2_ec_beleg_terminal_id_zeile.dart` Ein-Beleg-Modus,
  `schritt2_ec_beleg_sub_kacheln.dart` Mehrbeleg-Modus). Body-Hinweis
  in `schritt2_ec_beleg_sub_kacheln.dart` von "Terminal-ID konnte
  nicht gelesen werden – oben korrigieren." auf "Terminal-ID fehlt
  oder unbekannt – oben eintragen." präzisiert, da derselbe
  `tidUnleserlich`-Zustand jetzt zwei Ursachen hat (Scan wirklich
  unlesbar ODER TID gelesen, aber nicht in der Konfiguration
  gefunden) — die alte Formulierung passte nur zur ersten Ursache.
  t3) Bestätigung ohne Änderungsbedarf (gültige TID sendet normal
  durch). Kein neuer Code-Parameter für die Ursachen-Unterscheidung
  eingeführt (keine Architekturänderung) — die präzisierte Formulierung
  deckt beide Fälle korrekt ab, ohne einen zusätzlichen Zustand
  durchreichen zu müssen; r414a2.

- Run 414a: Direkte Anweisung ohne eigene Run-Nummer (Korrektur zu
  Run 414). Paco-Feedback nach dem Testen: der Hinweistext im
  Scan-Popup verwies auf einen nicht existierenden "Abbrechen"-Button
  (es gibt nur "nochmal" und "übernehmen"). Statt "übernehmen" bei
  TID-Abweichung zu deaktivieren (Run 414), bleibt der Button jetzt
  immer aktiv — führt bei einer Abweichung aber NICHT die erkannte
  (falsche) TID ins Feld ein, sondern lässt es bewusst leer. Dadurch
  greift automatisch derselbe "TID unleserlich"-Mechanismus, der schon
  für nicht lesbare Scans existiert (`_subKachelTidUnleserlich()`):
  rotes Hint "Terminal-ID?" + roter Rahmen, sowohl im Ein-Beleg- als
  auch im Mehrbeleg-Modus (`Schritt2EcBelegTerminalIdZeile` und
  `Schritt2EcBelegSubKacheln` nutzen dieselbe Funktion). Sub-Kachel
  bleibt zusätzlich im Bearbeitungsmodus offen (`hatUnlesbareDaten ||
  tidKonfigWarnung != null`), TID-Feld wird nach dem Übernehmen direkt
  fokussiert und ins Bild gescrollt (`_macheFehlerfeldSichtbar()`,
  bestehende Hilfsmethode). Hinweistext im Popup jetzt: '... Nochmals
  scannen oder "übernehmen" (ohne TID) tippen und die TID danach
  manuell eintragen.' Vorteil gegenüber Run 414: Beträge/Kartenarten
  aus dem Scan bleiben erhalten, nur die TID muss manuell nachgetragen
  werden, statt den kompletten Beleg neu einzutippen. Der bewusst
  blockierende Charakter (Weiter-Button, Senden) aus Run 414 bleibt
  unverändert — nur das Scan-Popup selbst wurde umgestellt; r414a.

- Run 414: TID-Prüfung gegen config/terminal_ids.json ist jetzt an
  allen drei Stellen blockierend statt nur ein weicher Hinweis —
  Paco-Entscheidung: die TID ist eindeutig, eine falsche Ziffer soll
  abgelehnt werden. Auslöser: Paco konnte nach manueller Änderung
  einer TID-Ziffer ohne jede Warnung bis Schritt 3 weiterkommen (die
  bestehende Prüfung lief nur direkt nach einem BelegScan, nicht bei
  manueller Nachbearbeitung oder beim Verlassen von Schritt 2).
  1) `beleg_scan_bestaetigen_dialog.dart`: "übernehmen"-Button ist
  jetzt deaktiviert, wenn `tidKonfigWarnung != null` — MA muss
  nochmal scannen oder den Kamera-Dialog abbrechen und manuell
  eintragen. Hinweistext angepasst (Verweis auf "manuell korrigieren
  nach Übernehmen" entfernt, da dieser Weg entfällt).
  2) `tagesabschluss_schritt2_seite.dart`: `_pruefePflichtfelderVorSchritt3()`
  prüft nach dem bestehenden Pflichtfeld-Block zusätzlich jede
  ausgefüllte EC-Beleg-TID gegen die Konfiguration (bestehende
  `_pruefeTidGegenKonfiguration()`-Logik, keine Duplikation). Bei
  Abweichung neue Methode `_zeigeTidFehlerUndFokussiere()` (analog
  zum bestehenden Pflichtfeld-Fehler: Dialog mit der konkreten
  Warnung, Scroll+Fokus aufs TID-Feld), "Weiter" wird verhindert.
  3) `api_upload_service.dart`: `upload()` wirft jetzt eine Exception,
  falls `_pruefeTerminalIds()` eine Abweichung findet — VOR dem
  eigentlichen Netzwerk-Versand (`_ensure()`/`_settlements()`), es
  wird bei ungültiger TID also gar nichts an Flurbocash geschickt.
  Rückgabetyp vereinfacht von `({List<String> warnungen, Map<String,
  dynamic>? serverAntwort})` auf `Map<String, dynamic>?`, da
  `warnungen` im Erfolgsfall jetzt immer leer wäre (tote Information).
  `tagesabschluss_schritt3_seite.dart`s `_doApiUpload()` entsprechend
  vereinfacht (kein "gesendet — Achtung: ..."-Zweig mehr, da ein
  TID-Fehler jetzt in den bestehenden `catch`-Block läuft und dort
  bereits verständlich angezeigt wird, ohne als gesendet markiert zu
  werden). `verlauf_detail_seite.dart`s `_erneuthSenden()` unverändert
  (destrukturiert die Rückgabe ohnehin nicht). Alte Doku-Note in
  `api_upload_service.dart` ("Referenzliste noch unbestätigt, harter
  Block riskant") durch die neue Entscheidung ersetzt.
  `pruefeTerminalIdsGegenKonfiguration()` selbst unverändert (bleibt
  die reine, bereits getestete Prüf-Funktion, wirft weiterhin nicht) —
  nur die drei Aufrufstellen reagieren jetzt blockierend. Kein neuer
  automatisierter Test für den Wurf in `upload()`: die Prüf-Logik
  selbst ist bereits vollständig getestet, `upload()` bräuchte dafür
  HTTP-Mocking-Infrastruktur, die im Projekt noch nicht existiert
  (neue Dependency, nicht Teil dieses Runs).

- Run 413a2: Direkte Anweisung ohne eigene Run-Nummer (Ergänzung/
  Korrektur zu Run 413a, gleicher uncommitteter Arbeitsstand). Paco
  wollte den Alt/Neu-Kommentar doch nicht als Datenfeld pro TID (siehe
  Run 413a) — die Objekt-Umstellung `{"tid": ..., "kommentar": ...}`
  wieder zurückgebaut: `terminal_ids` ist wieder eine flache
  String-Liste, `TerminalIdsConfigService.laden()` wieder
  `tids.cast<String>()` wie vor Run 413a. Der Alt/Neu-Hinweis steht
  stattdessen gesammelt im bereits vorhandenen `"_comment"`-Kopf der
  Datei (ein Satz pro Standort). Zusätzlich, auf explizite Rückfrage:
  CO (Cinema Ostertor) bekommt die alte TID `54017639` zurück
  (`terminal_ids: ["60561995", "54017639"]`) — laut Git-Historie (Run
  295b, Commit c83c91b) die ursprünglich eingetragene TID, am
  2026-08-30 von Paco selbst bewusst entfernt (Commit 5eafb00: "nur
  noch die neue aktive 60561995 behalten"). Reihenfolge bewusst
  `60561995` zuerst: `TerminalIdsConfigService.aktiveTid()` behandelt
  den ERSTEN Listeneintrag als aktiv — bei CO ist laut Commit 5eafb00
  die neue TID die aktuell aktive, anders als bei SB/BT, wo die alte
  TID noch aktiv ist und die neuen Ersatz-/Zukunftsgeräte sind. Ohne
  diese Reihenfolge hätte Auto-Fill (Dev-Modus) für CO wieder die
  längst abgelöste alte TID eingetragen. Run 413a selbst bleibt als
  Commit stehen (dokumentiert den ursprünglichen Ansatz), Run 413a2
  ist die vollständige Korrektur davon; r413a2.

- Run 413a: Direkte Anweisung ohne eigene Run-Nummer (Ergänzung zu
  Run 413). Paco-Frage: können JSON-Dateien Kommentare enthalten?
  Antwort: nein (RFC 8259) — `TerminalIdsConfigService.laden()` parst
  `config/terminal_ids.json` zur Laufzeit strikt per `json.decode()`,
  ein echtes `//`-Kommentarzeichen hätte beim nächsten App-Start eine
  `FormatException` geworfen und die TID-Prüfung für alle Standorte
  lahmgelegt. Stattdessen `terminal_ids` von einer flachen String-Liste
  auf eine Liste von Objekten `{"tid": "...", "kommentar": "..."}`
  umgestellt — `kommentar` ist rein dokumentarisch, wird beim Laden
  ignoriert. `laden()` entsprechend angepasst (`tids.cast<String>()`
  ersetzt durch `.map(...['tid'])`), alle Aufrufstellen
  (`aktiveTid()`, `api_upload_service.dart`) arbeiten weiterhin nur mit
  der bereits geparsten `List<String>` und blieben unverändert. Zuordnung
  alt/neu anhand CHANGELOG Run 399a5 (dort explizit als "neu ergänzt"
  dokumentiert) sowie Pacos Entscheidung zu den drei Standorten mit nur
  einer TID: SB (`54017635` alt; `60561994`/`60561996`/`60561997` neu),
  BT (`54069493`/`54017664` alt; `60561992`/`60561993` neu), CO
  (`60561995` neu, kein Alt-Gegenstück), AT/GO ohne Kommentar (je nur
  eine unveränderte TID bzw. Platzhalter "XXXX"). Keine neuen Tests
  ergänzt (reine Parsing-Anpassung, bestehende `aktiveTid()`-Tests
  decken die bereits geparste `List<String>` weiterhin ab); r413a.

- Run 413: Scan-Metadaten-Block in der EC-Kachel (Schritt 2, Datum/
  Uhrzeit/Beleg-Nr. von-bis) wird nur noch im Dev-Modus angezeigt.
  `_baueMetadatenBlock()` (tagesabschluss_schritt2_seite.dart) liefert
  jetzt `SizedBox.shrink()`, solange das bereits vorhandene
  `_devModusAktiv`-Feld (per `DevModus.istAktiv()` in `initState()`
  gesetzt) `false` ist — kein neuer Async-Check nötig. Kein Eingriff in
  `Schritt2MetadatenBlock` selbst (schritt2_ui_builder.dart) oder in
  Persistenz/Datenmodell, reine Sichtbarkeit; r413.

- Run 412: Update-Reload passiert nicht mehr mitten in einer offenen
  Abrechnung. `sw_update_service_web.dart`: `initSwUpdateWatcher()`
  erwartet jetzt `bool Function()` statt `void Function()` — der 20s-
  Poll läuft weiter, bis `onUpdate()` `true` liefert (Reload tatsächlich
  ausgeführt), statt sich nach dem ersten Treffer abzuschalten. Neue
  Datei `lib/services/update_reload_guard.dart`
  (`UpdateReloadGuard extends NavigatorObserver`, rein lesend) verfolgt
  die aktuell sichtbare Route; `main.dart`s `onUpdate`-Callback lädt nur
  neu, wenn Kinoauswahl oder Startmenü sichtbar ist, sonst wird beim
  nächsten Tick erneut geprüft. Bewusst kein neuer Auslöser — die
  Check-Häufigkeit aus Run 411 (Start/Vordergrund, max. 1x/24h) bleibt
  unverändert, nur der Reload-Zeitpunkt wird zusätzlich gegen die
  sichtbare Seite geprüft. Löst TODO-Punkt "Update-Reload nicht mitten
  in der Abrechnung" (Paco-Test 2026-08-27); r412.

- Run 411: Update-Erkennung (`web/index.html`) komplett umgebaut — statt
  auf Service-Worker-Events (`controllerchange`/`updatefound`/stündliches
  `reg.update()`) zu hören, wird jetzt `version.json` verglichen
  (`build_number`), höchstens 1x/24h, ausgelöst beim Laden und beim
  Zurückkehren aus dem Hintergrund (`visibilitychange`); Zeitstempel des
  letzten Checks in `localStorage`. Auslöser: Flutter generiert seit
  3.44.5 keinen versionierten Service Worker mehr (nur noch Aufräum-Stub,
  siehe github.com/flutter/flutter/issues/156910) — der alte
  Erkennungsmechanismus griff dadurch nie mehr. `lib/services/
  sw_update_service_web.dart` unverändert (pollt weiterhin denselben
  `_swUpdateReady`-Flag alle 20s); Reaktion bei Update (`reloadPage()`,
  sofortiger Reload ohne Rückfrage) ebenfalls unverändert. Nebeneffekt:
  löst TODO-Punkt "Fallback auf letzte Version bei fehlgeschlagenem
  Update-Check" (Offline/Fehler → stillschweigend aktuelle Version
  weiterverwenden); TODO-Punkt "Update-Reload nicht mitten in der
  Abrechnung" bleibt offen (nur Häufigkeit reduziert). Entdeckt und
  umgesetzt im Rahmen einer lokalen PWA-Deployment-Generalprobe; r411.

- Run 410a: Korrektur zu Run 410 (Paco hatte die Stelle nachträglich
  gefunden) — Weiter-Button von Schritt 1 zu Schritt 2
  (tagesabschluss_schritt1_seite.dart:1171) zeigte noch
  "Belege eingeben (2/4)", jetzt "Umsätze eingeben (2/4)". War in Run
  410 nicht in der grep-Suche aufgetaucht, da dort nach dem exakten
  String `'Belege'`/`"Belege"` gesucht wurde, dieser Button-Text aber
  Teil eines längeren Strings war (`'Belege eingeben (2/4)'`). Keine
  weiteren betroffenen Stellen mit diesem Muster gefunden. Reiner
  Text-Fix, kein bestehender Test betroffen. Alle 117 Tests weiterhin
  grün, flutter analyze sauber.

- Run 410: "Belege" → "Umsätze" umbenannt, reiner Text-Fix an fünf
  Stellen: tagesabschluss_schritt2_seite.dart (AppBar-Titel
  schrittTitel UND der direkt daneben angezeigte HelpButton-Hilfetext
  "Trage alle Belege ein: ..." — letzterer stand nicht explizit im
  TODO, aber ein unveränderter Hilfetext neben dem neuen Titel
  "Umsätze" wäre inkonsistent gewesen, deshalb mitgezogen),
  verlauf_detail_seite.dart (ExpansionTile-Titel Abschnitt 2),
  kurzeinstieg_seite.dart (Schritt-Titel + Erklärtext),
  schritt_auswahl_bottom_sheet_helper.dart ('2/4 · Belege' im
  Schritt-Wechsel-BottomSheet + Doc-Kommentar). Bewusst NICHT
  angefasst: alle "EC-Belege"-Vorkommen (anderer Begriff, u. a. im
  selben Hilfetext-Satz). Bestehender Widget-Test in
  verlauf_detail_seite_test.dart, der zuvor auf find.text('Belege')
  tippte, um die Kachel aufzuklappen, auf 'Umsätze' angepasst — deckt
  die Umbenennung an dieser Stelle weiterhin ab. Alle 117 Tests grün,
  flutter analyze sauber.

- Run 409: Auto-Fill (Dev-Modus, Schritt 2), `_autoFillDev()`
  (tagesabschluss_schritt2_seite.dart) setzte für JEDEN Standort hart
  die erste SB-TID '54017635', unabhängig davon für welches Kino der
  MA gerade testet. Jetzt liest eine neue Methode `_autoFillAktiveTid()`
  die für `widget.kinoId` tatsächlich aktive TID aus
  `config/terminal_ids.json` (über `TerminalIdsConfigService`) und
  befüllt damit `_ecBelegLabels[0]`/`_ecBelegLabelController[0]`. Neue
  reine Methode `TerminalIdsConfigService.aktiveTid(kinoKuerzel,
  konfiguration)` kapselt die Konvention (Paco-Entscheidung
  2026-08-30, Option A): der erste Eintrag der TID-Liste eines
  Standorts gilt als aktiv, weitere Einträge sind Ersatz-/
  Zukunftsgeräte — deckt SB/CO/AT sauber ab, reicht für BT (2 aktive
  TIDs) noch nicht, ist dort aber erst relevant sobald Bar Tabak
  gebaut wird. Gondel (Platzhalter "XXXX") bekommt weiterhin den
  Platzhalter eingesetzt, bis Yannick echte TIDs liefert — bewusst kein
  Sonderfall dafür. Reiner Dev-Modus-Fix (gated hinter DevModus,
  keine Produktivauswirkung). Fünf neue Tests in
  terminal_ids_config_service_test.dart decken alle vier echten
  Standort-Fälle sowie ein unbekanntes Kürzel ab. Alle 117 Tests
  grün, flutter analyze sauber.

- Run 408: Verlauf-Detail, "Bargeld"-Kachel zeigt im Titelbereich
  (subtitle) jetzt den bereinigten Bar-Bestand
  (`a.barBestandAbzglWechselgeldCent`) statt des ungekürzten
  Kassenbestands (`a.kassenbestandGesamtCent`) — reiner Werte-
  Austausch, Label "Bargeld" unverändert, die aufklappbaren
  Unterzeilen (u. a. "Kassenbestand gesamt" mit dem alten Wert)
  bleiben ebenfalls unverändert bestehen. Paco-Notiz, per Screenshot
  präzisiert: der Gesamtbestand VOR Wechselgeld-Abzug war im
  Titelbereich irreführend, da er nicht dem tatsächlichen Bar-Umsatz
  entspricht. Neuer Widget-Test mit bewusst unterschiedlichen Werten
  für beide Felder (vorher identisch im Test-Helper, hätte den
  Unterschied nicht gezeigt) prüft, dass der bereinigte statt des
  ungekürzten Werts angezeigt wird. Alle 112 Tests grün, flutter
  analyze sauber.

- Run 407: Verlauf-Detail, Sende-Button zeigt jetzt "Jetzt senden"
  statt immer "Erneut senden", wenn ein Eintrag noch nie gesendet
  wurde (`_gesendetAm == null`, verlauf_detail_seite.dart). Gefunden
  beim Durchspielen des Szenarios "gar nicht versandt" (Run 400).
  Zwei neue Widget-Tests in verlauf_detail_seite_test.dart (Helper
  `abschluss()` um optionalen `gesendetAm`-Parameter erweitert): ohne
  gesendetAm zeigt der Button "Jetzt senden", mit gesetztem gesendetAm
  "Erneut senden". Alle 111 Tests grün, flutter analyze sauber.

- Run 406: Kino-/Bistro-SOLL-Kachel (Schritt 2), die beiden reinen
  Info-Zeilen "Umsätze gesamt (Info)" und "Umsätze abzgl. Ausgaben
  (Info)" entfernt (Divider + beide Rows + SizedBox dazwischen,
  schritt2_kino_soll_ausgaben_section.dart). Die zugrundeliegenden
  Werte gesamtUmsatzCent/gesamtNachAusgabenCent wurden dadurch tot —
  komplett durchgereicht entfernt: Konstruktor-Parameter des Widgets,
  Parameter+Übergabe in schritt2_gruppen_orchestrierung.dart, sowie
  die Berechnung an der Aufrufstelle in
  tagesabschluss_schritt2_seite.dart (kein totes Durchreichen stehen
  gelassen, wie im TODO gefordert). Neuer isolierter Widget-Test für
  Schritt2KinoSollUndAusgabenSection (erster Test für eine
  Schritt-2-Section überhaupt) prüft, dass die beiden Info-Zeilen
  nicht mehr im Baum stehen. Alle 109 Tests grün, flutter analyze
  sauber.

- Run 405: EC-Scan, Bestätigungs-SnackBar nach erfolgreichem Scan
  entfernt (`_starteEcBelegScan()`,
  tagesabschluss_schritt2_seite.dart). War überflüssig, da die
  EC-Kachel die übernommenen Daten direkt aufgeklappt sichtbar zeigt
  (`_ecKachelAufgeklappt = true` wird im selben Zug gesetzt). Nur die
  Erfolgs-SnackBar ("Scan bestätigt · Gesamt: X €") entfernt, die
  Fehler-SnackBars direkt darunter (unlesbarer Scan, Netzwerkfehler)
  bleiben unverändert bestehen. Kein neuer Test — die Änderung entfernt
  nur einen SnackBar-Aufruf, ein isolierter Test bräuchte einen
  aufwendigen Mock des kompletten Scan-HTTP-Flows für eine reine
  Entfernung ohne neues Verhalten; flutter analyze bestätigt keinen
  toten Code (temporäre `betrag`-Variable mit entfernt). Alle 108 Tests
  weiterhin grün, flutter analyze sauber.

- Run 404: Verlauf-Detail, "Ergebnis"-Kachel (Abschnitt 3, Gesamt SOLL/
  IST/Differenz) ist jetzt initial aufgeklappt (`initiallyExpanded:
  false` → `true` in verlauf_detail_seite.dart) statt wie die anderen
  beiden Kacheln ("Bargeld", "Belege") eingeklappt zu starten — Paco-
  Wunsch, das Ergebnis ist die zuerst relevante Information beim
  Oeffnen eines Verlaufseintrags. Ein reiner Wertewechsel, die anderen
  beiden ExpansionTiles bleiben unveraendert eingeklappt. Neuer
  Widget-Test in verlauf_detail_seite_test.dart prueft, dass "Gesamt
  SOLL" ohne vorheriges Antippen im Baum steht. Alle 108 Tests gruen,
  flutter analyze sauber.

- Run 403: Geschaeftstag-Cutoff von 6 auf 5 Uhr umgestellt (Yannick hat
  bestaetigt: Flurbocash erwartet den logischen Geschaeftstag mit Knick
  um 5 Uhr, nicht 6 Uhr, siehe .dev/flurbocash stuff/fragen_yannick.md
  Frage 2.6). Reiner Wertewechsel:
  DatumsHelper._geschaeftstagCutoffStunde (datums_helper.dart) von 6 auf
  5 — einzige Quelle fuer diese Regel, betrifft automatisch auch
  TagesabschlussFinalisierenUsecase.finalisieren() (nutzt dieselbe
  Methode, kein eigener Cutoff-Wert). Veralteter "6-Uhr-Knick"-Kommentar
  in lokaler_speicher.dart auf 5-Uhr korrigiert.
  Randfall geprueft wie im TODO gefordert: Abschluesse zwischen 5:00 und
  5:59 Uhr galten bisher als Vortag, zaehlen jetzt als aktueller Tag —
  zwei bestehende Tests (datums_helper_test.dart,
  tagesabschluss_finalisieren_usecase_test.dart) haben diese alte
  Grenze exakt bei 5:59 Uhr geprueft und wurden auf die neue Grenze
  (4:59 Uhr Vortag / 5:00 Uhr aktueller Tag) umgestellt, kein
  Test-Vorwand entfernt. Keine weiteren Code- oder UI-Stellen mit
  eigenem 6-Uhr-Wissen gefunden (per grep verifiziert). Alle 107 Tests
  gruen, flutter analyze sauber.

- Run 402: Regression aus Run 401 behoben — das gruene "gesendet"-Haekchen
  im Startmenue erschien seit Run 401 nie mehr, auch nicht nach einem
  erfolgreichen echten Versand. Ursache: `_pruefeAbrechnungHeuteGesendet()`
  (startmenue_seite.dart) las das Feld `isoDatum` aus der gespeicherten
  Sende-Signatur, aber Run 401 hat die Signatur auf
  `ApiUploadService.settlementsBody()` verengt — dieses Objekt enthaelt
  kein `isoDatum` mehr, der Vergleich war damit dauerhaft `false`.
  Fix: `LokalerSpeicher.speichereSendeBestaetigung()`
  (lokaler_speicher.dart) speichert das logische Sendedatum jetzt in
  einem eigenen SharedPreferences-Key (`sende_bestaetigung_datum_$kinoId`,
  neuer Pflicht-Parameter `isoDatum`), unabhaengig vom Inhalt/Format der
  Signatur selbst. `_pruefeAbrechnungHeuteGesendet()` liest dieses Feld
  jetzt direkt statt es aus der Signatur zu parsen (dart:convert-Import
  in startmenue_seite.dart dadurch ueberfluessig, entfernt). Geraete mit
  einer Sende-Signatur aus der Zeit vor Run 402 zeigen einmalig "nicht
  gesendet", bis der naechste echte Versand stattfindet — gleiches,
  bereits akzeptiertes Verhalten wie beim Uebergang auf das neue
  Signatur-Format in Run 401.
  Vier neue Tests in lokaler_speicher_test.dart (neue Gruppe
  "speichereSendeBestaetigung / ladeSendeBestaetigung*"): Signatur und
  isoDatum werden getrennt gespeichert/geladen, ohne vorherigen
  Sendevorgang liefert das Datum null, loescheSendeBestaetigung entfernt
  beide Werte, unterschiedliche Kinos speichern ihr Datum unabhaengig
  voneinander. Alle 106 Tests gruen, flutter analyze sauber.

- Run 401: `_sendeSignatur()` (tagesabschluss_schritt3_seite.dart) auf die
  Felder verengt, die tatsächlich an Flurbocash gehen. Anlass (Paco):
  der "gesendet"-Haken soll nur verschwinden, wenn sich fachlich etwas
  ändert, das FC auch wirklich bekommt — z. B. eine nachträglich
  korrigierte Differenz im Anfangsbestand geht an FC gar nicht raus und
  sollte den Haken nicht ungültig machen. Vorher enthielt die Signatur
  praktisch die komplette Schritt-1/2-Eingabe (Kino-/Bistro-SOLL,
  Stückzahlen, Beleg-Nr, EC-Uhrzeit, Differenz im Anfangsbestand, …),
  jetzt wird sie direkt aus `ApiUploadService.settlementsBody()`
  abgeleitet (abzüglich `sent_at`, das ist immer "jetzt" und darf nicht
  in den Vergleich einfließen) — damit können Signatur und tatsächlich
  gesendete Daten strukturell nicht mehr auseinanderlaufen. Deckt damit
  automatisch cash_total (Bargeldbestand bereinigt), note (Anmerkung)
  und terminals[] (Kartenumsätze pro Kartenart inkl. Belegfoto) ab.
  Absturzschutz ergänzt: `_terminalsListe()` innerhalb von
  `settlementsBody()` wirft bei unvollständigen EC-Daten bewusst eine
  Exception (z. B. EC-Umsatz ohne Kartenart-Aufschlüsselung) — das ist
  beim echten Versand erwünscht, durfte aber nicht die neue
  Signatur-Berechnung (u. a. beim Seitenaufbau) zum Absturz bringen;
  `_sendeSignatur()` fängt das jetzt ab und liefert einen Sentinel-Wert,
  der nie zu einer gültigen gespeicherten Signatur passt (Haken bleibt
  dann einfach aus statt die Seite crashen zu lassen).
  Nebeneffekt für Bestandsdaten: Geräte mit einer bereits gespeicherten
  Sende-Signatur im alten Format zeigen nach diesem Update einmalig
  "nicht gesendet", auch wenn tatsächlich schon gesendet wurde (altes
  und neues Format passen nicht zusammen) — harmlos, korrigiert sich
  von selbst beim nächsten tatsächlichen Versand.
  Fünf neue Tests in api_upload_service_test.dart (neue Gruppe
  "als Sende-Signatur"): sent_at fließt nicht ein, Differenz im
  Anfangsbestand ändert die Signatur nicht, Bargeldbestand- und
  Kartenart-Änderungen ändern sie, unvollständige EC-Daten werfen (wie
  von `_sendeSignatur()` erwartet) eine Exception statt still falsche
  Daten zu signieren. Alle 102 Tests grün, flutter analyze sauber.

- Run 400: TODO.md durchgesehen, neue Punkte sinnvoll einsortiert (siehe
  unten) und dabei drei veraltete Mailversand-Referenzen bereinigt
  (Paco-Entscheidung vom 2026-08-26: kein Mailversand als Fallback
  vorgesehen — betraf die Punkte "Mailversand" im Block "Blockiert",
  "Buchhaltungs-E-Mail konfigurierbar" sowie den Mail-Teil von "Erneut
  senden → Korrektur-Call"). Anschließend die Flurbocash-Sendeszenarien
  "2x versandt", "korrigiert + erneut versandt", "gar nicht versandt"
  per Code-Durchspiel geprüft (kein echter Sandbox-Call möglich) — dabei
  zwei konkrete Funde gemacht und behoben bzw. dokumentiert:
  (1) In tagesabschluss_schritt3_seite.dart war der Sende-Button nur
  während des Auto-Saves gesperrt (`buttonGesperrt = _autoSaveLaeuft`),
  nicht aber während des laufenden Uploads — ein zweiter, schneller Tap
  während die erste Anfrage noch offen war, löste tatsächlich einen
  zweiten, parallelen `_doApiUpload()`-Aufruf aus (`_apiUploadErledigt`
  wird erst NACH Abschluss des ersten Calls gesetzt, der Guard in
  `_zeigeAbschlussDialog()` griff also zu spät). Fix: `buttonGesperrt`
  um `_apiUploadLaeuft` erweitert, analog zum bereits korrekten Muster
  in verlauf_detail_seite.dart (`_erneutSenden()`, dort schon immer über
  die lokale `_sendet`-Variable gesperrt). (2) Der Sende-Button in
  verlauf_detail_seite.dart zeigt unabhängig vom Sende-Status immer den
  Text "Erneut senden", auch bei Einträgen die nie gesendet wurden
  (rotes NichtGesendetBadge) — nur dokumentiert (kein Bugfix in diesem
  Run, siehe TODO.md), da nicht Teil des ursprünglich vorgeschlagenen
  Run-400-Zielbereichs. Der dritte Fund (`ensure()`-by-date +
  PUT-Overwrite scheint Korrekturen bereits idempotent zu behandeln) ist
  nur aus dem Client-Code erschlossen, nicht am Server verifiziert — als
  Notiz in TODO.md festgehalten, keine Code-Änderung.
  Nebenbefund beim Vorbereiten dieses Runs: Zwischen dem letzten
  Snapshot dieser Session und "go" liefen parallel zwei weitere Runs auf
  demselben Arbeitsverzeichnis (399a8, 399b, siehe unten) — die bereits
  vor "go" lokal (unkommittiert) vorbereiteten TODO.md-Ergänzungen dieser
  Session wurden dabei in den Commit von Run 399b mit hineingezogen
  (gleiche Datei, keine Kollision, nichts verloren — geprüft per `git
  log`/`grep` vor dem Weiterarbeiten). Rein informativ, keine weitere
  Aktion nötig.
  Alle 97 Tests weiterhin grün, flutter analyze sauber.

- Run 399a8: Direkte Anweisung ohne eigene Run-Nummer (Fortsetzung der
  "a"-Kette — gleiches Thema wie Run 399a: Flurbocash-Übertragung
  debuggen). Nach Run 399a3 (Terminals pro Beleg statt pro TID) fiel
  beim Live-Test auf: FC-Dashboard zeigte bei zwei EC-Belegen mit
  identischer TID (SB, TID 54017635) nur den zuletzt im Array
  stehenden Eintrag — Verdacht: Flurbocash behandelt TID pro
  Abrechnung als eindeutigen Schlüssel (Upsert), wie es die eigene
  API-Doku für den Korrektur-Fall bereits beschreibt
  (`EXTERNAL_API_Schauburg_de.md`, Abschnitt "Korrekturen"). Um das
  ohne Browser-DevTools verifizieren zu können, zeigt ein neuer
  Dev-Modus-Button "Server-Antwort anzeigen" (Schritt 3, neben "JSON
  anzeigen") jetzt die tatsächliche Antwort des letzten echten
  settlements-Aufrufs (`report_id`, `entered_total_cents`,
  `discrepancy_cents`, ...). Dafür `ApiUploadService.upload()` von
  `Future<List<String>>` auf einen Record
  `Future<({List<String> warnungen, Map<String, dynamic>? serverAntwort})>`
  umgestellt (beide Aufrufstellen — Schritt 3 und Verlauf "Erneut
  senden" — angepasst); `_settlements()` gibt jetzt den geparsten
  JSON-Response-Body zurück statt ihn zu verwerfen. Rein additiv fürs
  Debugging, keine Änderung am tatsächlichen Sende-Verhalten. Alle 97
  Tests grün, flutter analyze sauber.

- Run 399b: Direkte Anweisung ohne eigene Run-Nummer (neues Thema,
  daher Buchstabe "b" statt Fortsetzung der "a"-Kette). Paco meldete:
  im Verlauf tauchten für heute zwei Abrechnungen auf, und "Übertrag
  auf Umschlag" auf der Startseite fragte deshalb nach, welche
  gemeint sei. Ursache laut Paco: er ist beim Testen mehrfach von
  Schritt 3 ("Übertrag") zurück zu Schritt 2 ("Bargeld zählen")
  gegangen, um zu korrigieren. Rückfrage vor der Umsetzung: pauschal
  immer nur den neuesten Eintrag pro Tag anzuzeigen widerspricht der
  Bar-Tabak-Regel (`Kino.maxAbrechnungenProTag`, aktuell 2, siehe
  `speichere_tagesabschluss_usecase.dart`) und der in TODO.md
  notierten künftigen "Korrektur"-Badge-Idee (2026-08-22) — beide
  sind aber laut TODO.md noch nicht umgesetzt, Paco hat sich nach
  dieser Rückfrage bewusst für "immer nur der neueste Eintrag pro
  Tag" entschieden.
  Fix: neue Methode
  `LokalerSpeicher.ladeFinaleTagesabschluesseNeuesteProTag()`
  (lokaler_speicher.dart) gruppiert die geladenen Abschlüsse nach
  Kalendertag (`DatumsHelper.isoDatum(datum)`) und behält pro Tag nur
  den Eintrag mit dem spätesten `createdAt`. `verlauf_seite.dart`
  nutzt diese Methode jetzt statt der ungefilterten
  `ladeFinaleTagesabschluesse()`. `ladeHeutigeFinaleTagesabschluesse()`
  baut jetzt ebenfalls auf der neuen Methode auf, wodurch die Liste
  `_heutigeAbschluesse` in `startmenue_seite.dart` nie mehr als einen
  Eintrag enthalten kann — die dortige Auswahl-BottomSheet-Logik
  ("Welche Abrechnung von heute?") war damit unerreichbarer Code und
  wurde entfernt, `_oeffneUebertragUmschlag()` navigiert jetzt direkt
  mit `heutige.first`. `SpeichereTagesabschlussUsecase` verwendet
  weiterhin bewusst die ungefilterte `ladeFinaleTagesabschluesse()`,
  da die Duplikat-/Ersetzen-Logik dort alle Rohdaten sehen muss.
  Neuer Unit-Test `test/storage/lokaler_speicher_test.dart` (zwei
  Fälle: mehrere Einträge desselben Tages → nur der neueste bleibt;
  Einträge verschiedener Tage bleiben alle erhalten, neuester Tag
  zuerst). TODO.md an den zwei betroffenen Stellen (Bar Tabak,
  Korrektur-Badge-Idee) um einen Hinweis auf diese neue
  Anzeige-Regel ergänzt, damit beide künftigen Features das bei der
  Umsetzung berücksichtigen.

- Run 399a7: Direkte Anweisung ohne eigene Run-Nummer (Korrektur zu
  Run 399a4). Paco hat 399a4 live getestet: im sichtbaren
  Kommentarfeld stand nur das nackte Wort "testdaten", ohne den in
  399a4 eingeführten Zeitstempel. Ursache: `_wendeDevModusKommentarAn()`
  (seit Run 399a3, Vorbefüllung des sichtbaren Felds nach dem Laden
  des Entwurfs) trug weiterhin nur das nackte Wort ein. Dadurch fand
  `_anmerkungFuerUebertragung()` beim Übergang zu Schritt 3 das Wort
  "testdaten" schon vor und übersprang wegen des Duplikat-Checks das
  Anhängen des Zeitstempels — der 399a4-Fix griff dadurch faktisch nie.
  Fix (`tagesabschluss_schritt2_seite.dart`): neue gemeinsame Helfer-
  Methode `_testdatenKennzeichenMitZeitstempel()`, von beiden Stellen
  genutzt. `_wendeDevModusKommentarAn()` trägt jetzt direkt
  "testdaten TT.M. Wochentag HH:mm" ins sichtbare Feld ein;
  `_anmerkungFuerUebertragung()` bleibt als Absicherung bestehen,
  greift aber nur noch, falls das Feld manuell auf das nackte Wort
  ohne Zeitstempel gesetzt wurde. Kein neuer Unit-Test (private
  Methoden einer StatefulWidget-State-Klasse, kein bestehender
  Test-Zugriffspunkt für dieses Widget) — Verifikation über Pacos
  manuellen Test.

- Run 399a6: Direkte Anweisung ohne eigene Run-Nummer (Korrektur zu
  Run 399a5). Paco wollte den TID-Hinweis nicht erst als SnackBar
  nach dem Bestätigen, sondern schon im Bestätigungs-Popup selbst.
  `beleg_scan_bestaetigen_dialog.dart`: neuer optionaler Parameter
  `tidKonfigWarnung` an `zeigeBelegScanBestaetigenDialog()` — zeigt
  bei Abweichung eine rote Warnzeile direkt unter der TID-Anzeige
  ("<Warntext aus ApiUploadService.pruefeTerminalIdsGegenKonfiguration>
  TID falsch? Nochmals scannen oder nach dem „Übernehmen" manuell
  korrigieren."). `tagesabschluss_schritt2_seite.dart`: neue Methode
  `_pruefeTidKonfigWarnung()` prüft die erkannte TID VOR dem Öffnen
  des Popups (statt danach); die SnackBar-Ergänzung aus Run 399a5
  wieder entfernt ("Scan bestätigt"-SnackBar zeigt wieder nur den
  Betrag, ohne TID-Warnung — die steht jetzt im Popup). Der Check
  beim Upload in Schritt 3 bleibt unverändert als zusätzliches
  Sicherheitsnetz bestehen (z. B. bei manuell nachgetragener TID
  ohne erneuten Scan).

- Run 399a5: Direkte Anweisung ohne eigene Run-Nummer (Ergänzung zu
  Run 399a4). Zwei Teile:
  1) `config/terminal_ids.json`: neue Terminal-IDs von Paco ergänzt —
     BT (Bar Tabak): 60561992, 60561993; SB (Schauburg): 60561994,
     60561996, 60561997; CO (Cinema Ostertor): 60561995. Bestehende
     TIDs unverändert.
  2) TODO.md-Punkt "TID-Whitelist editierbar + Prüfung beim Scannen",
     Teilpunkt (a) umgesetzt: die TID wird jetzt direkt nach dem
     BelegScan in Schritt 2 gegen `config/terminal_ids.json` geprüft,
     nicht mehr erst beim Upload in Schritt 3. Neue Methode
     `_pruefeTidGegenKonfiguration()` (tagesabschluss_schritt2_seite.dart)
     ruft dieselbe, bereits bestehende Prüf-Logik
     `ApiUploadService.pruefeTerminalIdsGegenKonfiguration()` auf (keine
     Duplikation) und hängt eine eventuelle Warnung an die
     "Scan bestätigt"-SnackBar an (Format wie in Schritt 3: "— Achtung:
     ..."). Bewusst weiterhin nicht blockierend — siehe TODO.md,
     Referenzliste für einige Standorte laut Yannick noch unbestätigt.
     Der bestehende Check beim Upload in Schritt 3 bleibt zusätzlich
     bestehen (Sicherheitsnetz, z. B. bei manuell nachgetragener TID
     ohne erneuten Scan). Teilpunkt (b) (editierbare Felder in den
     Einstellungen statt statischer JSON-Datei) bleibt offen in
     TODO.md.

- Run 399a4: Direkte Anweisungen ohne eigene Run-Nummer (Ergänzung zu
  Run 399a3), zwei Fixes rund um das Dev-Modus-Kennzeichen "testdaten"
  im Kommentarfeld (Anmerkung):
  1) `_anmerkungFuerUebertragung()` (tagesabschluss_schritt2_seite.dart)
     hängte bisher nur das nackte Wort "testdaten" an die Anmerkung an,
     wenn Dev-Modus aktiv ist. Jetzt zusätzlich Sende-Datum und
     -Uhrzeit im Format `d.M. EEE HH:mm` (z. B. "testdaten 26.9. Mo
     12:34"), damit im Dev-Modus erzeugte Testabrechnungen auch
     zeitlich zuordenbar bleiben. Der Duplikat-Check, der ein erneutes
     Anhängen verhindert, prüft weiterhin nur auf das Wort "testdaten"
     (nicht auf den Zeitstempel), sonst würde bei jedem Aufruf ein
     neuer Zeitstempel angehängt.
  2) `SpeichereTagesabschlussUsecase.ausfuehren()`
     (speichere_tagesabschluss_usecase.dart): die Duplikat-Prüfung pro
     Kino und Kalendertag (max. `Kino.maxAbrechnungenProTag`) zählte
     bisher jeden vorhandenen Abschluss mit, auch reine Dev-Modus-
     Testläufe. Neue Helfermethode `_istTestdatenEintrag()` klammert
     vorhandene Abschlüsse mit "testdaten" in der Anmerkung jetzt aus
     der Zählung aus — Testläufe blockieren damit nicht mehr die
     Duplikat-Prüfung für eine echte Abrechnung desselben Tages.
  Zusätzlich geprüft (keine Änderung nötig): das sichtbare
  Kommentarfeld war bereits vom Dev-Modus-Auto-Fill ausgenommen —
  `_autoFillDev()` und `_leereAlleFelder(Dev)` fassen
  `_anmerkung`/`_anmerkungController` an keiner Stelle an, das
  Vorbefüllen mit "testdaten" läuft ausschließlich über die
  dedizierte `_wendeDevModusKommentarAn()`.

- Run 399a3: Direkte Anweisung ohne eigene Run-Nummer (Ergänzung zu
  Run 399a2). Paco hat Run 399a2 live getestet (SB, zwei EC-Belege mit
  identischer TID 54017635 — einer per Dev-Tools-Auto-Fill, einer
  echt gescannt) und drei echte Bugs gefunden:
  1) `_terminalsListe()` (api_upload_service.dart) gruppierte
     `zahlungsartenAufschluesselung` per TID-Text und summierte
     Beträge zweier Belege mit gleicher TID zu EINER `terminals[]`-
     Zeile statt zwei separate Einträge zu senden. Bereits vorher in
     TODO.md offen dokumentiert ("Terminals bei doppelter TID am
     selben Tag") und von Yannick am 2026-08-26 beantwortet (siehe
     `.dev/flurbocash stuff/fragen_yannick.md`, Frage 2.1): zwei
     separate `terminals[]`-Einträge mit identischer TID gewünscht,
     Flurbocash verarbeitet das korrekt. Fix: `ZahlungsartErgebnis`
     bekommt ein neues `belegIndex`-Feld (gesetzt in
     `_baueZahlungsartenListe()`, tagesabschluss_schritt2_seite.dart),
     `_terminalsListe()` gruppiert jetzt primär danach statt nach TID
     — jeder Beleg wird ein eigener Eintrag, auch bei gleicher TID.
     Für ältere, vor diesem Fix gespeicherte Abrechnungen ohne
     `belegIndex` (z. B. "Erneut senden" aus dem Verlauf) bleibt die
     alte TID-Gruppierung als Fallback erhalten — kein Bruch bei
     bereits gespeicherten Abschlüssen. `_fotoProTid()` entsprechend
     zu `_fotoProGruppe()` erweitert (gleiches Gruppierungsschema),
     wodurch die bisherige "letztes Foto gewinnt bei gleicher TID"-
     Unschärfe für neue Daten komplett entfällt: jeder Beleg hat nun
     ohnehin nur sein eigenes Foto.
  2) `_zeigeFlurbocashJson()` (tagesabschluss_schritt3_seite.dart)
     stellte das komplette Beleg-Foto als einen einzigen, hunderte KB
     langen Base64-String ohne Umbruch in einem `SelectableText`
     dar — das hat Flutters Text-Layout beim Testen zuverlässig zum
     Absturz gebracht ("kurz JSON sichtbar, dann Absturz zurück zur
     Kino-Auswahl-Seite", reproduzierbar nur beim Antippen von
     "JSON anzeigen"). Fix: neue Hilfsfunktion
     `_fuerAnzeigeGekuerzt()` ersetzt `receipt_photo` in der
     Debug-Anzeige durch `<base64, N Zeichen>` — der tatsächlich
     gesendete Request (`ApiUploadService.settlementsBody()`) bleibt
     unverändert vollständig, betrifft nur die lokale Anzeige.
     Zusätzlich `_zeigeFlurbocashJson()` jetzt mit try/catch statt
     einer ungefangenen Exception bei Berechnungsfehlern.
  3) Sichtbares Kommentarfeld in Schritt 2 blieb trotz aktivem
     Dev-Modus leer — die "testdaten"-Ergänzung aus Run 399a griff
     bisher nur beim unsichtbaren Übergang zu Schritt 3
     (`_anmerkungFuerUebertragung()`), nicht im tatsächlich
     angezeigten Textfeld. Neue Methode
     `_wendeDevModusKommentarAn()` (tagesabschluss_schritt2_seite.dart)
     füllt das sichtbare Feld nach dem Laden des Entwurfs automatisch
     mit "testdaten", sofern noch kein eigener Kommentar vorhanden ist.
  Verworfen als Ursache (Paco-Feedback): PWA-Auto-Reload
  (`main.dart:72-74`) — trat bei Paco reproduzierbar NUR beim
  JSON-Debug-Button auf, nicht zufällig verteilt, passt also nicht als
  Erklärung. Dieser Mechanismus ("reloadPage() ungefragt bei jeder neu
  erkannten Version, alle 20s geprüft") bleibt trotzdem ein
  eigenständig gefundenes Verbesserungspotential (Paco: "das ist doof",
  wünscht sich Update-Anwendung nur 1x täglich bzw. außerhalb der
  Abrechnungszeit) — als eigener Punkt in TODO.md aufgenommen, in
  diesem Run NICHT umgesetzt.
  2 neue Tests in test/services/api_upload_service_test.dart (TID-Fix
  + Alt-Daten-Fallback). Alle 95 Tests grün, flutter analyze sauber.

- Run 399a2: Direkte Anweisung ohne eigene Run-Nummer (Ergänzung zu
  Run 399a). Paco fragte nach, ob die neuen Änderungen tatsächlich
  getestet wurden — bis dahin gab es nur flutter analyze + die reinen
  Unit-Tests, keine Widget-Ebene für die neue Verlauf-Miniatur. Neuer
  Test test/pages/verlauf_detail_seite_test.dart deckt jetzt genau
  das ab: (1) kein Beleg-Foto → keine Miniatur, Seite rendert fehlerfrei,
  (2) Beleg-Foto vorhanden → Miniatur mit TID-Label erscheint, Antippen
  öffnet die Vollbild-Ansicht mit InteractiveViewer. Dabei echten Bug in
  der TEST-Hilfsfunktion gefunden und behoben (keine Produktivcode-
  Änderung): Die zur Laufzeit per dart:ui (Canvas → Image → toByteData)
  erzeugten PNG-Testbytes hingen ohne `tester.runAsync()` 10 Minuten im
  Timeout, weil dieser Rasterizer-Roundtrip ein echter Async-Vorgang ist,
  den die Fake-Uhr von flutter_test nicht von selbst vorantreibt — nach
  dem Fix läuft der Test in <1s durch. Keine Produktivcode-Änderung,
  nur der neue Test + Versionsbump. Ungetestet bleibt weiterhin: der
  echte Kamera-Scan-Flow (Schritt 2) und ein echter Versand gegen die
  Flurbocash-Sandbox mit den neuen Feldern — das kann nur Paco am
  Gerät/Browser verifizieren (siehe Run-Ablauf-Regel "Run gilt erst als
  abgeschlossen, wenn Paco lokal getestet hat").

- Run 399a: Direkte Anweisung ohne eigene Run-Nummer (Ergänzung zu
  Run 399). Yannick hat den Vertrag für Beleg-Fotos in der
  Flurbocash-Übertragung per Beispiel-PUT geliefert. Umgesetzt:
  1) `note` (Kommentarfeld aus Schritt 2) wird jetzt im settlement
     mitgeschickt, sofern nicht leer. Im Dev-Modus (Auto-Fill) wird
     automatisch das Kennzeichen "testdaten" ergänzt
     (`_anmerkungFuerUebertragung()` in
     tagesabschluss_schritt2_seite.dart), damit mit Dummy-Zahlen
     erzeugte Testabrechnungen für Yannick/Buchhaltung erkennbar
     bleiben, auch wenn der Dev-Modus bis zum tatsächlichen Versand
     wieder ausgeschaltet wird.
  2) `sent_at` (ISO-Zeitstempel des Sendevorgangs) neu im settlement,
     `settlementsBody()` bekommt dafür einen optionalen `jetzt`-
     Parameter für Tests. Laut Yannick werden unbekannte/ungenutzte
     Felder serverseitig ignoriert.
  3) `terminals[].receipt_photo` (base64) + `receipt_media_type`:
     Der bereits für den KI-Call kodierte Beleg-Scan wird jetzt bis
     zum Flurbocash-Upload durchgereicht statt nach der KI-Auswertung
     verworfen zu werden. `BelegScanService.scan()` gibt dafür ein
     Record mit `ergebnis`/`fotoBase64`/`fotoMediaType` zurück statt
     nur `BelegScanErgebnis`. Schritt 2 hält Foto + Media-Type pro
     Beleg-Index in zwei neuen Listen (`_ecBelegFotosBase64`,
     `_ecBelegFotosMediaTypen`), parallel zu `_ecBelegLabels` (TID) —
     an allen Stellen mitgeführt, an denen auch `_ecBelegLabels`
     wächst/schrumpft/zurückgesetzt wird. `TagesabschlussFinal` trägt
     beide Listen dauerhaft (auch für Verlauf/Wiederversand).
     `api_upload_service.dart` ordnet das Foto in `_fotoProTid()` der
     passenden TID zu und hängt es nur an, wenn eins vorliegt; teilen
     sich zwei Beleg-Scans dieselbe TID, gewinnt der zuletzt
     gescannte (Fotos sind anders als Kartenbeträge nicht
     summierbar). Kein Resize/Kompression (unverändert wie beim
     KI-Call).
  Zusätzlich (Paco-Wunsch, selber Run): Verlauf-Detailseite zeigt
  gescannte Belege als antippbare Miniaturansicht im Abschnitt
  "Belege", Antippen öffnet eine Vollbild-Ansicht mit Pinch-Zoom
  (`_belegFotoZeilen()`/`_belegFotoThumbnail()`/
  `_zeigeBelegFotoVollbild()` in verlauf_detail_seite.dart) — rein
  mit Flutter-Bordmitteln (`Image.memory` + `InteractiveViewer`),
  keine neue Dependency. Ein Export-/Teilen-Button ist NICHT
  enthalten: Standard-Lock verlangt für neue Dependencies
  (`share_plus`) bzw. Build-/Tooling-Änderungen (dependency-freier
  Web-Download über `dart:js_interop`) Pacos explizite Freigabe —
  siehe neuer TODO-Punkt unter "Verlauf".
  `EXTERNAL_API_Schauburg_de.md` entsprechend um die vier neuen
  Felder ergänzt. Tests ergänzt in
  test/services/api_upload_service_test.dart (note/sent_at/
  receipt_photo-Zuordnung/kein-Foto-Fall) und
  test/domain/tagesabschluss_finalisieren_usecase_test.dart
  (Foto-Listen-Durchreichung + Leer-zu-null-Normalisierung).
  Beim Gegenlesen von `.dev/flurbocash stuff/fragen_yannick.md`
  (Pacos eigene, im Arbeitsverzeichnis offene Notizen, nicht Teil
  dieses Runs, aber mitcommittet) aufgefallen und in TODO.md
  nachgezogen: (a) Yannick hat die bestehende offene Frage "Terminals
  bei doppelter TID" bereits beantwortet — zwei EC-Belege derselben
  TID sollen als zwei separate `terminals[]`-Einträge mit identischer
  TID übertragen werden, nicht wie aktuell im Code zu einer Zeile
  summiert (`_terminalsListe()`/`proTid`). Das betrifft direkt die
  neue Foto-Zuordnung: `_fotoProTid()`s "letztes Foto gewinnt"-Regel
  ist nur ein Provisorium unter der noch-alten
  Summier-Logik und sollte mit diesem Code-Fix zusammen angegangen
  werden (siehe TODO.md/TODO_ERLEDIGT.md). (b) Mitarbeitername war
  laut Frage 2.3 mitgeplant, aber nicht Teil des heutigen Auftrags —
  in TODO.md als offener Punkt ergänzt statt eigenmächtig mit
  umgesetzt.

- Run 399: Diagnose zu falsch/als 0€ ankommenden Flurbocash-Beträgen
  (Meldung: MA-Abrechnung kam mit 0€ an, Pacos eigene Abrechnung mit
  falschen Beträgen). Diagnose per neuer/erweiterter Unit-Tests in
  test/services/api_upload_service_test.dart aufgedeckte und behobene
  Bugs in api_upload_service.dart:
  1) _kartenartMapping war ein exaktes String-Lookup ohne .trim()/
     Normalisierung — vom Beleg-Scan gelieferte Varianten wie
     "MASTERCARD" (Großschreibung) oder " Girocard" (Leerzeichen)
     matchten nicht und der Betrag wurde in _terminalsListe()
     kommentarlos übersprungen (`continue`), ohne Fehlermeldung.
     Fix: Mapping-Keys normalisiert (kleingeschrieben), Lookup macht
     jetzt `z.art.trim().toLowerCase()`. Für eine danach immer noch
     unbekannte Kartenart (z. B. eine nicht unterstützte Kartenmarke)
     wirft die Funktion jetzt eine Exception statt den Betrag still
     zu verwerfen.
  2) Keine Konsistenzprüfung zwischen ecUmsatzGesamtCent (Summe der
     Beleg-Gesamtbeträge, siehe tagesabschluss_finalisieren_usecase.dart)
     und der Summe der zahlungsartenAufschluesselung — beides sind
     unabhängige Datenquellen, die auseinanderlaufen können (z. B.
     Beleg-Betrag in Schritt 2 nachträglich manuell korrigiert, ohne
     die Kartenart-Zeilen anzupassen). Fix: _terminalsListe() prüft
     nach dem Aufbau der Terminal-Liste, ob deren Summe zu
     ecUmsatzGesamtCent passt, und wirft sonst eine Exception mit
     beiden Beträgen in der Meldung.
  Zusätzlich neue, von Paco angeforderte Maßnahme (deckt sich mit dem
  bereits vorhandenen TODO-Punkt "TID-Whitelist konfigurierbar +
  Abgleich beim Scannen"): Abgleich der zu sendenden TIDs gegen
  config/terminal_ids.json, neuer Service
  lib/services/terminal_ids_config_service.dart (Datei jetzt auch als
  Asset in pubspec.yaml gelistet). Geprüft wird direkt vor dem
  Flurbocash-Call in ApiUploadService.upload() (nicht beim Scannen wie
  im TODO-Punkt skizziert — siehe Bericht/Rückfrage im Chat, Ort war
  Paco zur Entscheidung freigestellt). Bewusst NICHT als Exception:
  TODO.md dokumentiert, dass die TIDs in terminal_ids.json für alle
  Standorte noch nicht von Yannick bestätigt sind (Gondel hat nur den
  Platzhalter "XXXX") — ein harter Block hätte also potenziell
  korrekte Abrechnungen verhindern können. Stattdessen liefert
  upload() jetzt `Future<List<String>>` (Warnungen statt `void`);
  tagesabschluss_schritt3_seite.dart hängt vorhandene Warnungen an die
  Erfolgs-SnackBar an ("API Upload gesendet — Achtung: ..."), blockiert
  den Versand aber nicht.
  Weitere Diagnose-Funde (nicht in diesem Run behoben, siehe Chat-
  Bericht): isCorsArtFehler()-Fallback markiert Upload bei jedem
  generischen Netzwerkfehler als erfolgreich, nicht nur bei echtem
  CORS — Risiko in Kombination mit dem bekannten Gäste-WLAN-Port-Block.
  Sowie: settlement_number wird nirgends gesetzt, jeder Upload-Versuch
  legt laut EXTERNAL_API_Schauburg_de.md eine neue statt eine
  korrigierte Abrechnung an — deckt sich mit dem bereits vorhandenen
  TODO-Punkt "Erneut senden → Korrektur-Call + Max-4-Fehlermeldung".
  9 neue/geänderte Testfälle, `flutter analyze` sauber, `flutter test`
  85/85 grün. Version 0.9.71+399. Dateien: api_upload_service.dart,
  terminal_ids_config_service.dart (neu), tagesabschluss_schritt3_seite.dart,
  pubspec.yaml, app_version.dart, test/services/api_upload_service_test.dart.

- Run 398b: Direkte Anweisung ohne eigene Run-Nummer, drei Punkte aus
  Pacos Feedback zu Run 396a, alle in derselben Nachricht:
  1) Revert Run 396a: Paco erkannte beim Testen selbst, dass die
     Logik keinen Sinn ergibt — "Wenn der Verlauf-Eintrag nach dem
     Senden gelöscht wird, wurden die Daten ja trotzdem gesendet."
     Der grüne "gesendet"-Haken im Startmenü soll widerspiegeln, ob
     heute erfolgreich an Flurbocash gesendet wurde, nicht ob noch
     ein lokaler Verlaufseintrag existiert. Der in Run 396a
     ergänzte Aufruf von loescheSendeBestaetigung() innerhalb von
     LokalerSpeicher.loescheFinalenTagesabschluss() wurde entfernt
     (Datei: lib/storage/lokaler_speicher.dart). Geprüft: Run 397s
     "Heutige Abrechnung zurücksetzen (Test)"-Button ruft
     loescheSendeBestaetigung() bereits selbst explizit auf, ist von
     diesem Revert also nicht betroffen.
  2) Verlauf-Löschen nur noch als Admin: Paco fand, Verlauf-Einträge
     sollten nicht frei löschbar sein, nur als Admin. Es existiert
     bereits ein PIN-geschützter Admin-Bereich in den Einstellungen
     (PIN-Abfrage, Session hält für die App-Laufzeit). Das bisher
     private Session-Flag `_adminSessionEntsperrt` aus
     einstellungen_seite.dart wurde in eine neue, kleine Klasse
     `AdminSession` ausgelagert (lib/services/admin_session.dart),
     damit auch andere Seiten darauf zugreifen können. Der
     Löschen-Button in der Verlauf-Liste (verlauf_seite.dart) und
     der "Eintrag löschen"-Button in der Verlauf-Detailseite
     (verlauf_detail_seite.dart) sind jetzt nur sichtbar, wenn
     `AdminSession.entsperrt == true` — d. h. die Admin-Session wurde
     in dieser App-Session bereits über die Einstellungen (PIN)
     entsperrt. Kein PIN-Prompt direkt aus dem Verlauf heraus (bewusst
     einfachste Umsetzung); MA ohne entsperrte Admin-Session sehen
     keinen Löschen-Button mehr, weder in der Liste noch in der
     Detailseite.
  3) TODO.md präzisiert (nur Dokumentation): Pacos Idee, dass eine
     Korrektur-Sendung einen zusätzlichen Verlaufseintrag mit
     "Heute"- und neuem "Korr."-Badge anlegen soll (statt nur
     gesendetAm am bestehenden Eintrag zu aktualisieren), wurde als
     Ergänzung beim bestehenden Punkt "'Erneut senden' →
     Korrektur-Call + Max-4-Fehlermeldung" (Flurbocash
     API-Integration) eingetragen — keine Umsetzung, da inhaltlich an
     die noch offene settlement_number-Klärung mit Yannick/IT
     gekoppelt.
  Zusätzlich: Paco bat allgemein darum, künftige Anweisungen vor der
  Umsetzung stärker auf fachliche Logik/Praktikabilität zu prüfen und
  bei Unstimmigkeiten aktiv zu warnen statt blind umzusetzen — als
  Feedback-Memory gespeichert, kein Code-Effekt in diesem Run.
  Dateien: lib/storage/lokaler_speicher.dart,
  lib/services/admin_session.dart (neu),
  lib/pages/einstellungen_seite.dart, lib/pages/verlauf_seite.dart,
  lib/pages/verlauf_detail_seite.dart, TODO.md.

- Run 398a2: Direkte Anweisung ohne eigene Run-Nummer, Korrektur zu
  Run 398a Punkt 8 (Typ: documentation, reine TODO.md-Pflege, kein
  App-Code geändert). Paco wies zurück: Die Prämisse "iOS wird nicht
  gebraucht" in "CocoaPods entfernen" war falsch — er nutzt die
  native iOS-App aktiv zum schnellen Design-Testen. Zusätzlich bat
  er, zu recherchieren, was Apple/Flutter bei CocoaPods geändert
  haben ("irgendwas mit Swift"). Recherche (WebSearch/WebFetch,
  offizielle Flutter-Doku): Flutter ersetzt CocoaPods durch Swift
  Package Manager (SPM) als Standard-Abhängigkeitsverwaltung für
  iOS/macOS, seit Flutter 3.44 (Projekt: 3.44.5) bereits aktiv;
  CocoaPods-Registry wird am 2. Dezember 2026 read-only. Migration
  läuft laut Flutter-Team automatisch über die CLI beim
  iOS-Run/-Build, Podfile bleibt als Fallback für Plugins ohne
  SPM-Support bestehen. Code-Check bestätigt, dass die Migration in
  diesem Projekt bereits (automatisch) stattgefunden hat:
  FlutterGeneratedPluginSwiftPackage ist schon mehrfach in
  ios/Runner.xcodeproj/project.pbxproj verankert, und
  ios/Podfile.lock enthält nur noch den internen "Flutter"-Pod ohne
  echte Plugin-Pods — CocoaPods läuft aktuell faktisch leer mit.
  TODO.md-Punkt entsprechend korrigiert: kein "einfach löschen"
  mehr, sondern erst ein realer `flutter build ios`/Xcode-Testlauf
  ohne Podfile zur Absicherung, dann Entfernen von ios/Podfile,
  ios/Podfile.lock, ios/Pods/. Datei: TODO.md.

- Run 398a: Direkte Anweisung ohne eigene Run-Nummer (Typ:
  documentation, reine TODO.md-Pflege, kein App-Code geändert). Paco
  hat 9 neue Punkte zum Einordnen genannt; vor dem Eintragen jeweils
  geprüft, ob bereits erledigt oder mit bestehenden Punkten
  überschneidend:
  1) Offline-Hinweis bei BelegScan → neuer Punkt in "Kleine Fixes":
     Verbindungsprüfung beim Foto-Icon-Tap existiert bereits
     (`_starteEcBelegScan()`, tagesabschluss_schritt2_seite.dart),
     zeigt aber nur generische Meldung statt Hinweis auf manuelle
     Eingabe — Text ergänzen, keine neue Logik nötig.
  2) "Finde doppelte Implementierungen" → bereits als laufende Serie
     "Duplikat-/Abstraktions-Audit" in TODO.md vorhanden (Run 373 ff.,
     Kandidatensuche ausdrücklich als offen markiert) — keine
     Dopplung angelegt.
  3) TID-Vorgaben/Einstellungen-Felder → deckt sich mit bereits
     vorhandenem Punkt "TID-Whitelist konfigurierbar" (Einstellungen
     & Konfiguration) — Punkt umbenannt/präzisiert zu "TID-Whitelist
     konfigurierbar + Abgleich beim Scannen" mit Verweis auf
     config/terminal_ids.json und Querverweis zum blockierten Punkt
     "Registrierte TIDs pro Standort".
  4) Grüner Haken übersteht 6-Uhr-Knick bei App im Hintergrund →
     neuer Punkt in "Kleine Fixes". Code-Analyse ergab konkrete
     Ursache: `_pruefeAbrechnungHeuteGesendet()` in
     startmenue_seite.dart läuft nur bei initState()/didPopNext(),
     es fehlt ein AppLifecycleState-Listener für Resume aus dem
     Hintergrund. Ausdrücklich nicht zu verwechseln mit dem bereits
     in Run 396a behobenen Löschen-Fall.
  5) Verlauf: Bargeld-/Kartenzahlungen-Unterkategorien einzeln
     klappbar → neuer Punkt in neuer Unterrubrik "Verlauf" unter
     Mittlere Features, mit Methodenverweisen in
     verlauf_detail_seite.dart.
  6) Grünes "gesendet"-Badge im Verlauf → neuer Punkt in derselben
     neuen Unterrubrik; aktuell existiert nur das negative
     NichtGesendetBadge.
  7) Nachfrage, ob der Bug "gesendete Einträge zeigen weiterhin
     'noch nicht gesendet'" schon dokumentiert ist → geprüft: ja,
     bereits vollständig in Run 396 behoben (beide Ursachen). Kein
     neuer TODO-Punkt, stattdessen Klarstellung direkt beim neuen
     Badge-Punkt ergänzt, damit die beiden Themen nicht verwechselt
     werden.
  8) CocoaPods entfernen → neuer Punkt in "Kleine Fixes"
     (ios/Podfile, ios/Podfile.lock), mit Hinweis, vor dem Löschen
     gegenzuprüfen ob natives iOS-Build noch gebraucht wird.
  9) Redundanzen in TODO.md konsolidieren → als Teil dieses Runs
     erledigt (siehe Punkte 2/3/7 oben plus Kopfzeile aktualisiert).
  Keine sonstigen TODO.md-Inhalte umformuliert oder verschoben.
  Datei: TODO.md.

- Run 398: QR-Code wieder eingebaut (Typ: standard). Anlass:
  Paco-Wunsch — für die Neuinstallation der PWA auf dem SB-Device
  (nach der Umstellung von display "standalone" auf "fullscreen"
  in web/manifest.json) wird der QR-Code wieder gebraucht, der auf
  https://pacodemant.github.io/kino-tagesabschluss/ zeigt (Live-
  URL der Web-App, in Run 372 als "wird nicht mehr gebraucht"
  entfernt). Asset assets/images/qr_webapp_github.png unverändert
  aus der Git-Historie (Commit vor ac14c5f) wiederhergestellt,
  Eintrag in pubspec.yaml (`assets:`) sowie Image.asset + SizedBox
  in kinoauswahl_seite.dart und startmenue_seite.dart wieder
  eingefügt (direkt unter AppVersion.text, wie vor der Entfernung).
  Version 0.9.70+398. Dateien: kinoauswahl_seite.dart,
  startmenue_seite.dart, pubspec.yaml, app_version.dart,
  assets/images/qr_webapp_github.png (wiederhergestellt).
  Zusätzlich eine bereits von Paco manuell vorbereitete, noch
  uncommittete Textänderung in kurzeinstieg_seite.dart
  mitcommittet: In Zeile 54 den ungültigen Zeilenumbruch "\br"
  (kein gültiges Dart-Escape) auf "\n" korrigiert, Rest der
  Zeile ("(Vorläufiger Hilfetext)") unverändert von Paco
  übernommen.

- Run 397a: Direkte Anweisung ohne eigene Run-Nummer. Manuell von
  Paco vorbereitete Textänderung nachträglich mitcommittet: Titel
  eines ExpansionTile in der Verlauf-Detailansicht von
  "Geldzählung" auf "Bargeld" geändert. Datei:
  lib/pages/verlauf_detail_seite.dart. Zusätzlich zwei bisher
  untracked Dev-Notizen aufgenommen: .dev/finale_codeueberpruefung.md
  (Checkliste für eine künftige Codeüberprüfung),
  .dev/hilfetexte.md (Entwurf eines Hilfetexts "App scheint nicht
  zu starten").

- Run 397: Neuer Button "Heutige Abrechnung zurücksetzen (Test)" in
  den Einstellungen, direkt unter "App neu laden" — löscht für den
  aktuell gewählten Standort den Schritt-1-Entwurf
  (AbrechnungSpeicher.loesche(), neu), den Schritt-2-Entwurf, den
  Wechselgeld-Zähl-Entwurf sowie eine bereits finalisierte heutige
  Abrechnung inkl. Gesendet-Status (LokalerSpeicher.
  loescheSendeBestaetigung() zusätzlich explizit aufgerufen, statt
  sich nur auf den Nebeneffekt von loescheFinalenTagesabschluss() zu
  verlassen). Mit Bestätigungsdialog (zeigeBestaetigungsDialog,
  wiederverwendet) und roter Button-Farbe (AppFarben.differenzNegativ),
  da der Button bewusst außerhalb des PIN-Admin-Bereichs liegt und
  unwiderruflich Daten löscht. Nur für die Testphase gedacht.
  Dateien: lib/pages/einstellungen_seite.dart,
  lib/services/abrechnung_speicher.dart.

- Run 396a: Direkte Anweisung ohne eigene Run-Nummer, Ergänzung zu
  Run 396. Wird die heutige Abrechnung im Verlauf gelöscht, blieb der
  grüne "gesendet"-Haken auf dem Kassenabrechnung-Button im Startmenü
  fälschlich stehen — die zugehörige Sende-Signatur
  (speichereSendeBestaetigung, pro Kino in SharedPreferences) ist
  unabhängig von der gelöschten Abrechnung und wurde beim Löschen
  nicht mit entfernt. Fix: LokalerSpeicher.loescheFinalenTagesabschluss()
  löscht jetzt zusätzlich die Sende-Signatur des Kinos, wenn der
  gelöschte Kalendertag dem heutigen logischen Datum entspricht (neue
  Methode LokalerSpeicher.loescheSendeBestaetigung()). Betrifft beide
  Löschwege (Verlauf-Liste und Verlauf-Detail), da beide dieselbe
  zentrale Funktion nutzen. Datei: lib/storage/lokaler_speicher.dart.

- Run 396: Sende-Status im Verlauf wurde trotz erfolgreichem
  Flurbocash-Upload dauerhaft als "Noch nicht gesendet" angezeigt.
  Ursache 1 (Hauptursache, betraf praktisch alle Abrechnungen):
  tagesabschluss_schritt3_seite.dart, Erfolgsfall von
  _doApiUpload() — markiereAlsGesendet() (persistiert gesendetAm
  lokal) stand im selben if(mounted)-Block wie reine UI-Aufrufe
  (setState, SnackBar). Der Upload läuft "fire and forget"
  (_doApiUpload().ignore()), der Folgedialog öffnet sofort. Wählt
  der Mitarbeiter dort "Zurück zur Startseite" (häufigster Weg,
  pushNamedAndRemoveUntil entfernt die Schritt-3-Seite aus dem
  Stack), bevor der Upload zurückkommt, wird die Seite disposed →
  mounted wird false → markiereAlsGesendet() wird übersprungen,
  obwohl der Upload selbst (unabhängig vom Widget-Lifecycle)
  bereits erfolgreich bei Flurbocash angekommen ist. Fix: Aufruf
  aus dem if(mounted)-Block gelöst, läuft jetzt unconditional nach
  dem Upload (nur setState/SnackBar bleiben mounted-gated) —
  analog zum bereits korrekten CORS-Fallback-Zweig direkt darunter
  und zu verlauf_detail_seite.dart ("Erneut senden").
  Ursache 2 (Folgefehler, betraf frisch gesendete Einzeleinträge):
  verlauf_seite.dart — die Liste wurde nach Rückkehr aus der
  Detailseite nur bei Löschung neu geladen (geloescht == true),
  nicht wenn dort stattdessen erneut gesendet wurde. Fix: Liste
  wird nach jeder Rückkehr aus der Detailseite neu geladen, nicht
  nur bei Löschung. Dateien: tagesabschluss_schritt3_seite.dart,
  verlauf_seite.dart.

- Run 395: Seitenwechsel-Warnung bei ausgefüllten Feldern. Schritt 1
  (Bargeld zählen) und Schritt 2 (Belege) fragen jetzt "Seite
  verlassen?" nach, sobald beim Verlassen der Seite mindestens ein
  Feld einen Wert ungleich 0/leer hat — unabhängig vom Weg (Zurück-
  Geste/-Button, Haus-Button, AppBar-Schritt-Slider vor UND zurück).
  Ist nichts ausgefüllt, keine Rückfrage. Bewusst ausgenommen: der
  reguläre "Weiter"-Button unten auf der Seite (hat schon eigene,
  spezifischere Bestätigungs-/Pflichtfeld-Dialoge — eine zusätzliche
  generische Warnung dort wäre bei jedem normalen Ausfüllen+Weiter
  unnötig störend gewesen). Schritt 3 (Übertrag auf Umschlag) und
  Schritt 4 (Stückelung Barumsatz) haben keine eigenen Eingabefelder
  (reine Zusammenfassung/Berechnung aus den Vorschritten) und
  bekamen die Prüfung daher bewusst nicht — dort gäbe es nie etwas
  zu warnen.
  Technisch: neue zentrale Funktion
  bestaetigeSeitenwechselFallsNoetig() (neue Datei
  lib/widgets/seitenwechsel_warnung_helper.dart, nutzt den
  bestehenden zeigeBestaetigungsDialog()). Physischer Zurück wird
  über PopScope (canPop: false) auf beiden Seiten abgefangen.
  Haus-Button bekam einen neuen optionalen Parameter
  vorNavigationBestaetigen (nur auf Schritt 1/2 gesetzt, alle
  anderen Aufrufstellen unverändert ungefragt). AppBar-Schritt-Slider
  (SchrittAuswahlBottomSheetHelper) bekam einen neuen optionalen
  Parameter bestaetigeVerlassen, der vor JEDEM Sprung (vor UND
  zurück) geprüft wird. hatAusgefuellteFelder je Seite: Schritt 1
  prüft Kassenbestand-Gesamtsumme (Scheine/lose Münzen/Rollen/
  Umschläge) plus Umschlag-Bezeichnungen; Schritt 2 prüft Kino-/
  Bistro-Soll, Differenz-Anfangsbestand, EC-Belegbeträge/-Terminal-
  IDs, Ausgabenbeträge/-Labels und die Anmerkung. Dateien:
  lib/widgets/seitenwechsel_warnung_helper.dart (neu),
  lib/widgets/haus_button.dart, lib/widgets/tagesabschluss_scaffold.dart,
  lib/utils/schritt_auswahl_bottom_sheet_helper.dart,
  lib/pages/tagesabschluss_schritt1_seite.dart,
  lib/pages/tagesabschluss_schritt2_seite.dart.

- Run 394a: Direkte Anweisung ohne eigene Run-Nummer — zwei
  Korrekturen zu Run 390 und Run 393, in derselben Paco-Nachricht
  gegeben:
  - Korrektur zu Run 390 (AppBar-Schritt-Sprung): "Die Dialoge sollen
    auch beim Slidersprung greifen." Der AppBar-Sprung überspringt
    seit Run 390 pauschal alle Bestätigungs-/Pflichtfeld-Dialoge
    (0€-Rückfragen, Kino-Soll/EC=0-Rückfragen, Pflichtfeld-Prüfung) —
    das war zu weitgehend. Jetzt ruft der Sprung bei jedem
    Zwischenschritt exakt denselben Übergang wie der reguläre
    "Weiter"-Button auf (inkl. aller Dialoge dort); bricht der MA
    einen Dialog ab, bleibt er auf der jeweiligen echten, ausfüllbaren
    Seite stehen statt automatisch weitergeschoben zu werden.
    Technisch: neues Feld `zielSchrittBeimSprung` auf
    TagesabschlussSchritt2Argumente und TagesabschlussSchritt3Argumente
    — sobald eine Seite damit aufgebaut wird, löst sie nach dem
    eigenen Laden automatisch ihren eigenen regulären
    "Weiter"-Übergang aus und reicht das Ziel bei Bedarf weiter. Die
    Factory TagesabschlussSchritt3Argumente.ausUebersprungenemSchritt2()
    aus Run 390 entfällt dadurch wieder (nicht mehr gebraucht —
    Zwischenschritte bekommen jetzt immer echte, durchlaufene Daten
    statt vorab synthetisch befüllter). Dateien:
    lib/pages/tagesabschluss_schritt1_seite.dart,
    lib/pages/tagesabschluss_schritt2_seite.dart,
    lib/pages/tagesabschluss_schritt3_seite.dart.
  - Korrektur zu Run 393 (Wechselgeld-Altdaten leeren): "Beim
    Wechselgeld soll der noch nicht fertige [eigene] Check bestehen
    bleiben. Es soll nur ein gegebenenfalls vorhandener
    Wechselgeldcheck zu Schichtbeginn geleert werden." Run 393 hat
    beim Öffnen aus der Kassenabrechnung (abends) jeden vorhandenen
    Entwurf gelöscht — auch den eigenen, noch nicht fertigen
    Abend-Entwurf, falls die Seite innerhalb derselben Abend-Prüfung
    erneut geöffnet wurde. Neues Feld `herkunft` ('morgen'/'abend') im
    gespeicherten Entwurf
    (LokalerSpeicher.speichereWechselgeldZaehlEntwurf) — beim Öffnen
    aus der Kassenabrechnung wird ein vorhandener Entwurf nur noch
    gelöscht, wenn er NICHT als 'abend' markiert ist (also von der
    Morgen-Prüfung stammt oder aus einer älteren Version ohne
    Markierung); ein bereits als 'abend' markierter Entwurf bleibt
    erhalten. Datei: lib/pages/wechselgeld_pruefen_seite.dart.

- Run 390–394: 5 kleinere Fixes in einem Rutsch (Paco war bis zum Folgetag
  nicht erreichbar, daher alle in einer Session ohne Zwischen-"go"
  umgesetzt und in einem gemeinsamen Commit — Details siehe Bericht im
  Chat-Verlauf).
  - Run 390 (AppBar-Schritt-Sprung): Der Schritt-Auswahl-Slider in der
    AppBar (`schritt_auswahl_bottom_sheet_helper.dart`) erlaubt jetzt das
    direkte Ansteuern JEDES der 4 Schritte, unabhängig vom aktuellen
    Schritt und unabhängig davon, ob der Zielschritt schon befüllt ist —
    vorher waren nur bereits besuchte frühere Schritte sowie der direkt
    folgende Schritt erreichbar. Übersprungene Zwischenschritte werden
    beim Sprung real mit durchgeschoben (nicht nur simuliert), mit 0/leer
    für dort noch nicht erfasste Felder — dadurch bleibt "Zurück" aus
    einem weiter entfernten Schritt weiterhin zu einem funktionierenden
    Zwischenschritt navigierbar (Navigator-Stack bleibt vollständig).
    Der AppBar-Sprung überspringt dabei bewusst alle Bestätigungs-/
    Pflichtfeld-Dialoge (z.B. "0€ übernehmen?", "Kino-Soll ist 0€ —
    korrekt?") — die bleiben unverändert dem regulären "Weiter"-Button
    unten auf der Seite vorbehalten, nur der AppBar-Slider wird zum
    ungehinderten Direktsprung. TagesabschlussSchritt3Argumente bekam
    dafür einen neuen Factory-Konstruktor
    `ausUebersprungenemSchritt2()`. Dateien:
    lib/utils/schritt_auswahl_bottom_sheet_helper.dart,
    lib/pages/tagesabschluss_schritt1_seite.dart,
    lib/pages/tagesabschluss_schritt2_seite.dart,
    lib/pages/tagesabschluss_schritt3_seite.dart.
  - Run 391 (Ladebalken beim Flurbocash-Versand): TagesabschlussScaffold
    bekam einen neuen optionalen Parameter `zeigeLadebalken` (dünner
    LinearProgressIndicator direkt unter der AppBar). Schritt 3 setzt ihn
    über den neuen State `_apiUploadLaeuft`, der beim Start von
    `_doApiUpload()` auf true und in einem `finally`-Block (deckt
    Erfolg/CORS-Fallback/Fehler gleichermaßen ab) wieder auf false
    gesetzt wird. Dateien: lib/widgets/tagesabschluss_scaffold.dart,
    lib/pages/tagesabschluss_schritt3_seite.dart.
  - Run 392 ("0" verschwindet bei Fokus): Neue zentrale Methode
    `leereNullBeiFokuserhalt()` in EingabefeldAdditionsMixin (bereits
    gemeinsam von BetragCentEingabefeld und GanzzahlEingabefeld genutzt)
    — steht bei Fokuserhalt nur "0" bzw. "0,00" im Feld, wird es
    geleert; alle anderen Werte (auch 0-Cent-Teilbeträge o.ä., solange
    der Text nicht exakt "0"/"0,00" ist) bleiben unangetastet stehen.
    Dateien: lib/widgets/eingabefeld_additions_mixin.dart,
    lib/widgets/betrag_cent_eingabefeld.dart,
    lib/widgets/ganzzahl_eingabefeld.dart.
  - Run 393 (Wechselgeld-Altdaten bei Abend-Prüfung leeren): Neue
    typisierte Routen-Argumente `WechselgeldPruefenArgumente` (kinoId +
    neues Flag `ausTagesabrechnung`). Ruft Schritt 3 die Seite über
    "Wechselgeldkasse prüfen" auf, setzt es das Flag — WechselgeldPruefen
    Seite verwirft dann vor dem Laden einen evtl. noch vorhandenen,
    unvollendeten Entwurf von der Morgen-Prüfung
    (`LokalerSpeicher.loescheWechselgeldZaehlEntwurf()`), statt ihn
    anzuzeigen. Der Aufruf vom Startmenü (Geschäftsbeginn, morgens)
    bleibt unverändert (kein Flag gesetzt, kein Löschen). main.dart
    unterstützt beide Argument-Formen (String weiterhin abwärtskompatibel
    für andere Aufrufer). Bekannte Einschränkung: Wird die Seite
    innerhalb derselben Abend-Prüfung mehrfach über Schritt 3 erneut
    geöffnet (z.B. nach Zurück-Navigation), wird auch der eigene,
    noch nicht abgeschlossene Abend-Entwurf beim erneuten Öffnen
    verworfen — im Alltag ein seltener Fall, bei Bedarf später mit
    einem Zeitstempel/Session-Marker statt der reinen Herkunfts-
    Kennzeichnung verfeinerbar. Dateien:
    lib/pages/wechselgeld_pruefen_seite.dart, lib/main.dart,
    lib/pages/tagesabschluss_schritt3_seite.dart.
  - Run 394 (grauer Haken vor Abschluss): Der "Abrechnung an Büro
    senden"-Button auf Schritt 3 zeigt das Haken-Icon jetzt immer an
    (vorher nur nach erfolgreichem Versand) — grau vor Abschluss, grün
    nach erfolgreichem Versand — damit auf einen Blick erkennbar ist, ob
    der Versand bereits bestätigt wurde. Datei:
    lib/pages/tagesabschluss_schritt3_seite.dart.

- Run 389: Neue Seite `kurzeinstieg_seite.dart` mit Kurzerklärung des
  4-Schritte-Ablaufs der Kassenabrechnung (Bargeld zählen, Belege,
  Übertrag auf Umschlag, Stückelung Barumsatz). Beschreibungstexte
  wörtlich aus den bestehenden HelpButton-Texten der jeweiligen
  Schritt-Seiten übernommen, keine neue Formulierung. Route in
  main.dart registriert (parameterlos, analog DatenschutzSeite).
  Auf der Kino-Home-Seite (startmenue_seite.dart) neuer Button
  "Hilfe" nach dem Verlauf-Button ergänzt (Stil wie
  Einstellungen/Verlauf, AppFarben.appBarRotGedaempft), öffnet die
  neue Seite. Dateien: lib/pages/kurzeinstieg_seite.dart (neu),
  lib/main.dart, lib/pages/startmenue_seite.dart, pubspec.yaml,
  lib/config/app_version.dart.

- Run 388d: Direkte Anweisung ohne eigene Run-Nummer, reine
  Dokumentations-Ergänzung in CLAUDE.md. Auslöser: Überprüfung aller
  gespeicherten Anweisungen (CLAUDE.md, AGENTS.md, Skills, Memory) im
  Chat deckte einen Konflikt auf — die Ausgabeformat-Regel "Berichte
  immer in einem Codeblock" kollidiert mit der VSCode-Extension-
  Vorgabe, Dateiverweise als klickbare Markdown-Links zu formatieren,
  da Links in Codeblöcken nicht klickbar gerendert werden. Ergänzung
  im Abschnitt "Ausgabeformat": Dateiverweise darin künftig als
  Klartext `datei.dart:zeile`. Kein App-Code/Test betroffen, kein
  Versionsbump (reine Doku-Korrektur, analog Run 388b/380c/380d).
  Begleitend (ausserhalb des Git-Repos, in der ~/.claude-Memory)
  mehrere Memory-Dateien bereinigt: falsche MEMORY.md-Kopfzeile
  korrigiert, zwei veraltete/erledigte Projekt-Memories gelöscht
  (iOS-Web-Next-Button Run 215, PWA-Install), zwei redundante
  Versionsstring-Memories zu einer zusammengelegt,
  feedback_niemals_raten.md gekürzt. Dateien: CLAUDE.md.

- Run 388c: Direkte Anweisung ohne eigene Run-Nummer, weitere
  empfohlene Unit-Tests ergänzt (Fortsetzung von Run 388a; "388b"
  war zwischenzeitlich von einer parallelen Session für eine
  unabhängige Kommentar-Korrektur belegt worden, siehe Eintrag
  darunter — daher 388c statt des ursprünglich geplanten 388b).
  Neue Tests: test/services/wechselgeld_config_service_test.dart
  und test/services/getraenke_config_service_test.dart (jeweils
  parseInhalt() — reine Text-Parser für die von GitHub geladenen
  Konfigurationsdateien, inkl. Kommentar-/Leerzeilen-Behandlung,
  fehlerhafte Werte, leerer Inhalt); test/services/
  abrechnung_speicher_test.dart (abrechnungsDatumKey(), inkl.
  Cutoff-Fall); test/domain/usecases/
  startziel_bestimmen_usecase_test.dart (Standort-Modus-Vorrang,
  Fallback auf zuletzt gewähltes Kino, ungültige IDs — mit
  SharedPreferences.setMockInitialValues() statt echtem I/O).
  Kleine Begleit-Änderung für Testbarkeit:
  AbrechnungSpeicher.abrechnungsDatumKey() bekommt einen
  optionalen `jetzt`-Parameter (Default weiterhin DateTime.now(),
  rückwirkend kompatibel), analog zu Run 388a. Version
  0.9.60+388c. Dateien: lib/services/abrechnung_speicher.dart,
  test/services/wechselgeld_config_service_test.dart (neu),
  test/services/getraenke_config_service_test.dart (neu),
  test/services/abrechnung_speicher_test.dart (neu),
  test/domain/usecases/startziel_bestimmen_usecase_test.dart
  (neu), pubspec.yaml, app_version.dart.

- Run 388b: Direkte Anweisung ohne eigene Run-Nummer, reine
  Kommentar-Korrektur in
  test/domain/tagesabschluss_berechnung_test.dart. Der Testkommentar
  zum bekannten toten Pfad in parseCentKomma() (Tausenderpunkt ohne
  Komma, z. B. "1.400") verwies auf einen TODO.md-Abschnitt
  "Eingabe mit Komma", der in TODO.md nicht mehr existiert.
  Verifiziert (grep über lib/ und TODO.md): mitKomma ist app-weit
  weiterhin fest auf false, der relevante TODO-Punkt heißt
  "Gondel-Abrechnung (kino_02)" (Wechselgeld 1.400 €). Kommentar
  entsprechend korrigiert, keine Testlogik/kein App-Verhalten
  geändert. Kein Versionsbump (reine Doku-Korrektur, analog Run
  380c/380d).

- Run 388a: Direkte Anweisung ohne eigene Run-Nummer, Korrektur an
  Run 388. Fund: lib/utils/datums_helper.dart enthielt bereits vor
  Run 388 dieselbe 6:00-Uhr-Cutoff-Regel
  (logischerAbrechnungsTag(), seit längerem an 12 Stellen im Code
  verwendet — Persistenz-Keys, "ist heute"-Vergleiche im Verlauf,
  Entwurfs-Abgleich in Schritt 2, Anzeige in Schritt 3). Run 388
  hatte diese Regel unabhängig erneut in
  TagesabschlussFinalisierenUsecase implementiert statt sie
  wiederzuverwenden — zwei getrennte Implementierungen derselben
  Regel, Risiko: künftige Cutoff-Änderung an nur einer Stelle
  hätte Anzeige/Entwürfe und das an Flurbocash gesendete Datum
  auseinanderlaufen lassen. Korrektur: logischerAbrechnungsTag()
  bekommt einen optionalen `jetzt`-Parameter (Default weiterhin
  DateTime.now(), rückwirkend kompatibel für alle 12 bestehenden
  Aufrufer) und ist jetzt die einzige Quelle für Cutoff-Regel +
  -Stunde; TagesabschlussFinalisierenUsecase.finalisieren() ruft
  sie nur noch auf, eigene Konstante entfernt. Zusätzlich neue
  Unit-Tests wie empfohlen: test/utils/datums_helper_test.dart
  (neu), test/domain/stueckelung_konfiguration_test.dart (neu),
  test/domain/usecases/speichere_tagesabschluss_usecase_test.dart
  (neu, mit echter Hive-Box in temporärem Testverzeichnis statt
  Mocking). Version 0.9.60+388a. Dateien:
  lib/utils/datums_helper.dart,
  lib/domain/tagesabschluss_finalisieren_usecase.dart,
  test/utils/datums_helper_test.dart (neu),
  test/domain/stueckelung_konfiguration_test.dart (neu),
  test/domain/usecases/speichere_tagesabschluss_usecase_test.dart
  (neu), pubspec.yaml, app_version.dart.

- Run 388: Geschäftstag-Cutoff für Abschluss nach Mitternacht.
  TagesabschlussFinalisierenUsecase.finalisieren()
  (tagesabschluss_finalisieren_usecase.dart) zählt einen Abschluss
  zwischen 00:00 und 05:59 Uhr jetzt automatisch als Vortag (neue
  Konstante `_geschaeftstagCutoffStunde = 6`), statt wie bisher
  den reinen Kalendertag von DateTime.now() zu verwenden. Hintergrund:
  Spätvorstellungen enden teils nach Mitternacht, der Abschluss
  wurde bislang fälschlich dem Folgetag zugeordnet — auch im an
  Flurbocash übertragenen JSON-Feld `date`
  (api_upload_service.dart:79, liest unverändert `abrechnung.datum`).
  Betrifft nur `datum`, `createdAt` bleibt der echte Zeitstempel
  (wird für den Verlauf-Abgleich per createdAt gebraucht, siehe
  Run 387). Keine UI-Änderung, kein manuelles Override — rein
  automatischer Cutoff laut Entscheidung. Neue Testfälle in
  test/domain/tagesabschluss_finalisieren_usecase_test.dart
  (00:01/05:59 → Vortag, 06:00/23:50 → aktueller Tag,
  Jahreswechsel-Fall 1.1. 00:01 → 31.12. Vorjahr). Version
  0.9.60+388. Dateien: tagesabschluss_finalisieren_usecase.dart,
  test/domain/tagesabschluss_finalisieren_usecase_test.dart,
  pubspec.yaml, app_version.dart.

- Run 387: Verlauf markiert Einträge, deren Abrechnung noch nicht
  erfolgreich an Flurbocash übertragen wurde, mit einem "Noch nicht
  gesendet"-Badge (verlauf_seite.dart Liste, verlauf_detail_seite.dart
  Detail-Titel). Neues nullable Feld `gesendetAm` (DateTime?) in
  TagesabschlussFinal (tagesabschluss_final.dart) inkl. toJson/fromJson
  und neuer Methode `mitGesendetAm()`. Neue Methode
  LokalerSpeicher.markiereAlsGesendet(kinoId, createdAt, zeitpunkt)
  sucht den passenden Verlaufseintrag über createdAt (nicht nur Datum,
  wegen Kinos mit mehreren Abrechnungen/Tag wie Bar Tabak) und setzt
  gesendetAm. Aufgerufen nach erfolgreichem Upload in
  tagesabschluss_schritt3_seite.dart (_doApiUpload, inkl. CORS-
  Sonderfall) und in verlauf_detail_seite.dart (_erneuthSenden, inkl.
  CORS-Sonderfall, dort zusätzlich lokaler State `_gesendetAm` für
  sofortige Badge-Aktualisierung ohne Seitenwechsel). Neues Widget
  NichtGesendetBadge (nicht_gesendet_badge.dart) + neue Farbkonstante
  AppFarben.nichtGesendetBadgeHintergrund (neutrales Grau statt Orange,
  da Orange als Führungsfarbe reserviert ist). Alte, vor diesem Run
  gespeicherte Verlaufseinträge haben gesendetAm == null und werden
  daher pauschal als "noch nicht gesendet" angezeigt, unabhängig vom
  tatsächlichen früheren Sende-Erfolg — rückwirkend nicht
  rekonstruierbar. Version 0.9.59+387. Dateien:
  tagesabschluss_final.dart, lokaler_speicher.dart,
  tagesabschluss_schritt3_seite.dart, verlauf_seite.dart,
  verlauf_detail_seite.dart, nicht_gesendet_badge.dart (neu),
  app_farben.dart, pubspec.yaml, app_version.dart.

- Run 386: api_upload_service.dart – _terminalsListe() wirft jetzt eine Exception statt stillschweigend einen 0-EUR-Terminal-Eintrag hochzuladen, wenn zahlungsartenAufschluesselung leer ist aber ecUmsatzGesamtCent > 0 (Fehlertext mit formatiertem Betrag über TagesabschlussFormatierung.formatiereEuro(), läuft über den bereits vorhandenen Catch-Block in tagesabschluss_schritt3_seite.dart als SnackBar). Bundle-Fix im selben Codepfad: reine Bargeldtage (ecUmsatzGesamtCent == 0, keine Aufschlüsselung) senden jetzt ein leeres terminals-Array statt eines Phantom-Eintrags mit leerer Terminal-ID (laut EXTERNAL_API_Schauburg_de.md für reine Bargeldabrechnungen explizit erlaubt; der bisherige leere-tid-Eintrag hätte dort vermutlich zu einem 400-Fehler geführt). Neuer Unit-Test test/services/api_upload_service_test.dart (3 Fälle: kein EC-Umsatz, EC-Umsatz ohne Aufschlüsselung wirft Exception, EC-Umsatz mit Aufschlüsselung unverändertes Mapping). Version 0.9.58+386. Dateien: api_upload_service.dart, test/services/api_upload_service_test.dart (neu), pubspec.yaml, app_version.dart.

- Run 385b: Direkte Anweisung ohne eigene Run-Nummer, Korrektur an
  Run 385 aus Pacos Test. Nach dem Wiederherstellen eines
  Schritt-2-Entwurfs (_ladeEntwurf()) setzte der Code jede
  Zahlungsart-Zeile mit einem gespeicherten Betrag unbedingt auf
  ZeilenZustand.shown (Zusammenfassungs-Darstellung) — auch wenn die
  Daten unvollständig waren (z. B. eine Kartenart manuell erfasst,
  aber das Pflichtfeld "Gesamt (laut Beleg)" noch leer). Die
  Kartenarten-Tabelle wirkte dadurch nach einem Neuladen fälschlich
  fertig/geschlossen, obwohl noch ein Wert fehlte — das Gesamt-Feld
  zeigte dann nur "—" als reinen Text statt als editierbares
  Pflichtfeld. Neue Methode _wendeZahlungsartZustandNachLadenAn():
  vergleicht Summe der Zeilen mit dem Gesamtbetrag; stimmen beide
  überein, bleibt es wie bisher bei shown; bei Abweichung (und
  mindestens einer bereits erfassten Kartenart) werden alle Zeilen
  des Belegs auf ZeilenZustand.editing gesetzt und die Kachel
  (_ecKachelAufgeklappt, ggf. _ecUnterkachelAufgeklappt/
  _ecUnterkachelEditModus) aufgeklappt — analog zum bereits
  bestehenden Muster in _manuellBearbeitenAktivieren() und
  _pruefePflichtfelderVorSchritt3(). Der reine "Gesamt"-ohne-
  Aufschlüsselung-Fall (keine einzelne Kartenart erfasst) bleibt
  unverändert unauffällig, da dort keine Zeilensumme > 0 vorliegt.
  Version 0.9.57+385b. Dateien: tagesabschluss_schritt2_seite.dart,
  app_version.dart, pubspec.yaml.

- Run 385a: Direkte Anweisung ohne eigene Run-Nummer, Korrektur an
  Run 385 aus Pacos Test. Die beiden "… entfernen"-Textbuttons für
  Kupfermünzen/Kupfer-Rollen in Schritt 1
  (tagesabschluss_schritt1/ui/schritt1_ui_builder.dart,
  _KupferEntfernenButton) bekommen jetzt wie die zugehörigen
  "… hinzufügen"-Buttons ein Icon (Icons.remove statt Icons.add) —
  vorher reiner Text ohne Icon. Außerdem neuer `label`-Parameter
  statt fest verdrahtetem "Kupfergeld entfernen": Lose-Münzen-Button
  heißt jetzt "Kupfermünzen entfernen", Rollen-Button "Kupfer-Rollen
  entfernen" — passend zu den jeweiligen "hinzufügen"-Gegenstücken
  ("Kupfermünzen hinzufügen"/"Kupfer-Rollen hinzufügen"), statt für
  beide denselben Text zu verwenden. Version 0.9.57+385a. Dateien:
  schritt1_ui_builder.dart, app_version.dart, pubspec.yaml.

- Run 385: Fehlendes Auto-Save nachgezogen. Codebasis-Analyse
  (2026-08-16) fand drei Stellen, an denen State geändert wird, ohne
  danach `_speichereEntwurf()` aufzurufen — eingegebene Werte gingen
  dort bei App-Neustart verloren. (1) Schritt 1:
  `_entferneKupferLose()` und `_entferneKupferRollen()` setzten die
  Kupfer-Werte auf 0 zurück und leerten die Controller, speicherten
  den Entwurf aber nicht — jetzt `await _speichereEntwurf()` am Ende,
  beide Methoden dafür von `void` auf `Future<void> async`
  umgestellt (bleiben als VoidCallback verwendbar). (2) Schritt 2:
  `onZeileBetragGeaendert` (Kartenart-Einzelbetrag-Feld in der
  aufgeklappten Kartenarten-Tabelle) aktualisierte nur den State —
  jetzt zusätzlicher `_speichereEntwurf();`-Aufruf (Fire-and-forget,
  analog zu `onZeileNameGeaendert`/`onGesamtBetragGeaendert` direkt
  daneben). Kein Verhalten außerhalb des Speicherns geändert.
  Version 0.9.57+385. Dateien: tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart, app_version.dart, pubspec.yaml.

- Run 384: Duplikat-/Abstraktions-Audit-Serie fortgesetzt — vier
  kleine lokale Widget-Extraktionen, kein funktionales Verhalten
  geändert. (1) wechselgeld_rollen_section.dart: eigene Card/InkWell/
  Row-Header-Struktur entfernt, nutzt jetzt die zentrale
  CollapsibleCardSection (bisher nur von den Schritt-1-Münz-/
  Scheine-Sections genutzt) — dafür neuer optionaler Parameter
  `zusatzZeile` in collapsible_card_section.dart, damit die
  Wechselgeld-spezifische Zeile "Aus Zählung von vorhin übernehmen" /
  "Geldrollen löschen" weiterhin nur im aufgeklappten Zustand
  erscheint. (2) tagesabschluss_schritt3/sections/: neue
  Schritt3InfoCard (Card+Padding+Column-Hülle) ersetzt die 4x
  identisch dupliziert Card-Hülle in schritt3_soll_section.dart,
  schritt3_ist_section.dart, schritt3_differenz_section.dart,
  schritt3_differenz_anfangsbestand_section.dart (Kopf-Section
  ausgenommen, hat keine Card). (3) schritt1_ui_builder.dart: die
  "Kupfer hinzufügen"/"Kupfergeld entfernen"-TextButton-Paare waren
  zwischen Schritt1LoseMuenzenInhalt und Schritt1RollenInhalt 1:1
  dupliziert (nur das Hinzufügen-Label unterschiedlich) — jetzt in
  zwei neuen privaten Widgets _KupferHinzufuegenButton/
  _KupferEntfernenButton. (4) einstellungen_seite.dart:
  _baueStueckzahlZeile/_baueCentZeile hatten identischen Row/Focus/
  TextField-Aufbau, nur Feldbreite (60/80) und Formatter
  (mit/ohne CentWaehrungsEingabeFormatter) unterschieden sich — beide
  jetzt dünne Wrapper um neue gemeinsame _baueZahlenZeile(), alle 9
  Aufrufstellen unverändert. Version 0.9.56+384. Dateien:
  collapsible_card_section.dart, wechselgeld_rollen_section.dart,
  tagesabschluss_schritt3/sections/schritt3_info_card.dart (neu),
  schritt3_soll_section.dart, schritt3_ist_section.dart,
  schritt3_differenz_section.dart,
  schritt3_differenz_anfangsbestand_section.dart,
  schritt1_ui_builder.dart, einstellungen_seite.dart, app_version.dart,
  pubspec.yaml.

- Run 383: Duplikat-/Abstraktions-Audit-Serie fortgesetzt —
  Stückelungs-Konfiguration zentralisiert (war 3x dupliziert).
  stueckelung_vorschlag_seite.dart: private _ScheinDef-Klasse +
  _scheinDefinitionen-Konstante entfernt, Greedy-Schleife nutzt
  jetzt direkt StueckelungKonfiguration.scheine (Kassenzeile).
  einstellungen_seite.dart: die drei Record-Listen
  _s1ScheineFelder/_s1RollenFelder/_s1LoseMuenzFelder (id +
  bezeichnung + Dev-Default) durch Zugriff auf
  StueckelungKonfiguration.scheine/rollen/loseMuenzarten/
  alleStueckzahlZeilen ersetzt; nur die Dev-Autofill-Default-Werte
  bleiben als zwei kleine lokale Maps (_s1StueckzahlAutoFillDefault,
  _s1LoseMuenzAutoFillDefault), da sie keine Stückelungs-Konfiguration
  sind, sondern reine Testdaten-Vorbelegung. Keine funktionale
  Änderung außer einem kleinen Label-Nebeneffekt im PIN-geschützten
  Dev-Autofill-Panel: Rollen zeigen dort jetzt wie überall sonst in
  der App den vollen Rollenwert (z. B. "2 € (50,00 €)" statt
  vorher verkürzt "2 €"). Version 0.9.55+383. Dateien:
  stueckelung_vorschlag_seite.dart, einstellungen_seite.dart,
  app_version.dart, pubspec.yaml.

- Run 382a3: Direkte Anweisung ohne eigene Run-Nummer, Korrektur an
  Run 382a2 (von Paco manuell in verlauf_detail_seite.dart
  vorgenommen). Kleine Textzeile der Verlauf-Detail-AppBar von
  "Verlauf ($kuerzel)" auf "Abrechnungs-Verlauf $kuerzel" geändert
  (Klammern entfernt, Wortwahl angepasst). Version 0.9.54+382a3.
  Dateien: verlauf_detail_seite.dart, app_version.dart, pubspec.yaml.

- Run 382a2: Direkte Anweisung ohne eigene Run-Nummer, Korrektur an
  Run 382a. AppBar-Titel der Verlauf-Detail-Seite auf zweizeiliges
  Layout umgestellt, analog zum Header der Bargeldzählen-Seite
  (Schritt 1, TagesabschlussHeader/Schritt1HeaderSection): obere
  Zeile klein ("Verlauf (SB)" — Wort "Verlauf" + Kino-Kürzel in
  Klammern), untere Zeile größer (nur das Datum, weiterhin mit
  Heute-Badge daneben bei heutigen Einträgen). Ersetzt die einzeilige
  382a-Variante ("Abrechnung {Datum} · {Kürzel}"). Version
  0.9.54+382a2. Dateien: verlauf_detail_seite.dart, app_version.dart,
  pubspec.yaml.

- Run 382a: Direkte Anweisung ohne eigene Run-Nummer, Ergänzung aus
  Pacos Test von Run 382. Der AppBar-Titel der Verlauf-Detail-Seite
  (verlauf_detail_seite.dart) zeigte bisher Datum + vollen Kino-Namen
  ("12.08.2026 – Schauburg"). Auf Pacos Wunsch jetzt "Abrechnung
  {Datum} · {Kino-Kürzel}" (z. B. "Abrechnung 12.08.2026 · SB") —
  Kürzel kommt über KinoRepository.nachId(a.kinoId)?.kuerzel, analog
  zur bereits bestehenden Kürzel-Logik in TagesabschlussHeader.
  Heute-Badge daneben unverändert. Version 0.9.54+382a. Dateien:
  verlauf_detail_seite.dart, app_version.dart, pubspec.yaml.

- Run 382: TagesabschlussScaffold konsequent genutzt
  (Duplikat-Audit-Serie, geplant laut TODO.md). Vier Seiten bauten
  Scaffold + Footer noch von Hand statt das bestehende
  TagesabschlussScaffold-Widget zu nutzen — identisches Muster
  (Container mit AppFarben.footerDecoration + HausButton() als
  bottomNavigationBar) 3× wortwörtlich dupliziert, 1× als eigene
  _hausFooter()-Methode. Jetzt umgestellt: einstellungen_seite.dart
  (eigener AppBar mit Kinoname+Titel bleibt erhalten, läuft über den
  appBar-Parameter, _hausFooter()-Methode entfernt), verlauf_seite.dart
  (einfacher String-Titel, läuft über title-Parameter),
  verlauf_detail_seite.dart (eigener AppBar mit Datum+Kinoname+
  HeuteBadge bleibt erhalten, läuft über appBar-Parameter),
  uebertrag_umschlag_seite.dart (einfacher String-Titel, läuft über
  title-Parameter). Jeweils body: → child:, der manuell gebaute
  Footer-Container entfällt, TagesabschlussScaffold liefert per
  Default (zeigeHausButton: true) denselben Footer. Reine
  Struktur-Änderung, keine Persistenz-Keys oder öffentlichen
  Konstruktoren betroffen. Version 0.9.54+382. Dateien:
  einstellungen_seite.dart, verlauf_seite.dart,
  verlauf_detail_seite.dart, uebertrag_umschlag_seite.dart,
  app_version.dart, pubspec.yaml.

- Run 381: JSON-Lade/Speicher-Helfer in lokaler_speicher.dart
  (Duplikat-Audit-Serie, geplant laut TODO.md). Vier Paare aus
  Laden/Speichern hatten exakt dasselbe Muster: Hive-Box, rohen
  String per Key holen, jsonDecode mit try/catch (Fehler → null),
  bzw. spiegelbildlich jsonEncode → box.put. Jetzt über zwei neue
  private generische Helfer _ladeJson<T>(boxName, key, parse) und
  _speichereJson(boxName, key, daten) abgedeckt. Betroffen:
  ladeGetraenkeMengen/speichereGetraenkeMengen (box_getraenke_mengen),
  ladeGetraenkeliste/speichereGetraenkeliste (box_getraenkeliste,
  List<String> statt Map — nutzt denselben Helfer über den parse-
  Callback), ladeSchritt2Entwurf/speichereSchritt2Entwurf
  (box_schritt2_entwuerfe), ladeWechselgeldZaehlEntwurf/
  speichereWechselgeldZaehlEntwurf (box_wechselgeld_entwuerfe).
  Bewusst nicht angefasst: die TagesabschlussFinal-Funktionsfamilie
  (speichereFinalenTagesabschluss, ersetzeFinalenTagesabschluss,
  ladeFinaleTagesabschluesse, loescheFinalenTagesabschluss,
  bereinigeAlteTagesabschluesse) — verarbeitet Listen mit eigener
  Tages-/Alters-Filterung und Sortierung, keine reine Dopplung.
  Ebenfalls nicht angefasst: ladeAutoFillSchritt1/ladeAutoFillSchritt2
  — nutzen SharedPreferences statt Hive plus Default-Werte-Fallback,
  ein anderes Muster. Reine Struktur-Änderung, Persistenz-Keys/Boxen
  und öffentliche Methodensignaturen unverändert. Version 0.9.53+381.
  Dateien: lokaler_speicher.dart, app_version.dart, pubspec.yaml.

- Run 380: Body-Content-Wrapper von Schritt 1 und Schritt 2
  zusammengeführt (Duplikat-Audit-Serie, ursprünglich als
  "379" geplant — die reale Run-379-Nummer ging stattdessen an
  den ungeplanten Standort-Wechsel-Bugfix). schritt1_body_
  content.dart und schritt2_body_content.dart enthielten eine
  1:1 identische äußere Hülle: Theme-Override für dichte
  Eingabefelder, NotificationListener für Scroll-Metrik, Stack
  mit Scroll-nach-unten-FAB (gleiches Styling, nur heroTag
  unterschiedlich: step1DownFab vs. step2DownFab). Jetzt
  zentral in neuer lib/widgets/tagesabschluss_body_wrapper.dart,
  TagesabschlussBodyWrapper. Der eigentliche scrollbare Inhalt
  bleibt bewusst getrennt, da er sich zu Recht unterscheidet
  (Schritt 1: CustomScrollView mit Slivern + Sticky-Dev-Tools-
  Header; Schritt 2: einfache ListView) — Schritt1BodyContent
  und Schritt2BodyContent bauen nur noch ihren jeweiligen
  scrollbaren Inhalt und reichen ihn als `scrollable` an den
  neuen Wrapper durch. Öffentliche Konstruktoren beider Klassen
  unverändert, keine der 3 Aufrufstellen (tagesabschluss_
  schritt1_seite.dart, tagesabschluss_schritt2_seite.dart,
  wechselgeld_pruefen_seite.dart, das Schritt1BodyContent
  mitbenutzt) musste angepasst werden. Version 0.9.52+380.
  Dateien: neue lib/widgets/tagesabschluss_body_wrapper.dart,
  schritt1_body_content.dart, schritt2_body_content.dart,
  app_version.dart, pubspec.yaml.

- Run 379: Standort-Wechsel leitet jetzt auf die aktuell
  gewählte Kino-Startseite um (Typ: standard, TODO-Punkt aus
  "Kleine Fixes"). Bisher blieb beim Wechsel des Standorts in
  den Einstellungen (z. B. von Atlantis auf Schauburg) die
  bereits geöffnete Kino-Startseite (StartmenueSeite) auf dem
  alten Standort stehen, weil sie ihr Kino einmalig als
  unveränderliches Konstruktor-Feld erhält und der
  Standort-Wechsel selbst keinen Navigator-Aufruf auslöst —
  beim Zurücknavigieren erschien wieder die alte Seite, und
  da "Kino wechseln" bei gesetztem Standort-Modus ausgeblendet
  ist, gab es keinen Ausweg mehr daraus. Fix in _ladeDaten()
  (startmenue_seite.dart), das ohnehin bei jedem initState()
  und didPopNext() läuft: weicht der geladene Standort-Modus
  von der Kino-ID der aktuellen Seite ab, wird per
  pushReplacementNamed sofort auf StartmenueSeite mit dem
  jetzt aktiven Standort umgeleitet — greift für jeden
  Rückkehrpfad zur Startseite, nicht nur von den
  Einstellungen. Version 0.9.51+379. Dateien:
  startmenue_seite.dart, app_version.dart, pubspec.yaml.

- Run 378a2: Direkte Anweisung ohne eigene Run-Nummer, Bugfix aus
  Pacos Test von Run 378a (Paco-Wunsch/Fehlerbericht). Beim Öffnen
  des Admin-PIN-Dialogs in den Einstellungen (nötig, um den Dev-Modus
  für Run 378a zu aktivieren) erschien nach PIN-Eingabe ein roter
  Fehler-Screen: "Failed assertion: '_dependents.isEmpty': is not
  true." Ursache gefunden und mit einem isolierten Flutter-Test-
  Repro bestätigt: _zeigePinDialog() erzeugte einen lokalen
  TextEditingController und rief pinCtrl.dispose() direkt im
  nächsten Statement nach "await showDialog(...)" auf — showDialog()
  liefert seinen Rückgabewert aber bereits mit Navigator.pop(),
  bevor die Schließen-Animation des Dialogs abgeschlossen ist und
  das TextField-Element wirklich aus dem Baum entfernt wird. Der
  noch aktive TextField griff dadurch kurzzeitig auf den bereits
  entsorgten Controller zu ("TextEditingController was used after
  being disposed"), was den Folgeabsturz auslöste. Fix: PIN-Dialog-
  Inhalt in eigenes StatefulWidget _PinDialog ausgelagert, das
  seinen TextEditingController selbst hält und in seinem eigenen
  dispose() entsorgt — Flutter ruft das garantiert erst auf, wenn
  das Element tatsächlich (nach der Animation) entfernt wird, keine
  Race-Condition mehr möglich. Sichtbares Verhalten unverändert
  (gleicher Titel, gleiche Felder, gleiche PIN-Prüfung 1929,
  gleiche "Falscher PIN"-Meldung). Root-Cause-Diagnose per
  isoliertem, temporärem Flutter-Widget-Test verifiziert (Test lokal
  entfernt, nicht Teil des Repos). Version 0.9.50+378a2. Dateien:
  einstellungen_seite.dart, app_version.dart, pubspec.yaml.

- Run 378a: Direkte Anweisung ohne eigene Run-Nummer, Ergänzung aus
  Pacos Test von Run 378 (Paco-Wunsch). t4 (Schritt 4 der Schritt-
  Auswahl) ließ sich beim Testen nicht durchführen, weil der Button
  "Stückelung (4/4)" in Schritt 3 erst nach echt gesendeter Abrechnung
  antippbar ist — ein echter Versand während der Flurbocash-Testphase
  soll aber vermieden werden, da dort nur reale Abrechnungen ankommen
  sollen. Jetzt ist der Button auch im Dev-Modus (unabhängig vom
  Sende-Status) antippbar, damit sich Schritt 4 ohne echten Versand
  erreichen lässt. Zur Unterscheidung: Ist der Button nur wegen des
  Dev-Modus-Bypasses aktiv (noch nicht wirklich gesendet), wird er
  lila statt der sonstigen Farben (grau = gesperrt, orange = nach
  echtem Versand) angezeigt — neue Farbe AppFarben.devBypassLila samt
  AppFarben.devBypassButtonStyle, bewusst eine bisher ungenutzte
  Farbe, damit ein Dev-Bypass immer eindeutig erkennbar bleibt. Ist
  im Dev-Modus zusätzlich bereits real gesendet worden, bleibt der
  Button orange (kein Bypass mehr nötig). Version 0.9.50+378a.
  Dateien: tagesabschluss_schritt3_seite.dart, app_farben.dart,
  app_version.dart, pubspec.yaml.

- Run 378: Schritt-Auswahl-BottomSheet (Schritt 1-4) zusammengeführt
  (Typ: architecture, Teil der Duplikat-Audit-Serie). Das BottomSheet
  "1/4 · Bargeld zählen ... 4/4 · ..." (aktueller Schritt fett/
  deaktiviert mit Häkchen-Icon, frühere Schritte per Zurück-Pfeil
  über Navigator.popUntil(routenName) erreichbar, direkt folgender
  Schritt per Pfeil-vorwärts-Callback, weitere Schritte deaktiviert)
  war praktisch 1:1 vierfach dupliziert: in
  Schritt1OrchestrierungHelper.zeigeSchrittAuswahlBottomSheet()
  sowie je einmal inline als _zeigeSchrittSlider() in
  tagesabschluss_schritt2_seite.dart, tagesabschluss_schritt3_
  seite.dart und stueckelung_vorschlag_seite.dart (Schritt 4). Jetzt
  zentral in neuer Datei lib/utils/schritt_auswahl_bottom_sheet_
  helper.dart, Klasse SchrittAuswahlBottomSheetHelper (analog
  FeldNavigationHelper) mit Methode zeigeSchrittAuswahlBottomSheet
  ({context, aktuellerSchritt, weiterZumNaechstenSchritt}) — baut
  die 4 ListTiles positionsbezogen zu aktuellerSchritt, Routennamen/
  Labels als interne Konstanten. Alle 4 Aufrufer umgestellt; die
  Wrapper-Methode in Schritt1OrchestrierungHelper entfällt (reiner
  Pass-Through, analog Run-373-Muster). Bewusste Nebenkorrektur:
  Schritt 1 zeigte für Schritt 4 bisher den Platzhaltertext
  "4/4 · Schritt 4" statt "4/4 · Stückelung Barumsatz" wie die
  anderen drei Seiten — durch die gemeinsame Label-Liste jetzt
  überall einheitlich "4/4 · Stückelung Barumsatz". TODO.md nannte
  für diesen Run nur Schritt 1-3 als Ziel; stueckelung_vorschlag_
  seite.dart (Schritt 4) hatte aber exakt dasselbe Duplikat-Muster
  und wurde bewusst mit vereinheitlicht, sonst wäre eine vierte
  Kopie übrig geblieben. Ansonsten keine funktionale Änderung
  beabsichtigt (Navigationsziele, Icons, restliche Label-Texte
  identisch zu vorher). Version 0.9.50+378. Dateien:
  schritt_auswahl_bottom_sheet_helper.dart (neu),
  schritt1_orchestrierung_helper.dart, tagesabschluss_schritt1_
  seite.dart, tagesabschluss_schritt2_seite.dart,
  tagesabschluss_schritt3_seite.dart, stueckelung_vorschlag_seite.dart,
  app_version.dart, pubspec.yaml.

- Run 377: Config-Service-Basisklasse für Getränke-/
  Wechselgeld-Remote-Config (Typ: architecture, Teil der
  Duplikat-Audit-Serie). GetraenkeConfigService und
  WechselgeldConfigService hatten identischen Kontrollfluss für
  "Remote-Config mit Datums-basiertem Update-Check" 1:1 dupliziert:
  initOnAppStart() (leerer lokaler Stand → Remote holen + speichern,
  sonst Remote-Datum vs. lokales Datum vergleichen und Update-Flag
  setzen), HTTP-Fetch mit Statuscode-Prüfung, updateFromRemote(),
  isUpdateAvailable(), remoteLastUpdated(). Jetzt zentral in neuer
  Datei lib/services/remote_config_service_basis.dart als abstrakte
  Basisklasse RemoteConfigServiceBasis<T> (Template-Method-Muster) —
  Unterklassen liefern nur noch die datentyp-spezifischen Teile:
  remoteUrl/localKey/localDateKey/updateAvailableKey/logTag,
  parseInhalt(), kodiere()/dekodiere(), leererWert/datenSindLeer()
  sowie optional assetFallback() (Default: kein Fallback). Nur
  GetraenkeConfigService überschreibt assetFallback() (lädt bei
  leerem Stand + fehlgeschlagenem Remote-Fetch die mitgelieferte
  Asset-Datei als Rückfalloption) — WechselgeldConfigService hatte
  das nie und bleibt unverändert ohne Fallback. Öffentliche API
  beider Services unverändert: GetraenkeConfigService.loadLocal()/
  saveLocal() und WechselgeldConfigService.getWechselgeldBetrag()
  delegieren jetzt an die neuen Basis-Methoden ladeGespeichertenWert()/
  speichereWert(). Alle Aufrufer (main.dart, einstellungen_seite.dart,
  wechselgeld_pruefen_seite.dart, tagesabschluss_schritt1_seite.dart,
  getraenke_auffuellen_seite.dart) unverändert. Bewusste minimale
  Abweichung (kein Funktionsverhalten betroffen, nur Konsolen-Logging):
  das Getränke-spezifische Debug-Log "Lokale Liste geladen, X
  Getränke" nach dem Leer-Zweig entfällt, ebenso der Textzusatz
  "— Asset-Fallback" in der Fehlermeldung — beides reines
  Debug-Logging ohne Sichtbarkeit für Paco (Web-App, kein
  Dart-DevTools-Log). Version 0.9.49+377. Dateien:
  remote_config_service_basis.dart (neu),
  getraenke_config_service.dart, wechselgeld_config_service.dart,
  app_version.dart, pubspec.yaml.

- Run 376: Additions-Logik der Eingabefelder als gemeinsames Mixin
  (Typ: architecture, Teil der Duplikat-Audit-Serie). _fuegeAdditionHinzu()
  (hängt "+" an den Text an, damit ein weiterer Betrag/Wert addiert werden
  kann, z. B. beim Nachzählen) war 1:1 dupliziert zwischen
  betrag_cent_eingabefeld.dart und ganzzahl_eingabefeld.dart. Jetzt
  zentral in neuer Datei lib/widgets/eingabefeld_additions_mixin.dart als
  EingabefeldAdditionsMixin<T extends StatefulWidget> on State<T>, Methode
  fuegeAdditionHinzu(controller, onChanged, focusNode). Bewusst als Mixin
  statt Top-Level-Funktion (wie eingabefeld_clear_helper.dart), weil der
  Cursor-Reset im addPostFrameCallback nach dem Antippen den mounted-Check
  der jeweiligen State-Klasse braucht — der bleibt dadurch unverändert
  erhalten. Beide State-Klassen nutzen jetzt
  "with EingabefeldAdditionsMixin<...>", lokale
  _fuegeAdditionHinzu()-Methoden entfernt. Keine funktionale Änderung
  beabsichtigt, reine Code-Verschiebung. Version 0.9.49+376. Dateien:
  eingabefeld_additions_mixin.dart (neu), betrag_cent_eingabefeld.dart,
  ganzzahl_eingabefeld.dart, app_version.dart, pubspec.yaml.

- Run 375: Fokus-/Scroll-Navigation Schritt1+2 in FeldNavigationHelper
  zusammengeführt (Typ: architecture, Teil der Duplikat-Audit-Serie).
  scrolleZurMitteNachFokus() war 1:1 dreifach dupliziert (Schritt1,
  wechselgeld_pruefen_seite.dart, Schritt2FokusHelper) — einziger
  Unterschied war die Ermittlung des RenderObject fürs Scroll-Ziel
  (Schritt1/wechselgeld_pruefen über eigenen GlobalKey pro Feld,
  Schritt2 über FocusNode.context). Methode nach
  lib/utils/feld_navigation_helper.dart verschoben, mit injizierbarem
  findRenderObject-Callback — beide Varianten bleiben dadurch exakt so
  wie vorher, nur nicht mehr dupliziert. Ebenso zusammengeführt:
  istLetztesFeld(), textInputActionFuer() (in Schritt1StateController
  und Schritt2FokusHelper identisch implementiert) sowie die
  Verwendung von aktivesFeld() — Schritt1StateController hatte eine
  exakte Kopie von FeldNavigationHelper.aktivesFeld(), obwohl beide
  Seiten den FeldNavigationHelper ohnehin schon als _navHelper
  instanziiert hatten. naechstesFeld() entfernt zugunsten des
  bereits vorhandenen, identischen FeldNavigationHelper.feldNachVorne().
  Bewusst nicht angefasst: erstesLeeresFeld()/autoFokussiereNachLaden()
  (Schritt1 und Schritt2 lösen das strukturell unterschiedlich —
  Schritt1 über eine Kette von Feldtyp-Prüfungen, Schritt2 über eine
  generische FocusNode→Controller-Lookup-Map — Vereinheitlichung wäre
  ein eigener, riskanterer Run) sowie beiEingabeAbgeschlossen()
  (Schritt1 ruft FocusScope direkt auf, Schritt2 geht über den
  scroll-fähigen fokussiereFeld()-Callback — unterschiedliches
  Verhalten, keine reine Dopplung). Keine funktionale Änderung
  beabsichtigt, reine Code-Verschiebung. Version 0.9.48+375. Dateien:
  feld_navigation_helper.dart, schritt1_state_controller.dart,
  schritt2_fokus_helper.dart, tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart, wechselgeld_pruefen_seite.dart,
  app_version.dart, pubspec.yaml.

- Run 374a2: Direkte Anweisung ohne eigene Run-Nummer, zwei weitere
  Korrekturen aus Pacos Test von Run 374a (Paco-Wunsch). (1) Der
  "Clear"-Button existierte identisch (gleicher Code, gleiche
  Beschriftung) noch an drei weiteren Stellen, die im vorherigen
  Korrektur-Schritt nicht mit umgesehen wurden — auf Nachfrage
  bestätigt: überall, wo der Button "Clear" heißt, soll er "Löschen"
  heißen. Umbenannt in tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart und
  getraenke_auffuellen_seite.dart. (2) Wechselgeld prüfen: der
  "Wechselgeld stimmt!"-Dialog prüfte bislang bei jedem Tastendruck
  (_planePruefung() in den onChanged-Handlern für Stückzahl, lose
  Münzen, Umschlag-Betrag) — konnte also mitten in der Eingabe
  aufploppen, sobald eine Zwischensumme zufällig zum Sollwert passte.
  Auf Nachfrage bestätigt: die Prüfung soll erst laufen, wenn das
  aktuell fokussierte Feld verlassen bzw. die Eingabe bestätigt wird.
  Die drei _planePruefung()-Aufrufe in den onChanged-Handlern entfernt,
  stattdessen ein FocusManager.instance-Listener in initState/dispose,
  der bei jedem Fokuswechsel prüft. Button-getriggerte Aktionen (Rollen
  übernehmen/löschen, Umschlag entfernen) lösen weiterhin sofort aus,
  da das bereits bestätigte Einzelaktionen sind, kein fortlaufendes
  Tippen. Keine Persistenz-/Rechenlogik geändert. Version 0.9.47+374a2.
  Dateien: wechselgeld_pruefen_seite.dart, tagesabschluss_schritt1_
  seite.dart, tagesabschluss_schritt2_seite.dart, getraenke_auffuellen_
  seite.dart, app_version.dart, pubspec.yaml.

- Run 374a: Direkte Anweisung ohne eigene Run-Nummer, drei Korrekturen
  aus Pacos lokalem Test von Run 374 (Paco-Wunsch). (1) Wechselgeld
  prüfen: das zweite Popup ("Was möchtest du als nächstes tun?") nach
  Bestätigung einer Differenz war unnötig — auf Nachfrage bestätigt,
  bei "Ja, trotzdem weiter" soll direkt zur Startseite navigiert
  werden, analog zu Haus-Button/Zurück-Pfeil. _versucheAbschlussDialog
  ZuOeffnen() und _zeigeAbschlussDialog() entfernt, neue gemeinsame
  Methode _pruefeDifferenzUndGeheZurStartseite() ersetzt sowohl den
  Footer-Button "Fertig / Startseite" als auch den bisher inline
  duplizierten Haus-Button-Handler. _zeigeWasJetztDialog() (Run 374)
  hatte dadurch nur noch einen Aufrufer und wurde wieder in
  _zeigeUebereinstimmungsDialog() zurückgeführt — die Abstraktion
  hatte sich mit dieser Änderung erledigt. (2) Kopfzeilen-Button zum
  Leeren der Eingaben hieß "Clear" (Englisch), jetzt "Löschen"
  (Bestätigungsdialog dahinter war bereits korrekt Deutsch). (3)
  Bugfix: "Rollen übernehmen" prüfte nur ob überhaupt ein Schritt-1-
  Entwurf gespeichert ist, nicht ob darin tatsächlich Rollen-Werte
  &gt;0 stehen — nach "Eingaben löschen" in Schritt 1 bleibt ein
  Entwurf mit allen Rollen-Keys, aber Wert 0 gespeichert, wodurch der
  "Keine Zählung für heute gefunden"-Hinweis fälschlich ausblieb und
  die Felder still auf 0 gesetzt wurden. Prüfung umgestellt auf
  "mindestens ein roll_-Wert ungleich 0". Keine Persistenz-
  Strukturänderung. Version 0.9.47+374a. Dateien:
  wechselgeld_pruefen_seite.dart, app_version.dart, pubspec.yaml.

- Run 374: Dialog- und Hinweis-Helper vereinheitlicht (Typ:
  architecture). Anlass: Run 2 der Duplikat-Audit-Serie (Fund #11,
  #17, #21, #22). (1) Neuer generischer Ein-Button-Hinweisdialog
  zeigeInfoDialog() in loeschen_dialog.dart ergänzt, ersetzt 5 (statt
  der ursprünglich vermuteten 4 — beim Umsetzen wurde eine fünfte,
  strukturell identische Stelle gefunden) separat gebaute
  AlertDialog-mit-einem-Button-Konstruktionen: help_button.dart,
  collapsible_card_section.dart, betrag_cent_eingabefeld.dart (2x),
  wechselgeld_pruefen_seite.dart (_zeigeRollenUebernehmenHilfe).
  zeigeBestaetigungsDialog() um optionalen abbrechenText-Parameter
  erweitert (Default weiterhin 'Abbrechen'), damit auch abweichende
  Abbrechen-Beschriftungen ('Zurück zum Zählen') ohne Verhaltensbruch
  über den gemeinsamen Helfer laufen. (2) Neue Datei
  hinweis_snackbar.dart mit zeigeHinweisSnackBar(), ersetzt 6 separat
  gebaute SnackBar-Konstruktionen (mit identischem Orange/Rot-Styling
  aus Run 372a) in wechselgeld_pruefen_seite.dart,
  einstellungen_seite.dart (2x) und verlauf_detail_seite.dart (3x) —
  Sonderfälle (clearSnackBars() vorher, 8-Sekunden-Dauer bei einer
  Fehlermeldung) über optionale Parameter erhalten. Ein vierter,
  im ursprünglichen Audit vermuteter Fundort (startmenue_seite.dart)
  existierte nicht, wurde ignoriert. (3) In
  wechselgeld_pruefen_seite.dart zwei bestehende, noch nicht per
  Helfer laufende Bestätigungsdialoge auf zeigeBestaetigungsDialog()
  umgestellt (_bestaetigeUndLeere, _pruefeDifferenzUndBestaetigeVerlassen).
  (4) Die zwei fast identischen "Was möchtest du als nächstes tun?"-
  Dialoge in derselben Datei (_zeigeUebereinstimmungsDialog,
  _zeigeAbschlussDialog) zu einer gemeinsamen privaten Methode
  _zeigeWasJetztDialog() zusammengeführt (Titel/Inhalt/
  barrierDismissible als Parameter). Keine funktionale/UI-Änderung —
  alle Button-Texte, Styles und Sonderverhalten 1:1 erhalten. 74
  Netto-Zeilen eingespart (212 gelöscht, 116 hinzugefügt, plus 22
  Zeilen neue Datei hinweis_snackbar.dart). Bekannte, nicht in diesem
  Run behobene Erweiterung: beim Umsetzen wurden ca. 11 weitere
  SnackBar-Aufrufe in tagesabschluss_schritt2_seite.dart (5x) und
  tagesabschluss_schritt3_seite.dart (6x) entdeckt, die denselben
  Helfer nutzen könnten — bewusst nicht Teil dieses Runs, da diese
  zwei Dateien nicht im ursprünglich kommunizierten Zielbereich
  lagen; als möglicher Run 374b vorgeschlagen. Version 0.9.47+374.
  Dateien: loeschen_dialog.dart, hinweis_snackbar.dart (neu),
  help_button.dart, collapsible_card_section.dart,
  betrag_cent_eingabefeld.dart, wechselgeld_pruefen_seite.dart,
  einstellungen_seite.dart, verlauf_detail_seite.dart, app_version.dart,
  pubspec.yaml.

- Run 373: Kleinkram-Aufräumbatch — toter Code entfernt, unnötige
  Pass-Through-Wrapper entfernt, Versionsstring zentralisiert (Typ:
  architecture). Anlass: umfassendes Duplikat-/Abstraktions-Audit auf
  Paco-Wunsch (Ziel: Code soll selbst durchsteigbar bleiben), Ergebnis
  in eine Run-Serie aufgeteilt, dies ist Run 1 von ~11. (1)
  Schritt1StateController: 5 reine Pass-Through-Methoden entfernt
  (parseGanzzahl, parseCentZiffern, summeGruppe, formatiereEuro,
  formatiereEuroEingabe), die nur an TagesabschlussBerechnung/
  TagesabschlussFormatierung weiterleiteten. Aufrufstellen (in
  tagesabschluss_schritt1_seite.dart UND wechselgeld_pruefen_seite.dart
  — Letztere nutzt denselben Controller, war beim ursprünglichen Audit
  übersehen worden, per flutter analyze nachträglich gefunden) direkt
  auf die Zielklassen umgestellt. (2) Zwei reine 1:1-Weiterleitungs-
  Methoden ohne Aufrufer-Mehrwert entfernt: Schritt1OrchestrierungHelper.
  baueDevToolsPanel() und Schritt2GruppenOrchestrierung.
  baueEcBelegeKachel()/baueEcBelegSubKacheln() — Aufrufstellen nutzen
  jetzt direkt DevToolsPanel/Schritt2EcBelegeKachelSection/
  Schritt2EcBelegSubKacheln. (3) KinoWaehlenUsecase (11-Zeilen-Wrapper
  ohne eigene Logik, 1 Aufrufer) gelöscht, kinoauswahl_seite.dart ruft
  jetzt direkt LokalerSpeicher.speichereAktiveKinoId() auf. (4)
  ISO-Datumsformatierung vereinheitlicht: totes
  TagesabschlussFormatierung.heutigesIsoDatum() entfernt (zugehöriger
  Unit-Test angepasst), api_upload_service.dart und lokaler_speicher.dart
  (2 Stellen) bauten das Format manuell nach, nutzen jetzt
  DatumsHelper.isoDatum() — rechnerisch identisches Ergebnis. (5)
  verlauf_detail_seite.dart baute DatumsHelper.isoDatum() Zeichen für
  Zeichen manuell nach, jetzt direkter Aufruf. (6) Versionsstring
  zentralisiert: neue Konstante AppVersion.text (lib/config/
  app_version.dart) statt String-Literal 'Web App X.X.X · rNNN' in
  startmenue_seite.dart UND kinoauswahl_seite.dart separat — behebt die
  bekannte Fehlerquelle, dass eine der beiden Stellen bei einem Run
  vergessen wird zu aktualisieren. Keine funktionale Änderung, keine
  UI-Änderung. 132 Netto-Zeilen eingespart (172 gelöscht, 40
  hinzugefügt, plus 9 Zeilen neue Datei app_version.dart). Version
  0.9.46+373. Dateien: tagesabschluss_berechnung.dart,
  kino_waehlen_usecase.dart (gelöscht), kinoauswahl_seite.dart,
  startmenue_seite.dart, schritt1_state_controller.dart,
  schritt1_orchestrierung_helper.dart, tagesabschluss_schritt1_seite.dart,
  schritt2_gruppen_orchestrierung.dart, tagesabschluss_schritt2_seite.dart,
  verlauf_detail_seite.dart, wechselgeld_pruefen_seite.dart,
  api_upload_service.dart, lokaler_speicher.dart, app_version.dart (neu),
  tagesabschluss_berechnung_test.dart, pubspec.yaml.

- Run 372a: Direkte Anweisung ohne eigene Run-Nummer, vier kleine
  Korrekturen in einem Rutsch (Paco-Wunsch). (1) Belege-Seite: Label
  "Kino SOLL" heißt für CO (kino_04) jetzt "Gesamt SOLL" — dort gibt
  es kein separates Bistro-SOLL, das Feld ist für CO ohnehin die
  Gesamtsumme; andere Kinos zeigen weiterhin "Kino SOLL". (2)
  Perso-Getränke-Kachel + die davon abhängige Weitermachen-Blockade
  (Footer-Button + SnackBar) nur für CO ausgeblendet/übersprungen —
  auf Nachfrage bestätigt: nur CO, alle anderen Standorte bleiben
  unverändert. (3) TODO-Punkt "Alle SnackBars auf Orange umstellen"
  umgesetzt: alle 16 SnackBar-Aufrufe app-weit einheitlich auf
  AppFarben.fokusFarbe (Hintergrund) + AppFarben.appBarRot (Text)
  umgestellt, bewusst auch die bisher neutralen Fehlermeldungen (z. B.
  "Falscher PIN", "API Upload fehlgeschlagen") — auf Nachfrage
  bestätigt: Sichtbarkeit geht vor der bisherigen Konvention "Orange
  nur für den glatten Ablauf", da SnackBars oft übersehen wurden
  (unauffällig oder vom Daumen verdeckt). Siehe TODO_ERLEDIGT.md für
  die Begründung. (4) Bargeld-zählen (Schritt 1): "Rolle "-Präfix aus
  allen 8 Rollen-Bezeichnungen entfernt (StueckelungKonfiguration.
  rollen, z. B. "Rolle 2 € (50,00 €)" → "2 € (50,00 €)"; auf Nachfrage
  bestätigt: nur das Wort entfernen, Betragsformat unverändert
  lassen), dazu in Schritt1ZeilenEintrag die Abstände/Zwischensumme
  leicht verschmälert (Gaps 10→6px, Zwischensumme-Spalte 95→85px),
  damit die Bezeichnung davor nicht mehr abgeschnitten wird — ggf.
  weitere Anpassung nach Pacos Gerätetest nötig. Version 0.9.45+372a.
  Dateien: tagesabschluss_schritt2_seite.dart, einstellungen_seite.
  dart, verlauf_detail_seite.dart, wechselgeld_pruefen_seite.dart,
  tagesabschluss_schritt3_seite.dart, stueckelung_konfiguration.dart,
  schritt1_ui_builder.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart, TODO.md, TODO_ERLEDIGT.md.

- Run 372: QR-Code entfernt (Typ: standard). Anlass: Paco-Wunsch —
  QR-Code (zeigte auf das GitHub-Repo der Web-App) wird nicht mehr
  gebraucht. Entfernt aus kinoauswahl_seite.dart und
  startmenue_seite.dart (Image.asset + zugehöriger SizedBox, Text
  von "Web App X.X.X · rNNN @ GitHub:" auf "Web App X.X.X · rNNN"
  gekürzt), Asset-Datei assets/images/qr_webapp_github.png sowie
  der zugehörige Eintrag in pubspec.yaml (`assets:`) gelöscht.
  Version 0.9.45+372. Dateien: kinoauswahl_seite.dart,
  startmenue_seite.dart, pubspec.yaml, assets/images/
  qr_webapp_github.png (gelöscht).

- Run 371: Unit-Tests für TagesabschlussFinalisierenUsecase ergänzt
  (Typ: tests). Anlass: Code-Review ergab, dass der Usecase, der das
  finale Abrechnungsobjekt inkl. aller Summen und Validierungsfehler
  baut, komplett ungetestet war — der Teil mit dem höchsten
  Schadenspotenzial bei einem Rechenfehler. Neue Datei
  test/domain/tagesabschluss_finalisieren_usecase_test.dart, 9 Tests:
  korrekte Verdrahtung aller Summenberechnungen, alle 5
  Validierungsfehler (leere kinoId, negative Soll-/Ausgaben-/EC-
  Werte), Ableitung Scheine-/Rollen-Stückzahlen aus der
  stueckzahlen-Map (inkl. Ignorieren von Werten ≤ 0 und unbekannten
  Präfixen), Silber-/Kupfermünzen-Trennung, Normalisierung leerer
  optionaler Listen/Strings zu null. Keine App-Verhaltensänderung.
  Bewusst zurückgestellt: Tests für den Persistenz-Layer
  (lokaler_speicher.dart) — brauchen eigenes Hive-Test-Setup
  (Init mit Temp-Verzeichnis), als möglicher Run 372 vorgeschlagen,
  nicht Teil dieses Runs. Version 0.9.45+371. Dateien:
  tagesabschluss_finalisieren_usecase_test.dart (neu), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 370: Dependencies google_fonts (6.2.1 → 8.2.1) und
  flutter_lints (5.0.0 → 6.0.0) aktualisiert. Anlass: Code-Review
  hatte diese als einzige Direktabhängigkeiten mit Major-Versions-
  Sprung markiert. google_fonts wird im Projekt nur schmal genutzt
  (GoogleFonts.caveat() an 3 Stellen), kein API-Bruch. Das neue
  flutter_lints-Regelwerk brachte 2 neue Info-Findings
  (use_null_aware_elements, unnecessary_underscores), direkt mit
  behoben: bistroSollEingabeZeile per Null-aware-Element (?x) statt
  if/!, ListView.separated-Callback (_, _) statt (_, __). Konnte
  mangels lokalem Tester in dieser Run-Serie nicht auf einem
  Gerät geprüft werden — zusätzlich zu analyze/test daher ein
  `flutter build web` als Kompilier-Smoketest ausgeführt (erfolgreich).
  Bitte bei Gelegenheit besonders die Caveat-Schrift-Stellen
  (Übertrag-Umschlag-Seite, Schritt-3-Kopf, info_zeile) optisch
  gegenprüfen. Version 0.9.44+370. Dateien: pubspec.yaml,
  pubspec.lock, schritt2_kino_soll_ausgaben_section.dart,
  verlauf_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 369: SharedPreferences-Key 'api_upload_url' zentralisiert.
  Anlass: Code-Review ergab, dass der Key als rohes String-Literal
  an 3 Stellen in 2 Dateien dupliziert war (einstellungen_seite.dart
  2x, api_upload_service.dart 1x) — Tippfehlerrisiko bei künftigen
  Änderungen. Neue Konstante ApiUploadService.apiUploadUrlPrefKey
  (Wert unverändert: 'api_upload_url'), nach dem bereits etablierten
  Vorbild BelegScanService.belegScanUrlPrefKey. Bewusst NICHT
  angetastet: die übrigen ca. 20 SharedPreferences-/Hive-Box-Keys in
  lokaler_speicher.dart — die sind nur innerhalb dieser einen Datei
  dupliziert (kein Cross-File-Risiko) und eine vollständige
  Zentralisierung wäre ein eigener Architektur-Run, kein Teil dieses
  fokussierten Fixes. Keine funktionale Änderung, Key-Wert identisch.
  Version 0.9.43+369. Dateien: api_upload_service.dart,
  einstellungen_seite.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 368: Manuelle Cent-Summierungen in
  tagesabschluss_schritt2_seite.dart durch
  TagesabschlussBerechnung.summeCentBetraege() ersetzt. Anlass:
  Code-Review ergab, dass an 5 Stellen (_ausgabenBetrageCent 3x,
  _ecBelegeCent 2x) die Summierung manuell per
  `.fold(0, (int a, int b) => a + b)` nachgebaut wurde, obwohl
  TagesabschlussBerechnung.summeCentBetraege() im selben File bereits
  importiert und an anderer Stelle genutzt wird. Rein rechnerisch
  identisches Ergebnis, keine funktionale Änderung. Version
  0.9.42+368. Dateien: tagesabschluss_schritt2_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 367: "Heute"-Badge-Duplikat zusammengeführt. Anlass:
  Code-Review ergab, dass verlauf_seite.dart und
  verlauf_detail_seite.dart das identische "Heute"-Badge (roter
  Hintergrund, weißer fetter Text) separat als Container/BoxDecoration
  gebaut hatten. Neues gemeinsames Widget lib/widgets/heute_badge.dart
  (HeuteBadge), genutzt an beiden Stellen. Keine sichtbare
  Verhaltensänderung. Version 0.9.41+367. Dateien: heute_badge.dart
  (neu), verlauf_seite.dart, verlauf_detail_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 366: DEV-Tools-Panel-Duplikat zusammengeführt. Anlass:
  Code-Review ergab, dass Schritt 1
  (schritt1_orchestrierung_helper.dart) und Schritt 2
  (schritt2_ui_builder.dart, Klasse Schritt2DevToolsPanel) das
  identische DEV-Tools-Panel (Card mit "DEV-Tools (nur
  Debug/Profile)", Auto-Fill-/Alles-leeren-Buttons) separat gebaut
  hatten, inkl. dreifach hartcodierter Hintergrundfarbe
  Color(0xFFFFF8E1). Neues gemeinsames Widget
  lib/widgets/dev_tools_panel.dart (DevToolsPanel), Farbe als
  AppFarben.devToolsHintergrund zentralisiert. Schritt1Orchestrierung
  Helper.baueDevToolsPanel() und die Schritt-2-Seite nutzen jetzt
  beide DevToolsPanel; Schritt2DevToolsPanel entfernt. Keine
  sichtbare Verhaltensänderung. Version 0.9.40+366. Dateien:
  app_farben.dart, dev_tools_panel.dart (neu), schritt2_ui_builder.dart,
  tagesabschluss_schritt2_seite.dart,
  schritt1_orchestrierung_helper.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 365: Duplizierten Löschen-Bestätigungsdialog zusammengeführt.
  Anlass: Code-Review ergab, dass lib/widgets/loeschen_dialog.dart
  (Eintrag aus Verlauf löschen), der Eingaben-Reset in Schritt 1
  (schritt1_orchestrierung_helper.dart) und der Felder-Reset in
  Schritt 2 (tagesabschluss_schritt2_seite.dart) drei strukturell
  identische AlertDialog-Implementierungen pflegten — dabei
  inkonsistent: Schritt 2 nutzte TextButton statt ElevatedButton für
  "Löschen". Neue zentrale Funktion zeigeBestaetigungsDialog(context,
  {titel, inhalt, bestaetigenText}) in loeschen_dialog.dart;
  zeigeLoeschenDialog() delegiert jetzt darauf. Schritt 1 und
  Schritt 2 rufen dieselbe Funktion mit ihrem jeweiligen
  unveränderten Original-Wortlaut auf. Einzige sichtbare Änderung:
  einheitlicher ElevatedButton-Stil für "Löschen" in Schritt 2
  (vorher TextButton). Version 0.9.39+365. Dateien:
  loeschen_dialog.dart, schritt1_orchestrierung_helper.dart,
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 364a4: Direkte Anweisung ohne eigene Run-Nummer, Fortsetzung von
  Run 364a3 mit Zahlensuffix. Anlass: Paco meldete nach dem Test von
  364a3, dass hinter "Cent" am Satzende jeweils ein schwarz
  hinterlegtes Leerzeichen fehlt. Ursache: bekannte Flutter-Engine-
  Einschränkung — die Hintergrundfarbe eines TextSpans wird nicht bis
  zu einem Leerzeichen gemalt, das exakt das letzte Zeichen eines
  Textabschnitts ist. Betraf nur die beiden "Cent"-Stellen (dort ist
  "Cent" jeweils der letzte TextSpan der Kopfzeile), nicht "Anzahl"
  (dort folgt noch " der Rollen"/" der Scheine", also kein
  Zeilenende). Fix: unsichtbares Zero-Width-Space (\u200B) direkt
  nach dem trailing-Leerzeichen ergänzt, damit dieses nicht mehr das
  letzte Zeichen ist und Flutter den Hintergrund korrekt bis zum
  Ende malt. Version 0.9.38+364a4. Dateien:
  schritt1_muenzen_lose_section.dart,
  schritt1_gruppen_orchestrierung.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 364a3: Direkte Anweisung ohne eigene Run-Nummer, Fortsetzung von
  Run 364a mit Zahlensuffix. Anlass: Auf der Bargeld-Seite (Schritt 1)
  waren die Hervorhebungen "Anzahl" (Rollen/Scheine) und "Cent" (lose
  Münzen, Umschlag-Betrag) schwarz/fett auf orangem Hintergrund
  (AppFarben.fokusFarbe + appBarRot) — Paco wollte stattdessen
  schwarzen Hintergrund mit weißer Schrift und je einem Leerzeichen
  vor/nach dem Wort. In 4 Section-Widgets geändert:
  Schritt1MuenzenRollenSection, Schritt1ScheineSection,
  Schritt1MuenzenLoseSection und die "Betrag in Cent"-Beschriftung in
  schritt1_gruppen_orchestrierung.dart (Umschlag-Gruppen). Jeweils
  Colors.black/Colors.white statt AppFarben.fokusFarbe/appBarRot,
  Text um ein führendes/folgendes Leerzeichen ergänzt. Nicht
  angetastet: die gleichartige "Anzahl"-Hervorhebung in
  wechselgeld_pruefen_seite.dart (Wechselgeld-Seite) — Paco bezog
  sich ausdrücklich auf die Bargeld-Seite. Version 0.9.38+364a3.
  Dateien: schritt1_muenzen_rollen_section.dart,
  schritt1_scheine_section.dart, schritt1_muenzen_lose_section.dart,
  schritt1_gruppen_orchestrierung.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 364a2: Direkte Anweisung ohne eigene Run-Nummer, Fortsetzung von
  Run 364a mit Zahlensuffix. Anlass: Paco nach dem ursprünglichen
  Zweck des TODO-Punkts "Duplikat-Button" gefragt — in CHANGELOG.md,
  CHANGELOG_ARCHIV.md und TODO_ERLEDIGT.md recherchiert, dort steht
  nur der Werdegang (wo der Button mal geplant war, was daraus
  wurde), aber keine funktionale Beschreibung; auch Paco erinnert
  sich nicht mehr. TODO.md-Eintrag um "KLÄRUNGSBEDÜRFTIG (Run 364a2)"
  ergänzt: vor einer Umsetzung muss erst geklärt werden, wofür der
  Button gedacht war/sein soll, sonst bleibt offen, ob der Punkt
  überhaupt noch relevant ist. Kein Code geändert. Datei: TODO.md.

- Run 364a: TODO.md-Punkt für tagesabschluss_schritt2_seite.dart
  ergänzt und zurückgestellt. Nach Abschluss der einstellungen_
  seite.dart- und wechselgeld_pruefen_seite.dart-Serien (Run 355-364)
  auf Kandidatensuche gegangen: keine der übrigen unangetasteten
  Seiten ist groß genug, um das Section-Widget-Zerlegungsmuster zu
  rechtfertigen. tagesabschluss_schritt2_seite.dart bleibt mit 2619
  Zeilen die einzige große Ausnahme, aber deren build() ist bereits
  zerlegt (Runs 345-353) — der Rest ist State-/Fokus-Logik, die statt
  eines einfachen Sub-Runs einen eigenen, größeren Architektur-Run
  bräuchte (Logik in Services/Helper auslagern). Bisher nur implizit
  in der Refactoring-Verlaufsnotiz enthalten, jetzt als eigener
  Punkt dokumentiert und auf Paco-Wunsch zurückgestellt. Keine
  App-Code-Änderung. Version 0.9.38+364a. Datei: TODO.md.

- Run 364: Sub-Run 2 (letzter) der Zerlegungs-Serie für
  wechselgeld_pruefen_seite.dart (Fortsetzung von Run 363). Größerer/
  riskanterer Rest-Block ausgelagert: _baueRollenGruppe() (~170
  Zeilen, inkl. "Rollen eingeben"-Hilfe-Dialog und "Aus Zählung von
  vorhin übernehmen"-Logik) als neues Widget WechselgeldRollenSection
  (neue Datei sections/wechselgeld_rollen_section.dart), am
  Aufrufort direkt instanziiert. Reines Verschieben ohne
  Verhaltensänderung — alle Callbacks/State-Referenzen (Stückzahlen,
  Controller, FocusNodes, Kupfer-Sichtbarkeit) unverändert aus der
  Page durchgereicht. Nicht mehr benötigten schritt1_ui-Import in
  der Page entfernt (nur noch in der neuen Section-Datei gebraucht).
  Datei dadurch von 1318 auf 1167 Zeilen geschrumpft. Damit ist auch
  diese Zerlegungs-Serie abgeschlossen (2 Sub-Runs, da build() hier
  schon kompakt war). Version 0.9.38+364. Dateien:
  wechselgeld_pruefen_seite.dart, wechselgeld_rollen_section.dart
  (neu), pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart,
  TODO.md.

- Run 363: Sub-Run 1 (Grundgerüst) einer neuen Zerlegungs-Serie für
  wechselgeld_pruefen_seite.dart (1378 Zeilen), analog zum Muster
  aus Run 355 für einstellungen_seite.dart. Anders als dort ist
  build() hier schon kompakt (~183 Zeilen), da die Seite die
  meisten Gruppen über die bestehende Schritt-1-Infrastruktur
  (Schritt1GruppenOrchestrierung, Schritt1BodyContent) bezieht —
  Ziel ist hier, die zwei seiteneigenen Blöcke außerhalb dieser
  Infrastruktur auszulagern. Sub-Run 1 lagert den einfacheren Block
  aus: _baueZusammenfassung() + die bereits als eigene Klasse
  abgetrennte _ZusammenfassungsZeile als neues Widget
  WechselgeldZusammenfassungSection (neuer Ordner lib/pages/
  wechselgeld_pruefen/sections/), am Aufrufort direkt instanziiert
  (kein Orchestrierungs-Layer, analog zum schlankeren Schritt-3-
  Muster aus Run 354, da hier nur ein Widget). Reines Verschieben
  ohne Verhaltensänderung. Datei dadurch von 1378 auf 1318 Zeilen
  geschrumpft. Verbleibend: _baueRollenGruppe() (~170 Zeilen,
  größerer/riskanterer Rest-Block für Sub-Run 2). Version
  0.9.37+363. Dateien: wechselgeld_pruefen_seite.dart,
  wechselgeld_zusammenfassung_section.dart (neu), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md.

- Run 362: Sub-Run 6 (letzter) der build()-Zerlegungs-Serie für
  einstellungen_seite.dart (Fortsetzung von Run 355/358/359/360/
  361). Größter/riskantester Rest-Block ausgelagert: Dev-Modus-
  Switch, Testwerte-Aufklapp-Bereich, "Standard-Testwerte
  übernehmen"-Button und der bereits vorhandene
  _baueAutoFillInhalt()-Builder als neues eigenständiges
  StatelessWidget EinstellungenDevModusSection (neue Datei
  sections/einstellungen_dev_modus_section.dart), über
  EinstellungenGruppenOrchestrierung verdrahtet. Reines Verschieben
  ohne Verhaltensänderung — _baueAutoFillInhalt() selbst bleibt
  unverändert in einstellungen_seite.dart, wird nur als fertiges
  Widget durchgereicht (analog zum Getränkeliste-Muster aus Run
  355). Datei dadurch von 1225 auf 1168 Zeilen geschrumpft. Damit
  ist die gesamte Zerlegungs-Serie für einstellungen_seite.dart
  abgeschlossen: alle 5 Admin-Card-Bänder (Standort/Admin-Status,
  Wechselgeldbestand, Flurbocash-Anbindung, KI-Belegscan-Konfig,
  Dev-Modus/Testwerte) plus Getränkeliste- und PWA-Install-Card
  sind jetzt eigene StatelessWidgets unter lib/pages/einstellungen/
  sections/. Version 0.9.36+362. Dateien: einstellungen_seite.dart,
  einstellungen_gruppen_orchestrierung.dart,
  einstellungen_dev_modus_section.dart (neu), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md.

- Run 361: Sub-Run 5 der build()-Zerlegungs-Serie für
  einstellungen_seite.dart (Fortsetzung von Run 355/358/359/360).
  Flurbocash-Anbindung-Band ausgelagert: An/Aus-Switch + die drei
  Konfigfelder (Upload-URL, location_id mit Ziffern-Formatter,
  API-Key) inkl. FocusNodes als neues eigenständiges
  StatelessWidget EinstellungenFlurbocashSection (neue Datei
  sections/einstellungen_flurbocash_section.dart), über
  EinstellungenGruppenOrchestrierung verdrahtet. Reines Verschieben
  ohne Verhaltensänderung. Datei dadurch von 1280 auf 1225 Zeilen
  geschrumpft. Verbleibend: nur noch Dev-Modus/Testwerte — der
  größte/riskanteste Rest-Block wegen _baueAutoFillInhalt(), damit
  letzter Sub-Run dieser Serie. Version 0.9.35+361. Dateien:
  einstellungen_seite.dart, einstellungen_gruppen_orchestrierung.dart,
  einstellungen_flurbocash_section.dart (neu), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md.

- Run 360: Sub-Run 4 der build()-Zerlegungs-Serie für
  einstellungen_seite.dart (Fortsetzung von Run 355/358/359).
  Wechselgeldbestand-Band ausgelagert: aufklappbare ListTile mit
  Betrags-Vorschau + Eingabefeld für den Wechselgeld-Sollwert als
  neues eigenständiges StatelessWidget
  EinstellungenWechselgeldSection (neue Datei sections/
  einstellungen_wechselgeld_section.dart), über
  EinstellungenGruppenOrchestrierung verdrahtet. Reines Verschieben
  ohne Verhaltensänderung — der Aufklapp-Toggle bleibt wie beim
  Getränkeliste-Muster als Callback aus der Page injiziert. Datei
  dadurch von 1346 auf 1280 Zeilen geschrumpft. Verbleibend für
  weitere Sub-Runs: Flurbocash-Anbindung, Dev-Modus/Testwerte
  (Letzteres voraussichtlich der größte/riskanteste Rest-Block wegen
  _baueAutoFillInhalt()). Version 0.9.34+360. Dateien:
  einstellungen_seite.dart, einstellungen_gruppen_orchestrierung.dart,
  einstellungen_wechselgeld_section.dart (neu), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md.

- Run 359: Sub-Run 3 der build()-Zerlegungs-Serie für
  einstellungen_seite.dart (Fortsetzung von Run 355/358). Zweites
  Band der Admin-Card ausgelagert: Standort-Betriebsmodus-Dropdown +
  "Admin-Status halten"-Switch als neues eigenständiges
  StatelessWidget EinstellungenStandortAdminSection (neue Datei
  sections/einstellungen_standort_admin_section.dart), über
  EinstellungenGruppenOrchestrierung verdrahtet. Reines Verschieben
  ohne Verhaltensänderung. Datei dadurch von 1399 auf 1346 Zeilen
  geschrumpft. Verbleibend für weitere Sub-Runs: Wechselgeldbestand,
  Flurbocash-Anbindung, Dev-Modus/Testwerte. Version 0.9.33+359.
  Dateien: einstellungen_seite.dart,
  einstellungen_gruppen_orchestrierung.dart,
  einstellungen_standort_admin_section.dart (neu), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md.

- Run 358: Sub-Run 2 der build()-Zerlegungs-Serie für
  einstellungen_seite.dart (Fortsetzung von Run 355). Das einfachste
  der 5 Admin-Card-Bänder ausgelagert: KI-Belegscan-Konfig
  (Service-URL + Anthropic-API-Key-Felder) als neues eigenständiges
  StatelessWidget EinstellungenBelegscanSection (neue Datei
  sections/einstellungen_belegscan_section.dart), über
  EinstellungenGruppenOrchestrierung verdrahtet. Reines Verschieben
  ohne Verhaltensänderung — Controller, Speicher-Methoden und State
  bleiben unverändert in einstellungen_seite.dart, nur der
  Widget-Bau wurde ausgelagert. Datei dadurch von 1434 auf 1399
  Zeilen geschrumpft. Verbleibend für weitere Sub-Runs: Standort/
  Admin-Status, Wechselgeldbestand, Flurbocash-Anbindung, Dev-Modus/
  Testwerte. Version 0.9.32+358. Dateien: einstellungen_seite.dart,
  einstellungen_gruppen_orchestrierung.dart,
  einstellungen_belegscan_section.dart (neu), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md.

- Run 357: Zwei TODO.md-Punkte geklärt, ohne dass eine Code-Änderung
  nötig war. (A) "Kein Screen-Flip": Paco bestätigt, dass auf den
  eingesetzten Android-Geräten (Zielplattform) das Drehproblem nicht
  auftritt — nur Pacos private iOS-Testumgebung war betroffen
  (bereits als iOS-spezifisch bekannt, Run 319b). Punkt als erledigt
  nach TODO_ERLEDIGT.md verschoben. (B) "Kartensumme ↔
  EC-Gesamtbetrag nach manuellem Nachtrag": Der bestehende
  Warnhinweis in schritt2_ui_builder.dart (summePasstNicht) reagiert
  bereits live auf den Vergleich zwischen Kartensumme und
  EC-Gesamtbetrag und verschwindet automatisch, sobald ein "+
  Kartenart"-Nachtrag beide Werte wieder angleicht. Der
  EC-Gesamtbetrag bleibt bewusst ein unabhängig vom Scan eingelesener
  Wert statt einer berechneten Summe, da sonst die Kreuzvalidierung
  gegen Scan-Fehler bei einzelnen Kartenarten verloren ginge. Ebenfalls
  geklärt, ebenfalls nach TODO_ERLEDIGT.md verschoben. Zusätzlich zwei
  liegen gebliebene Kleinigkeiten mit eingecheckt: Button-Text "Neu
  laden" → "App neu laden" (einstellungen_seite.dart) sowie ein
  zusätzlicher Dummy-EC-Beleg-Scan (IMG_3714.jpeg) in der lokalen
  HTML-Testsimulation sowie ein Tippfehler-Fix in AGENTS.md ("im im"
  → "im"). Version 0.9.31+357. Dateien: einstellungen_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart,
  TODO.md, TODO_ERLEDIGT.md, AGENTS.md,
  .dev/kassenberichte dummies/html/ec_belege_scans.html,
  .dev/kassenberichte dummies/img/IMG_3714.jpeg.

- Run 356a2: "+"-Button neben dem Papierkorb in jeder Getränkeliste-
  Zeile (Einstellungen) ergänzt. Fügt eine neue leere Zeile direkt
  unterhalb der angeklickten Zeile ein (_fuegeGetraenkNachIndexEin(
  index), ersetzt die alte _fuegeGetraenkHinzu(), die immer ans Ende
  der Liste angehängt hat). Zweck (Paco): MA musste bisher zum
  Hinzufügen ganz nach unten scrollen und das neue Getränk danach
  manuell an die richtige Regal-Position ziehen — mit dem Button pro
  Zeile landet die neue Zeile direkt in der Nähe der richtigen
  Position, kein Scrollen nötig. Der alte Button "+ Getränk
  hinzufügen" ganz unten ist damit entfallen (weggefallen statt nur
  ausgeblendet, keine doppelte Funktion). Version 0.9.30+356a2.
  Dateien: einstellungen_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 356a: Zwei Paco-Wünsche aus dem Run-356-Test. (A) Text-Button
  "Standard-Liste herunterladen" samt Hilfe-Icon aus der
  Getränkeliste-Kachel (Einstellungen) entfernt — beide gehörten
  zusammen (das Hilfe-Icon erklärte nur diesen Button), daher beide
  entfernt statt nur eines verwaist stehen zu lassen. Die dahinter
  liegenden, jetzt unreferenzierten Methoden _zeigeStandardListeHilfe
  und _ladeStandardListe (inkl. GetraenkeConfigService.
  updateFromRemote()-Aufruf) mit entfernt, kein toter Code übrig.
  (B) Zeile "Reihenfolge = Regal-Reihenfolge" von zentriert auf
  linksbündig umgestellt (crossAxisAlignment: CrossAxisAlignment.
  start auf der Card-Column in EinstellungenGetraenkelisteSection —
  betrifft dadurch auch die ReorderableListView darunter, die aber
  ohnehin schon die volle Breite nutzt, also ohne sichtbaren
  Unterschied dort). Version 0.9.30+356a. Dateien:
  einstellungen_seite.dart,
  einstellungen_getraenkeliste_section.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 356: Bugfix für den "seltsam überlagert" aussehenden Papierkorb-
  Button in der Getränkeliste (Einstellungen). Root Cause per lokalem
  Flutter-Web-Release-Build + Playwright isoliert verifiziert: die
  ReorderableListView.builder in _baueGetraenkelisteInhalt() nutzte
  die Standard-Einstellung buildDefaultDragHandles: true, wodurch
  Flutter die komplette Zeile mit einer eigenen Drag-Gesten-Erkennung
  umschließt — das verursacht auf Flutter Web einen Render-Fehler
  (verdoppelte/überlagerte Darstellung) bei Icons innerhalb dieser
  Zeile, obwohl bereits ein eigenes Drag-Handle-Icon (☰) existierte.
  Ausgeschlossen wurden zuvor: Browser-Cache (reproduziert auch in
  frischem Tab/Release-Build), Icon-Tree-Shaking (reproduziert auch
  mit --no-tree-shake-icons), das Icon selbst (isoliert einwandfrei)
  und reines Compositing (RepaintBoundary ändert nichts). Fix:
  buildDefaultDragHandles: false gesetzt und Icons.drag_handle mit
  ReorderableDragStartListener(index: index, ...) umschlossen —
  dadurch zieht jetzt gezielt nur noch das Handle-Icon statt der
  ganzen Zeile, was auch näher an der ursprünglichen Absicht liegt.
  Reiner Bugfix, keine sonstige Verhaltensänderung. Version
  0.9.30+356. Dateien: einstellungen_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 355: Sub-Run 1 einer neuen build()-Zerlegungs-Serie für
  einstellungen_seite.dart (build() 453 Zeilen, kein sections/-
  Ordner bisher, größter verbleibender Kandidat nach Schritt 1-3).
  Grundgerüst lib/pages/einstellungen/ (sections/, ui/) angelegt,
  analog zu tagesabschluss_schritt2/. Zwei einfache, eigenständige
  Blöcke ausgelagert: EinstellungenGetraenkelisteSection (auf-/
  zuklappbare Card, Inhalt weiterhin über die bestehende Methode
  _baueGetraenkelisteInhalt() im State) und
  EinstellungenPwaInstallSection (bedingte Install-Card). Neue
  ui/einstellungen_gruppen_orchestrierung.dart bündelt beide
  Sections (EinstellungenGruppenOrchestrierung.baueSections(...) →
  EinstellungenSectionWidgets), analog zu
  Schritt2GruppenOrchestrierung. build() dadurch von 453 auf
  397 Zeilen geschrumpft. Die große PIN-geschützte Admin-Card
  (5 unabhängige Bänder: Standort/Admin-Status, Wechselgeldbestand,
  Flurbocash-Anbindung, KI-Belegscan-Konfiguration, Dev-Modus/
  Testwerte) bleibt unverändert inline — Kandidat für die nächsten
  Sub-Runs dieser Serie, analog zur EC-Belege-Kachel bei Schritt 2.
  Reines Verschieben, keine Verhaltensänderung. Version 0.9.29+355.
  Dateien: einstellungen_seite.dart, sections/
  einstellungen_getraenkeliste_section.dart, sections/
  einstellungen_pwa_install_section.dart,
  einstellungen_gruppen_orchestrierung.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 354a2: Zweite Info-Zeile "Umsätze abzgl. Ausgaben (Info)" unter
  die in Run 354a ergänzte "Umsätze gesamt (Info)"-Zeile in der Kino-
  SOLL/Bistro-SOLL/Ausgaben-Kachel (Schritt 2) gesetzt — zeigt
  Kino-SOLL + Bistro-SOLL abzüglich der Summe aller erfassten
  Ausgaben-Beträge, live während der Eingabe. Neuer Parameter
  gesamtNachAusgabenCent durchgereicht: tagesabschluss_schritt2_
  seite.dart → ui/schritt2_gruppen_orchestrierung.dart → sections/
  schritt2_kino_soll_ausgaben_section.dart. Version 0.9.28+354a2.
  Dateien: tagesabschluss_schritt2_seite.dart,
  schritt2_gruppen_orchestrierung.dart,
  schritt2_kino_soll_ausgaben_section.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 354a: Auf Paco-Wunsch nach dem Run-354-Test eine reine Info-
  Zeile "Umsätze gesamt (Info)" am unteren Ende der Kino-SOLL/
  Bistro-SOLL/Ausgaben-Kachel in Schritt 2 ergänzt — zeigt Kino-SOLL
  + Bistro-SOLL (ohne Abzug der Ausgaben) als Live-Summe, während
  eingegeben wird. Für kino_04 (kein Bistro-SOLL-Feld) entspricht
  das schlicht dem Kino-SOLL. Neuer Parameter gesamtUmsatzCent
  durchgereicht: tagesabschluss_schritt2_seite.dart → ui/
  schritt2_gruppen_orchestrierung.dart → sections/
  schritt2_kino_soll_ausgaben_section.dart. Version 0.9.28+354a.
  Dateien: tagesabschluss_schritt2_seite.dart,
  schritt2_gruppen_orchestrierung.dart,
  schritt2_kino_soll_ausgaben_section.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 354: build()-Zerlegung für Schritt 3, analog zur Schritt-2-
  Serie (Run 345/347/348/350/353), aber in einem einzigen Run —
  Schritt 3 hat keine verschachtelten Listen oder async-Closures
  wie die EC-Belege bei Schritt 2, sondern nur vier statische
  Card-„Rahmen" ohne eigene Callback-Logik, daher reichte hier
  keine Sub-Run-Serie. Neuer Ordner lib/pages/
  tagesabschluss_schritt3/sections/ mit 5 StatelessWidgets:
  Schritt3KopfSection (Kinoname + Datum), Schritt3
  DifferenzAnfangsbestandSection, Schritt3SollSection (inkl.
  bedingter Bistro-Soll-Zeile), Schritt3IstSection,
  Schritt3DifferenzSection. build() in
  tagesabschluss_schritt3_seite.dart ruft diese jetzt auf statt
  die Cards inline zu bauen — dadurch von ~246 auf ~144 Zeilen
  geschrumpft. Der Sende-Aktionen-Block (Abrechnung-senden-Button,
  Dev-JSON-Button, Autosave-Fehlertext) bleibt bewusst inline, da
  eng an mehrere State-Felder (_autoSaveLaeuft, _abrechnungGesendet,
  _devModusAktiv, _autoSaveFehler) gekoppelt — Auslagerung hätte die
  Komplexität nur verschoben, nicht gesenkt (analog dazu, dass
  Schritt 1/2 appBar/footerChild bewusst inline lassen). Reines
  Verschieben ohne Verhaltensänderung. Version 0.9.28+354. Dateien:
  tagesabschluss_schritt3_seite.dart, sections/
  schritt3_kopf_section.dart, sections/
  schritt3_differenz_anfangsbestand_section.dart, sections/
  schritt3_soll_section.dart, sections/schritt3_ist_section.dart,
  sections/schritt3_differenz_section.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 353: Sub-Run 5 (Abschluss) der build()-Zerlegungs-Serie für
  Schritt 2 — finale Verdrahtung. Drei bisher inline gebliebene
  onChanged-Closures (Differenz-im-Anfangsbestand, Kino-SOLL,
  Bistro-SOLL) sowie die kleinen Personalgetränke-/Anmerkung-
  Callbacks in benannte Methoden ausgelagert
  (_beiDifferenzAnfangsbestandGeaendert, _beiKinoSollGeaendert,
  _beiBistroSollGeaendert, _beiPersonalgetraenkeGeaendert,
  _beiAnmerkungGeaendert) — analog zum bereits etablierten Muster
  aus Run 347/348/350. Die komplette EC-Belege-Bereich-Konstruktion
  (Read-Modus-Berechnung, belegInhalt-Ternary, Kachel- und
  Sub-Kacheln-Aufruf, äußere Widget-Liste inkl. Scan-Overlay und
  "Weiteren Beleg hinzufügen"-Link) wurde unverändert in eine neue
  Methode _baueEcBelegeBereich() verschoben, die build() nur noch
  mit einem Einzeiler aufruft. Geprüft: keine toten privaten
  `_baue…`-Methoden mehr vorhanden, alle drei verbleibenden
  (_baueEingabeZeile, _baueMetadatenBlock, _baueZahlungsartenTabelle)
  werden weiterhin aktiv gebraucht. build() schrumpft dadurch von
  ~345 auf ~197 Zeilen (Zielkorridor ~150–200 war explizit appBar/
  footerChild-inklusive gedacht, analog zum bereits fertigen
  Schritt-1-Vorbild, das diese beiden Blöcke ebenfalls nicht
  auslagert). Reines Verschieben ohne Verhaltensänderung — damit ist
  die komplette build()-Zerlegungs-Serie für Schritt 2 (Run 345,
  347, 348, 350, 353) abgeschlossen. Version 0.9.27+353. Dateien:
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 352: Zwei Paco-Wünsche aus dem Run-351-Test. (A) Foto-Buttons
  (EC-Belege-Kachel: runder Scan-Button im Header; jede EC-Beleg-
  Sub-Kachel: Kamera-Icon im Titel) von appBarRot (Kino-Rot) auf
  AppFarben.fokusFarbe (das bereits bestehende Orange, sonst für
  die Fokus-Füllfarbe von Eingabefeldern genutzt) umgestellt. (B)
  Zuklappen der EC-Belege-Hauptkachel klappt jetzt alle Sub-Kacheln
  und offenen Scan-Metadaten-Blöcke mit zu (_ecKachelToggleAuf-
  geklappt() in tagesabschluss_schritt2_seite.dart) — vorher blieben
  sie im Hintergrund aufgeklappt und waren beim nächsten Öffnen der
  Hauptkachel wieder sichtbar offen. Zusätzlich: manuelle Korrektur
  von Paco vor diesem Run übernommen — Label "3/4 · Finalisieren" in
  den Schritt-Wechsel-Bottom-Sheets von Schritt 1/2/3/4 auf
  "3/4 · Übertrag auf Umschlag" vereinheitlicht (4 Dateien: stueckelung_
  vorschlag_seite.dart, schritt1_orchestrierung_helper.dart,
  tagesabschluss_schritt2_seite.dart, tagesabschluss_schritt3_seite.dart).
  Version 0.9.26+352. Dateien: tagesabschluss_schritt2_seite.dart,
  sections/schritt2_ec_belege_kachel_section.dart, sections/
  schritt2_ec_beleg_sub_kacheln.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart,
  stueckelung_vorschlag_seite.dart,
  schritt1_orchestrierung_helper.dart, tagesabschluss_schritt3_seite.dart.

- Run 351: Korrektur aus dem Run-350-Test. Beim Zuklappen einer
  EC-Beleg-Sub-Kachel (2+-Beleg-Modus) blieb ein noch offener
  Scan-Metadaten-Block (_metadatenAufgeklappt) im Hintergrund
  aufgeklappt und war beim nächsten Aufklappen der Sub-Kachel
  weiterhin offen. _ecUnterkachelToggleAufgeklappt() in
  tagesabschluss_schritt2_seite.dart klappt jetzt beim Schließen der
  Sub-Kachel den zugehörigen Metadaten-Block ebenfalls zu. Version
  0.9.25+351. Datei: tagesabschluss_schritt2_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 350: Sub-Run 4 der build()-Zerlegungs-Serie für Schritt 2
  (Fortsetzung von Run 345/347/348) — größter/riskantester Block der
  Serie. Neue Datei sections/schritt2_ec_beleg_sub_kacheln.dart:
  Schritt2EcBelegSubKacheln (Liste, rendert die Sub-Kacheln-Schleife
  für den 2+-Beleg-Modus) und privates Leaf-Widget
  _Schritt2EcBelegSubKachel (eine einzelne Sub-Kachel: Titel mit
  Terminal-ID/Betrag/Scan-Button/Löschen-Button, aufklappbarer Body
  mit Zahlungsarten-Tabelle/Metadaten-Block). Die async
  Lösch-Bestätigung (showDialog + Guard gegen Verwendung nach
  Await) lebt jetzt direkt im Leaf-Widget und nutzt dafür
  context.mounted statt des bisherigen State.mounted der Page —
  beides prüft dieselbe Bedingung (Element noch im Baum), nur
  bezogen auf den jeweils eigenen BuildContext; funktional
  gleichwertig, keine Verhaltensänderung. Zahlungsarten-Tabelle/
  Metadaten-Block werden weiterhin als Builder-Funktionen (nicht
  vorgebaute Widgets) durchgereicht, damit sie wie zuvor nur bei
  aufgeklappter Kachel mit vorhandenen Zahlungsart-Zeilen tatsächlich
  gebaut werden (keine unnötige Arbeit bei eingeklappten Kacheln).
  Vier neue kleine Methoden in der Page
  (_ecUnterkachelToggleAufgeklappt, _beiSubKachelTidGeaendert,
  _hatZahlungsartZeilenFuerBeleg, _hatScanStattgefundenFuerBeleg,
  _ecUnterkachelFertig) ersetzen bisherige Inline-Closures.
  Schritt2GruppenOrchestrierung um baueEcBelegSubKacheln()
  erweitert. Reines Verschieben ohne Verhaltensänderung — damit ist
  die komplette EC-Belege-Kachel (Sub-Runs 3+4) jetzt aus der
  Page-build()-Methode ausgelagert. Version 0.9.24+350. Dateien:
  tagesabschluss_schritt2_seite.dart, ui/
  schritt2_gruppen_orchestrierung.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart; neu: sections/
  schritt2_ec_beleg_sub_kacheln.dart.

- Run 349: Zwei kleine UI-Korrekturen aus dem Run-348-Test.
  (A) Konsistenz-Wunsch: Die Wertefelder für Kartenzahlungen
  (Kartenart-Betrag je Zeile in Schritt2KartenartenZeile sowie das
  Gesamtbetrag-Feld in Schritt2ZahlungsartenTabelle,
  ui/schritt2_ui_builder.dart) hatten als einzige Geldfelder der
  App keinen "×"-Löschen-Button, da sie als rohe TextFields gebaut
  sind statt über BetragCentEingabefeld (das serienmäßig einen
  Clear-Chip zeigt). Jetzt beide mit suffixIcon + baueClearAktion()/
  clearIconFarbe() aus dem bereits vorhandenen
  eingabefeld_clear_helper.dart ergänzt — analog zum bestehenden
  Muster in Schritt2MetadatenEditZeile. (B) In den EC-Beleg-
  Sub-Kacheln (2+-Beleg-Modus, tagesabschluss_schritt2_seite.dart)
  stieß das Expanded-Terminal-ID-Feld im Titel direkt an den
  Gesamtbetrag. Neues SizedBox(width: 8) zwischen Feld und Betrag
  sorgt für sichtbaren Abstand (Feld wird dadurch faktisch etwas
  schmaler, da Expanded den verbleibenden Platz beansprucht).
  Version 0.9.23+349. Dateien: ui/schritt2_ui_builder.dart,
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 348: Sub-Run 3 der build()-Zerlegungs-Serie für Schritt 2
  (Fortsetzung von Run 345/347). Zwei neue Dateien: sections/
  schritt2_ec_beleg_terminal_id_zeile.dart
  (Schritt2EcBelegTerminalIdZeile — Read-Modus-Anzeige nach Scan
  bzw. editierbares Terminal-ID-Feld, wiederverwendbar für einen
  künftigen Sub-Run 4 an den Sub-Kacheln) und sections/
  schritt2_ec_belege_kachel_section.dart
  (Schritt2EcBelegeKachelSection — Card mit Header
  [Aufklapp-Toggle, Scan-Button, Kartendaten-löschen-Button,
  Belege-/Summe-Anzeige] und aufklappbarem Body-Rahmen
  [Leerzustand-Hinweis bzw. "Weiteren Beleg hinzufügen"-Button]).
  Der eigentliche Beleg-Inhalt (1-Beleg-Modus oder Sub-Kacheln im
  2+-Beleg-Modus) wird als fertiges Widget durchgereicht
  (belegInhalt) — die Sub-Kacheln-Schleife für den 2+-Beleg-Modus
  bleibt unverändert und wird erst in einem künftigen Sub-Run 4
  ausgelagert (größter/riskantester Block, enthält eine async
  Lösch-Bestätigung mit mounted-Check). Vier neue kleine Methoden
  in der Page (_ecKachelToggleAufgeklappt, _manuellEingebenTap,
  _beiEcBelegLabel1Geaendert, _ecBelegLabel1Loeschen) ersetzen
  bisherige Inline-Closures. Schritt2GruppenOrchestrierung um
  baueEcBelegeKachel() erweitert. Reines Verschieben ohne
  Verhaltensänderung. Version 0.9.22+348. Dateien:
  tagesabschluss_schritt2_seite.dart, ui/
  schritt2_gruppen_orchestrierung.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart; neu: sections/
  schritt2_ec_beleg_terminal_id_zeile.dart, sections/
  schritt2_ec_belege_kachel_section.dart.

- Run 347: Sub-Run 2 der build()-Zerlegungs-Serie für Schritt 2
  (Fortsetzung von Run 345). Neue Datei sections/
  schritt2_kino_soll_ausgaben_section.dart: Schritt2KinoSollUnd-
  AusgabenSection (Card mit Kino-SOLL/Bistro-SOLL + Ausgaben-Liste)
  und neues privates Leaf-Widget _Schritt2AusgabenZeile (Bezeichnung-
  Feld + Betrag-Feld + optionaler Löschen-Button pro Ausgabe,
  analog zum Umschläge-Zeilen-Muster aus Schritt 1). Kino-SOLL- und
  Bistro-SOLL-Eingabezeilen werden weiterhin per _baueEingabeZeile()
  in der Page gebaut und als fertige Widgets übergeben (Bistro-SOLL
  null bei kino_04, analog zum Fokus-Filter aus Run 346). Drei neue
  kleine Callback-Methoden in der Page
  (_beiAusgabenLabelGeaendert, _ausgabenLabelLoeschen,
  _beiAusgabenBetragGeaendert) ersetzen die bisherigen Inline-
  Closures. Schritt2GruppenOrchestrierung.baueSections() und
  Schritt2SectionWidgets um kinoSollUndAusgaben erweitert. Reines
  Verschieben ohne Verhaltensänderung. Version 0.9.21+347. Dateien:
  tagesabschluss_schritt2_seite.dart, ui/
  schritt2_gruppen_orchestrierung.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart; neu: sections/
  schritt2_kino_soll_ausgaben_section.dart.

- Run 346: Zwei beim Testen von Run 345 entdeckte, vorbestehende
  Next-Button-Bugs behoben (keine Regression aus Run 345, siehe
  Diagnose davor). (A) Der "Next"-Button im Footer von Schritt 1
  UND Schritt 2 wurde bisher nur angezeigt, wenn die native
  virtuelle Tastatur eingeblendet war (`tastaturOffen`, basiert auf
  `MediaQuery.viewInsets.bottom`) — im Desktop-Browser gibt es keine
  virtuelle Tastatur, der Button erschien dort nie. Fix: neue
  Bedingung `feldFokussiert` (prüft, ob ein FocusNode aus der
  jeweiligen Fokus-Reihenfolge `hasFocus` ist) zusätzlich zu
  `tastaturOffen` verknüpft; damit ein Fokuswechsel überhaupt einen
  Rebuild auslöst, wurde in beiden Seiten ein globaler
  `FocusManager.instance`-Listener (`_beiGlobalerFokusAenderung`) in
  initState registriert und in dispose() wieder entfernt. (B) Auf
  der Kino-SOLL-Card von Schritt 2 sprang "Weiter" beim Standort
  Cinema Ostertor (kino_04, Kürzel "CO" — hat kein Bistro-SOLL-Feld)
  von Kino-SOLL aus nirgendwohin: `Schritt2FokusHelper.
  fokusReihenfolge()` nahm `bistroSollFocusNode` bedingungslos in die
  Liste auf, obwohl das zugehörige Widget für kino_04 gar nicht
  gebaut wird. Fix: `_fokusReihenfolgeSchritt2()` in
  tagesabschluss_schritt2_seite.dart entfernt `_bistroSollFocusNode`
  jetzt aus der vom Helper gelieferten Liste, wenn
  `widget.kinoId == 'kino_04'` ist (analog zum bereits vorhandenen
  Kupfer-Rollen-Filtermuster aus Schritt 1). Version 0.9.20+346.
  Dateien: tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 345: Sub-Run 1 der build()-Zerlegungs-Serie für Schritt 2
  (analog zu Schritt 1s sections/-Ordner, Fortsetzung der
  Run-341–344-Serie). Neuer Ordner
  lib/pages/tagesabschluss_schritt2/sections/ mit vier eigenständigen
  Section-Widgets: Schritt2KopfSection (Titel + Datum),
  Schritt2PersonalgetraenkeSection, Schritt2DifferenzAnfangsbestand-
  Section, Schritt2AnmerkungSection. Neue Datei ui/
  schritt2_gruppen_orchestrierung.dart (Schritt2GruppenOrchestrierung,
  const, analog zu schritt1_gruppen_orchestrierung.dart) baut diese
  vier Sections aus State/Callbacks der Page zusammen
  (Schritt2SectionWidgets-Bündel). Neue Datei ui/
  schritt2_body_content.dart (Schritt2BodyContent) übernimmt den
  äußeren Stack/Theme/NotificationListener/ListView/Down-Button-Aufbau
  vollständig von der Page — noch nicht ausgelagerte Bereiche (Kino-/
  Bistro-SOLL+Ausgaben-Card, EC-Belege-Kachel) werden unverändert als
  fertige Widgets/Widget-Liste durchgereicht und in den nächsten
  Sub-Runs schrittweise ersetzt. Reines Verschieben ohne
  Verhaltensänderung — build() in tagesabschluss_schritt2_seite.dart
  schrumpft dadurch nur um die vier extrahierten Abschnitte, der Rest
  bleibt inhaltlich identisch (nur als lokale Variablen vor dem
  return statt inline in der Widget-Liste). Version 0.9.19+345.
  Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart; neu: sections/
  schritt2_kopf_section.dart, schritt2_personalgetraenke_section.dart,
  schritt2_differenz_anfangsbestand_section.dart,
  schritt2_anmerkung_section.dart, ui/
  schritt2_gruppen_orchestrierung.dart, ui/schritt2_body_content.dart.

- Run 344: Zwei beim Testen von Run 343 entdeckte Lücken behoben
  (keine Regression aus Run 343, beide bestanden schon vorher —
  siehe Diagnose im Chat). (A) Kartenart-Betragsfelder (Girocard
  usw.) fehlten komplett in der Fokus-/Weiter-Reihenfolge: TID
  sprang direkt zum Gesamtbetrag, "Weiter" aus einer Kartenart-Zeile
  landete zufällig beim ersten Feld der Seite (Flutters Default-
  Traversal, da kein eigenes onKeyEvent gesetzt war). Fix:
  Schritt2FokusHelper.fokusReihenfolge() und .erstesLeeresFeld()
  um zahlungsartZeilen-Parameter erweitert (nur Zeilen mit
  zustand==editing zählen); _verknuepfeFeldNavigationSchritt2() wird
  jetzt an allen 4 Erzeugungsstellen von ZahlungsartZeile aufgerufen
  (initState-Konfigladung, _ecBelegHinzufuegen,
  _setzeEcBelegAnzahl, _preFillZahlungsartenFromScan). (B) Auf
  Paco-Wunsch: Seitenweiter Down-Button wie in Schritt 1 (kleiner
  FloatingActionButton unten links, springt ans Seitenende)
  übernommen — neue Datei tagesabschluss_schritt2/scroll/
  schritt2_scroll_helper.dart (Schritt2ScrollHelper, analog zu
  schritt1_scroll_helper.dart). ListView jetzt in
  NotificationListener<ScrollMetricsNotification> + Stack gewickelt.
  Der bisherige passive Fade-Pfeil am unteren Rand der EC-Kachel
  (seit Run 274a, nicht tippbar, RenderObject-basiert) wurde dafür
  komplett entfernt (Feld _ecKachelZeigeScrollPfeil, _ecKachelKey,
  Methode _aktualisiereScrollPfeil, zugehörige Helper-Methode in
  Schritt2FokusHelper, alle Aufrufstellen, der Positioned-Block in
  build()) — auf Paco-Wunsch durch den neuen Button ersetzt statt
  parallel behalten. Version 0.9.18+344. Dateien:
  tagesabschluss_schritt2_seite.dart, schritt2_fokus_helper.dart,
  neu: schritt2_scroll_helper.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 343: Architektur-Refactor (Fortsetzung der Run-341-Serie):
  Fokus-Reihenfolge/-Navigation und Scroll-zu-Feld-/Scroll-Pfeil-
  Logik aus tagesabschluss_schritt2_seite.dart nach neuer Datei
  lib/pages/tagesabschluss_schritt2/controller/schritt2_fokus_helper.dart
  ausgelagert (Klasse Schritt2FokusHelper, const, State wird per
  Parameter injiziert — analog zu schritt1_state_controller.dart).
  Betroffen: _fokusReihenfolgeSchritt2, _istLetztesFeldSchritt2,
  _naechstesFeldSchritt2, _textInputActionFuerSchritt2,
  _beiEingabeAbgeschlossenSchritt2, _fokussiereFeldSchritt2,
  _verknuepfeFeldNavigationSchritt2, _scrolleZurMitteNachFokus,
  _erstesLeeresFeld, _autoFokussiereNachLaden,
  _aktualisiereScrollPfeil — alle bleiben als dünne Wrapper-
  Methoden in der Hauptdatei erhalten, Call-Sites im build()-Baum
  unverändert. Reines Verschieben ohne Verhaltensänderung; einzige
  Ausnahme technischer Natur: der mounted-Check in
  scrolleZurMitteNachFokus wird jetzt über eine Closure
  (istMounted: () => mounted) statt eines zur Aufrufzeit
  eingefrorenen bool-Werts geprüft, damit der Check nach dem
  500ms-Delay weiterhin den aktuellen State liest (vorher bereits
  so beabsichtigt, jetzt explizit gemacht). Zusätzlich gebündelt
  (auf Paco-Wunsch mit diesem Commit statt eigenem Sub-Run):
  Feldbreite "Differenz im Anfangsbestand" (Fortsetzung Run 342a)
  von 160px auf 120px reduziert. Version 0.9.17+343. Dateien:
  tagesabschluss_schritt2_seite.dart, neu:
  tagesabschluss_schritt2/controller/schritt2_fokus_helper.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 342a: Korrektur zu Run 342 nach Paco-Feedback — das auf
  190px verbreiterte Feld "Differenz im Anfangsbestand" wirkte zu
  groß. Neuer Parameter zeigeAdditionsButton (Default true) in
  BetragCentEingabefeld, Schritt2EingabeZeile und _baueEingabeZeile
  durchgereicht: für dieses Feld auf false gesetzt, da eine einzelne
  Differenz ohnehin nicht wie ein Münzstapel aus mehreren addierten
  Teilbeträgen erfasst wird. Dadurch fällt der "+"-Chip weg und das
  Feld kann auf 160px schrumpfen, ohne dass der Wert wieder
  abgeschnitten wird ("X"-Löschen-Chip bleibt). Alle anderen
  BetragCentEingabefeld-Stellen (Kino-SOLL, Bistro-SOLL, Ausgaben
  etc.) unverändert, da Default true. Live mit Playwright verifiziert
  (Wert vollständig sichtbar, Fokussprung zu Kino-SOLL weiterhin ok).
- Run 342: Zwei Korrekturen am Feld "Differenz im Anfangsbestand"
  (Schritt 2), beim Testen von Run 341 entdeckt (selbst keine
  Regression aus Run 341, siehe Diagnose davor). (1) Optik an
  Kino-SOLL/Bistro-SOLL angeglichen: Label links, 190px breites
  Eingabefeld rechts (statt Label darüber + 148px schmaler Box, in
  der der eingegebene Wert im fokussierten Zustand neben "+"/"×"
  abgeschnitten wurde). Der "±"-Vorzeichen-Button bleibt zusätzlich
  daneben erhalten. (2) Fokus-Reihenfolge korrigiert:
  _fokusReihenfolgeSchritt2() führte dieses Feld bisher als LETZTES,
  obwohl es visuell ZUERST auf dem Screen steht — "Weiter" von dort
  aus schloss dadurch nur die Tastatur, statt zu Kino-SOLL zu
  springen. Jetzt an erster Stelle der Liste, Fokus springt korrekt
  weiter. Live mit Playwright gegen den gebauten Web-Build verifiziert
  (Screenshot vor/nach, Fokuswechsel nach Enter bestätigt).
- Run 341a: Korrektur zu Run 341 — Versionsbump vergessen. pubspec.yaml
  und der Versionsstring in startmenue_seite.dart/kinoauswahl_seite.dart
  jetzt auf 0.9.15+341a aktualisiert (Präzedenzfall Run 330 zeigt: auch
  rein interne Refactoring-Runs ohne Nutzer-sichtbare Änderung bekommen
  einen Versionsbump — die gegenteilige Annahme in Run 341 war falsch).
  Keine weiteren Code-Änderungen.
- Run 341: Architektur-Run, erster Schritt einer Serie: Schritt 2
  (tagesabschluss_schritt2_seite.dart, zuvor 3934 Zeilen) analog zu
  Schritt 1 (Run 40–58) in Untermodule aufgeteilt. Reine
  Widget-Bau-Methoden ohne Logikänderung ausgelagert nach
  lib/pages/tagesabschluss_schritt2/ui/schritt2_ui_builder.dart
  (Schritt2DevToolsPanel, Schritt2EingabeZeile,
  Schritt2MetadatenInfoZeile, Schritt2MetadatenEditZeile,
  Schritt2MetadatenBlock, Schritt2KartenartenZeile,
  Schritt2KartenartenZeileAnzeige, Schritt2KartenartenEditButton,
  Schritt2ZahlungsartenTabelle). Die bisher private Klasse
  _ZahlungsartZeile wurde dafür nach ZahlungsartZeile umbenannt und
  zusammen mit ZeilenZustand in ein eigenes Modell
  lib/pages/tagesabschluss_schritt2/models/zahlungsart_zeile.dart
  verschoben (verhindert einen zirkulären Import). Kein
  UI-/Verhaltensunterschied beabsichtigt — reines Verschieben von
  Code, nur mit expliziten Konstruktor-Parametern statt direktem
  Zugriff auf private State-Felder. Datei dadurch von 3934 auf 3381
  Zeilen reduziert; weitere Runs der Serie folgen (State/Controller,
  restlicher UI-Baum). Kein Versionsbump, da reines Refactoring ohne
  Nutzer-sichtbare Änderung (analog zu den Schritt-1-Auslager-Runs).
- Run 340a: Zwei Text-Links hatten keine eigene Tap-Fläche (nur so
  groß wie der Text selbst) und lagen direkt in einem größeren,
  konkurrierenden InkWell/GestureDetector (Kachel-Header, der beim
  Antippen auf-/zuklappt). Bei knapp danebengesetzten Taps gewann
  der äußere Header-Klick — bei "Aus Zählung von vorhin übernehmen"
  (Rollen-Kachel, wechselgeld_pruefen_seite.dart) klappte dadurch
  die Kachel zu, statt die Werte zu übernehmen. Fix: beide Links
  ("Aus Zählung von vorhin übernehmen" / "Geldrollen löschen" in
  wechselgeld_pruefen_seite.dart sowie "manuell eingeben" bei den
  EC-Belegen in tagesabschluss_schritt2_seite.dart) haben jetzt
  eigenes Padding um die Tap-Fläche, damit sie zuverlässiger treffen.
- Run 340: Zwei Paco-Wünsche aus dem Run-339-Test umgesetzt. (1) Der
  Button "Kassenabrechnung (4 Schritte)" auf der Kino-Startseite zeigt
  jetzt einen grünen Haken, wenn für dieses Kino heute schon
  "Abrechnung an Büro senden" erfolgreich war. Kein neuer
  Persistenz-Key nötig: die bereits vorhandene Sende-Bestätigung
  (LokalerSpeicher.ladeSendeBestaetigung, JSON-Signatur aus Schritt 3
  mit 'isoDatum'-Feld) wird ausgelesen und deren isoDatum gegen das
  aktuelle logische Datum verglichen. (2) Auf der Stückelung-Seite
  steht jetzt ein Hinweistext ("Barumsatz und Belege in den Umschlag
  tun.") direkt über dem "Fertig."-Button — kein Tracking der
  physischen Übertragung, die ergibt sich laut Paco von selbst aus dem
  Hinweis. Version 0.9.14+340. Dateien: startmenue_seite.dart,
  stueckelung_vorschlag_seite.dart, pubspec.yaml, kinoauswahl_seite.dart.

- Run 339: Vier kleine UI-Korrekturen. (1) Die kleinen "Next"-Buttons
  (Feld-Sprung beim Tippen) hatten in drei Dateien vertauschte Farben
  (rot/weiß statt weiß/rot wie in getraenke_auffuellen_seite.dart) —
  jetzt überall einheitlich weißer Hintergrund, rote Schrift. (2) Die
  Wörter "Anzahl" und "Cent" in den Kacheltiteln von Schritt 1 und der
  Wechselgeldkasse haben jetzt einen orangenen Textmarker-Hintergrund
  (AppFarben.fokusFarbe) zusätzlich zur bisherigen roten Fettschrift.
  (3) Auf der Seite "Übertrag auf Umschlag" (Schritt 3) ist der Button
  "Abrechnung an Büro senden" jetzt orange statt dunkelrot. Der Button
  "Stückelung (4/4)" bleibt ausgegraut, bis die Abrechnung gesendet
  wurde (geprüft über das bestehende _abrechnungGesendet-Flag); ein
  Tap im ausgegrauten Zustand zeigt eine orange SnackBar mit Hinweis
  ("Bitte zuerst die Abrechnung senden."). (4) Auf der Stückelung-Seite
  heißt der Abschluss-Button jetzt nur noch "Fertig." (orange/dunkelrot)
  und führt direkt zur Startseite (Navigator.popUntil auf Startmenue),
  statt erneut den Sende-Dialog auszulösen — beide bisherigen Wege zu
  dieser Seite (Schritt-3-Footer, "Was möchtest du als Nächstes"-Dialog)
  sind ohnehin nur nach erfolgreichem Senden erreichbar. Der dadurch
  ungenutzte onAbschliessen-Callback wurde aus StueckelungVorschlag-
  Argumente entfernt. Version 0.9.14+339. Dateien:
  tagesabschluss_schritt1_seite.dart, tagesabschluss_schritt2_seite.dart,
  wechselgeld_pruefen_seite.dart, schritt1_scheine_section.dart,
  schritt1_muenzen_rollen_section.dart, schritt1_muenzen_lose_section.dart,
  schritt1_gruppen_orchestrierung.dart, tagesabschluss_schritt3_seite.dart,
  stueckelung_vorschlag_seite.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 338: App startete im Flugmodus (offline) nicht mehr, obwohl
  vorher schon alles korrekt im Service-Worker-Cache lag. Ursache:
  der Fresh-Tab-Reset aus Run 295 (`web/index.html`) löscht bei
  jedem Kaltstart bedingungslos ALLE Caches und meldet den Service
  Worker ab, bevor er einen `location.reload()` erzwingt — nach
  dem Löschen existiert weder Cache noch Service Worker mehr, der
  Reload muss also zwingend das Netzwerk erreichen. Im Flugmodus
  schlägt das fehl, die App bleibt am Splash-Screen hängen. Fix:
  der Reset läuft jetzt nur noch, wenn `navigator.onLine === true`
  ist. Offline bleibt der bestehende Service-Worker-Cache erhalten,
  die App startet normal daraus. Online-Verhalten (immer neueste
  Version) unverändert. Voraussetzung bleibt, dass das Gerät die
  App mindestens einmal online geladen hat (bei den vorkonfiguriert
  ausgelieferten Geräten ohnehin gegeben). Version 0.9.14+338.
  Datei: web/index.html, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 337a2: Zwei weitere Korrekturen aus Pacos iPhone-PWA-Test von
  337a. (1) Flugmodus-Test enthüllte Kernproblem der bisherigen
  Logik: `ApiUploadService.isCorsArtFehler()` erkennt anhand reiner
  Fehlertext-Heuristiken ("Failed to fetch", "NetworkError", "Load
  failed") — dieselben Texte liefert der Browser aber sowohl bei
  echter CORS-Blockade (Request kam beim Server an, nur die Antwort
  ist nicht lesbar) als auch bei komplettem Verbindungsausfall
  (Request hat das Gerät nie verlassen, z. B. Flugmodus). Beide
  Fälle sind aus dem Fehlertext heraus nicht zuverlässig
  unterscheidbar. Der grüne Haken darf sich daher nicht mehr auf
  diesen Fallback-Fall stützen — er erscheint jetzt ausschließlich
  beim echten, eindeutigen Upload-Erfolg (kein Exception). Beim
  CORS-Fallback bleibt weiterhin nur die SnackBar "Upload gesendet —
  Empfang nicht bestätigbar", ohne Haken. (2) Der Haken verschwand
  bisher beim Verlassen der Seite (reiner In-Memory-State). Neue
  Persistenz `LokalerSpeicher.speichereSendeBestaetigung()` /
  `ladeSendeBestaetigung()` (SharedPreferences, Key pro Kino)
  speichert eine Signatur der gesendeten Eingabedaten (alle
  Cent-Beträge, Stückzahlen, Labels, Anmerkung — bewusst ohne
  Zeitstempel). Schritt 3 vergleicht beim Laden die aktuelle
  Signatur mit der gespeicherten: stimmen sie überein, bleibt der
  Haken sichtbar; wurde seither eine Eingabe geändert (andere
  Signatur) oder wurde noch nie erfolgreich gesendet, bleibt er aus
  — ohne dass eine explizite "Änderungserkennung" nötig ist. Version
  0.9.13+337a2. Dateien: tagesabschluss_schritt3_seite.dart,
  lokaler_speicher.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 337a: Korrektur aus Pacos iPhone-PWA-Test von Run 337: der
  grüne Sende-Haken (Punkt 5 aus Run 337) erschien auch dann, wenn
  der Flurbocash-API-Upload laut SnackBar fehlgeschlagen war.
  Ursache: `_doApiUpload().ignore()` ist bewusst fire-and-forget
  (Dialog soll sofort öffnen, nicht auf die Netzwerkantwort
  warten) — der Haken wurde direkt danach gesetzt, unabhängig vom
  tatsächlichen Ergebnis. Fix: Haken wird jetzt asynchron erst
  gesetzt, wenn `_doApiUpload()` abgeschlossen ist UND
  `_apiUploadErledigt` tatsächlich true ist (Erfolg oder der
  bereits bestehende CORS-Empfang-nicht-bestätigbar-Fall) — bei
  echtem Fehler bleibt er aus. Ist die API-Upload-Funktion für ein
  Kino gar nicht aktiv (FeatureFlags.apiUploadAktiv() == false,
  aktuell der Regelfall), erscheint der Haken weiterhin sofort,
  da dort lediglich die bereits erfolgte lokale Speicherung
  gemeint ist. Dialogöffnung bleibt unverändert sofort, keine
  zusätzliche Wartezeit. Version 0.9.13+337a. Datei:
  tagesabschluss_schritt3_seite.dart.

- Run 337: Fünf kleine Korrekturen aus Paco-Feedback, gebündelt in
  einem Run (unabhängige, risikoarme Änderungen). (1) AppBar der
  Kino-Homepage zeigt jetzt "<Kinoname> Abrechnung" statt nur den
  Kinonamen (startmenue_seite.dart). (2) Personalgetränke-Flag
  ("Personalgetränke gebont?" in Schritt 2) wurde nirgends
  persistiert und ging bei Verlassen/Neuladen der Seite verloren —
  jetzt Teil von _speichereEntwurf()/_ladeEntwurf() (additiv,
  rückwärtskompatibel: alte Entwürfe ohne das Feld laden mit Default
  false). (3) Root-Cause für "JSON anzeigen" außerhalb des Dev-Modus
  gefunden: DevModus.istAktiv() hatte Default `?? true` — auf jedem
  vorkonfiguriert ausgelieferten Gerät, auf dem der Schalter nie
  manuell umgelegt wurde, war der Dev-Modus damit für alle MA aktiv.
  Default auf `false` korrigiert (dev_modus.dart). (4) Die
  "Weiter"-Footer-Buttons (Schritt 1/2/3, Getränke auffüllen,
  Wechselgeld prüfen) waren weiß mit rotem Text; AppFarben.
  footerButtonStyle-Hintergrund zentral auf das bereits vorhandene
  Orange (fokusFarbe) umgestellt. (5) Nach Tap auf "Abrechnung an
  Büro senden" (Schritt 3) erscheint jetzt ein grünes Häkchen-Icon
  hinter dem Button-Text, sobald der Autosave sicher erledigt ist
  und der Folge-Dialog geöffnet wird (neues Flag
  _abrechnungGesendet) — unabhängig vom API-Upload-Feature-Flag.
  Version 0.9.13+337. Dateien: startmenue_seite.dart,
  kinoauswahl_seite.dart, tagesabschluss_schritt2_seite.dart,
  tagesabschluss_schritt3_seite.dart, dev_modus.dart,
  app_farben.dart, pubspec.yaml.

- Run 336a4: Paco-Feedback: Eingabefelder wurden höher, sobald ein
  Wert (und damit die "+"/"X"-Buttons) drinstand — unerwünscht,
  Vorgabe: Feldhöhe soll konstant bleiben, Ränder dürfen näher an die
  Buttons rücken. Ursache: GanzzahlEingabefeld erzwang den Suffix nur
  bei hatText mit fester Höhe 36 (SizedBox), leeres Feld hatte gar
  keinen Suffix → sichtbarer Sprung beim ersten Zeichen.
  BetragCentEingabefeld hatte durch dieselbe feste Höhe 36 zwar
  durchgängig, aber gegenüber vorher unnötig viel Platz. Fix: feste
  SizedBox-Höhe komplett entfernt (Row sizt sich jetzt natürlich an
  ihrem größten Kind aus), Chip-Vertikal-Padding von
  baueEingabefeldAktionsChip() von 6+4 auf 0+2 reduziert (nur noch
  horizontal zusätzliches Tipp-Polster, das die Höhe nicht
  beeinflusst). Per Playwright gegen einen lokalen Release-Build
  verifiziert: befüllte und leere Zeilen (Scheine, lose Münzen)
  jetzt sichtbar gleich hoch. Version 0.9.12+336a4. Dateien:
  eingabefeld_clear_helper.dart, betrag_cent_eingabefeld.dart,
  ganzzahl_eingabefeld.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 336a3: Diesmal per Playwright gegen einen lokalen Release-Build
  selbst visuell geprüft (Build + Python-http.server + Chromium-
  Screenshots über mehrere Bildschirme bis Schritt 1). Dabei zwei
  eigene Erkenntnisse ohne neue Paco-Rückmeldung umgesetzt: (1) Beim
  Klick-Testen der neuen "+"/"X"-Chips aus Run 336a2 brauchte selbst
  ein pixelgenauer Mausklick mehrere Anläufe, um zu treffen — die
  tatsächliche Tippfläche war kleiner als sichtbar. baueEingabefeld-
  AktionsChip() bekommt jetzt eine unsichtbar größere Tippfläche
  (GestureDetector mit HitTestBehavior.opaque + zusätzlichem Padding)
  ohne den sichtbaren Chip zu vergrößern; Trennlinien-Rand von 6 auf 4
  reduziert, um die Zeile nicht unnötig breiter zu machen. Suffix-
  Höhe in beiden Feldern von 26 auf 36 erhöht, damit die größere
  Tippfläche nicht abgeschnitten wird. (2) Alle Layout-Änderungen aus
  336a/336a2 (Chip-Design, Feldbreiten, Cursor-Position,
  Additions-Workflow in Betrags- UND Anzahlfeld) end-to-end mit
  echten Klicks nachgestellt und per Screenshot bestätigt — keine
  Overflow- oder Konsolenfehler. Version 0.9.12+336a3. Dateien:
  eingabefeld_clear_helper.dart, betrag_cent_eingabefeld.dart,
  ganzzahl_eingabefeld.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 336a2: Fünf Korrekturen aus Pacos zweitem Gerätetest von Run
  336/336a (mit Skizze). (1) "+"/"X" jetzt als eigene graue Button-
  Chips (Hintergrund + Rundung) statt bloßer Icons, echte Trennlinien
  zwischen Wert/€, "+" und "X" statt nur SizedBox-Abstand — neue
  gemeinsame Helfer baueEingabefeldTrennlinie()/
  baueEingabefeldAktionsChip() in eingabefeld_clear_helper.dart, von
  BetragCentEingabefeld UND GanzzahlEingabefeld genutzt. Bewusst NICHT
  die im Sketch gezeigte volle feldhohe Zellen-Trennung umgesetzt, da
  das InputDecoration (labelText/fehlermeldungText) hätte umgangen
  werden müssen. (2) Eingabefelder verbreitert, damit dreistellige
  Zahlen/Beträge nicht mehr abgeschnitten werden: Scheine-Anzahl
  96→140, lose Münzen 148→190, Umschläge 132→172, Kassenbons-Betrag
  148→190, Ausgaben-Betrag 120→155. (3) BetragCentEingabefeld:
  textAlign von center auf right geändert, damit der Betrag direkt am
  Eurozeichen anliegt statt durch Zentrierung Abstand zu bekommen.
  (4) Keyboard-Dismiss-Bug: Tippen auf "+" bei bereits fokussiertem
  Feld ließ die virtuelle Tastatur auf iOS Safari verschwinden;
  requestFocus() wird jetzt nur noch aufgerufen, wenn das Feld vorher
  NICHT fokussiert war (Best-Effort-Fix, auf echtem Gerät noch zu
  verifizieren). Version 0.9.12+336a2. Dateien:
  eingabefeld_clear_helper.dart, betrag_cent_eingabefeld.dart,
  ganzzahl_eingabefeld.dart, schritt1_ui_builder.dart,
  schritt1_umschlaege_section.dart, tagesabschluss_schritt2_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 336a: Drei Korrekturen aus Pacos erstem Gerätetest (iPhone
  Safari) von Run 336. (1) Die numerische iPhone-Tastatur zeigt kein
  "+", betraf aber auch das Stückzahl-Feld (GanzzahlEingabefeld, z.B.
  Scheine-Anzahl) — dort gab es noch gar keinen "+"-Button. Neuer
  GanzzahlSegmentLaengeFormatter begrenzt jedes "+"-Segment einzeln
  auf maxLaenge statt die Gesamtlänge zu deckeln (sonst würde z.B.
  bei maxLaenge 3 "12+3" zu "12+" abgeschnitten); neue
  TagesabschlussBerechnung.parseGanzzahlSumme summiert "+"-getrennte
  Ganzzahlen, Schritt1StateController.parseGanzzahl nutzt sie jetzt
  statt eigener Parse-Logik. (2) Tippen auf den "+"-Button markierte
  den kompletten Bestandstext (Browser/iOS wählt beim programmatischen
  Fokussieren teils alles an) — Cursor wird jetzt nach dem Frame per
  addPostFrameCallback erneut ans Ende gesetzt, damit direkt weiter-
  getippt werden kann. Betrifft BetragCentEingabefeld UND
  GanzzahlEingabefeld. (3) Icon-Reihenfolge im Betragsfeld-Suffix
  korrigiert: Eurozeichen jetzt zuerst (direkt nach dem Betrag), dann
  "+"-Button, dann Löschen-X — mit größerem Abstand zwischen "+" und
  X, da diese sonst schlecht einzeln zu treffen waren. Version
  0.9.12+336a. Dateien: ganzzahl_eingabefeld.dart,
  betrag_cent_eingabefeld.dart, tagesabschluss_berechnung.dart,
  schritt1_state_controller.dart, tagesabschluss_berechnung_test.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 336: "+"-Additions-Eingabe im BetragCentEingabefeld (Scheine,
  Rollen, lose Münzen, Umschläge, Kassenbons/Wechselgeld). Auslöser:
  Frage, ob man beim Zählen (z. B. Geldscheine in zwei Etappen, oder
  nachträglich gefundene Münzen) einfach "260+20" statt selbst
  ausrechnen könnte. CentWaehrungsEingabeFormatter formatiert jetzt
  jedes "+"-getrennte Segment live (z. B. "260+20" → "2,60+0,20"
  während der Eingabe); nach Fokusverlust wird zum Endbetrag
  zusammengefasst ("2,80"). Neuer "+"-Button im Feld (neben dem
  bestehenden Clear-Icon), da Android-Zifferntastaturen meist kein
  "+" haben — zusätzlich Tastatur auf TextInputType.phone umgestellt
  als Fallback, da diese üblicherweise ein "+" zeigt. Zentrale Summen-
  Logik: TagesabschlussBerechnung.parseCentZiffern summiert jetzt
  "+"-getrennte Teilbeträge; das Widget nutzt diese Funktion jetzt
  auch intern (_parseCentAusText) statt eigener doppelter Parse-Logik.
  GanzzahlEingabefeld (Stückzahl) bewusst unverändert, da der Anwen-
  dungsfall nur Beträge betrifft. Neuer Unit-Test für die Summierung.
  Version 0.9.12+336. Dateien: tagesabschluss_berechnung.dart,
  betrag_cent_eingabefeld.dart, tagesabschluss_berechnung_test.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 335: Drei Korrekturen im Einstellungen-Admin-Bereich aus
  Testfeedback. (1) Dev-Modus-Schalter wiederhergestellt: Der
  DevModus-Service (dev_modus.dart, Key "dev_modus_aktiv") steuert
  das DEV-Tools-Panel (Auto-Fill/Alles-leeren) auf Schritt 1-3,
  hatte aber seit Run 287 keinen UI-Schalter mehr — DevModus.setzen()
  wurde seither nirgends mehr aufgerufen. Neuer SwitchListTile
  "Dev-Modus (Auto-Fill)" im PIN-geschützten Admin-Bereich, direkt
  über dem Testwerte-Block, verbunden mit DevModus.istAktiv()/
  setzen(). (2) Zwei redundante orangefarbene "Gespeichert: ..."
  Hinweise unter den Feldern location_id und Flurbocash-API-Key
  entfernt (Wert war bereits im Feld selbst sichtbar); zugehörige
  State-Felder _overrideLocationId/_overrideApiKey mit entfernt,
  _speichereLocationId()/_speichereFlurbocashApiKey() dadurch auf
  reines Speichern vereinfacht. (3) Anthropic-API-Key-Feld zeigt
  den Wert jetzt im Klartext (obscureText + Augen-Icon-Button
  entfernt, Feld _anthropicKeyVerdeckt entfernt). Version 0.9.11+335.
  Dateien: einstellungen_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 334a2: Zwei direkte Anweisungen ohne eigene Run-Nummer,
  gebündelt. (1) Snackbar-Hinweistext bei Netzwerk-/
  Konfigurationsfehlern (_starteEcBelegScan,
  tagesabschluss_schritt2_seite.dart): Satz "Beleg kann auch manuell
  eingegeben werden." jetzt fett dargestellt (Text.rich mit zwei
  TextSpans statt einfachem Text) — hebt die Ausweich-Option optisch
  hervor. (2) Button-Farben auf der Kino-Startseite
  (startmenue_seite.dart): Erster Button ("Kassenabrechnung (4
  Schritte)") jetzt AppFarben.fokusFarbe (Orange, gleiche Farbe wie
  die bestehende Fokus-Füllfarbe) mit schwarzem Text statt
  Theme-Default-Rot. Die beiden letzten Buttons ("Einstellungen",
  "Verlauf") jetzt mit neuer Konstante AppFarben.appBarRotGedaempft
  (appBarRot bei 50% Alpha, Color(0x805C0A0A)) — bewusst
  nachrangig/gedämpft gegenüber den übrigen Aktions-Buttons. Version
  0.9.10+334a2. Dateien: tagesabschluss_schritt2_seite.dart,
  app_farben.dart, startmenue_seite.dart, pubspec.yaml,
  kinoauswahl_seite.dart.

- Run 334a: Korrektur aus Testfeedback zu Run 334, direkte Anweisung
  ohne eigene Run-Nummer. Testbefund: Die neue, sprechende
  BelegScanException ("Service-URL nicht konfiguriert – bitte in den
  Einstellungen eintragen.") kam nie beim Nutzer an — der
  Snackbar-Filter in _starteEcBelegScan (tagesabschluss_schritt2_seite.dart,
  seit Run 274e2) unterschied bisher nur zwischen Netzwerkfehlern
  (Text beginnt mit "Keine Internet"/"HTTP ") und "allem anderen",
  und zeigte für "alles andere" immer den generischen Text
  "Scan nicht lesbar – bitte erneut versuchen (z.B. unscharf, zu
  dunkel oder kein Beleg)" — fachlich falsch bei fehlender
  Konfiguration, weil das eine Foto-Qualität suggeriert statt eines
  Einstellungs-Problems. Neue Prüfung `istKonfigurationsFehler`
  (Text beginnt mit "Service-URL nicht konfiguriert") ergänzt;
  zeigt jetzt wie bei Netzwerkfehlern den echten Klartext der
  Exception plus Hinweis auf manuelle Eingabe, statt des generischen
  Lesbarkeits-Texts. Version 0.9.10+334a. Datei:
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 334: BelegScan-Service-URL: hart codierten Fallback aus dem
  Code entfernt, rein aus der Einstellung gelesen. Auslöser:
  Paco hatte im Admin-Bereich ("KI-Belegscan") nachgesehen und dort
  ein leeres Feld vorgefunden — der zuvor gespeicherte Eindruck
  "hardcoded" war berechtigt, weil die tatsächlich aktive URL nie
  als echter Feldinhalt sichtbar war, sondern nur als grauer
  Hint-Text (seit Run 332). `BelegScanService.standardWorkerUrl`
  (Konstante mit dem Cloudflare-Worker-Default) entfernt;
  `ladeWorkerUrl()` liefert jetzt ausschließlich den in
  SharedPreferences gespeicherten Wert (Key `belegscan_service_url`,
  getrimmt), ohne Fallback. `scan()` wirft eine sprechende
  BelegScanException ("Service-URL nicht konfiguriert – bitte in den
  Einstellungen eintragen."), wenn die URL leer ist, statt mit einer
  leeren URI zu scheitern. einstellungen_seite.dart: Hint-Text des
  Felds "Service-URL" zeigt nur noch ein Format-Beispiel
  ("z. B. https://…workers.dev"), keinen echten Wert mehr.
  **Betriebs-Konsequenz:** Da die URL lokal pro Gerät in
  SharedPreferences liegt (kein Server-Abgleich zwischen Standorten),
  funktioniert der Scan ab sofort auf JEDEM Gerät nicht mehr, auf dem
  das Feld bisher leer war (verließ sich auf den jetzt entfernten
  Code-Fallback) — dort muss die URL
  (https://kartenzahlungsbelegscan.pacodemant.workers.dev) einmalig
  manuell im Admin-Bereich nachgetragen werden. Version 0.9.10+334.
  Dateien: beleg_scan_service.dart, einstellungen_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 333b: Korrektur aus Testfeedback zu Run 333a, direkte
  Anweisung ohne eigene Run-Nummer. Testbefund: Nach Löschen der
  aktuellen (heutigen) Abrechnung im Verlauf blieb der Button
  "Übertrag auf Umschlag" weiterhin rot (aktiv), obwohl der
  Hinweis-Dialog beim Tippen korrekt "Du musst erst eine Abrechnung
  durchführen" zeigte — Style und Verhalten liefen auseinander.
  Ursache: Kehrt man von VerlaufSeite per Zurück-Pfeil (pop()) zur
  Startseite zurück, wird die StartmenueSeite-Instanz NICHT neu
  erzeugt (kein neuer initState()-Aufruf) — der in Run 333a
  eingeführte, nur einmalig ladende Button-State blieb daher auf dem
  Stand von vor dem Löschen hängen, während der Klick-Handler jedes
  Mal frisch nachlud. Gleichzeitig als Anti-Pattern identifiziert (auf
  Nachfrage): der FutureBuilder für den "Kino wechseln"-Button
  (ladeStandortModus() inline im build()) hatte dasselbe
  Grundproblem, nur harmloser (kurzes Aufblitzen statt Dauerzustand).
  Beides gemeinsam behoben: StartmenueSeite von StatelessWidget auf
  StatefulWidget mit RouteAware umgestellt (neuer globaler
  RouteObserver in route_observer.dart, registriert in main.dart über
  navigatorObservers). didPopNext() lädt beide Werte (heutige
  Abschlüsse + Standort-Modus) neu, sobald die Seite nach einem pop()
  wieder sichtbar wird — behebt beide Anti-Pattern-Stellen einheitlich
  und hält Button-Style und Klick-Verhalten konsistent (beide nutzen
  denselben State). Version 0.9.9+333b. Dateien: startmenue_seite.dart,
  route_observer.dart (neu), main.dart, pubspec.yaml,
  kinoauswahl_seite.dart.

- Run 333a: Korrektur aus Testfeedback zu Run 333, direkte Anweisung
  ohne eigene Run-Nummer. Testbefund: Button "Übertrag auf Umschlag"
  blieb nach frisch abgeschlossener Abrechnung ausgegraut, wurde erst
  nach manuellem Neu-Laden korrekt aktiv/rot — spricht für ein
  Timing-/Rebuild-Problem, nicht für falsch gespeicherte Daten (Reload
  behebt es). Ursache: Der FutureBuilder in startmenue_seite.dart
  erzeugte das Future (ladeHeutigeFinaleTagesabschluesse) direkt
  inline im build() — bei jedem Rebuild der Seite entsteht dadurch ein
  neues Future, wodurch der Button auf den "waiting"-Zustand (=
  ausgegraut) zurückfällt. Behoben durch neues privates StatefulWidget
  _UebertragUmschlagButton, das nur einmal in initState() lädt statt
  bei jedem Elternteil-Rebuild neu. Version 0.9.9+333a. Dateien:
  startmenue_seite.dart, pubspec.yaml, kinoauswahl_seite.dart.

- Run 333: Neuer Button "Übertrag auf Umschlag" auf der Kino-
  Startseite. Zeigt nachträglich die Übertrag-Werte eines heute
  bereits abgeschlossenen Tagesabschlusses — gleiches Karten-Layout
  wie tagesabschluss_schritt3_seite.dart (Differenz Anfangsbestand,
  SOLL, IST, Differenz Kassenabrechnung), aber als eigenständige,
  rein lesende neue Datei (uebertrag_umschlag_seite.dart) statt
  Eingriff in Schritt 3 — dort hängen Auto-Save, Duplikat-Dialog und
  die Buttons "Kassenabrechnung senden"/"Stückelung" am aktiven
  Abrechnungs-Flow, für eine reine Nachträglich-Anzeige ungeeignet
  bis riskant. Neue Methode
  LokalerSpeicher.ladeHeutigeFinaleTagesabschluesse(kinoId) liefert
  die Abschlüsse des aktuellen logischen Tages (6-Uhr-Knick), ohne
  die bestehende "ist heute"-Logik in verlauf_seite.dart bzw.
  speichere_tagesabschluss_usecase.dart anzufassen. Button-
  Verhalten: kein heutiger Abschluss → optisch ausgegraut (grauer
  ElevatedButton-Style, bleibt aber antippbar), Tap zeigt Dialog "Du
  musst erst eine Abrechnung durchführen."; genau ein Abschluss →
  Tap navigiert direkt zur neuen Seite; mehrere Abschlüsse (nur Bar
  Tabak möglich, max. 2/Tag) → Tap zeigt Auswahl-BottomSheet
  (Uhrzeit + Mitarbeitername), danach Navigation. Neue Route
  '/uebertrag-umschlag' in main.dart. Version 0.9.9+333. Dateien:
  uebertrag_umschlag_seite.dart (neu), lokaler_speicher.dart,
  startmenue_seite.dart, main.dart, pubspec.yaml,
  kinoauswahl_seite.dart.

- Run 332a2: Korrektur aus Testfeedback zu Run 332a, direkte
  Anweisung ohne eigene Run-Nummer (von Paco selbst lokal umgesetzt,
  hier nur getestet/dokumentiert/committed). (1) main.dart: neues
  Dev-Tool — `debugPaintSizeEnabled = true` zeigt Layout-
  Begrenzungslinien, aber nur wenn `kDebugMode && !kIsWeb` (Simulator/
  Gerät im Debug-Build ja, Web-Build/PWA nie), damit schnelles
  Layout-Tuning per Hot-Reload im iOS-Simulator möglich ist, ohne dass
  das Overlay je in der echten PWA auftaucht. (2)
  getraenke_auffuellen_seite.dart: Zwischenraum zwischen Checkbox und
  Folgetext bei "nur benötigte anzeigen" verkleinert — Checkbox-Spalte
  von FixedColumnWidth(36) auf IntrinsicColumnWidth() (Transform.scale
  verkleinert nur die Optik, nicht die Layout-Box; IntrinsicColumnWidth
  lässt die Spalte der tatsächlichen Checkbox-Größe folgen),
  Eingabefeld-Spalte von FixedColumnWidth(72) auf FixedColumnWidth(44)
  (beide Händigkeits-Varianten). Version 0.9.8+332a2. Dateien:
  main.dart, getraenke_auffuellen_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 332a: Korrektur aus Testfeedback, direkte Anweisung ohne eigene
  Run-Nummer. Fehlende Fokus-Orange-Konsistenz (Run 330/330a) in
  mehreren MA-sichtbaren Eingabefeldern nachgezogen, die außerhalb der
  zentralen Widgets BetragCentEingabefeld/GanzzahlEingabefeld liegen
  und daher bei der Umstellung nicht erfasst wurden: (1)
  getraenke_auffuellen_seite.dart — Mengenfeld war bei Fokus schwarz
  gefüllt mit weißer Schrift (älterer, eigenständiger Stil), jetzt
  AppFarben.fokusFarbe + schwarze Schrift. (2)
  schritt1_umschlaege_section.dart — Umschlag-Label-Feld hatte gar
  keine Fokus-Füllung; da das Feld in einem StatelessWidget ohne
  eigenen Rebuild-Mechanismus liegt, zusätzlich in ListenableBuilder
  gewrappt, damit der Fokuswechsel überhaupt sichtbar wird. (3)
  tagesabschluss_schritt2_seite.dart — drei Felder ohne Fokus-Füllung:
  Zahlungsart-Betrag in der Kartenarten-Tabelle (Listener existierte
  bereits), Kartenarten-Gesamtbetrag und Anmerkung/Kommentar-Feld
  (für beide neu: FocusNode-Listener mit `setState`, da bisher kein
  Rebuild bei Fokuswechsel ausgelöst wurde). Bewusst NICHT angefasst:
  die vier Metadaten-Felder (Datum/Uhrzeit/Beleg-Nr., hellgelbes
  Color(0xFFFFF8E1) statt Orange bei Fokus) sowie sämtliche
  Admin-Bereich-Felder in einstellungen_seite.dart (Upload-URL,
  location_id, API-Key, Service-URL, Getränkeliste-Verwaltung,
  Testwerte, Wechselgeld) — beides ohne Rücksprache mit Paco, ob das
  ebenfalls vereinheitlicht werden soll oder bewusst abweicht. Version
  0.9.8+332a. Dateien: getraenke_auffuellen_seite.dart,
  schritt1_umschlaege_section.dart, tagesabschluss_schritt2_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 332: BelegScan-Service-URL im Admin-Bereich editierbar gemacht.
  `BelegScanService._workerUrl` (hart codiert) durch
  `standardWorkerUrl` (Fallback-Default) ersetzt; neue Methode
  `ladeWorkerUrl()` liest die URL zur Laufzeit aus SharedPreferences
  (Key `belegscan_service_url`), fällt bei leerem/fehlendem Wert auf
  den Default zurück. `scan()` nutzt sie entsprechend. Einstellungen
  Admin-Bereich, Abschnitt "KI-Belegscan (Anthropic)": neues TextField
  "Service-URL" über dem Anthropic-API-Key-Feld, Hint zeigt den
  Default, Speicherung bei jeder Änderung, Leerfeld = Default. Löst
  TODO-Punkt "BelegScan-Service-URL editierbar" (Testfeedback zu
  Run 329). Version 0.9.8+332. Dateien: beleg_scan_service.dart,
  einstellungen_seite.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 331: Zwei weitere Stellen auf bereits bestehende
  Theme-Konstanten umgestellt (reine Konsistenz, keine optische
  Änderung möglich — identische Werte). (1) einstellungen_seite.dart
  `_hausFooter` baute die Footer-BoxDecoration (schwarz + weißer
  Rand + Schatten) Byte-für-Byte per Hand nach, obwohl dafür bereits
  AppFarben.footerDecoration existiert (genutzt in verlauf_seite.dart,
  verlauf_detail_seite.dart, tagesabschluss_scaffold.dart) — jetzt
  ebenfalls darauf umgestellt. (2) 10 Stellen mit rohem
  Colors.black54 (tagesabschluss_schritt2_seite.dart: 6×,
  beleg_scan_bestaetigen_dialog.dart: 4×) durch die bereits
  existierende, wertgleiche Konstante AppFarben.subtilerText ersetzt
  (bisher nur in startmenue_seite.dart/kinoauswahl_seite.dart
  genutzt). Ein dritter Kandidat (Color(0xFFFFF8E1), Dev-Tools-Panel-
  Hintergrund) bewusst nicht angefasst — gehört zum Dev-Modus, der
  laut Paco später komplett entfernt wird. Version 0.9.7+331.
  Dateien: einstellungen_seite.dart, tagesabschluss_schritt2_seite.dart,
  beleg_scan_bestaetigen_dialog.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 330a: Korrektur aus Testfeedback zu Run 330, direkte Anweisung
  ohne eigene Run-Nummer. Textfarbe innerhalb orange gefüllter Felder
  von Weiß auf Schwarz umgestellt (Kontrast auf Orange war zu
  schwach). Betroffen: cursorColor + style-color in
  betrag_cent_eingabefeld.dart und ganzzahl_eingabefeld.dart;
  cursorColor + style-color + "X"-Clear-Icon in
  tagesabschluss_schritt2_seite.dart an allen 3 in Run 330
  umgestellten Feldern (Ausgaben-Bezeichnung, Terminal-ID 1-Beleg-
  Modus, Terminal-ID Sub-Kachel); zusätzlich zentraler Helfer
  clearIconFarbe() (eingabefeld_clear_helper.dart) auf Schwarz
  umgestellt — behebt nebenbei auch ein bereits vorher bestehendes
  Kontrastproblem des Clear-Icons auf dem hellgelben
  Kartenarten-Betrag-Feld (Color(0xFFFFF8E1)), das denselben Helfer
  nutzt. Version 0.9.6+330a. Dateien: betrag_cent_eingabefeld.dart,
  ganzzahl_eingabefeld.dart, eingabefeld_clear_helper.dart,
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 330: Fokus-Füllfarbe von Eingabefeldern zentralisiert und von
  Rot auf Orange umgestellt. Neue Konstante AppFarben.fokusFarbe
  (Color(0xFFFF9800), identischer Ton wie der Splash-Ladebalken aus
  Run 328a4) in lib/theme/app_farben.dart ergänzt. Bisher nutzte die
  Fokus-Füllung dieselbe Konstante AppFarben.appBarRot wie AppBar/
  Buttons/Ränder — ein direktes Umfärben von appBarRot hätte auch
  diese mit eingefärbt. Stattdessen gezielt an den 5 Stellen ersetzt,
  an denen ein Feld beim Fokus mit appBarRot gefüllt wurde: (1)
  betrag_cent_eingabefeld.dart (Euro-Beträge, App-weit), (2)
  ganzzahl_eingabefeld.dart (Stückzahlen, App-weit), (3)-(5)
  tagesabschluss_schritt2_seite.dart (Ausgaben-Bezeichnung,
  Terminal-ID 1-Beleg-Modus, Terminal-ID Sub-Kachel Mehrbeleg-Modus).
  Ränder (border/enabledBorder) bleiben bewusst unverändert rot —
  das ist die Randfarbe im Ruhezustand, kein Fokus-Verhalten. Weißer
  Text/Cursor auf dem gefüllten Feld bleibt unverändert; Kontrast auf
  Orange ist geringer als vorher auf Dunkelrot — bei Bedarf als
  kleine Korrektur nachziehbar. Version 0.9.6+330. Dateien:
  app_farben.dart, betrag_cent_eingabefeld.dart,
  ganzzahl_eingabefeld.dart, tagesabschluss_schritt2_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 329a2: Korrektur aus Testfeedback zu Run 329a, Fortsetzung mit
  Zahlensuffix (329a ist bereits durch Buchstaben benannt). Hinweis
  im Scan-Bereich von Wrap (Text + GestureDetector + Text) auf
  Text.rich (TextSpan + TapGestureRecognizer) umgestellt: Wrap
  brach den Link "Belegdaten bearbeiten" auf eine eigene Zeile um,
  sobald der Hinweistext allein schon die Zeile füllte — Text.rich
  lässt den kompletten Satz inkl. Link als einen zusammenhängenden
  Fließtext umbrechen, der Link folgt jetzt direkt hinter "Tippe
  auf" statt in der nächsten Zeile. Ganzer Hinweistext (inkl. Link)
  jetzt durchgehend kursiv (Paco hatte den ersten Teil bereits
  selbst in tagesabschluss_schritt2_seite.dart korrigiert — war
  bereits richtig). Neues Feld _belegdatenBearbeitenRecognizer
  (TapGestureRecognizer) mit Dispose in dispose(); neuer Import
  package:flutter/gestures.dart. Version 0.9.5+329a2. Dateien:
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, CHANGELOG.md,
  PROJECT_CONTEXT.md.

- Run 329a: Korrektur aus Testfeedback zu Run 329, direkte Anweisung
  ohne eigene Run-Nummer. Hilfetext im Scan-Bereich der EC-Belege-
  Kachel um zusätzlichen Text-Link "Belegdaten bearbeiten" ergänzt
  (kursiv, unterstrichen, Kino-Rot; fokussiert beim Tap das
  Terminal-ID-Feld des ersten Belegs). Hinweistext samt Link
  verschwindet jetzt, sobald mindestens ein Beleg Daten hat
  (`hatEcBelege`) — vorher war er unbedingt sichtbar. Außerdem
  TODO.md um neuen Punkt "BelegScan-Service-URL editierbar" ergänzt:
  Paco meinte mit der ursprünglichen Basis-URL-Anfrage die Worker-URL
  des KI-Belegscans (`_workerUrl` in beleg_scan_service.dart,
  aktuell hart codiert), nicht die Flurbocash-Upload-URL — noch
  nicht umgesetzt, als Run 330 vorgeschlagen. Version 0.9.5+329a.
  Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md,
  CHANGELOG.md, PROJECT_CONTEXT.md.

- Run 329: Dauerhaft sichtbarer Hilfetext im Scan-Bereich der EC-Belege-
  Kachel (Schritt 2) ergänzt — Text "Beleg fehlt oder ist unlesbar?
  Fehlende Felder unten einfach manuell eintragen." erscheint immer,
  sobald die Kachel aufgeklappt ist (1-Beleg- und Mehrbeleg-Modus).
  Schließt den TODO-Punkt "Hilfetext" ab (Duplikat-Button bleibt offen).
  Bei der Recherche zum ursprünglich zweiten Run-Bestandteil
  (Basis-URL-Feld in den Einstellungen) festgestellt: das Feld
  existiert bereits ("Upload-URL", `einstellungen_seite.dart`,
  SharedPreferences-Key `api_upload_url`, im PIN-geschützten
  Admin-Bereich) — seit Run 292 vorhanden, TODO.md-Eintrag war
  veraltet. Kein Code dafür nötig; TODO.md/TODO_ERLEDIGT.md
  entsprechend korrigiert. Version 0.9.5+329. Dateien:
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, TODO.md,
  TODO_ERLEDIGT.md.

- Run 328a4: Ladebalken im Splash-Screen ergänzt — direkte
  Anweisung ohne eigene Run-Nummer, Fortsetzung von 328a3 mit
  Zahlensuffix. Anlass: sichtbares Feedback beim App-Start bzw.
  bei jedem Neu-Laden (Button, Auto-Update, Fresh-Tab-Reset) fehlte
  bisher — nur Icon, kein Fortschrittshinweis. In `web/index.html`
  unter dem Icon im `#splash`-Div einen animierten, unbestimmten
  Ladebalken ergänzt: 25vw breit (Vorgabe: 1/4 der Displaybreite),
  Farbe Orange (#FF9800) auf halbtransparenter weißer Spur. Rein
  CSS-animiert (kein echter Ladefortschritt aus Flutter verdrahtet),
  verschwindet wie das Icon beim `flutter-first-frame`-Event. Reine
  HTML/CSS-Änderung, kein Dart-Code betroffen. Dateien: web/index.html,
  pubspec.yaml, lib/pages/startmenue_seite.dart,
  lib/pages/kinoauswahl_seite.dart, CHANGELOG.md, PROJECT_CONTEXT.md.

- Run 328a3: AGENTS.md um festen Abschnitt "Remote-Sessions (Claude
  Code Web/App): Merge nach master" ergänzt, direkte Anweisung ohne
  eigene Run-Nummer. Anlass: `.github/workflows/deploy.yml` (Build →
  GitHub Pages, die URL hinter Pacos installierter PWA) feuert nur
  bei Push auf `master`; Remote-Sessions committen aber auf einen
  von der Umgebung zugewiesenen Feature-Branch, wodurch Pacos "Neu
  laden" auf dem iPhone ohne Merge nach master wirkungslos blieb.
  Neue Standing-Regel: Remote-Sessions legen nach jedem Run/Sub-Run
  eine PR an bzw. nutzen die bestehende und mergen direkt nach
  master, ohne erneut nachzufragen — mit klaren STOPP-Bedingungen
  (Merge-Konflikte, fehlgeschlagene Checks, Branch-Protection-
  Blocker, Git-Sicherheitsvertrag-STOPP-Zustände), bei denen
  stattdessen gewarnt statt gemergt wird. Bestehende "nicht auf
  Branch master"-STOPP-Bedingung im Git-Sicherheitsvertrag um
  Klarstellung ergänzt, dass sie nur für lokale/CLI-Sessions gilt.
  Reine Dokumentationsänderung, keine App-Code-Änderung. PR #6 (Run
  328a/328a2) und PR #7 (Run 328a3 selbst) im Zuge dessen nach
  master gemergt. Dateien: AGENTS.md, CHANGELOG.md,
  PROJECT_CONTEXT.md.

- Run 328a2: Korrektur aus Testfeedback zu Run 328a (Punkt 3) —
  direkte Anweisung ohne eigene Run-Nummer, Fortsetzung von 328a
  daher mit Zahlensuffix statt neuem Buchstaben. Die Bedingung war
  genau umgekehrt: das Feld soll sich bei Fokus im Modus "alle
  anzeigen" leeren, im Modus "nur benötigte anzeigen" dagegen NICHT
  — vorherige Umsetzung (328a) hatte es andersherum. Ein Zeichen
  geändert: `!_nurBenoetigte` statt `_nurBenoetigte` im
  Fokus-Listener. `flutter analyze`/`flutter test` weiterhin nicht
  ausführbar (kein Flutter-SDK in dieser Remote-Umgebung). Dateien:
  getraenke_auffuellen_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, CHANGELOG.md,
  PROJECT_CONTEXT.md.

- Run 328a: Korrektur aus Testfeedback zu Run 328 (Getränkeliste-
  Abhaken), direkte Anweisung ohne eigene Run-Nummer. (1) Runde
  Checkboxen: `fillColor` per `WidgetStateProperty.resolveWith`
  auf Grau (nicht abgehakt) bzw. Grün (abgehakt) gesetzt, weißes
  Häkchen (`checkColor`). (2) Checkbox-Position im Rechtshänder-
  Modus von ganz rechts (unverankertes Zeilenende, dadurch weit
  vom Rand bzw. teils außerhalb der sichtbaren Breite) auf den
  Zeilenanfang/links verlegt — dort ist die Zeile durch
  `mainAxisAlignment.start` + linkem Seiten-Padding ohnehin schon
  randnah verankert, kein zusätzlicher Abstand nötig. Linkshänder-
  Modus unverändert (Checkbox am Zeilenende, das dort bereits
  durch `mainAxisAlignment.end` + rechtem Padding randnah liegt).
  `spaltenBreiten`/Gesamtzeile entsprechend auf die neue
  Spaltenreihenfolge umgestellt. (3) Bug behoben: Antippen eines
  Mengenfelds leerte das Feld bisher in JEDEM Modus (Listener seit
  Run 311, ursprünglich wohl nur für den Filtermodus gedacht) —
  jetzt nur noch, wenn `_nurBenoetigte` aktiv ist; in "alle
  anzeigen" bleibt der vorhandene Wert beim Antippen erhalten.
  `flutter analyze`/`flutter test` weiterhin nicht ausführbar
  (kein Flutter-SDK in dieser Remote-Umgebung). Dateien:
  getraenke_auffuellen_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, CHANGELOG.md,
  PROJECT_CONTEXT.md.

- Run 328: Getränkeliste — Abhaken im Filtermodus "nur benötigte
  anzeigen" umgesetzt (`getraenke_auffuellen_seite.dart`). Jede
  Zeile bekommt in diesem Modus zusätzlich eine runde Checkbox
  (`Checkbox` mit `CircleBorder`). Abgehakte Einträge wandern ans
  Ende der gefilterten Liste, unabgehakte behalten ihre
  ursprüngliche Reihenfolge — Sortierung erfolgt in
  `_gezeigteIndizes` durch Partitionierung nach `_abgehakt`-Set,
  Zuordnung über den festen Listenindex (nicht die Anzeigeposition),
  daher robust gegenüber Auf-/Abhaken in beliebiger Reihenfolge. Bei
  "alle anzeigen" bleibt die Grundreihenfolge unverändert und keine
  Checkbox sichtbar — Abhak-Status wirkt sich nur auf die Sortierung
  im gefilterten Modus aus, wie in TODO.md gefordert. "Clear"-Button
  setzt `_abgehakt` zusätzlich zu den Mengenfeldern zurück, da
  abgehakte Einträge ohne Menge ohnehin aus dem Filter fallen würden.
  Tabellenspalten (`spaltenBreiten`, Kopf-/Gesamtzeile) um eine
  bedingte Checkbox-Spalte erweitert, nur wenn der Filter aktiv ist.
  Abhak-Status ist bewusst nicht persistiert (SharedPreferences) —
  reine Session-Sortierhilfe beim Auffüllen, TODO.md verlangte keine
  Persistenz und Persistenz-Verträge sind laut AGENTS.md ohne
  ausdrückliche Freigabe tabu. `flutter analyze`/`flutter test`
  konnten in dieser Remote-Umgebung nicht ausgeführt werden (kein
  Flutter-SDK installiert) — Paco muss lokal testen. Dateien:
  getraenke_auffuellen_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart, CHANGELOG.md,
  TODO.md, TODO_ERLEDIGT.md, PROJECT_CONTEXT.md,
  .dev/run_counter.txt.

- Run 327: Token-Kosten-Optimierungen am Projekt-Workflow selbst
  umgesetzt (Anlass: Analyse eines Videos über Token-Abrechnung/
  Cache-Misses). (1) CHANGELOG.md aufgeteilt: Run 63–269 nach
  CHANGELOG_ARCHIV.md ausgelagert (neue Datei), CHANGELOG.md enthält
  nur noch Run 270 bis aktuell — wurde bisher bei jedem Run
  vollständig gelesen und wuchs unbegrenzt. (2) TODO.md aufgeteilt:
  alle 25 erledigten `[x]`-Punkte samt Begründung nach
  TODO_ERLEDIGT.md ausgelagert (neue Datei, gleiche
  Abschnittsstruktur), TODO.md enthält nur noch die 46 offenen
  Punkte. AGENTS.md-Bericht-Regel entsprechend ergänzt: erledigte
  Punkte künftig nach TODO_ERLEDIGT.md verschieben statt nur
  `[x]` zu setzen, damit TODO.md dauerhaft schlank bleibt. (3)
  CLAUDE.md und AGENTS.md waren zu ca. 85% wortgleich (Standard-Lock,
  Run-Ablauf, Git-Sicherheitsvertrag, Versionierung usw.), wurden
  aber beide bei jeder Session geladen und von Hand synchron
  gehalten. AGENTS.md ist jetzt die einzige Quelle für den
  vollständigen Arbeitsvertrag (inkl. dem bisher nur in CLAUDE.md
  stehenden Lösungsansatz-Check); CLAUDE.md enthält nur noch
  Claude-Code-spezifische Ergänzungen (Sprache, Ausgabeformat,
  Session-Start) plus Verweis auf AGENTS.md. Neuer Run-Typ „tests"
  in AGENTS.md ergänzt. (4) `parseCentKomma` in
  `tagesabschluss_berechnung.dart` hatte bisher keinerlei
  Testabdeckung (im Gegensatz zu `parseCentZiffern`) — 7 neue Tests
  in `tagesabschluss_berechnung_test.dart` ergänzt (einfache Werte,
  einstellige Cent-Angabe, Punkt als Dezimaltrenner, Euro-Zeichen/
  Leerraum, deutsches Tausenderformat „1.234,56"). Dabei eine
  bestehende Einschränkung dokumentiert (nicht behoben, da Run auf
  Tests beschränkt): reiner Tausenderpunkt ohne Komma (z. B.
  „1.400") wird als Dezimaltrenner interpretiert und ergibt 1,40 €
  statt 1.400,00 € — aktuell folgenlos, da `mitKomma` seit Run 317
  app-weit fest auf `false` steht und dieser Codepfad dadurch nicht
  erreichbar ist; Test dokumentiert das Verhalten, damit eine
  künftige Reaktivierung der Komma-Eingabe nicht stillschweigend in
  diese Falle läuft. Keine funktionale App-Code-Änderung, daher
  keine Versionsstring-Aktualisierung (analog Run 316b/319b).
  Dateien: CHANGELOG.md, CHANGELOG_ARCHIV.md (neu), TODO.md,
  TODO_ERLEDIGT.md (neu), CLAUDE.md, AGENTS.md,
  tagesabschluss_berechnung_test.dart, PROJECT_CONTEXT.md,
  .dev/run_counter.txt.

- Run 326a: Korrektur aus Testfeedback — der "Neu laden"-Button
  (Run 324) brachte trotz Tap weiterhin die alte Version, da er
  nur einen einfachen window.location.reload() auslöste. Ein
  einfacher Reload wird aber weiterhin vom (evtl. veralteten)
  Service-Worker-Cache bedient statt vom Server, da der Service
  Worker die Anfrage abfängt. Fix: neue gemeinsame JS-Funktion
  _purgeCachesUndSw() (Caches löschen + Service Worker
  abmelden) — bisher nur vom Fresh-Tab-Reset genutzt — wird
  jetzt auch von _reloadPage() vor dem Reload aufgerufen.
  Betrifft damit sowohl den manuellen Button als auch den
  bestehenden automatischen Reload bei erkanntem SW-Update
  (initSwUpdateWatcher in main.dart), da beide dieselbe
  _reloadPage()-Funktion nutzen. Versionsstring r326a.
  Dateien: web/index.html, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 326: Einstellungen-Seite Feinschliff, drei Teile.
  (1) Getränkeliste-Card-Titel zeigt jetzt das Standortkürzel
  des aktiven Kinos ("Getränkeliste SB" statt nur
  "Getränkeliste"). (2) Neuer Schalter "Admin-Status halten"
  in der Admin-Kachel: Schalterstellung wird gespeichert
  (SharedPreferences); ist er aktiv, bleibt der entsperrte
  Admin-Status beim Verlassen/Wiederöffnen der Einstellungen-
  Seite erhalten (statisches Feld, überlebt neue State-
  Instanzen im selben App-Lauf) und verfällt erst bei echtem
  Neuladen der App. (3) Zusammengehörende Einstellungen
  innerhalb der Admin-Kachel (Standort+Admin-Status-Halten /
  Wechselgeldbestand / Flurbocash-Anbindung / KI-Belegscan /
  Testwerte) sind jetzt in abwechselnd getönte Container
  gruppiert (neue Farben AppFarben.gruppierungBandA/B),
  ähnlich Zeilenfarbwechsel in einer Tabellenkalkulation.
  Versionsstring r326.
  Dateien: einstellungen_seite.dart, app_farben.dart,
  startmenue_seite.dart, kinoauswahl_seite.dart, pubspec.yaml.

- Run 325a: Korrektur aus Testfeedback zu Run 324 — der
  "Neu laden"-Button stand in einer eigenen Card. Card entfernt,
  Button steht jetzt nackt (kein Titel, kein Beschreibungstext)
  ganz unten auf der Einstellungen-Seite, nach der Admin-Kachel.
  Versionsstring r325a.
  Dateien: einstellungen_seite.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 325: Standort-Betriebsmodus im Admin-Bereich. Neue
  Dropdown-Einstellung "Standort" (Admin-Kachel, PIN-
  geschützt): "Alle" oder ein fest eingestelltes Kino.
  Persistenz lokal auf dem Gerät via SharedPreferences
  (`LokalerSpeicher.ladeStandortModus()` /
  `speichereStandortModus()`, Key `standort_modus`). Ist ein
  Standort fest eingestellt, hat er beim App-Start Vorrang
  vor dem zuletzt manuell gewählten Kino
  (`StartzielBestimmenUsecase`, hält `activeCinemaId`
  synchron) — die Kinoauswahl-Seite entfällt dadurch für den
  MA. Der Textbutton "Kino wechseln" auf der Startseite wird
  in diesem Fall ausgeblendet (`FutureBuilder` um den Button
  in `startmenue_seite.dart`, da die Seite bislang
  StatelessWidget ist und keine größere Umstellung nötig
  sein sollte). Bekannte Grenze: eine Änderung des Standort-
  Modus während eine Startseite bereits offen ist, wirkt sich
  erst beim nächsten Öffnen/Neuladen der Startseite aus, nicht
  live in der offenen Instanz. Versionsstring r325.
  Dateien: lib/storage/lokaler_speicher.dart,
  lib/domain/usecases/startziel_bestimmen_usecase.dart,
  einstellungen_seite.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 324: Neu-Laden-Button in den Einstellungen ergänzt
  (außerhalb der Admin-Kachel, für alle MA sichtbar). Nutzt
  den bereits vorhandenen `reloadPage()`-Service
  (`sw_update_service.dart`, bisher nur für den
  automatischen Reload bei Service-Worker-Update genutzt) —
  ruft im Web schlicht `window.location.reload()` auf.
  Versionsstring r324.
  Dateien: einstellungen_seite.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 323b: Reine Doku-Änderung, kein App-Code betroffen.
  Pfeiltasten (▲▼) der iOS-Tastatur-Werkzeugleiste navigieren
  nicht zwischen Feldern — Ursache geklärt: native iOS-
  Safari-Chrome, unabhängig vom App-eigenen Next-Button
  (funktioniert seit Run 323a korrekt über
  `FeldNavigationHelper`). Flutter Web nutzt ohne
  `AutofillGroup` ein einziges verstecktes HTML-Inputfeld für
  alle Felder, wodurch der Browser kein "nächstes Feld" im DOM
  zum Springen findet. Nur mit größerer Architekturänderung
  behebbar, kein Blocker, da Zielplattform Android ist und
  diese Leiste iOS-Safari-spezifisch ist. In TODO.md als
  bekannt/kein Blocker dokumentiert. Versionsstring r323b.
  Dateien: TODO.md, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 323a: Korrektur aus Testfeedback zu Run 323 — Next-
  Button schloss Fokus und Tastatur statt zum nächsten Feld
  zu springen (Schritt 1 reproduziert, Getränke-Auffüllen
  identisch mit dem dort schon vorher komplett deaktivierten
  "next"-Button). Ursache: Flutter schließt die Tastatur
  automatisch, sobald außerhalb des fokussierten Feldes
  getippt wird — ein normaler Button zählt dafür als
  "außerhalb", auch wenn er nichts tut. Fix: Next-Button in
  allen vier Seiten mit TapRegion(groupId: EditableText, …)
  umschlossen, damit er zur selben Tastatur-Zone wie die
  Eingabefelder gehört und die automatische Schließung nicht
  mehr auslöst. Getränke-Auffüllen-Seite zusätzlich komplett
  neu verdrahtet (hatte bisher gar keine Feld-Navigation):
  beide "next"-Buttons aktiviert, FeldNavigationHelper
  eingebunden, Reihenfolge berücksichtigt den "nur benötigte
  anzeigen"-Filter (ausgeblendete Zeilen werden übersprungen,
  da ihr Feld nicht gebaut ist). Versionsstring r323a.
  Dateien: tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart,
  wechselgeld_pruefen_seite.dart, getraenke_auffuellen_seite.dart,
  startmenue_seite.dart, kinoauswahl_seite.dart, pubspec.yaml.

- Run 323: Next-Button in Schritt 1, Schritt 2 und
  Wechselgeld-Prüfen funktioniert jetzt — er sprang zuvor nur
  eine Platzhalter-SnackBar an ("funktioniert noch nicht"),
  obwohl er nicht ausgegraut aussah. Zusätzlich springt der
  Fokus jetzt auch per Tab/Shift+Tab und Pfeil-runter/-hoch
  zum logisch nächsten/vorherigen Feld, einheitlich über alle
  drei Seiten. Neue gemeinsame Klasse
  `lib/utils/feld_navigation_helper.dart`
  (`FeldNavigationHelper`) kapselt das Schema (nächstes/
  vorheriges Feld ermitteln, Next-Button und Tastatur-Events
  darauf abbilden); jede Seite liefert nur ihre eigene
  Feld-Reihenfolge und Fokussier-Methode. Betroffen sind nur
  Felder, die schon vorher Teil der "nächstes Feld"-Kette
  waren (Scheine, Münzen, Rollen, Umschläge, Ausgaben,
  EC-Belege, Kino-/Bistro-Soll, Differenz Anfangsbestand).
  `Schritt1InitialisierungHelper` bekam dafür einen neuen
  Konstruktor-Parameter `verknuepfeFeldNavigation`. Next-Button
  optisch von Grau auf Kino-Rot umgestellt (war nur noch aus
  historischen Gründen grau, obwohl tippbar). Versionsstring
  r323. Dateien: feld_navigation_helper.dart (neu),
  tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart, wechselgeld_pruefen_seite.dart,
  schritt1_initialisierung_helper.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 322: Grauen "Original-Name"-Hinweis auf der Seite
  "Getränke auffüllen" entfernt (`getraenke_auffuellen_seite.dart`).
  Dieser wurde eingeblendet, wenn ein Getränk in der Zentrale
  umbenannt wurde und die App noch den alten Namen kannte —
  Feld war zweitrangig und verwirrte optisch. Dazugehöriger toter
  Code entfernt: `_originalNamen`-Feld sowie
  `GetraenkeConfigService.ladeOriginalNamen()`. Versionsstring
  r322. Dateien: getraenke_auffuellen_seite.dart,
  getraenke_config_service.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 321b2: Korrektur aus Testfeedback zu Run 321b (t1). Das
  automatische Öffnen des Bearbeitungsmodus hatte ALLE Kartenart-
  Zeilen editierbar gemacht, auch die ohne Umsatz — dadurch
  standen leere/0-gefüllte Felder für nicht auf dem Beleg
  vorhandene Kartenarten in der Kachel, UND das "Kartenart?"-
  Auswahl-Dropdown (für die "unbekannte Kartenart"-Zeile) blieb
  leer/funktionslos, weil keine Zeile mehr im Zustand `hidden` war,
  aus dem die Dropdown-Optionen gespeist werden. Jetzt gezielt: nur
  Zeilen mit unlesbarem Betrag und die "unbekannte Kartenart"-Zeile
  werden automatisch editierbar; Kartenarten ohne Umsatz bleiben
  ausgeblendet (weiterhin nur über "+"-Chip erreichbar). Neue
  Methode `_kartenartBereitsAlsUnbekannteZugeordnet()`: sobald im
  Dropdown eine Kartenart gewählt wird, verschwindet der zugehörige
  "+"-Chip automatisch. 1-Beleg-Modus: TID-Feld jetzt auch dann
  editierbar, wenn nur die TID unlesbar war (unabhängig vom Zustand
  der Kartenart-Zeilen). Platzhaltertext zeigt bei unlesbarer TID
  "Terminal-ID?" statt "Terminal-ID" (analog "Kartenart?").
  Zusätzlich: manuelle Korrektur des Labels "Flurbocash-Upload
  (Test)" → "Flurbocash-Anbindung" in `einstellungen_seite.dart`
  (von Paco direkt vorgenommen, mit committet). Versionsstring
  r321b2. Dateien: tagesabschluss_schritt2_seite.dart,
  einstellungen_seite.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 321b: Belegscan-Popup erweitert + EC-Kachel öffnet sich nach
  unlesbaren Daten automatisch zur Bearbeitung. (1)
  `beleg_scan_bestaetigen_dialog.dart`: neue Funktion
  `belegScanHatUnlesbareDaten()`; im Popup erscheint jetzt unter der
  Gesamtsumme ein Hinweistext, dass fehlende/unlesbare Werte nach
  der Übernahme nachgetragen/korrigiert oder der Beleg neu
  gescannt werden kann — nur wenn tatsächlich unlesbare Daten
  vorliegen. (2) `tagesabschluss_schritt2_seite.dart`: Wenn nach
  "übernehmen" unlesbare Daten vorlagen, werden alle Kartenart-
  Zeilen automatisch auf Bearbeitungsmodus gesetzt (im Mehr-Belege-
  Modus zusätzlich `_ecUnterkachelEditModus`) — der Zustand, den
  sonst der Button "Belegdaten bearbeiten" auslöst (korrigiert in
  321b2, s.o.). TID-Feld-Platzhalter "Terminal-ID" wird rot
  dargestellt, wenn die TID laut Scan nicht lesbar war
  (`_subKachelTidUnleserlich()`, beide Kachel-Modi). Markierung für
  nicht zuordenbare Kartenart ("?" in der Anzeige, "Kartenart?" im
  Auswahl-Dropdown) von Orange auf Rot geändert, konsistent mit der
  Popup-Farbe. Versionsstring r321b. Dateien:
  beleg_scan_bestaetigen_dialog.dart,
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 321a: Datenschutzhinweise-Link auf `startmenue_seite.dart`
  von unterhalb des QR-Codes direkt unter den "Verlauf"-Button
  verschoben — dort ging er vor dem grafisch unruhigen
  Hintergrundbild (`demo_people.png`) unter. Versionsstring
  r321a. Dateien: startmenue_seite.dart, kinoauswahl_seite.dart,
  pubspec.yaml.

- Run 321: Datenschutzhinweise-Link zusätzlich auf
  `startmenue_seite.dart` ergänzt (bisher nur auf
  `kinoauswahl_seite.dart` sichtbar). Grund: Sobald der geplante
  Standort-Betriebsmodus für MA-Geräte die Kinoauswahl-Seite
  überspringt, wäre der Link sonst nirgends mehr erreichbar.
  Versionsstring r321. Dateien: startmenue_seite.dart,
  kinoauswahl_seite.dart, pubspec.yaml.

- Run 320: Sicherheitslücke Admin-Bereich behoben —
  `_devAufgeklappt` in `einstellungen_seite.dart` war fälschlich
  als `static` deklariert, wodurch der PIN-geschützte
  Verwaltungsbereich für die gesamte laufende App-Sitzung
  entsperrt blieb, auch nach Verlassen und erneutem Öffnen der
  Einstellungen-Seite. Jetzt normales Instanzfeld — jeder erneute
  Aufruf der Seite erzeugt einen neuen State mit
  `_devAufgeklappt = false`, PIN wird wieder verlangt. Bewusst
  kein zusätzlicher AppLifecycleState-Listener für
  Hintergrund/Vordergrund (Edge-Case zurückgestellt, siehe
  TODO.md). Versionsstring r320. Dateien: einstellungen_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 319d: Widerspruch in den Datenschutzhinweisen behoben
  (`datenschutz_seite.dart`, Abschnitt „Ausnahme: BelegScan
  (optional)"): Satz „Das Foto verlässt dabei nie die interne
  Kino-IT" widersprach dem vorherigen Satz zur Anthropic-API (USA)
  und wurde entfernt. Stattdessen Hinweis ergänzt, dass die
  Anthropic-Übermittlung über EU-Standardvertragsklauseln rechtlich
  abgesichert ist. Versionsstring r319d. Dateien:
  datenschutz_seite.dart, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 319c: Korrekturen aus Testfeedback zu Run 319a/319b. (1)
  Belegscan-Prüf-Popup (`beleg_scan_bestaetigen_dialog.dart`): TID
  wurde bei unlesbarem Wert bisher komplett ausgeblendet (zeigte
  gar nichts an, obwohl Pflichtfeld) — zeigt jetzt "nicht lesbar"
  in Rot. Neues Feld `nameNichtLesbar` auf `BelegScanZeilenVorschau`:
  "Unbekannte Kartenart" wird jetzt rot hervorgehoben statt normal
  dargestellt. Bugfix in `_baueScanVorschauZeilen`
  (tagesabschluss_schritt2_seite.dart): Zahlungsart-Zeilen, bei
  denen sowohl Kartenart als auch Betrag unlesbar waren, wurden
  bisher komplett übersprungen (unsichtbar im Popup) — werden jetzt
  als Zeile mit "nicht lesbar" angezeigt. Das manuelle Nachtragen
  war bereits vorher möglich (Kachel-Felder bleiben nach
  "übernehmen" leer und editierbar) — das eigentliche Problem war
  die fehlende Sichtbarkeit im Popup selbst, nicht eine fehlende
  Editiermöglichkeit. (2) TODO.md "Kein Screen-Flip" wieder auf
  offen gesetzt: Test auf Pacos iPhone-PWA zeigt weiterhin Rotation
  trotz Manifest-Sperre (iOS/WebKit unterstützt das bekanntermaßen
  unzuverlässig) — Verifikation auf echtem Android-Gerät (Zielplattform)
  noch ausstehend. Versionsstring r319c. Dateien:
  beleg_scan_bestaetigen_dialog.dart, tagesabschluss_schritt2_seite.dart,
  TODO.md.

- Run 319b: TODO.md-Gesamtaudit + 4 neue Punkte aus Nutzer-Feedback.
  Geprüft und abgehakt: "Kein Screen-Flip" (bereits per
  SystemChrome + web/manifest.json portrait-primary umgesetzt, mit
  Einschränkung für nicht-installierte Browser-Tabs), "Eingabe mit
  Komma"-Einstellung (bereits seit Run 317 vollständig entfernt),
  "KI-Prompt verbessern" (aktueller System-Prompt erfüllt bereits
  alle genannten Punkte). Neu gefunden und ergänzt: Sicherheitslücke
  im Verwaltungsbereich — `_devAufgeklappt` in
  `einstellungen_seite.dart` ist fälschlich `static`, wodurch die
  PIN-Entsperrung für die gesamte App-Sitzung bestehen bleibt statt
  nur für den aktuellen Seitenaufruf (noch nicht behoben, nur
  dokumentiert). "Standort vorauswählen (Admin)" um die neue
  Anforderung erweitert (Betriebsmodus Alle/SB/CO/AT/GO/BT,
  "Kino wechseln"-Button nur bei "Alle" sichtbar). Neuer Punkt:
  Getränkeliste soll im Filter "nur benötigte anzeigen" Checkboxen
  bekommen, abgehakte Einträge wandern ans Listenende, Reihenfolge
  wird beim Zurückschalten auf "alle anzeigen" zurückgesetzt. Keine
  App-Code-Änderung. Versionsstring r319b. Datei: TODO.md.

- Run 319a: Korrekturen aus Review der Kunden-Übersicht
  (kassenabrechnung-validierungen.html). (1) Dokument korrigiert:
  Ziffernfilter gilt für alle Zähl- UND Betragsfelder (nicht nur
  Stückzahl); "Umschlag nicht deckbar" erklärt jetzt, dass Rollen/
  Umschläge nicht in den Vorschlag einfließen; Personalgetränke-
  Bestätigung von "Rückfrage" auf "Stopp" korrigiert (kein
  Bypass-Button); Scan-Fehlermeldung erwähnt jetzt manuelle
  Eingabe. (2) wechselgeld_pruefen_seite.dart: Differenz-Prüfung
  in `_pruefeDifferenzUndBestaetigeVerlassen()` extrahiert und per
  `PopScope` + geprüftem Haus-Button auf alle drei Ausgänge der
  Seite gelegt (Zurück-Pfeil und Haus-Button umgingen die Prüfung
  bisher komplett, nur Fertig-Button war abgedeckt). (3)
  tagesabschluss_schritt2_seite.dart: Scan-Fehlermeldungen
  (Netzwerkfehler, unscharfes Foto) weisen zusätzlich auf die
  Möglichkeit zur manuellen Eingabe hin. (4)
  stueckelung_vorschlag_seite.dart: "Nicht abdeckbar"-Zeile zeigt
  jetzt einen Erklärungssatz (Rollen/Umschläge nachzählen). (5)
  Sicherheitsnetz gegen stillen Datenverlust bei mehreren
  Abrechnungen pro Tag: neues Feld `Kino.maxAbrechnungenProTag`
  (Standard 1, Bar Tabak 2); `SpeichereTagesabschlussUsecase` gibt
  `weitereAbrechnungMoeglich` zurück statt automatisch zu
  überschreiben; Schritt 3 fragt bei Kinos mit >1 Abrechnung/Tag
  "Ersetzen" vs. "Zusätzliche Abrechnung" ab, statt still zu
  überschreiben; `LokalerSpeicher.ersetzeFinalenTagesabschluss`
  ersetzt nur noch den jüngsten gleichentags-Eintrag statt aller
  (verhindert Verlust einer bereits gespeicherten zweiten
  Abrechnung). Betrifft nur Bar Tabak — Verhalten für alle anderen
  Standorte unverändert. Ersetzt NICHT die eigentliche "1./2.
  Abrechnung"-Buttons-Umstellung (TODO.md "Größere Umbauten"),
  reduziert nur das Datenverlust-Risiko bis dahin. Grundlage für
  (5): Yannick/Flurbocash-Doku bestätigt, dass BT serverseitig
  bereits über auto-nummerierte `settlement_number` unterstützt
  wird — die App-lokale Seite hatte dafür bisher keine
  Absicherung. Versionsstring r319a. Dateien:
  kassenabrechnung-validierungen.html, wechselgeld_pruefen_seite.dart,
  tagesabschluss_schritt2_seite.dart, stueckelung_vorschlag_seite.dart,
  kino.dart, speichere_tagesabschluss_usecase.dart,
  lokaler_speicher.dart, tagesabschluss_schritt3_seite.dart, TODO.md.

- Run 319: Datenschutzhinweise vorgezogen an den geplanten
  Flurbocash-Belegfoto-Versand angepasst (Abschnitt „Ausnahme:
  BelegScan (optional)"): Belegfoto wird künftig zusätzlich zur
  KI-Auswertung an den kino-internen Server (Flurbocash) zur
  rechtskonformen Archivierung übertragen; Satz „kein Foto wird
  gespeichert oder weitergeleitet" entfernt. TODO.md-Punkt
  „Belegfoto als base64 an Flurbocash" ergänzt (wartet auf
  Yannick-API-Vertrag). Versionsstring r319. Dateien:
  datenschutz_seite.dart, TODO.md, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 318b: Kunden-Übersicht "Eingabeprüfungen & Fehlervermeidung"
  als HTML-Dokument angelegt (gleiches Design wie die bestehenden
  Verkaufsunterlagen: DM-Serif/DM-Sans, Tags Stopp/Rückfrage/
  Hinweis/Automatik). Keine App-Code-Änderung. Datei:
  .dev/verkauf/kassenabrechnung-validierungen.html.

- Run 318: Bestätigungs-Popup nach EC-Beleg-Scan eingeführt (neue
  Datei `beleg_scan_bestaetigen_dialog.dart`): zeigt Datum, TID,
  alle erkannten Kartenarten mit Beträgen sowie die vom Beleg
  gelesene Gesamtsumme, mit den Aktionen "nochmal" (Kamera-Icon)
  und "übernehmen". Die Formularübernahme (Beträge, TID, Datum,
  Kartenart-Tabelle) in `_starteEcBelegScan()`
  (tagesabschluss_schritt2_seite.dart) passiert jetzt erst nach
  "übernehmen" statt automatisch direkt nach dem Scan — Ziel: den
  Reflex verhindern, Scan-Ergebnisse unkontrolliert zu übernehmen.
  Neue read-only Methode `_baueScanVorschauZeilen()` baut die
  Popup-Vorschau, ohne die eigentlichen Formularfelder zu
  verändern. Der bestehende "Kein Terminal-Beleg"-Fehlerdialog
  bleibt unverändert und läuft weiterhin davor. Kein Bezug zum
  alten `BelegScanGegenpruefDialog` (bereits in Run 307 aus
  anderem Grund entfernt — dort ging es um Fehler-/
  Plausibilitätshinweise, hier um eine bewusste Bestätigung vor
  der Übernahme). Versionsstring r318. Dateien:
  beleg_scan_bestaetigen_dialog.dart (neu),
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 317a: TODO.md-Punkt "CORS-Header" abgehakt. Yannick hat
  X-API-Key zu access-control-allow-headers ergänzt ("x-api-keys
  sind nun erlaubt", 2026-07-14). Erster echter Live-Test des
  Flurbocash-Uploads für Schauburg (location_id 1) erfolgreich —
  Tagesbericht im Flurbocash-Dashboard korrekt angekommen, Bargeld-
  und EC-Kartenwerte stimmen exakt mit der App-Eingabe überein.
  Keine App-Code-Änderung. Versionsstring r317a. Datei: TODO.md.

- Run 317: Validierungen Schritt 2 + „Eingabe mit Komma"-Einstellung
  entfernt. Pflichtfeld-Fehler zeigen jetzt AlertDialog statt Snackbar.
  Neue Validierungen: Ausgaben mit Label aber Betrag = 0 (V3, harter
  Fehler), Kino-Soll = 0 (V5, Bestätigung), EC = 0 (V7, Bestätigung).
  Eingabemodus fix auf Ziffern-Modus (wie EC-Terminal). Unit-Tests für
  hatAusgabeMitFehlendemBetrag und istEcNull. Geänderte Dateien:
  tagesabschluss_berechnung.dart, tagesabschluss_berechnung_test.dart,
  einstellungen_seite.dart, tagesabschluss_schritt1_seite.dart,
  tagesabschluss_schritt2_seite.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 316d: TODO.md-Punkte im Block "Blockiert — wartet auf IT
  (Yannick)" mit aktuellem Wissensstand (2026-07-12) abgeglichen.
  Beantwortet/abgehakt: location_id (SB=1, Atlantis=3,
  BarTabac=4; Gondel/CO weiterhin offen, aber laut Plan erst
  nach SB relevant), X-API-Key-Modell (ein eigener Key pro
  Standort, kein gemeinsamer — Key-Werte selbst nicht in der
  Datei, nur in den App-Einstellungen), Testumgebung (Sandbox-
  URL bekannt). CORS-Header-Punkt präzisiert: Origin ist
  gesetzt, einziger noch offener Blocker ist X-API-Key in
  access-control-allow-headers (Anfrage an Yannick läuft). Keine
  App-Code-Änderung. Versionsstring r316d. Datei: TODO.md.

- Run 316c: Flurbocash-Fehlermeldungen präzisiert. Bisher zeigte
  ApiUploadService._pruefeStatus bei einem Fehler (400/401/403/
  404/500) nur eine fest einprogrammierte, generische deutsche
  Meldung — der tatsächliche Klartext-Grund aus der Server-Antwort
  wurde verworfen. Jetzt wird response.body (falls vorhanden) in
  Klammern an die bestehende Meldung angehängt, sodass z. B. bei
  einem 400 sichtbar wird, ob der Grund "unknown tid", "maximum
  of 4 settlements per day reached" oder "report is finalized"
  war, statt nur der pauschalen Vermutung "Ungültige Daten oder
  Terminal-ID unbekannt". Versionsstring r316c. Datei:
  api_upload_service.dart.

- Run 316b: TODO.md-Kopfzeile war seit Run 313h nicht mehr
  aktualisiert worden (stand noch auf "Run 313") — auf aktuellen
  Stand (Run 316b) korrigiert. Neue Regel in CLAUDE.md und
  AGENTS.md ergänzt, damit die Kopfzeile künftig bei jedem Run
  (auch Sub-Runs) mitgezogen wird. Keine App-Code-Änderung.
  Dateien: TODO.md, CLAUDE.md, AGENTS.md.

- Run 316a: Korrektur von Run 316 — Hinweis "Bistro SOLL ist
  höher als Kino SOLL" wieder entfernt. Grund: Prämisse gilt
  nicht standortübergreifend (Gondel hat Restaurant-Umsatz, dort
  kann Bistro-Soll legitim höher sein als Kino-Soll). Bewusst
  vorerst weggelassen; TODO.md-Punkt wieder auf offen gesetzt
  mit Begründung. Dateien: tagesabschluss_berechnung.dart,
  tagesabschluss_schritt2_seite.dart,
  tagesabschluss_berechnung_test.dart, TODO.md.

- Run 316: Weicher Hinweis "Bistro SOLL ist höher als Kino SOLL"
  in Schritt 2, sobald beide Felder befüllt sind und keines
  fokussiert ist (Wiederverwendung des bestehenden
  Hinweistext-Musters). Neue reine Funktion
  `TagesabschlussBerechnung.bistroSollUeberschreitetKinoSollCent()`
  mit Unit-Test. TODO.md: Punkt abgehakt; zusätzlich "Soll-Felder
  leer"-Punkt als bereits umgesetzt markiert (war veraltet).
  Dateien: tagesabschluss_berechnung.dart,
  tagesabschluss_schritt2_seite.dart,
  tagesabschluss_berechnung_test.dart, TODO.md.

- Run 315a: Zeilenabstand bei "nur benötigte anzeigen" von 1 auf
  0.7 verkleinert (Feinjustierung durch Paco); dabei versehentlich
  eingefügten Tippfehler (`TableRow(flutt`) behoben. TODO.md-Notiz
  zur Differenz-Anfangsbestand-Prüfung um die Timing-Korrektur aus
  Run 314a2 ergänzt (fehlte bisher). Datei:
  getraenke_auffuellen_seite.dart, TODO.md.

- Run 315: Getränke-Auffüllen-Seite — Unterstreichung der
  Mengenfelder wird nur noch gezeigt, wenn "alle anzeigen" aktiv
  ist; bei aktivem Filter "nur benötigte anzeigen" verschwindet die
  Unterstreichung (`border: InputBorder.none`) und der vertikale
  Zeilenabstand verkleinert sich (3 → 1), damit mehr Getränke ohne
  Scrollen auf eine Seite passen. Datei:
  getraenke_auffuellen_seite.dart.

- Run 314a2: Korrektur von Run 314a (T1) — Die Differenz-Prüfung
  lief bisher erst NACH dem Öffnen des Menüs "Was möchtest du als
  nächstes tun?" (Nutzer wählte z. B. "Fertig / Startseite", dann
  erst kam der Bestätigungsdialog). Jetzt läuft die Prüfung VOR
  dem Öffnen dieses Menüs: `_versucheAbschlussDialogZuOeffnen()`
  ersetzt den direkten Aufruf von `_zeigeAbschlussDialog()` am
  Footer-Button. Bei Differenz ≠ 0 erscheint zuerst der
  Bestätigungsdialog; das Menü öffnet sich erst danach (bzw. sofort
  bei Differenz = 0). Betrifft sowohl "Fertig / Startseite" als
  auch "Getränke auffüllen", da beide nur über dieses eine Menü
  erreichbar sind. Versionsstring r314a2. Datei:
  wechselgeld_pruefen_seite.dart.

- Run 314a: Korrektur von Run 314 — "Differenz Anfangsbestand"
  von passivem Hinweis-beim-Zählen auf Bestätigungssperre-beim-
  Verlassen umgestellt. Grund: Ein Text in der Zusammenfassungs-
  Karte hätte das eigentliche Problem (MA übersieht/ignoriert die
  Differenz) nicht gelöst — dieselbe Schwäche wie die schon vorher
  sichtbare rote Differenz-Zeile. Neue Methode
  `_pruefeDifferenzVorVerlassen()` in `wechselgeld_pruefen_seite.dart`
  prüft beim Tap auf "Fertig / Startseite" ODER "Getränke
  auffüllen", ob die Differenz zum Wechselgeld-Sollwert exakt 0
  ist (kein Schwellwert mehr — jede Abweichung zählt, da der
  Wechselgeldbestand für den nächsten Tag exakt stimmen muss).
  Bei Abweichung: Bestätigungsdialog "Wechselgeld stimmt nicht —
  Differenz: X,XX €. Trotzdem fortfahren?", erst nach "Ja,
  trotzdem weiter" geht's weiter. Die in Run 314 dafür angelegte
  20-€-Schwellwert-Methode
  (`istAnfangsbestandDifferenzAuffaellig`) samt Unit-Test wieder
  entfernt, da ohne Restnutzen. Versionsstring r314a. Dateien:
  tagesabschluss_berechnung.dart, tagesabschluss_berechnung_test.dart,
  wechselgeld_pruefen_seite.dart.

- Run 314: Erste Validierungspunkte aus TODO.md abgearbeitet.
  (1) "Negativer Betrag im Zählfeld" als entfällt markiert —
  `GanzzahlEingabefeld` filtert Eingaben bereits mit
  `FilteringTextInputFormatter.digitsOnly`, ein Minuszeichen kann
  dort technisch nicht eingegeben werden. (2) "500 €/200 €-Scheine
  vorhanden" ebenfalls entfällt — die App kennt diese
  Denominationen in `StueckelungKonfiguration.scheine` gar nicht
  (max. 100 €). (3) "Differenz Anfangsbestand > 20 €" umgesetzt:
  neue Methode `TagesabschlussBerechnung
  .istAnfangsbestandDifferenzAuffaellig()` (Schwellwert 2000 Cent)
  mit Unit-Test, dazu weicher Hinweistext (nicht blockierend) in
  der Zusammenfassung von `wechselgeld_pruefen_seite.dart`, wenn
  die Differenz zum Wechselgeld-Sollwert die 20-€-Marke
  überschreitet. Ab diesem Run werden neue Validierungsregeln aus
  TODO.md grundsätzlich zusammen mit einem Unit-Test im selben Run
  umgesetzt. Versionsstring r314. Dateien:
  tagesabschluss_berechnung.dart,
  tagesabschluss_berechnung_test.dart, wechselgeld_pruefen_seite.dart.

- Run 313j: Regression aus Run 313i behoben — Beleg-Scan brach mit
  "Keine Internetverbindung" ab, sobald ein Anthropic-API-Key in den
  Einstellungen eingetragen war. Ursache: Der zusätzlich gesendete
  x-api-key-Header löste im Browser eine CORS-Preflight-Anfrage aus,
  die der Cloudflare-Worker nicht erlaubt — der Browser blockierte
  die Anfrage komplett, bevor sie das Netzwerk verließ, was als
  "keine Verbindung" erschien. x-api-key-Header-Versand wieder
  entfernt, `scan()` sendet wie vor Run 313i nur `content-type`.
  Das Einstellungen-Feld bleibt bestehen, ist aber wie zuvor (seit
  Run 272) ohne Wirkung auf den Scan, bis eine passende
  Worker-seitige CORS-/Header-Anpassung vorliegt (nicht Teil dieses
  Repos). Versionsstring r313j. Datei: beleg_scan_service.dart.

- Run 313i: Anthropic-API-Key aus den Einstellungen wieder aktiv
  genutzt. Seit Run 272 war das Feld funktionslos (Umstellung des
  Beleg-Scans auf einen Cloudflare-Worker als Proxy, dabei wurde die
  Key-Verwendung im Client bewusst entfernt — "kein API-Key im
  Client"). `BelegScanService.scan()` liest den gespeicherten Key
  jetzt wieder aus SharedPreferences und schickt ihn, falls
  vorhanden, als `x-api-key`-Header an den Worker mit.
  **Wichtig:** Das allein reicht noch nicht — der Cloudflare-Worker
  (kartenzahlungsbelegscan.pacodemant.workers.dev, Code liegt nicht
  in diesem Repo) muss zusätzlich so angepasst werden, dass er einen
  eingehenden `x-api-key`-Header als Override für seinen eigenen
  serverseitigen Key verwendet — sonst wird der Header zwar
  gesendet, aber vom Worker ignoriert. Bis dahin bleibt der
  Sicherheits-Kompromiss aus Run 272 (Key nicht im Netzwerkverkehr
  sichtbar) nur teilweise aufgehoben: der Header wird jetzt
  mitgeschickt, hat aber ohne Worker-Anpassung keine Wirkung.
  Versionsstring r313i. Datei: beleg_scan_service.dart.

- Run 313h: Einstellungen-Admin-Bereich aufgeräumt.
  (1) Wechselgeldbestand-Karte war bisher frei zugänglich (vor dem
  PIN-geschützten Admin-Bereich) — jetzt in den Admin-Bereich
  verschoben, nur noch nach PIN-Eingabe sichtbar/änderbar.
  (2) "Google Sheets Upload" komplett entfernt (Google Sheets wird
  nicht mehr genutzt, Test läuft jetzt über Flurbocash): Switch in
  den Einstellungen, GoogleSheetsService/-Config (Dateien gelöscht),
  Upload-Aufruf in tagesabschluss_schritt3_seite.dart,
  FeatureFlags.googleSheetsAktiv()/-Setzen(), Dependency
  google_sign_in aus pubspec.yaml, GIDClientID/CFBundleURLTypes aus
  ios/Runner/Info.plist, lokale Dev-Dateien (Client-Secret-JSON,
  Test-Skript) aus secrets/ (nie eingecheckt, nur lokal). (3) Switch
  "API Upload (Test)" umbenannt in "Flurbocash-Upload (Test)".
  Versionsstring r313h. Dateien: einstellungen_seite.dart,
  tagesabschluss_schritt3_seite.dart, feature_flags.dart,
  pubspec.yaml, ios/Runner/Info.plist,
  lib/services/google_sheets_service.dart (gelöscht),
  lib/services/google_sheets_config.dart (gelöscht).

- Run 313g: Admin-PIN-Dialog (Einstellungen) — Fokus/Tastatur
  erscheint jetzt wieder zuverlässig automatisch beim Öffnen (100ms-
  Delay + requestFocus() nach Run-294-Vorbild, war seit Run 294c
  wieder unzuverlässig weil showGeneralDialog+Duration.zero zugunsten
  der Öffnungs-Animation zurückgebaut wurde). Zusätzlich: Eingabe
  wird bei 4 Ziffern automatisch bestätigt (kein Tippen auf "OK"
  mehr nötig, auch bei korrekter PIN nicht) — wie bei Enter/
  onSubmitted, nur automatisch nach der letzten Ziffer. Versionsstring
  r313g. Datei: einstellungen_seite.dart.

- Run 313f: Wechselgeld-Prüfen-Seite — Differenz-Zeile in der
  Zusammenfassung zeigt jetzt ein Vorzeichen (+/−) vor dem Betrag,
  damit auf einen Blick erkennbar ist, ob zu viel oder zu wenig Geld
  in der Wechselgeldkasse liegt. Rote Hervorhebung bei jeder
  Abweichung ≠ 0 bleibt unverändert (bewusst so gewünscht). Nutzt
  die bereits vorhandene `TagesabschlussFormatierung.
  formatiereEuroMitVorzeichen()` statt der vorzeichenlosen
  `formatiereEuro()`. Versionsstring r313f. Datei:
  wechselgeld_pruefen_seite.dart.

- Run 313e: Pflichtfeld-Prüfung vor "Weiter" zu Schritt 3
  (`_pruefePflichtfelderVorSchritt3()`) prüfte Terminal-ID und
  Gesamt-Betrag bisher nur für den ersten EC-Beleg (`.first`) — im
  Mehrbeleg-Modus (2+ EC-Belege) konnten weitere Belege mit leerer
  TID/leerem Gesamt-Betrag unbemerkt zu Schritt 3 durchrutschen.
  Prüfung läuft jetzt über alle vorhandenen EC-Belege, klappt die
  jeweilige Unterkachel auf und fokussiert das erste fehlerhafte
  Feld. Gesamt-Betrag-Fehlertext ("Pflichtfeld") wird jetzt auch für
  Beleg 2+ angezeigt statt nur für Beleg 1. TODO.md:
  "Fertig-Button-Gate" mit angepasster Umsetzung abgehakt (Button-
  Ausgrauen entfiel als redundant, echte Lücke stattdessen
  geschlossen). Versionsstring r313e. Datei:
  tagesabschluss_schritt2_seite.dart.

- Run 313d: BelegScan-KI-Prompt um zwei Regeln ergänzt —
  (1) Kartenbeträge müssen anhand der Zeilenposition auf dem Beleg
  der richtigen Kartenart zugeordnet werden (nicht nach Reihenfolge/
  Erfahrungswerten), (2) gesamt_betrag_cent muss vom gedruckten
  Gesamtfeld abgelesen werden statt aus den Zahlungsart-Beträgen
  berechnet zu werden — sonst liefe der bestehende Summen-Abgleich
  ("hinweis"-Regel) ins Leere. TODO.md: Punkt "Scheinfeld nicht durch
  Nennwert teilbar" als entfallen markiert (Scheine/Rollen sind
  Stückzahl-Felder, das beschriebene Problem kann dort nicht
  auftreten). Dateien: beleg_scan_service.dart, TODO.md.

- Run 313c: SB-Auto-Fill (Dev-Tools) auf Belege-Seite befüllt jetzt
  auch die Terminal-ID der Schauburg (54017635) sowie das editierbare
  Summenfeld "Gesamt (laut Beleg)" in der Kartenarten-Tabelle
  (`_kartenartenGesamtBetragCent`/-Controller) — bisher wurde die
  Summe nur im Titel der EC-Belege-Kachel angezeigt, TID-Feld und
  Gesamt-Feld blieben leer. Versionsstring r313c. Datei:
  tagesabschluss_schritt2_seite.dart.

- Run 313b: Stückzahl-Eingabefelder (Scheine/Rollen) erlauben jetzt
  dreistellige Werte — bisher war bei 99 Schluss (`maxLaenge: 2`),
  wodurch sich z. B. 102 Zehner-Scheine nicht eintragen ließen.
  `Schritt1ZeilenEintrag` (gemeinsames Widget für Schritt 1 und die
  Wechselgeld-Prüfen-Seite) setzt `maxLaenge: 3` auf dem
  `GanzzahlEingabefeld`. Versionsstring r313b. Dateien:
  schritt1_ui_builder.dart, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 313a: TODO.md nach Besprechung offener Punkte aktualisiert —
  „Fallback-Export bei fehlgeschlagenem Upload" als nicht nötig
  markiert (bereits durch automatisches Geräte-Backup abgedeckt),
  „Plausibilitätsprüfung deaktivierbar" als nicht nötig markiert
  (Prüfung ist bereits nur weicher Hinweis), „Admin-Passwort" bleibt
  PIN 1929, „Standort vorauswählen" und „Safari-iOS: Lokale
  Speicherung" als zurückgestellt vermerkt. Datei: TODO.md.

- Run 313: Ladesplash-Overlay über die komplette EC-Belege-Kachel
  während eines Scans — zusätzlich zum bestehenden Spinner im
  Kamera-Button wird jetzt die gesamte Kachel (Header + Terminal-ID +
  Kartenarten-Tabelle, egal ob ein- oder mehrere Belege) mit einem
  halbtransparenten Scrim (`Colors.white`, Alpha 0.85) und zentriertem
  `CircularProgressIndicator` in Kino-Rot überdeckt, solange
  `_scanLaeuft` aktiv ist — nutzt denselben `Stack`, der bereits den
  Scroll-Pfeil-Gradient trägt. Der Overlay blockiert dabei auch
  Eingaben in der Kachel während des Scans (kein `IgnorePointer`).
  Mit Playwright gegen einen lokalen Release-Build visuell geprüft
  (Overlay temporär erzwungen, Screenshots im ein- und
  aufgeklappten Zustand angesehen, danach vollständig zurückgesetzt).
  Versionsstring r313. Dateien: tagesabschluss_schritt2_seite.dart,
  pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 312: Lade-Splash in web/index.html — `#splash`-Div (Hintergrund
  Kino-Rot `#5C0A0A`, zentriertes App-Icon `icons/Icon-192.png`)
  direkt im `<body>` vor dem Flutter-Bootstrap-Script ersetzt den
  weißen Blitzer beim App-Start. Wird per `flutter-first-frame`-
  Browser-Event automatisch ausgeblendet (300ms Fade) und entfernt,
  sobald Flutter den ersten Frame gerendert hat — reines HTML/CSS/JS,
  kein Dart-Code nötig (der Blitzer entsteht, bevor die Flutter-Engine
  überhaupt läuft). Mit Playwright gegen einen lokalen Release-Build
  getestet: Splash sichtbar direkt nach domcontentloaded, sauber
  entfernt nach dem ersten Frame, keine Konsolenfehler. Versionsstring
  r312. Dateien: web/index.html, pubspec.yaml, startmenue_seite.dart,
  kinoauswahl_seite.dart.

- Run 311: Verlauf-30-Tage-Bereinigung — neue Methode
  `LokalerSpeicher.bereinigeAlteTagesabschluesse(kinoId, {maxAlterTage
  = 30})` entfernt beim App-Start abgeschlossene Tagesabrechnungen,
  deren Kalendertag mehr als 30 Tage zurückliegt (Datenschutz); wird
  nur geschrieben, wenn sich tatsächlich etwas ändert. In `main.dart`
  in die bestehende Kino-Schleife beim Start eingehängt (analog zur
  GetraenkeConfigService-Initialisierung), läuft still ohne
  Nutzer-Interaktion. Versionsstring r311. Dateien:
  lokaler_speicher.dart, main.dart, pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 310: TODO.md korrigiert — Punkt "Automatisches Geräte-Backup
  beim Senden" abgehakt. War bereits erledigt:
  `_autoSaveImHintergrund()` in tagesabschluss_schritt3_seite.dart
  speichert die Abrechnung automatisch beim Erreichen von Schritt 3
  lokal (Hive box_tagesabschluesse), unabhängig vom späteren
  API-Upload-Ergebnis; Schritt 3 hat keine editierbaren Felder, die
  danach noch verloren gehen könnten. Kein App-Code geändert. Datei:
  TODO.md.

- Run 309: TODO.md korrigiert — Punkt "Belegscan Metadaten
  zuklappbar machen" abgehakt. War bereits erledigt:
  `_baueMetadatenBlock()` in tagesabschluss_schritt2_seite.dart hat
  bereits einen Klapp-Mechanismus über `_metadatenAufgeklappt`. Kein
  App-Code geändert. Datei: TODO.md.

- Run 308: TODO.md ergänzt um Klärungspunkt "Terminals bei doppelter
  TID am selben Tag" unter "Blockiert — wartet auf IT". Anlass: Beim
  Testen von Run 307 stellte sich heraus, dass zwei EC-Belege
  derselben TID im JSON-Preview nur als eine (summierte)
  Terminal-Zeile erscheinen. Prüfung der IT-Spezifikation
  (`EXTERNAL_API_Schauburg_de.md`) zeigt: die Upsert-Semantik bei
  Korrekturen legt nahe, dass TID der eindeutige Schlüssel je
  Abrechnung ist — ein rein lokaler Fix (zwei Terminal-Zeilen mit
  gleicher TID senden) hätte bei Flurbocash vermutlich nichts
  bewirkt. Kein Code geändert, Klärung mit Yannick nötig. Datei:
  TODO.md.

- Run 307: Prüf-Popup nach EC-Beleg-Scan entfernt — nach einem
  erfolgreichen Scan wird das Ergebnis jetzt direkt in die EC-Kachel
  übernommen, ohne den bisherigen Zwischenschritt „EC-Beleg-Scan
  prüfen" (Übernehmen/nochmal). Die Warnhinweise aus dem Popup waren
  seit Run 304d3/304d4 redundant, da unplausible/unlesbare Werte
  bereits direkt in der Kachel rot/orange markiert und korrigierbar
  sind. Erneutes Fotografieren bleibt jederzeit über den
  Kamera-Button pro Beleg-Zeile möglich (überschreibt die bisherigen
  Werte). Der separate „Kein Terminal-Beleg"-Fehlerdialog bleibt
  unverändert bestehen. `beleg_scan_gegenpruef_dialog.dart` gelöscht
  (nirgends mehr verwendet), Klasse `BelegScanDialogErgebnis` aus
  `beleg_scan_ergebnis.dart` entfernt. Versionsstring r307. Dateien:
  tagesabschluss_schritt2_seite.dart, beleg_scan_ergebnis.dart,
  beleg_scan_gegenpruef_dialog.dart (gelöscht), pubspec.yaml,
  startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 306: TODO.md korrigiert — Punkt „Getränke-Nachfüllliste
  persistieren" entfernt. War bereits erledigt:
  `getraenke_auffuellen_seite.dart` speichert Mengen bei jeder Eingabe
  über `LokalerSpeicher.speichereGetraenkeMengen()` in die Hive-Box
  `box_getraenke_mengen` und lädt sie beim Öffnen wieder. Kein App-Code
  geändert. Datei: TODO.md.

- Run 305: TODO.md aufgeräumt — drei erledigte/obsolete Punkte aus „Kleine
  Fixes" entfernt: „Desktop-Ansicht begrenzen" (bereits in Run 301
  umgesetzt), „Beleg-Eingabe: Textbuttons" (Button existiert bereits, kein
  Textlink mehr) und „PWA-Install-Button (iOS)" (obsolet, da Geräte an den
  Standorten vorkonfiguriert mit installierter PWA ausgeliefert werden).
  Kein App-Code geändert. Datei: TODO.md.

- Run 304d5: PWA lädt neue Version jetzt automatisch statt über Banner-Button — `web/index.html` bekommt einen `visibilitychange`-Listener, der beim Zurückkehren aus dem Hintergrund aktiv `reg.update()` auslöst (bei einer installierten PWA gibt es keinen "neuen Tab", der den bisherigen Check anstößt). `main.dart`: `initSwUpdateWatcher`-Callback ruft bei erkannter neuer Version direkt `reloadPage()` auf statt ein `MaterialBanner` mit "Jetzt laden"-Button zu zeigen; da alle Eingaben (Schritt 1, Schritt 2, Wechselgeld) laufend als Entwurf persistiert werden, geht dabei nichts verloren. `MeineApp.scaffoldMessengerKey` (nur für den Banner gebraucht) entfernt. Versionsstring r304d5. Dateien: web/index.html, main.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304d4: Rote Hervorhebung des "Gesamt"-Betrags bei Summen-Mismatch entfernt — wenn die Kartenart-Summe nicht mit dem eingegebenen Gesamtbetrag übereinstimmt, bleibt der Betrag jetzt neutral gefärbt (nur der orange Hinweistext darunter bleibt), damit der MA nicht fälschlich glaubt, das Gesamt-Feld selbst sei falsch, statt den ganzen Beleg zu prüfen. Versionsstring r304d4. Datei: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304d3: Leere EC-Kachel öffnet jetzt direkt alle Kartenart-Zeilen samt "Gesamt"-Feld zur Bearbeitung — sowohl per Tap auf den Kachel-Header als auch über "manuell eingeben" (neue Hilfsmethode `_ersterBelegIstLeer()`/`_oeffneErstenBelegZurBearbeitungFallsLeer()`). Gesamt-Zeile heißt bei manueller Eingabe (kein Scan) nur noch "Gesamt", nach einem Scan weiterhin "Gesamt (laut Beleg)"; neues Hilfe-Icon daneben erklärt per Dialog, dass die Summe nicht berechnet, sondern zur Kontrolle eingegeben wird. Rote Hervorhebung von Kartenart-Zeilen korrigiert: `_istZeileImplausibel` prüft jetzt `zeile.nichtPlausibel` (echter Scan-Problemfall: Kartenart laut Rohdaten erkannt, aber Betrag nicht lesbar) statt der bisherigen Pauschal-Regel "Wert leer und Zeile sichtbar", die auch nicht auf dem Beleg stehende oder frisch manuell eingeblendete Zeilen fälschlich rot markierte; `_preFillZahlungsartenFromScan` setzt `nichtPlausibel` bei nicht erkannten Kartenarten explizit zurück (keine veralteten Markierungen aus früheren Scans). Versionsstring r304d3. Datei: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304d2: Korrektur nach Test von 304d — "+ Weiteren Beleg hinzufügen" wieder hinter `hatEcBelege` gesetzt (erscheint erst nach Eingabe/Scan im ersten Beleg). "Gesamt (laut Beleg)" wieder an den Kartenart-Bearbeiten-Modus gekoppelt (`editModus`-Ternary Text/TextField wiederhergestellt) statt immer editierbar; `_pruefePflichtfelderVorSchritt3` setzt Beleg-1-Zeilen bei Validierung explizit auf `editing`, damit das Pflichtfeld sichtbar/fokussierbar bleibt. Link "manuell eingeben" (Beleg 1) setzt jetzt alle Kartenart-Zeilen direkt auf `editing` (alle akzeptierten Kartenarten sofort als Eingabefeld, keine "+"-Buttons). Die "+"-Buttons zum Nachtragen einzelner Kartenarten erscheinen nur noch, wenn für den Beleg bereits gescannt wurde (`_scanHatStattgefunden`) und nur für die dabei nicht erkannten Kartenarten. Versionsstring r304d2. Datei: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304d: Oberes Gesamtbetrag-Feld im 1-Beleg-Modus entfernt (nur Terminal-ID bleibt dort stehen); Pflichtfeld für den EC-Gesamtbetrag auf das Feld "Gesamt (laut Beleg)" in der Kartenart-Tabelle verlegt, das jetzt für jeden Beleg immer editierbar ist (nicht mehr an den Kartenart-Bearbeiten-Modus gekoppelt) und eine eigene FocusNode-Liste `_kartenartenGesamtBetragFocusNode` erhält; Fokus-Reihenfolge (`_fokusReihenfolgeSchritt2`, `_erstesLeeresFeld`) und `_pruefePflichtfelderVorSchritt3` entsprechend umgestellt; `_ecBeleg1Beruehrt` in `_kartenartenGesamt1Beruehrt` umbenannt. Button "+ Weiteren Beleg hinzufügen" in der aufgeklappten EC-Kachel ist jetzt immer sichtbar (vorher nur nach erster Eingabe/Scan im ersten Beleg, `hatEcBelege`-Gate entfernt). Neuer Beleg im Mehrbeleg-Modus startet direkt mit editierbarem Terminal-ID-Feld (`_ecUnterkachelEditModus` startet bei `_ecBelegHinzufuegen()` auf `true` statt `false`). Versionsstring r304d. Datei: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304c: Anzahl-Felder komplett aus der EC-Belege-Erfassung entfernt — Flurbocash und Google Sheets benötigen die Anzahl der Zahlungsvorgänge nirgends, nur Beträge zählen. BelegScan-KI-Prompt fragt "anzahl"/"gesamt_anzahl" nicht mehr ab; ZahlungsartErgebnis.anzahl und BelegScanErgebnis.gesamtAnzahl/anzahlPlausibel entfernt (Plausibilität nur noch über Beträge); Scan-Gegenprüf-Dialog zeigt keine Anz.-Spalte mehr; Schritt 2: Anz.-Spalte in Kartenart-Tabelle und "Gesamt (laut Beleg)"-Zeile entfernt, kompletter zugehöriger State (_kartenartenGesamtAnzahl*, _ZahlungsartZeile.anzahlWert/-Controller/-FocusNode) entfernt, Entwurf-Persistenz speichert Anzahl nicht mehr (alte Entwürfe mit dem Key werden beim Laden ignoriert). Versionsstring r304c. Dateien: beleg_scan_service.dart, beleg_scan_ergebnis.dart, beleg_scan_gegenpruef_dialog.dart, tagesabschluss_schritt2_seite.dart, tagesabschluss_final.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304b: Mehrere EC-Terminals/Belege korrekt an Flurbocash gemeldet — bisher wurden bei mehr als einem EC-Beleg pro Tag alle Kartenbeträge unter nur einer TID (der zuletzt gescannten) zusammengefasst, andere Terminals fielen komplett unter den Tisch. `ZahlungsartErgebnis` bekommt neues optionales Feld `tid`; `_baueZahlungsartenListe()` in Schritt 2 trägt die TID pro Beleg ein (`_ecBelegLabels[belegIndex]`). `ApiUploadService._terminalsListe()` gruppiert die Kartenbeträge jetzt pro TID und baut einen `terminals[]`-Eintrag pro Terminal (ersetzt `_kartenBetraege()`). Bei nur einem EC-Beleg (Normalfall) unverändertes Verhalten; alte gespeicherte Abrechnungen ohne `tid`-Feld fallen auf die bisherige Einzel-Terminal-TID zurück. Versionsstring r304b. Dateien: beleg_scan_ergebnis.dart, tagesabschluss_final.dart, tagesabschluss_schritt2_seite.dart, api_upload_service.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304a: JSON-Dialog zeigt exakt die echten Sende-Bodies — ApiUploadService bekommt zwei neue Methoden `ensureBody()`/`settlementsBody()`, die den bisher inline in `_ensure()`/`_settlements()` gebauten Request-Body übernehmen (eine Quelle der Wahrheit). `_zeigeFlurbocashJson()` in Schritt 3 ruft dieselben Methoden auf `_abschlussVorschau` auf statt eigenes JSON aus `_baueEcTerminals()` nachzubauen — behebt dabei auch den Bug, dass Kartenbeträge (Visa, MasterCard etc.) im Dialog immer 0 zeigten (Namens-Mismatch in der alten Vergleichslogik). Struktur des Dialogs ändert sich: "terminals" zeigt jetzt einen aggregierten Eintrag statt einem pro EC-Beleg, wie beim echten Upload. Versionsstring r304a. Dateien: api_upload_service.dart, tagesabschluss_schritt3_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 304: Dev-Dialog „JSON anzeigen" nutzt echte location_id — `_zeigeFlurbocashJson()` lädt den Wert jetzt aus SharedPreferences (Key `flurbocash_location_id_[kinoId]`, Parsing analog `ApiUploadService._ladeKonfigWerte()`) statt hartcodierter 0. Methode ist jetzt async mit mounted-Check vor dem Dialog. Veralteten TODO-Kommentar entfernt. Versionsstring r304. Dateien: tagesabschluss_schritt3_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart, pubspec.yaml.

- Run 303: Textlink „Alle zuklappen"/„Alle aufklappen" für Schritt 1 (Bargeld zählen) und Wechselgeld-Prüfen-Seite — rechtsbündig über den vier Kacheln (Scheine, lose Münzen, Rollen, Sonstiges). Ein Tap setzt alle vier Sections auf denselben aufgeklappt-Zustand; Linktext wechselt je nachdem ob mindestens eine Kachel offen ist. Neuer Widget-Parameter `alleZuklappenLink` in Schritt1BodyContent. Versionsstring r303. Dateien: tagesabschluss_schritt1_seite.dart, wechselgeld_pruefen_seite.dart, schritt1_body_content.dart, startmenue_seite.dart, kinoauswahl_seite.dart, pubspec.yaml.

- Run 302d: Kino-Rot für Label-Felder in Schritt 2 — Ausgaben-Label, EC-Label single-Beleg und EC-Label multi-Beleg auf AppFarben.appBarRot-Fill + weiße Schrift + transparenter Hint bei Fokus umgestellt; focusedBorder TID-multi-Beleg von blau auf appBarRot. border-Fallback in Ausgaben- und EC-Label-Feldern ebenfalls auf appBarRot. Versionsstring r302d. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 302c: Hint-Text bei Fokus ausblenden — hintStyle mit transparenter Farbe wenn hatFokus=true in ganzzahl_eingabefeld.dart und betrag_cent_eingabefeld.dart. Versionsstring r302c. Dateien: ganzzahl_eingabefeld.dart, betrag_cent_eingabefeld.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 302b: fillColor fokussierter Felder → Kino-Rot — Colors.black87 in ganzzahl_eingabefeld.dart (fillColor) und betrag_cent_eingabefeld.dart (fuellFarbe) auf AppFarben.appBarRot geändert. Versionsstring r302b. Dateien: ganzzahl_eingabefeld.dart, betrag_cent_eingabefeld.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 302: Schwarze Borders → Kino-Rot — alle OutlineInputBorder() ohne Farbe in ganzzahl_eingabefeld.dart (Normal-Zustand) und betrag_cent_eingabefeld.dart (gruenWert/rotWert/Default-Zustand, je grenzeLinie) auf AppFarben.appBarRot umgestellt. ganzzahl_eingabefeld.dart: AppFarben-Import ergänzt. Versionsstring r302. Dateien: ganzzahl_eingabefeld.dart, betrag_cent_eingabefeld.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 301: Desktop-Ansicht begrenzen — `MaterialApp.builder` mit `Center` + `ConstrainedBox(maxWidth: 430)` hinzugefügt; auf Bildschirmen > 430 px wird der Inhalt zentriert dargestellt. Versionsstring r301. Dateien: main.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 300a: TODO.md aufgeräumt — abgehakte [x]-Einträge entfernt, *(Run NNN)*-Planungsmarker aus offenen Punkten gelöscht, Duplikate zusammengeführt (Standort vorauswählen + Admin-Passwort je einmal in Phase C; BT-2-Abrechnungen in Größere Umbauten), Spontan-Ideen-Abschnitt entfernt, EC-Kachel State-Refactor (Run 297, war fälschlich noch offen) entfernt. Datei: TODO.md.

- Run 299: Stückelung-Legende + Anmerkungsfeld in Schritt 2. Legende: grüner Hinweiskasten unter der Stückelungstabelle. Anmerkungsfeld: neue Kachel „Hinweis / Kommentar (optional)" am Ende von Schritt 2 (nach EC-Belegen); wird im Entwurf gespeichert und im Verlauf angezeigt. Versionsstring r299. Dateien: stueckelung_vorschlag_seite.dart, tagesabschluss_schritt2_seite.dart, tagesabschluss_schritt3_seite.dart, tagesabschluss_finalisieren_usecase.dart, tagesabschluss_final.dart, verlauf_detail_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 298a: Mitarbeitername-Kachel aus Einstellungen entfernt — Feature entfällt komplett. Einstellungs-Card "Persönliche Einstellungen" zeigt jetzt nur noch den Komma-Eingabe-Switch. Versionsstring r298a. Dateien: einstellungen_seite.dart, tagesabschluss_schritt3_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 298: Kupfer-Bereich auto-aufklappen beim Laden — wenn beim Initialisieren von Schritt 1 Kupfer-Werte vorhanden sind (lose Münzen oder Rollen), werden die zugehörigen Bereiche automatisch aufgeklappt. Datei: tagesabschluss_schritt1_seite.dart.

- Run 297: EC-Kachel State-Refactor — `nichtImScan` (bool per Zeile) und `_kartenartenNurAnzeige` (List<bool> per Beleg) durch `ZeilenZustand`-Enum (`hidden`/`shown`/`editing`) ersetzt. Pro Zeile exakt ein Zustand; `editModus` per Beleg als berechnetes Prädikat (`.any(z => editing)`). Neues `_kartenartenFertig()`-Hilfsmethode. Alle Render-/Lade-/Speicher-/Scan-Pfade auf den Enum umgestellt. Versionsstring r297. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 296c: Bugfixes EC-Kachel Kartenarten — reset() setzt nichtImScan wieder auf true (unfilled Zeilen bleiben in Read-Mode unsichtbar); Change 3 aus 296b revertiert (1-Beleg-Modus startet wieder im Read-Mode mit Add-Buttons statt Edit-Mode). Auto-Fill füllt jetzt auch per-Kartenart-Beträge (Girocard/MasterCard/Visa aus Standardwerten) und schaltet nach Fill in Read-Mode. Versionsstring r296c. Dateien: tagesabschluss_schritt2_seite.dart, lokaler_speicher.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 296b: EC-Kachel Kartenzahlungen — Edit-Modus zeigt jetzt alle Kartenarten als Eingabefelder (nicht mehr nur per Add-Button erschließbar). Add-Buttons nur noch im Read-Modus. Werte im Edit-Modus setzen nichtImScan=false automatisch → bleiben nach "Fertig" in der Read-Ansicht. 1-Beleg-Modus ohne Daten startet direkt im Edit-Modus. settings.json: Bash(git -C *) erlaubt, deny-Liste für destruktive Git-Befehle. Versionsstring r296b. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart, .claude/settings.json.

- Run 296a: Personalgetränke-Checkbox für alle Standorte (hatGetraenke-Gate entfernt). Weiter-Button bleibt sichtbar und ausgegraut (grey.shade600/300); Tap ohne Haken zeigt SnackBar "Personalgetränke gebont?". Versionsstring r296a. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 296: Personalgetränke-Checkbox in Schritt 2 — über der Kachel "Differenz im Anfangsbestand" erscheint für Standorte mit Getränken (Atlantis, Schauburg, CO) eine Card-Kachel "Personalgetränke gebont?" mit runder grüner Checkbox. Weiter-Button bleibt gesperrt bis Checkbox abgehakt. Banner "Perso-Getränke nicht vergessen!" auf Startmenü-Kachel entfernt. Version 0.9.2+296. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart, pubspec.yaml.

- Run 295b: Echte Terminal-IDs (AT, SB, CO, BT) in config/terminal_ids.json eingetragen. FlurbocashConfigService (lib/services/flurbocash_config_service.dart) entfernt — war nicht mehr referenziert. Dummy-Dateien unter .dev/kassenberichte dummies/ in html/-Unterordner reorganisiert; Scan-Beispielbilder hinzugefügt. Dateien: config/terminal_ids.json, lib/services/flurbocash_config_service.dart (gelöscht), .dev/kassenberichte dummies/.

- Run 295a: Bugfix EC-Belege: nichtImScan wird beim Laden jetzt wiederhergestellt — Kartenart-Zeilen mit gespeicherten Werten erscheinen nach Seitenwechsel korrekt in der Tabelle (neues + altes Persistenzformat). Datei: tagesabschluss_schritt2_seite.dart.

- Run 295: Auto-Reload bei Tab-Öffnung (web/index.html): sessionStorage-Guard (_swFreshLoaded) — beim ersten Öffnen eines neuen Tabs werden alle SW-Caches gelöscht, alle SWs deregistriert und die Seite einmalig neu geladen; danach normaler Betrieb. Garantiert immer die neueste deployed Version beim App-Start. CLAUDE.md: Lösungsansatz-Check-Abschnitt ergänzt. Versionsstring auf r295. Dateien: web/index.html, CLAUDE.md, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 294c2: SW-Update-setInterval auf 1 Stunde korrigiert (war versehentlich 30 Sekunden). Datei: web/index.html.

- Run 294c: SW-Update-Banner (index.html): setInterval alle 1 Stunde → reg.update(), damit ein offener Tab eine neue Version erkennt ohne dass die Seite neu geladen werden muss. Admin-PIN-Session (einstellungen_seite.dart): _devAufgeklappt als static — bleibt über Navigationswechsel hinweg bis zum Tab-Schließen erhalten. showGeneralDialog → showDialog zurückgebaut (Animation wiederhergestellt). Versionsstring auf r294c. Dateien: web/index.html, einstellungen_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 294b: SW-Update-Detection (index.html): controllerchange-Listener als primären Mechanismus ergänzt (feuert wenn Flutter-SW via skipWaiting() die Kontrolle übernimmt); _hadController-Guard verhindert falsches Banner bei Erst-Installation. PIN-Dialog: showDialog → showGeneralDialog mit transitionDuration: Duration.zero; Future.delayed entfernt; autofocus: true bleibt (Tastatur erscheint nun im selben Frame wie der Tap). Versionsstring auf r294b. Dateien: web/index.html, einstellungen_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 294a: SW-Update-Detection (index.html): reg.waiting-Check als Race-Condition-Fix; reg.update() für sofortigen Update-Check; null-Guard auf newWorker. Admin-Kachel (Einstellungen): Zahnrad-Icon (Icons.settings) als leading-Widget. Versionsstring auf r294a. Dateien: web/index.html, einstellungen_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 294: PIN-Dialog (Einstellungen): FocusNode vor showDialog angelegt, dem TextField zugewiesen, nach Dialog-Öffnung via Future.delayed(100ms) requestFocus() aufgerufen, anschließend dispose(). Tastatur erscheint nun zuverlässig auf Flutter Web/iOS. Dateien: einstellungen_seite.dart.

- Run 293: ApiUploadService: catch (_) → catch (e) in _ensure() und _settlements(); ursprünglicher Browser-Fehlertext (z. B. "Load failed") wird als ($e) in die Exception eingebettet, damit isCorsArtFehler() in der UI greift und CORS-Fehler korrekt als "Empfang nicht bestätigbar" angezeigt werden. Dateien: api_upload_service.dart.

- Run 292: FlurbocashConfigService gelöscht; ApiUploadService._ladeKonfigWerte() liest ausschließlich SharedPreferences (api_upload_url, flurbocash_location_id_{kinoId}, flurbocash_api_key_{kinoId}, Fallback api_upload_key). Einstellungen Dev-Bereich: "Config: –"-Zeilen und "Zurücksetzen"-Buttons entfernt; Hints auf "location_id eingeben"/"API-Key eingeben"; orangefarbene "Manuell überschrieben: X"-Zeile zeigt gespeicherten Wert. config/flurbocash_anbindung.json nach secrets/ verschoben (lokal, kein Commit). Version 0.9.2+292. Dateien: flurbocash_config_service.dart (gelöscht), api_upload_service.dart, einstellungen_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 291: FlurbocashConfigService (neu) liest config/flurbocash_anbindung.json und liefert sandboxUrl, locationId und apiKey pro kinoId. ApiUploadService.upload() nimmt keine url/apiKey-Parameter mehr — lädt alles intern via FlurbocashConfigService, mit SharedPrefs-Override-Logik (flurbocash_location_id_{kinoId}, flurbocash_api_key_{kinoId}). Einstellungen-Seite (Dev-Bereich): location_id-Feld zeigt Config-Wert + Override-Status; neues API-Key-Feld mit Speichern/Zurücksetzen. verlauf_detail_seite.dart und tagesabschluss_schritt3_seite.dart auf neue upload()-Signatur aktualisiert. Version 0.9.1+291. Dateien: flurbocash_config_service.dart (neu), api_upload_service.dart, einstellungen_seite.dart, tagesabschluss_schritt3_seite.dart, verlauf_detail_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 290: ApiUploadService vollständig auf Flurbocash-2-Call-Flow umgebaut. Schritt 1: POST /api/daily-reports/ensure (location_id aus SharedPreferences, date aus abrechnung.datum) → report_id; wird unter `flurbocash_report_id_{kinoId}_{yyyy_mm_dd}` gespeichert. Schritt 2: PUT /api/daily-reports/{report_id}/settlements (cash_total + terminals mit 6 Kartenfeldern). Explizites Kartenart-Mapping (Display-Strings und Lowercase-Keys). apiKey wird als X-API-Key-Header gesendet. Deutsche Fehlertexte für 400/401/403/404/500/Netzwerk. Alte form-encoded Logik entfernt. Version 0.9.0+290. Dateien: api_upload_service.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 287: PIN-Schutz für Entwicklermodus (PIN 1929, nur Session); location_id-Feld (SharedPreferences-Key `flurbocash_location_id_[kinoId]`) im Entwicklermodus-Bereich. Dateien: einstellungen_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 281: EcTerminalErgebnis-Modell (tid + 6 Kartenfelder in Cent). In Schritt 2: _baueEcTerminals() baut pro Beleg ein EcTerminalErgebnis aus _ecBelegLabels[i] (TID) und _zahlungsartZeilen[i] (Kartenbeträge); wird in _weiterZuSchritt3() als ecTerminals übergeben. TagesabschlussSchritt3Argumente um optionales ecTerminals-Feld erweitert. _zeigeFlurbocashJson() wertet ecTerminals aus statt des alten Einzelwerts terminalId + zahlungsartenAufschluesselung. Dateien: lib/models/ec_terminal_ergebnis.dart (neu), tagesabschluss_schritt2_seite.dart, tagesabschluss_schritt3_seite.dart.

- Run 280: Dev-Modus-Button „JSON anzeigen" auf der Übertrag-Seite (Schritt 3). Unterhalb des „Kassenabrechnung senden"-Buttons wird im Dev-Modus ein TextButton „JSON anzeigen" eingeblendet. Tap öffnet Dialog „Flurbocash JSON" mit scrollbarem Monospace-Bereich: Call 1 (ensure: location_id=0 TODO + logisches ISO-Datum via DatumsHelper) und Call 2 (settlements: cash_total in Cent, terminals-Array mit allen 6 Kartentypen; leer wenn keine EC-Belege). Dateien: tagesabschluss_schritt3_seite.dart.

- Run 279e: 1-Beleg-Modus: TID und Betrag nach Scan im Read-Modus (Text statt Eingabefelder); werden beim Tippen auf "Belegdaten bearbeiten" wieder editierbar. Zeile-Anzeige (_baueKartenartenZeileAnzeige): null-Felder werden rot dargestellt wenn _istZeileImplausibel — unleserliche Werte damit im Read-Modus sichtbar. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 279d: Drei Bugfixes in der Zahlungsarten-Darstellung. (1) nichtImScan-Default von false auf true — neue, ungescannte Kartenart-Zeilen starten jetzt unsichtbar; erst nach Scan mit _preFillZahlungsartenFromScan werden erkannte Karten auf false gesetzt und tauchen in der Tabelle auf. (2) _kartenartenNurAnzeige-Default von false auf true — neue Belege starten in Read-Modus statt Edit-Modus; verhindert, dass leere Kacheln sofort alle Karten als Eingabefelder zeigen. (3) "Fertig."-Gate entfernt — _kartenartenImplausibel-Methode vollständig gelöscht; "Fertig." ist immer tappbar. Außerdem: BetragCentEingabefeld im Sub-Kachel-Header (fälschlicherweise in 279c eingebaut) entfernt; Betrag bleibt immer reiner Text. Version 0.11.1 · r279d. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 279: Architektur-Refactor – per-Beleg-State für Zahlungsarten. Alle Zahlungsarten-Felder (_zahlungsartZeilen, _scanHatStattgefunden, _kartenartenGesamtAnzahl/_BetragCent, Controller, _metadatenAufgeklappt/_NurAnzeige, _kartenartenNurAnzeige) von global auf List<...> pro Beleg umgestellt. _ecZahlungsartenBelegIndex entfernt. _baueZahlungsartenTabelle, _baueMetadatenBlock, _baueKartenartenZeile/_Anzeige, _baueKartenartenEditButton bekommen belegIndex-Parameter. Persistenz: zahlungsartAnzahlWerte/BetragCentWerte als List<List<int?>> gespeichert; Rückwärtskompatibilität beim Laden (altes flaches Format → Beleg 0). build(): hatEcBelege prüft per-Beleg, 1-Beleg-Modus mit [0]-Index, 2+-Beleg-Modus mit [i]-Index. Jede Sub-Kachel zeigt jetzt die volle Kartendaten-Aufschlüsselung ihres eigenen Belegs. Version 0.11.1+279. Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 278d: Sub-Kachel-Body vereinfacht. `_manuellBearbeitenAktivieren` setzt nur noch editModus=true (kein zahlungsartZeilen-Reset mehr). Body-Logik: aktiver Beleg zeigt Kartendaten-Tabelle; nicht-aktiver Beleg mit Daten zeigt Hinweis "Betrag gespeichert. Für Umsatz-Aufschlüsselung Beleg erneut scannen."; leerer Beleg zeigt "Noch kein Beleg – Kamera verwenden."; immer sichtbar: "Fertig." (editModus=true) oder "Manuell bearbeiten" (editModus=false). "Weiteren Beleg hinzufügen" → voller OutlinedButton. Version 0.11.0+278d. Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart. Hinweis: Die Darstellung der Zahlungsarten-Aufschlüsselung pro Beleg ist NOCH UNVOLLSTÄNDIG — architektonische Änderung (per-Beleg-zahlungsartZeilen) in der nächsten Session geplant.

- Run 278c: Sub-Kachel TID-Bearbeitung. Neues Feld _ecBelegScanGescannt pro Beleg. Helper _subKachelTidUnleserlich(i). TID im Sub-Kachel-Header editierbar wenn editModus (TextField mit rotem Rahmen wenn unleserlich); Text mit roter Farbe wenn unleserlich und !editModus. Neue Belege starten mit editModus=false. Body gated auf _ecZahlungsartenBelegIndex==i. "Manuell bearbeiten" aktivierte TID-Editing. Version 0.11.0+278c. Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 278b3: HTML-Musterbeleg um dritten Beleg ergänzt (Girocard-Anzahl + Gesamtbetrag unleserlich); alle Belege vertikal gestapelt (flex-direction: column). Dateien: .dev/kassenberichte dummies/html/ec_tagesabschluss_beleg.html.

- Run 278b2: HTML-Musterbeleg um zweiten Beleg mit unleserlicher Terminal-ID und unleserlichem Maestro-Betrag ergänzt. Dateien: .dev/kassenberichte dummies/html/ec_tagesabschluss_beleg.html.

- Run 278b: Mehrere EC-Kachel-Fixes. TID-Feld im Sub-Kachel-Body immer editierbar (TextField). "Weiteren Beleg hinzufügen" als TextButton vor dem 1/2+-Modus-if-else. "Fertig."-TextButton bold+underline+12px. Papierkorb in Sub-Kacheln immer sichtbar; Lösch-Bestätigung (AlertDialog). Beleganzahl im Hauptkachel-Titel zählt nur Belege mit Daten. HTML-Musterbeleg (Ingenico iCT250 Tagesabschluss) neu. Version 0.11.0+278b. Dateien: beleg_scan_gegenpruef_dialog.dart, tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart, .dev/kassenberichte dummies/html/ec_tagesabschluss_beleg.html.

- Run 278a: Prüf-Popup Inline-Edit entfernt (Korrektur erfolgt nach Übernehmen in der EC-Kachel). Rote Hervorhebung präzisiert: nur das konkret null-Feld wird rot (nicht gesamte Zeile). Hinweistext geändert auf "Rote Felder nach dem Übernehmen bitte korrigieren." Amber-Warnbox nur noch wenn keine unleserlichen Felder, aber Plausibilität scheitert. Doppelte Warnung in Zahlungsarten-Tabelle bereinigt (summePasstNicht nur wenn nicht betragMismatch). Scan-Metadaten-Block default eingeklappt, per Tap aufklappbar. Weiterer-Beleg-Button im 2+-Beleg-Modus nun über den Sub-Kacheln (klein, fontSize 12). Sub-Kachel-Body-Wiederholung (TID+Betrag) entfernt. Kartenart-Buttons flacher (minimumSize 24, shrinkWrap). Betrag→Titel-Sync: Änderung im Gesamt-Betrag-Feld der Zahlungsarten-Tabelle aktualisiert im 2+-Beleg-Modus den Sub-Kachel-Header-Betrag. Version 0.11.0+278a. Dateien: beleg_scan_gegenpruef_dialog.dart, tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 278: Prüf-Popup Inline-Korrektur. Unleserliche Felder (null / "unleserlich") werden rot hervorgehoben. Hinweistext "Rote Felder bitte korrigieren." erscheint oben und verschwindet nach vollständiger Korrektur. Tap auf rotes Feld → kompaktes Inline-Eingabefeld (roter Rahmen, gleiche Zeilenhöhe); Enter oder Fokus-Verlust übernimmt den Wert, Zeile kehrt zur normalen Darstellung zurück. Editierbare Felder: Terminal-ID, Gesamt-Betrag, Anzahl und Betrag je Zahlungsart. "Übernehmen" gibt korrigiertes BelegScanErgebnis zurück. Version 0.11.0+278. Dateien: beleg_scan_gegenpruef_dialog.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 277a5: Sub-Kachel-Header-Titel zeigt „In Arbeit …" während KI-Scan läuft (_scanBelegIndex == i). Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 277a4: EC-Kachel Betrag-Vergleich + Button-Rename. Bugfix: _baueZahlungsartenTabelle verglich Kartensumme bisher mit der Summe ALLER Belege (.fold); neues State-Feld _ecZahlungsartenBelegIndex merkt, welcher Beleg die Zahlungsarten gehören (wird in _starteEcBelegScan gesetzt, in _loescheKartenDaten auf 0 zurückgesetzt, in _speichereEntwurf/_ladeEntwurf persistiert). Vergleich jetzt: _ecBelegeCent[_ecZahlungsartenBelegIndex] statt fold-Summe; Warnung erscheint nur noch wenn ecGesamtCent > 0 (kein Falsch-Alarm bei leerem Beleg). Rename: Zahlungsarten-Button „Belegdaten manuell bearbeiten" → „Umsätze manuell bearbeiten"; Metadaten-Button → „Metadaten manuell bearbeiten". Version 0.10.1+277a4. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 277a3: EC-Kachel Sub-Kacheln — Fixes & UX Runde 2. Leere Sub-Kachel zeigt nur Hinweistext (kein Zahlungsarten/Metadaten-Datenüberlauf). Kamera-Icon in Sub-Kachel-Header: Kino-Rot wenn leer, ausgegraut wenn Daten vorhanden. „manuell eingeben"-Link im äußeren Kachel-Header während Scan ausgeblendet (!_scanLaeuft). Sub-Kachel Edit-Modus entfernt — TID/Betrag immer als Text (Read-Darstellung). Neue Sub-Kachel erscheint oben (umgekehrte Render-Reihenfolge). Beim Hinzufügen eines Belegs werden alle Sub-Kacheln geschlossen. Metadaten-Block: „manuell bearbeiten"-Link jetzt in Titelzeile rechts neben „Scan-Metadaten". Umbenennung: „manuell editieren" → „Belegdaten manuell bearbeiten" (Zahlungsarten + Metadaten). _baueMetadatenEditButton() entfernt (inlined). Kamera-Bug nach Reload: kein Code-Fehler gefunden; wahrscheinlich UX (1-Beleg-Modus: Kamera liegt im Body, erst nach Aufklappen sichtbar). Version 0.10.1+277a3. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 277a2: EC-Kachel Sub-Kacheln — Fixes + Zahlungsarten + UX. Kamera-Icon in Sub-Kachel-Header: gefüllt (Icons.camera_alt) + Kino-Rot statt Outline; Camera-Button aus Edit-Body entfernt (nur noch im Header). Papierkorb in Sub-Kachel-Header erst sichtbar wenn Beleg Daten hat (_ecBelegeCent[i]>0 || _ecBelegLabels[i].isNotEmpty). Erster Beleg startet nun korrekt im Read-Modus wenn bereits Daten vorhanden: _ecBelegHinzufuegen setzt vorherigen Beleg auf false wenn Daten vorhanden. TextButton umbenannt: „Felder bearbeiten" → „Beleg-Daten manuell bearbeiten". Neuer „Fertig."-Button im Edit-Body (schaltet in Read-Modus zurück, sichtbar wenn Beleg Daten hat). In jeder Sub-Kachel (Read + Edit Body) werden Zahlungsarten (_baueZahlungsartenTabelle) und Scan-Metadaten (_baueMetadatenBlock) angezeigt. Äußerer Kacheltitel: „x Beleg(e) / xx,xx €" statt nur Summe. „Weiteren Beleg hinzufügen" auch unterhalb zugeklappter EC-Kachel sichtbar (klappt Kachel auf + fügt Beleg hinzu). Version 0.10.1+277a2. Dateien: tagesabschluss_schritt2_seite.dart, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 277a: EC-Kachel Redesign — Modus-Logik 1-Beleg vs. 2+-Belege. 1-Beleg: flaches Layout (TID-Feld + Betrag + Metadaten + Zahlungsarten direkt in der Kachel, keine Sub-Kachel). 2+-Belege: Sub-Kacheln mit neuem Edit/Read-Modus (_ecUnterkachelEditModus): Read-Body zeigt TID + Betrag als Text + „Felder bearbeiten"; Edit-Body zeigt kleinen Kamera-Button + TID-TextField + Betrag-Input. Default bei Hinzufügen: Edit-Modus (true); nach Scan: Read-Modus (false). Papierkorb im äußeren Header: `if (hatEcBelege)` statt `if (_scanHatStattgefunden && aufgeklappt)` → ruft _loescheKartenDaten auf; Papierkorb in Sub-Kacheln immer sichtbar (length>1 Check entfällt). Gesamtsumme im äußeren Header: `if (hatEcBelege)` auch im aufgeklappten Zustand. _baueZahlungsartenTabelle nur noch im 1-Beleg-Modus. Version 0.10.1+277a. Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 277: EC-Kachel Unterkacheln pro Beleg. Jeder EC-Beleg wird als klappbare Sub-Card (Unterkachel) dargestellt mit eigenem Header (TID-Label + Betrag + Scan-Button + Löschen-Button + Auf-/Zuklapp-Pfeil); Sub-Card-Body enthält Terminal-ID- und Betrag-Felder. „Weiteren Beleg hinzufügen" klappt letzte Sub-Card zu und fügt neue aufgeklappt an. Äußerer Kamera-Button nur noch sichtbar wenn noch kein Beleg existiert. Scan schreibt in korrekten Beleg-Index statt immer in Index 0. `_scanLaeuft` durch `_scanBelegIndex: int?` + Getter ersetzt; Spinner pro Sub-Card-Button nur beim aktiven Scan. Validierung klappt Sub-Card 0 vor Pflichtfeldprüfung auf. Version 0.10.0+277. Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 276: EC-Kachel: Gesamtsumme rechts statt Kamera-Icon wenn zugeklappt + Belege vorhanden; Kamera-Button bleibt bei aufgeklappter Kachel oder ohne Belege sichtbar; „Weiteren Beleg hinzufügen"-TextButton erscheint erst nach dem ersten erfassten Beleg. Version 0.9.13+276. Dateien: tagesabschluss_schritt2_seite.dart, pubspec.yaml, startmenue_seite.dart, kinoauswahl_seite.dart.

- Run 275a10: „in Arbeit …"-Text im EC-Kachel-Header während Scan (_scanLaeuft); „unbekannt" im Prüf-Popup orange + kursiv; fester Hinweistext statt KI-Freitext wenn hinweis != null: „Die Kartenbeträge summieren sich nicht zum Gesamtbetrag – bitte nach Übernehmen prüfen."; _istZeileImplausibel: nach Scan sollen sichtbare leere Zeilen als implausibel gelten (_scanHatStattgefunden && !nichtImScan && beide null → true). Dateien: beleg_scan_gegenpruef_dialog.dart, tagesabschluss_schritt2_seite.dart.

- Run 275a6: Prüf-Popup als StatefulWidget mit Scroll-Indikator (↓-Pfeil wenn Inhalt scrollbar); zeile.reset() vor _preFillZahlungsartenFromScan (Bug: alte Werte blieben nach neuem Scan); _istZeileImplausibel vereinfacht (nichtPlausibel-Flag entfernt, nur noch strukturelle Prüfung: ein Feld leer, Anzahl = 0); Warnungen in Kartenarten-Tabelle werden unterdrückt wenn eine Zeile inkonsistent ist (irgendEineZeileInkonsistent); alle Warnfarben auf orange vereinheitlicht. Dateien: beleg_scan_gegenpruef_dialog.dart, tagesabschluss_schritt2_seite.dart.

- Run 275a5: Prüf-Popup vereinfacht (Edit-Modus entfernt, rein Anzeige, „Übernehmen" immer aktiv) + Tipp-Text mit fettem „Übernehmen"; EC-Kachel startet zugeklappt, öffnet nach Scan automatisch; Bug-Fix _istZeileImplausibel (leere Zeile = erlaubt); kein Datenlöschen beim Foto-Tippen mehr; „manuell eingeben"-Link aus Expanded herausgelöst, rechtsbündig vor Foto-Icon; Warnungen in Kartenarten-Tabelle erst nach Fokus-Verlust (FocusNodes in _ZahlungsartZeile). Version 0.9.12 · r275a5. Dateien: beleg_scan_gegenpruef_dialog.dart, tagesabschluss_schritt2_seite.dart.

- Run 275: EC-Kachel Layout & Terminal-ID. Scan-Metadaten-Block (Datum/Uhrzeit/Beleg-Nr.) kompakter (Zeilenabstand 4→2, Containerpadding 10→8); redundante read-only "Terminal-ID"-Zeile im Metadaten-Block entfernt; Kartenarten-Tabelle luftiger (Zeilenabstand 6→14, Eingabefeld-Innenabstand vertikal 5→10, Divider vor "Gesamt Karten" 10→18). EC-Beleg-Feld "Bezeichnung (optional)" → "Terminal-ID" umbenannt und zu Pflichtfeld für den ersten EC-Beleg (analog zum Betrags-Pflichtfeld); leeres Feld zeigt "Terminal-ID eingeben"; _pflichtfeldFehlertext um optionalen fehlertext-Parameter erweitert; bei BelegScan wird die erkannte Terminal-ID jetzt automatisch in dieses Feld eingetragen (vorher nur im read-only Metadaten-Block angezeigt); "Scan-Daten löschen" leert das Feld wieder mit. Version 0.9.12 · r275.

- Run 274f4: Kartenarten-Tabelle zeigt nach einem Scan nur noch die auf dem Beleg gefundenen Kartenarten; nicht gefundene werden ausgeblendet statt leer angezeigt; neues Feld _ZahlungsartZeile.nichtImScan; "+ Kartenart"-Buttonreihe unterhalb der Tabelle erlaubt das Wieder-Einblenden einzelner ausgeblendeter Kartenarten zum manuellen Nachtragen; vor einem Scan weiterhin alle Kartenarten sichtbar; r274f4.

- Run 274l: TODO.md grundlegend überarbeitet (Roadmap mit Run-Nummern 275–292, neue Blöcke „Blockiert – wartet auf IT" und „Flurbocash API-Integration"); neue Doku .dev/KI stuff/ (EXTERNAL_API_Schauburg.md/_de.md, kassenabrechnung-flurbocash-integration.html); .dev/kassenabrechnung-konzept-belegscan.html nach .dev/verkauf/ verschoben; config/kartenzahlungsanbieter.txt befüllt (girocard, lastschrift, mastercard, visa, maestro, vpay); config/terminal_ids.json um Hinweis-Kommentar ergänzt; generierte Plugin-Dateien (ios/macos/windows) durch flutter pub get aktualisiert; r274l.

- Run 274k: config/terminal_ids.json befüllt – Terminal-IDs je Standort (AT, SB, CO, GO je 1, BT 2), Werte als Platzhalter "XXXX" bis Yannick die echten TIDs liefert (TODO: „Registrierte TIDs pro Standort"); r274k.

- Run 274fc: Architektur-Refactor Zahlungsarten-Tabelle: 6 Parallel-Arrays (_zahlungsartenListe, _zahlungsartAnzahlController, _zahlungsartBetragController, _zahlungsartAnzahlWerte, _zahlungsartBetragCentWerte, _zahlungsartNichtPlausibel) ersetzt durch eine Liste von _ZahlungsartZeile-Objekten (name, anzahlController, betragController, anzahlWert, betragCentWert, nichtPlausibel, jeweils mit dispose()/reset()); betrifft initState, dispose, _ladeEntwurf, _speichereEntwurf, alle Reset-Stellen, _sortiereZahlungsartenNachBeleg, _preFillZahlungsartenFromScan, _baueZahlungsartenListe, _baueKartenartenZeile, _baueZahlungsartenTabelle; keine Verhaltens- oder UI-Änderung; r274fc.

- Run 274fb: Substring-Matching für Kartenanbieter-Erkennung: neue Hilfsmethode _matchKartenart prüft in beide Richtungen (belegArt.contains(configName) || configName.contains(belegArt), case-insensitiv); ersetzt exakten Stringvergleich in _sortiereZahlungsartenNachBeleg und _preFillZahlungsartenFromScan (inkl. Original-Scan-Prüfung); r274fb.

- Run 274f: Nach Scan-Bestätigung ("Übernehmen"): Kartenarten-Liste wird nach Beleg-Reihenfolge umsortiert – vom AI erkannte Zahlungsarten stehen oben (in Reihenfolge wie auf dem Beleg), alle anderen dahinter; neue Methode _sortiereZahlungsartenNachBeleg; alle 6 Parallel-Arrays werden synchron umsortiert; r274f.

- Run 274h: EC-Kachel-Header: Kamera-Button rund + rot (AppFarben.appBarRot, weißes Icon); Papierkorb-Icon rot; Papierkorb nur sichtbar wenn Kachel aufgeklappt; zugeklappter Titel zeigt Gesamtsumme aller EC-Belege in Rot; r274h.

- Run 274e4: Eingabefelder mit sichtbarem OutlineInputBorder (statt InputBorder.none); Felder Uhrzeit, Beleg-Nr. von/bis erscheinen nicht mehr im Manuell-Modus (kein zeigeInManuell); _hatUnleserlicheFelder nur noch terminalId, gesamtBetragCent, zahlungsarten.betragCent; nochmal-Button: Kamera-Icon jetzt hinter dem Text; r274e4.

- Run 274e3: CLAUDE.md: kinoauswahl_seite.dart in Versionierung ergänzt; beide Versionsstrings r274e3; Zeilenumbruch nach "dunkel" im Kein-Beleg-Dialog entfernt; Dialog: "Bestätigen" → "Übernehmen"; gelbe Box zeigt immer wenn Felder fehlen (auch ohne AI-hinweis); Null-Felder orange statt grau (Terminal-ID, Zahlungsart-Beträge, Gesamt); Betrag-Eingabe in Cent (int, kein Euro-Format); Hint-Text "z. B. 1490"; keyboard-aware maxHeight in ConstrainedBox (scrollt zu fokussiertem Feld); _parseCentEingabe statt _parseEuroToCent; r274e3.

- Run 274e2: Snackbar-Filter in _starteEcBelegScan: technischer Text wird nie angezeigt; Netz-Fehler bleibt spezifisch, alle anderen Scan-Fehler → "Scan nicht lesbar – bitte erneut versuchen (z.B. unscharf, zu dunkel oder kein Beleg)"; Kein-Terminal-Beleg-Dialog: "zu dunkel" ergänzt; Dialog-TextFields: inline statt ganzzeilig (UnderlineInputBorder, InputBorder.none, scrollPadding 200), Betrag-Felder in Zahlungsart- und Gesamt-Zeile jetzt direkt in der Spalte statt darunter; r274e2.

- Run 274e: BelegScanService: Prompt-Einstieg mit explizitem JSON-only-Gebot; hinweis nur noch bei rechnerischer Summen-Abweichung (keine visuellen Einschätzungen); parse-Fehler: Nicht-JSON-Antwort (kein '{'-Start) → sprechende BelegScanException statt technischer FormatException; alle anderen Catch-Zweige auf nutzerfreundlichen Text vereinheitlicht; r274e.

- Run 274d: Kein-Terminal-Beleg-Dialog zeigt fixen Text statt AI-hinweis; AI-Prompt: hinweis nur bei echter Summen-Abweichung oder abgeschnittenem Beleg (max. 8 Wörter, keine Zahlen, kein Loben was stimmt); Terminal-ID immer im Prüf-Popup sichtbar (erforderlich:true), bei leer → "nicht vorhanden/unleserlich" als Fallback-String (auch im JSON); r274d.

- Run 274c: Kein-Terminal-Beleg-Erkennung: AI-Prompt erweitert mit kein_terminal_beleg-Flag; bei positivem Flag einfacher Dialog ("Kein Terminal-Beleg") mit "nochmal"-Button statt Vollprüfung; BelegScanErgebnis.keinTerminalBeleg-Feld; null-Felder im Prüf-Popup werden ausgeblendet (statt "unleserlich"); gleiches Verhalten in _baueMetadatenInfoZeile (EC-Kachel); ApiUploadService: null-Metadaten als "nicht vorhanden" übermitteln wenn Scan stattgefunden; r274c.

- Run 274b: Löschen-Button löscht jetzt auch EC-Betrag[0] (ergibt Sinn nach Fehlscan); Dialog-Button "Korrigieren" umbenannt in "nochmal" mit Kamera-Icon.

- Run 274a: Persistenz von Kartenarten-Tabelle und Scan-Metadaten in _speichereEntwurf/_ladeEntwurf (Hive); initState: zahlungsarten-Laden vor _ladeEntwurf gekettet; Anzahl-Summe in Gesamt-Zeile der Kartenarten-Tabelle; Löschen-Button (delete_sweep) im EC-Kachel-Header; AppBar-Clear + Dev-Alles-leeren setzen Kartenarten zurück; Scroll-Indikator (Pfeil nach unten) wenn EC-Kachel über Viewport hinausragt; Dialog: „Korrigieren" löst neue Kamera-Aufnahme aus (do-while-Loop in _starteEcBelegScan); Gelbe Box nur bei unleserlichen Feldern oder Betrag-Fehler; „Manuell eintragen (optional)" TextButton klappt Eingabefelder auf; r274a.

- Run 274: ZahlungsartenConfigService + config/zahlungsarten.txt (girocard, SEPA Lastschrift, Mastercard, Visa); BelegScanGegenpruefDialog: Buttons auf „Korrigieren" (kachelOeffnen:true) + „Bestätigen" (kachelOeffnen:false), ✕ im Header, BelegScanDialogErgebnis als Rückgabewert; TagesabschlussFinal: 5 neue nullable Felder (terminalId, belegNrVon, belegNrBis, ecUhrzeit, zahlungsartenAufschluesselung) mit toJson/fromJson; Chain Finalisieren­Eingabe→Usecase→Schritt3Argumente aktualisiert; EC-Belege-Kachel in Schritt2 kollapsierbar mit Scan-Metadaten-Block (3a) und Kartenarten-Tabelle (3b); _starteEcBelegScan füllt EC-Gesamtbetrag, Metadata und Kartenarten-Felder; ApiUploadService exportiert neue Felder; Version 0.9.11 · r274.

- Run 273: Gegenprüf-Popup nach erfolgreichem BelegScan; BelegScanGegenpruefDialog zeigt Terminal-ID, Datum, Uhrzeit, Beleg-Nr. von/bis, Zahlungsarten mit Betrag, Gesamtbetrag; null-Felder (abrechnungsrelevant) als „unleserlich" mit Pflicht-Eingabefeld; Bestätigen-Button deaktiviert bis alle Pflichtfelder ausgefüllt; Plausibilitäts-Warnung (rot) bei istPlausibel==false; KI-Hinweis-Box (gelb) bei hinweis!=null; ZahlungsartErgebnis.betragCent auf int? umgestellt.

- Run 272: BelegScanService auf Cloudflare Worker als Proxy umgestellt (kartenzahlungsbelegscan.pacodemant.workers.dev); x-api-key- und anthropic-version-Header entfernt; SharedPreferences-API-Key-Prüfung entfernt; Version auf 0.9.10.

- Run 271: Kamera-Button in der EC-Belege-Kachel von Schritt 2; ruft BelegScanService.scan() auf und gibt Ergebnis per debugPrint aus; _scanLaeuft-State mit CircularProgressIndicator und deaktiviertem Button während des Scans; Version auf 0.9.9.

