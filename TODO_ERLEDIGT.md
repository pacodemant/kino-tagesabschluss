# TODO-ARCHIV — kino_bar_app (erledigte Punkte)

Ausgelagert aus TODO.md (Run 323). Gleiche Abschnittsstruktur wie
TODO.md, aber nur erledigte ([x]) Punkte mit ihrer Begründung/Historie.
Bei Bedarf hier weiter ergänzen, wenn Punkte in TODO.md abgehakt werden.

---

## 🔴 Blockiert — wartet auf IT (Yannick)

- [x] **Mehrere Kassenschnitte gleicher TID — Datenverlust bei FC**
      WARTEND auf `.dev/flurbocash stuff/fragen_yannick.md` 2.1
      (dringend). Paco sah am 27.08.2026 im FC-Dashboard bei mehreren
      EC-Belegen gleicher TID nur einen Beleg; Yannick antwortete:
      "Pro TID und Settlement kann es nur einen Kassenschnitt geben."
      Die App schickt seit Run 399a3 trotzdem je Beleg einen eigenen
      `terminals[]`-Eintrag (`ApiUploadService._terminalsListe()`,
      Gruppierung nach `belegIndex`) — FC behält dann vermutlich nur
      den letzten, die Beträge der übrigen fehlen. Vorab selbst in der
      Sandbox prüfen (zwei Belege gleicher TID senden, im
      FC-Webinterface nachsehen). Falls bestätigt: wieder pro TID
      summieren; offen ist, wie mehrere Fotos derselben TID mitgehen.
      ERLEDIGT ohne Code-Änderung (Run 508): Yannick, Termin 14.10.:
      "ignorieren, kommt zu selten vor" (fragen_yannick.md 2.1). App
      schickt weiter je Beleg einen eigenen terminals[]-Eintrag.

- [x] **Registrierte TIDs pro Standort** Welche Terminal-IDs sind in
      Flurbocash für welchen Standort hinterlegt?
      Beantwortet (Mails Yannick 26.08., 02.10. und 08.10.2026): neue
      TIDs aller fünf Standorte bestätigt, GO in Run 485 eingetragen.
      Alte TIDs bleiben bis zum stabilen Betrieb an allen Standorten in
      config/terminal_ids.json (Paco, 14.10.2026).
      *(Run 485d)*

- [x] **Konfiguration der Geräte** Wer richtet die Smartphones ein — IT
      oder MA? Wer pflegt Änderungen (neuer API-Key, neue TID)?
      Beantwortet (fragen_yannick.md 1.5/1.6): Paco richtet die Geräte
      initial ein, Änderungen direkt am Gerät vor Ort, nicht zentral.
      War in TODO.md nur noch nicht ausgetragen. *(Run 485d)*

- [x] **location_id pro Standort** Welche interne Flurbocash-ID hat jeder Standort?
      (Schauburg, Gondel, Atlantis, Cinema Ostertor, Bar Tabak)
      Teilweise beantwortet (Mail Yannick, 2026-07-12): Schauburg = 1,
      Atlantis = 3, Bar Tabak = 4. Gondel/Cinema Ostertor noch offen —
      laut Plan aber erst relevant, wenn SB vollständig läuft.

- [x] **X-API-Key** Tatsächlicher Schlüssel — ein Key für alle oder je einer
      pro Standort, nach Yannicks Ermessen.
      Beantwortet (Mail Yannick, 2026-07-12): je ein eigener Key pro
      Standort, kein gemeinsamer Key für alle. Die konkreten Key-Werte
      stehen NICHT hier, sondern nur in den App-Einstellungen pro Kino.

- [x] **CORS-Header** Server muss `Access-Control-Allow-Origin: *` senden.
      Bereits konfiguriert?
      Erledigt (Stand 2026-07-14): Yannick hat X-API-Key zu
      access-control-allow-headers ergänzt ("x-api-keys sind nun
      erlaubt"). Erster echter Live-Test für Schauburg (location_id 1)
      erfolgreich — Tagesbericht kam im Flurbocash-Dashboard korrekt
      an (Bargeld + EC-Kartenaufschlüsselung stimmen exakt mit der
      App-Eingabe überein).

- [x] **Testumgebung** Gibt es eine Staging-Instanz von Flurbocash?
      Ja: Sandbox unter https://sandbox.flurbocash.c137-prime.de:666
      (Stand 2026-07-12, wird aktuell für alle Tests genutzt).

---

## 🟠 Sendestatus & Belegfotos (Analyse Handnotizen, Run 493d)

- [x] **Rotes Icon schon während des Sendens** (Notiz 1) BESTEHT.
      `_doApiUpload()` setzt zu Beginn `_uploadVersucht = true`; der
      Getter `_sendenNichtBestaetigt` (= versucht und noch nicht
      gesendet) ist damit während des laufenden Uploads wahr → Icon
      `Icons.error` rot (tagesabschluss_schritt3_seite.dart, Icon im
      Senden-Button). Gewünscht: während des Sendens ein
      Fortschritts-Kreis (Vorbild: verlauf_detail_seite.dart hat das
      schon, "Wird gesendet..."), rot erst bei Fehlschlag. Fix klein:
      Bedingung um `!_apiUploadLaeuft` ergänzen + Kreis anzeigen.
      ERLEDIGT (Run 512): Ladekreis + "Wird gesendet..." im Button,
      rot erst nach Fehlschlag (Getter ohne _apiUploadLaeuft). Widget-Test.

- [x] **Kommentar nach dem Senden ändern → keine Korrektur möglich**
      (Notiz 9) BESTEHT, Teilaspekt. Wird nach erfolgreichem Senden
      auf derselben Schritt-3-Seite noch der Kommentar geändert (geht
      als `note` an FC), bleibt `_apiUploadErledigt` true: Button zeigt
      weiter "Abrechnung an Büro senden" + grünen Haken, Antippen
      zeigt "Du hast die Abrechnung bereits gesendet." — die Korrektur
      geht nicht raus (per Widget-Test bestätigt). Ursache: der
      Signatur-Vergleich läuft nur beim Öffnen der Seite, nicht nach
      Änderungen auf der Seite. Hinweis: Änderungen an Werten, die FC
      gar nicht bekommt (Kino-/Bistro-SOLL, Ausgaben, Differenz im
      Anfangsbestand), führen bewusst zu "bereits gesendet" (Run 482)
      — evtl. war das Pacos Beobachtung; Paco erinnert sich nicht mehr
      (2026-10-23), der Kommentar-Fall bleibt trotzdem ein echter Bug.
      Zusätzlich wird nach einem verlorenen Sende-Merker (erster Punkt
      oben) fälschlich "Korrektur an Büro senden" angeboten.
      ERLEDIGT (Run 512): Vergleich mit der zuletzt gesendeten Signatur
      bei jeder Kommentar-Änderung (_gleicheMitGesendetemAb), Button wird
      "Korrektur an Büro senden", Erinnerung beim Weitergehen zu Schritt 4.
      Widget-Test. Der Teil "verlorener Sende-Merker" gehört zum Punkt
      "Gesendet-Status aus einer Quelle" und bleibt dort offen.



- [x] **Sende-Signatur enthält Belegfotos in voller Auflösung →
      Speicher voll → Gesendet-Status geht verloren** (Notiz 8/12)
      BESTEHT. `_sendeSignatur()` (tagesabschluss_schritt3_seite.dart)
      ist `settlementsBody()` ohne `sent_at` — inklusive
      `receipt_photo` (unkomprimiert, `ImagePicker().pickImage()` ohne
      `maxWidth`/`imageQuality`). Sie wird per SharedPreferences als
      `sende_bestaetigung_<kinoId>` gespeichert, im Browser also im
      localStorage (ca. 5 MB je Origin). Bei 1–3 Handyfotos (je
      mehrere MB Base64) ist das voll — genau der QuotaExceededError
      vom 16.09. (`flutter.sende_bestaetigung_kino_01`). Run 450 hat
      den Fehler nur abgefangen, nicht die Ursache behoben.
      Folge in `_speichereLokalenSendeMerker()`: der erste Schreib-
      vorgang wirft, alle folgenden laufen nicht mehr — kein
      Sendedatum (Startseite ohne grünen Haken), kein `gesendetAm` im
      Verlauf ("Nicht gesendet"-Badge), roter Merker aus einem
      früheren Fehlversuch wird nicht gelöscht (Startseite rot), nach
      erneutem Öffnen von Schritt 3 grau + "Korrektur an Büro senden".
      Im Moment des Sendens sieht die MA trotzdem "Abrechnung
      gesendet" (Status nur im Arbeitsspeicher). Erklärt auch den
      Eindruck "iOS und Android verhalten sich unterschiedlich":
      Fotogröße hängt von der Kamera ab, Speichergrenze vom Browser —
      plattformabhängigen Code gibt es in der Statuslogik nicht
      (einziges kIsWeb: main.dart:42).
      Lösungsidee: Signatur ohne Fotos bilden und Fotos beim Aufnehmen
      verkleinern (siehe Punkt "Langsamer Seitenwechsel" unten).
      ENTSCHIEDEN (Paco, 2026-10-23): Belegfoto muss NICHT in die
      Signatur einfließen. Offen: ob die Signatur überhaupt noch
      gebraucht wird, seit FC per settlement_number überschreibt —
      Einschätzung siehe Bericht Run 493d2: Schutz vor Doppel-
      Abrechnung übernimmt jetzt die settlement_number, übrig bleibt
      nur die Anzeige "seit dem Senden geändert → Korrektur nötig";
      dafür reicht ein kleiner Vergleichswert ohne Fotos.
      ENTSCHIEDEN (Paco, 2026-10-25): Variante B — Signatur durch einen
      kurzen Vergleichswert (Fingerabdruck) der an FC gehenden Zahlen +
      Kommentar ersetzen, ohne Fotos. Die Erinnerung "geändert →
      Korrektur senden" bleibt. Nächster Fix-Run (geplant Run 495),
      zusammen mit dem Verkleinern der Fotos beim Aufnehmen.
      ERLEDIGT (Run 495): ApiUploadService.sendeSignatur() = settlements-
      Body ohne sent_at und ohne receipt_photo/receipt_media_type (kein
      Hash, keine neue Dependency); Fotos zusätzlich bei der Aufnahme
      verkleinert. Altes Signaturformat wird bewusst nicht mitgeprüft
      (Paco): am Update-Tag kann ein bereits gesendeter Tag beim
      erneuten Öffnen von Schritt 3 einmalig "Korrektur" anbieten,
      harmlos dank settlement_number. Unit-Tests in
      api_upload_service_test.dart. *(Run 495)*

---

## 🟠 Audit Run 494: versteckte Problemstellen (2026-10-25)

### A — Sensible Daten im öffentlichen Repo

- [x] **A1 HOCH: Belegscan-Worker frei benutzbar?** Die Worker-Adresse
      (kartenzahlungsbelegscan…workers.dev) steht in der Git-Historie
      (Runs 313i–334, Code-Fallback vor Run 334). Die App schickt an
      den Worker keinen Schlüssel (beleg_scan_service.dart, nur
      content-type). Prüft der Worker selbst nichts, kann jeder, der
      die Adresse findet, über ihn Claude-Anfragen auf Pacos
      Anthropic-Konto stellen. Nicht verifiziert (Worker-Code liegt
      nicht im Repo, nichts an den Worker gesendet). Wichtig: Eine
      Web-App ohne eigenen Server kann kein Geheimnis verbergen — ein
      Schlüssel in der App wäre ebenfalls öffentlich. Sofort ohne
      Code möglich: Ausgabenlimit im Anthropic-Konto setzen,
      Rate-Limit + Herkunftsprüfung (Origin) im Worker, ggf. Worker
      unter neuem Namen anlegen.
      Stand Run 516: Scan geht mit Key direkt an Anthropic, Worker nur
      noch Übergang. Erledigt, sobald alle aktiven Handys einen Key
      haben und Paco den Worker bei Cloudflare gelöscht hat. Danach
      Worker-Weg und Feld "Service-URL" aus dem Code entfernen.
      Stand Run 520: Code-Teil erledigt (Worker-Weg und Feld entfernt,
      beide Handys haben den Key). Offen nur noch: Paco löscht den
      Worker bei Cloudflare, dann diesen Punkt nach TODO_ERLEDIGT.md.
      ERLEDIGT (abgeglichen Run 524f): Paco hat den Worker am 3.12.
      bei Cloudflare gelöscht; Belegscan danach getestet, läuft direkt
      mit Anthropic-Key.

- [x] **A3 MITTEL: Admin-PIN im Code** `1929` fest in
      einstellungen_seite.dart:436 und in CHANGELOG.md,
      PROJECT_CONTEXT.md, TODO_ERLEDIGT.md — öffentlich und in der
      ausgelieferten Web-App lesbar. Eine PIN ohne Server ist nur
      Schutz gegen versehentliches Bedienen, nie echte Sicherheit.
      Paco-Idee (2026-10-25): Start-PIN im Code, beim ersten Öffnen
      Pflicht, eine eigene Geräte-PIN zu vergeben (nur lokal
      gespeichert). OFFEN: Rücksetzweg bei vergessener PIN, ohne dass
      TIDs/API-Keys verloren gehen (z. B. Generalschlüssel nur bei
      Paco).
      ERLEDIGT Run 524: PIN je Gerät (AdminPin, lokal). Start-PIN (seit
      524a 1234, damit 1929 als eigene PIN wählbar ist) steht im Code, wirkt aber nur auf einem Handy ohne eigene PIN und
      nur zum Festlegen einer eigenen PIN. "PIN vergessen?" im Dialog
      löscht PIN + alle Keys (Flurbocash aller Standorte, Belegscan);
      TIDs, URLs, Verlauf bleiben (Paco 26.11.: Keys dürfen verloren
      gehen, kein Generalschlüssel).

- [x] **G1 HOCH: Der eigentliche Sendeablauf ist ungetestet**
      `ApiUploadService.upload()` (Erstversand, Korrektur per
      settlement_number, Fallback "Abrechnung existiert nicht mehr",
      Zuordnung merken) läuft in keinem Test (2 von 33 Zeilen),
      `_ensure()`, `_settlements()`, `_pruefeStatus()` (Fehlertexte je
      HTTP-Code) gar nicht — weil `http.post/put` direkt aufgerufen
      wird. Fix: Einstieg für einen Test-HTTP-Client schaffen, dann
      Tests für alle Fälle. Sollte VOR dem Umbau des Sendestatus
      kommen.
      ERLEDIGT (Run 510): Test-Einstieg ApiUploadService.testClient,
      18 Tests in test/services/api_upload_ablauf_test.dart (Erstversand,
      Korrektur, fremde report_id, Fallback gelöschte Abrechnung, 2xx ohne
      Nummer, HTTP 400/401/403/404/500/502, kein Netz, Zeitlimit, fehlende
      URL, falsche TID, Livemodus CO/SB). Kein Fehler im Ablauf gefunden.



### D — Netzwerk ohne Zeitlimit

- [x] **D2 HOCH: App-Start hängt am Internet** main.dart wartet VOR
      `runApp()` nacheinander auf bis zu vier Abrufe von
      raw.githubusercontent.com (Getränkelisten SB/AT/CO + Wechselgeld,
      `initOnAppStart()`), bei jedem Start — auch wenn nur auf Updates
      geprüft wird — und ohne Zeitlimit
      (remote_config_service_basis.dart:118). Langsames oder hängendes
      Netz (schwaches WLAN, Captive Portal) = weißer Bildschirm bzw.
      App startet gar nicht. Fix klein: Abrufe nach dem Start im
      Hintergrund, parallel, mit Timeout.
      ERLEDIGT (Run 509), anders als geplant: Abruf ganz entfernt statt
      Timeout. Getränkeliste/Wechselgeld kommen nur noch aus der
      mitgelieferten Startliste; vor Ort eingetragene Werte haben Vorrang.

---

## 🟢 Kleine Fixes (je < 1h, direkt umsetzbar)

- [x] **Gesendet-Haken verschwindet nicht über den 5-Uhr-Knick, wenn
      App im Hintergrund bleibt** Der grüne Haken auf dem
      "Kassenabrechnung"-Button im Startmenü wird nur bei
      `initState()` und `didPopNext()` (Rückkehr von einer anderen
      Seite) neu geprüft (`_pruefeAbrechnungHeuteGesendet()` in
      startmenue_seite.dart) — es gibt keinen
      AppLifecycleState-Listener für den Fall, dass die App nur in
      den Hintergrund geschickt ("weggewischt", nicht beendet) und
      über den 5-Uhr-Knick hinweg wieder in den Vordergrund geholt
      wird, ohne dass zwischendurch navigiert wurde. Die Prüfung
      selbst berücksichtigt den logischen Tag korrekt
      (`DatumsHelper.logischesIsoDatum()`), sie wird in diesem Fall
      nur nicht erneut ausgeführt. Beobachtet von Paco: App um 10:45
      geöffnet, grüner Haken noch vom Vortag sichtbar. Nicht zu
      verwechseln mit dem bereits in Run 396a behobenen Fall (Haken
      blieb nach Löschen der heutigen Abrechnung stehen) — hier fehlt
      das erneute Prüfen beim Resume, nicht das Löschen der
      Sende-Signatur.
      ERLEDIGT Run 523 (V1a): Startmenü prüft beim Zurückholen der App
      (AppLifecycleListener onResume) neu, nur wenn es oben liegt.

- [x] **"testdaten"-Kommentar verschwindet nicht, wenn Dev-Modus wieder
      ausgeschaltet wird** (Paco-Notiz 2026-08-30, verifiziert) Aktueller
      Stand: `_wendeDevModusKommentarAn()`
      (tagesabschluss_schritt2_seite.dart:867-876) füllt das
      Kommentarfeld nur automatisch, wenn Dev-Modus AN ist und das Feld
      noch leer ist — es LÖSCHT das Feld aber nie, wenn Dev-Modus wieder
      AUS ist. Ein zuvor mit Dev-Modus erzeugter/geladener
      "testdaten HH:mm"-Kommentar (z. B. aus einem gespeicherten
      Entwurf) bleibt also stehen, auch nachdem Dev-Modus deaktiviert
      wurde — Risiko, dass er unbemerkt in eine ECHTE Abrechnung
      mitgesendet wird. Gewünscht: bei Dev-Modus AUS soll kein
      automatisch gesetzter "testdaten"-Text mehr im Feld stehen —
      MA füllt das Kommentarfeld dann bei Bedarf manuell aus. Bei der
      Umsetzung vorsichtig sein: nur automatisch gesetzten Text löschen,
      nicht einen echten, vom MA getippten Kommentar, der zufällig das
      Wort "testdaten" enthält (z. B. eigenes Feld/Flag statt reinem
      Text-Vergleich). Hängt inhaltlich mit dem Punkt "Kommentar:
      Sendezeitpunkt erst unmittelbar beim Senden ergänzen/ersetzen"
      oben zusammen (beide betreffen denselben Mechanismus) — bei
      Umsetzung zusammen betrachten, nicht als zwei unabhängige Patches.
      ERLEDIGT Run 523 (V1c): Schritt 3 entfernt bei Dev-Modus aus das
      automatische Kennzeichen (nur volles Zeitstempel-Muster, eigener
      Text bleibt) beim Öffnen und direkt vor dem Versand. Kein eigenes
      Flag nötig: das Muster mit Datum+Uhrzeit tippt niemand von Hand.

- [x] **Sonstiges-Zeilen (Schritt 1): Label-Feld breiter, Betrag-Feld
      schmaler** Betrifft `Schritt1UmschlaegeSection`
      (schritt1_umschlaege_section.dart, Abschnitt "Sonstiges
      (Umschläge u.a.)"). Das Betrag-Feld (`BetragCentEingabefeld`)
      zeigt bei Text einen "+"-Additions-Chip und einen "x"-Clear-Chip
      im Suffix, zusätzlich ein floatendes Label "Betrag €". Alle drei
      entfernen, damit das feste Betrag-Feld schmaler werden kann und
      das ohnehin schon `Expanded`-Label-Feld mehr Platz bekommt.
      `zeigeAdditionsButton` existiert bereits als Parameter (auf
      `false` setzen reicht für den "+"-Chip); für den Clear-Chip
      gibt es noch keinen Parameter — neuer optionaler Parameter
      (z. B. `zeigeClearButton`, Default `true`) nötig, damit andere
      Aufrufstellen unverändert bleiben.
      Ursprünglich betraf dieser Punkt auch `_Schritt2AusgabenZeile`
      (schritt2_kino_soll_ausgaben_section.dart) mit demselben Ziel
      (Betrag-Feld schmaler). *(Run 431)* Dort stattdessen umgekehrtes
      Problem gemeldet (Betrag-Feld bei 100er-Beträgen zu schmal) und
      behoben: "+"-Chip entfernt (mehr interner Platz für die Ziffern
      in der unveränderten Feldbreite), Abstand zum Papierkorb-Button
      verkleinert — Feldbreite selbst bewusst NICHT verändert, "x"-
      Clear-Chip bleibt. Für Ausgaben also erledigt, nicht mehr Teil
      dieses Punkts.
      *(Run 475)* ABWEICHEND erledigt: Paco hat stattdessen einheitliche
      Betragsfelder entschieden (alle 172 breit, gleiche Höhe). Label
      "Betrag €" und "+"-Chip bei Sonstiges entfernt; der "x"-Chip
      bleibt, das Feld wird NICHT schmaler (bleibt 172).

- [x] **Kupfermünzen (lose) auf kompakten Schalter umstellen** *(Run 471)*
      Die Buttons "Kupfermünzen hinzufügen/entfernen" in Schritt 1 und
      Wechselgeldprüfung sind durch den Schalter "Kupfermünzen (1, 2, 5 ct)"
      ersetzt. Aus = Zeilen weg und Werte gelöscht; Rückfrage nur, wenn
      schon Werte eingetragen sind (vorher in Schritt 1 immer, in der
      Prüfseite nie). Prüfseite speichert den Entwurf jetzt auch beim
      Ausschalten (vorher tauchten gelöschte Werte nach einem Neuladen
      wieder auf).

- [x] **Kupfer-Rollen aus der Oberfläche entfernen** *(Run 470)*
      Buttons "Kupfer-Rollen hinzufügen/entfernen" und die Zeilen 1/2/5 ct
      sind in Schritt 1 und Wechselgeldprüfung weg (kommen praktisch nie
      in die Wechselgeldkasse). Nur Oberfläche: Modell, Verlauf,
      Finalisieren und Konfiguration kennen die Kupfer-Rollen-IDs weiter,
      damit alte Abrechnungen lesbar bleiben. Alte Entwürfe mit Kupfer-
      Rollen-Werten werden beim Laden ignoriert.

- [x] **Wechselgeldentnahme in der Wechselgeldprüfung** *(Run 469)*
      Abend-Prüfung: Entnahme des heutigen Abschlusses automatisch vom
      Sollwert abgezogen (Zeile + oranger Zettel-Hinweis, nur bei
      Betrag > 0). Morgen-Prüfung: Schalter "Notiz über Wechselgeld-
      entnahme gefunden" mit manuellem Betrag, im Zähl-Entwurf
      mitgespeichert. Die App übernimmt bewusst nichts automatisch vom
      Vortag (sie kann nicht wissen, ob das Geld schon zurückliegt).

- [x] **Verlauf "Noch nicht gesendet" trotz erfolgreichem Versand**
      (Paco-Fund 2026-09-18, Runs 464/465, von Paco getestet)
      Ursache per Sende-Protokoll (Run 464) belegt: Schritt 3 nach dem
      Senden erneut öffnen legte per Auto-Save einen neuen (Anmerkung
      "testdaten") bzw. ersetzten Verlaufseintrag ohne gesendetAm an,
      obwohl die Sende-Signatur weiter passte. Fix Run 465:
      LokalerSpeicher.markiereAlsGesendetFallsSignaturPasst() markiert
      nach dem Auto-Save nach (Signatur passt + heute gesendet, mit
      gespeicherter Sendezeit, neuer Key sende_bestaetigung_zeit_<kino>).
      Abweichung/Einschränkung: die überzähligen Kopien im Testdaten-Fall
      werden weiterhin angelegt, nur korrekt als gesendet markiert.
      Das Sende-Protokoll (Run 464) bleibt als Diagnose erhalten.

- [x] **"Belege" → "Umsätze" umbenennen** (Paco-Notiz 2026-08-30)
      Betraf als reiner Text-Fix vier Stellen:
      `tagesabschluss_schritt2_seite.dart` (`schrittTitel: 'Belege'`,
      AppBar-Titel von Schritt 2), `verlauf_detail_seite.dart`
      (ExpansionTile-Titel), `kurzeinstieg_seite.dart` (Schritt-Titel +
      erklärender Text "Trage alle Belege ein: ..."),
      `schritt_auswahl_bottom_sheet_helper.dart` (`'2/4 · Belege'` im
      Schritt-Wechsel-BottomSheet, auch Doc-Kommentar). NICHT
      anfassen: alle `EC-Belege`-Vorkommen (Beleg-Scan-Feature) —
      anderer Begriff.
      *(Run 410)* Umgesetzt wie beschrieben, plus eine fünfte, im TODO
      nicht explizit gelistete Stelle mitgezogen: der HelpButton-
      Hilfetext direkt neben dem AppBar-Titel in
      tagesabschluss_schritt2_seite.dart ("Trage alle Belege ein: ...")
      — ein unveränderter Hilfetext neben dem neuen Titel "Umsätze"
      wäre inkonsistent gewesen. Bestehender Widget-Test in
      verlauf_detail_seite_test.dart (tippte auf 'Belege' zum
      Aufklappen) auf 'Umsätze' angepasst.
      Nachtrag (Run 410a): Paco fand eine weitere, im Run-410-grep
      übersehene Stelle — der Weiter-Button Schritt 1 → Schritt 2
      zeigte noch "Belege eingeben (2/4)" (String enthielt "Belege"
      nicht isoliert, sondern als Teil von "Belege eingeben (2/4)").
      Auf "Umsätze eingeben (2/4)" korrigiert.

- [x] **Kino-/Bistro-SOLL-Kachel: Info-Zeilen "Umsätze" entfernen**
      (Paco-Notiz 2026-08-30, verifiziert) In
      `schritt2_kino_soll_ausgaben_section.dart` stand am Ende der
      Kachel ein Divider gefolgt von zwei reinen Info-Zeilen "Umsätze
      gesamt (Info)" und "Umsätze abzgl. Ausgaben (Info)".
      *(Run 406)* Umgesetzt wie beschrieben: Divider + beide Rows +
      SizedBox entfernt. Die dadurch toten Werte
      gesamtUmsatzCent/gesamtNachAusgabenCent komplett durchgereicht
      entfernt (Widget-Parameter, Orchestrierungs-Ebene, Berechnung an
      der Aufrufstelle) statt totes Durchreichen stehen zu lassen.
      Neuer isolierter Widget-Test für die Section ergänzt.

- [x] **EC-Scan: Bestätigungs-SnackBar entfernen** (Paco-Notiz
      2026-08-30) In `_starteEcBelegScan()` erschien nach erfolgreichem
      Scan eine SnackBar "Scan bestätigt · Gesamt: X €" — überflüssig,
      da die EC-Kachel die übernommenen Daten direkt sichtbar anzeigt.
      *(Run 405)* Umgesetzt wie beschrieben: nur die Erfolgs-SnackBar
      entfernt, die Fehler-SnackBars (unlesbarer Scan, Netzwerkfehler)
      bleiben unverändert bestehen.

- [x] **Verlauf: "Ergebnis"-Kachel aufgeklappt anzeigen** (Paco-Notiz
      2026-08-30) `verlauf_detail_seite.dart`, ExpansionTile "Ergebnis"
      (Abschnitt 3).
      *(Run 404)* Umgesetzt wie beschrieben: `initiallyExpanded: false`
      → `true`, reiner Wertewechsel. Neuer Widget-Test ergänzt.

- [x] **Geschäftstag-Cutoff von 6 auf 5 Uhr umstellen** Yannick hat
      bestätigt: Flurbocash erwartet den logischen Geschäftstag mit
      Knick um 5 Uhr, nicht 6 Uhr wie bisher in der App.
      *(Run 403)* Umgesetzt wie beschrieben: reiner Wertewechsel
      `DatumsHelper._geschaeftstagCutoffStunde` 6 → 5. Bestehende
      Tests, die die alte Grenze bei 5:59 Uhr prüften
      (datums_helper_test.dart,
      tagesabschluss_finalisieren_usecase_test.dart), auf die neue
      Grenze (4:59 Vortag / 5:00 aktueller Tag) umgestellt statt
      entfernt. Veralteter "6-Uhr-Knick"-Kommentar in
      lokaler_speicher.dart korrigiert.

- [x] **Gesendet-Häkchen im Startmenü erscheint seit Run 401 nie mehr**
      REGRESSION durch Run 401, von Paco bestätigt (2026-08-30): das
      grüne Häkchen fehlte komplett, auch nach einem erfolgreichen
      echten Versand, weil `_pruefeAbrechnungHeuteGesendet()`
      (startmenue_seite.dart) ein `isoDatum`-Feld aus der Sende-Signatur
      las, das seit Run 401 dort nicht mehr vorkommt.
      *(Run 402)* Umgesetzt wie in der Fix-Richtung beschrieben (Option
      "separates Datum"): `LokalerSpeicher.speichereSendeBestaetigung()`
      speichert das logische Sendedatum jetzt in einem eigenen
      SharedPreferences-Key, unabhängig von Inhalt/Format der Signatur.
      `_pruefeAbrechnungHeuteGesendet()` liest dieses Feld direkt statt
      es aus der Signatur zu parsen. Geräte mit einer Signatur aus der
      Zeit vor Run 402 zeigen einmalig "nicht gesendet", bis zum
      nächsten echten Versand — bewusst in Kauf genommen, gleiches
      Verhalten wie beim Formatwechsel in Run 401. Vier neue Tests in
      lokaler_speicher_test.dart.

- [x] **Standort-Wechsel schließt offene Kino-Seite nicht** Ist man auf
      einer Kino-spezifischen Seite (z. B. Atlantis-Startseite) und
      wechselt in den Einstellungen den Standort (z. B. auf Schauburg)
      und geht dann zurück, bleibt die alte Kino-Seite (Atlantis)
      offen, statt zur neu gewählten Standort-Seite (SB) zu wechseln.
      *(Run 379)* Umgesetzt wie beschrieben: _ladeDaten() in
      startmenue_seite.dart (läuft bei initState() und didPopNext())
      leitet jetzt per pushReplacementNamed auf die StartmenueSeite des
      aktuell aktiven Standorts um, sobald der geladene Standort-Modus
      von der Kino-ID der aktuellen Seite abweicht.

- [x] **Alle SnackBars auf Orange umstellen** Aktuell uneinheitliche
      Farben je nach Kontext. Einheitlich auf Orange
      (App-Akzentfarbe) umstellen.
      *(Run 372a)* Umgesetzt wie beschrieben: alle 16 SnackBar-Aufrufe
      app-weit auf `AppFarben.fokusFarbe` (Hintergrund) +
      `AppFarben.appBarRot` (Text) vereinheitlicht — bewusst auch die
      bisher neutralen Fehler-/Rand-Meldungen (z. B. "Falscher PIN",
      "API Upload fehlgeschlagen"), nicht nur die "führenden"
      Hinweise. Grund (Paco): SnackBars wurden oft übersehen, weil sie
      zu unauffällig waren oder beim Bedienen vom Daumen verdeckt
      wurden — Sichtbarkeit geht hier vor der bisherigen Farbkonvention
      "Orange nur für den glatten Ablauf".

- [x] **Schwarze Hervorhebungen → Kino-Rot** Sämtliche schwarze Feld-Hervorhebungen auf `AppFarben.appBarRot` umstellen. *(Run 302–302d)*

- [x] **Textbutton "zuklappen"** Die Seite soll einen Textlink "alle zuklappen"
      (bzw. aufklappen) bekommen, der alle Kacheln schließt, um dem MA eine bessere Übersicht zu geben.
      *(Run 303 — umgesetzt für Schritt 1 und Wechselgeld-Prüfen-Seite)*

- [x] **"Eingabe mit Komma"-Einstellung entfernen** App-weit fest auf
      Eingabe ohne Komma (230 statt 2,30). Bereits erledigt: Die
      Einstellung (`eingabe_mit_komma`) wurde in Run 317 vollständig
      entfernt — kein Vorkommen mehr im Code, `mitKomma` ist überall
      fest auf `false`. *(geprüft Run 319b)*

- [x] **Admin-Bereich entsperrt zu lange** `_devAufgeklappt` in
      `einstellungen_seite.dart` war als `static` deklariert statt
      als normales State-Feld — Verwaltungsbereich blieb für die
      gesamte App-Sitzung entsperrt, auch nach Verlassen und
      erneutem Aufrufen der Einstellungsseite. Fix: `static`
      entfernt (normales Instanzfeld) — PIN wird bei jedem erneuten
      Öffnen der Seite wieder verlangt. Offen bleibt der Edge-Case
      "Seite bleibt im Hintergrund geöffnet, MA wechselt kurz die
      App" (State wird dabei nicht disposed, PIN bliebe entsperrt) —
      bewusst zurückgestellt, Praxis-Relevanz unklar. *(Run 320)*

- [x] **Pfeiltasten der iOS-Tastaturleiste navigieren nicht** Die
      Werkzeugleiste über der Zifferntastatur (▲▼ + Haken) ist native
      iOS-Safari-Chrome, kein App-Bestandteil. Der Haken ist die
      App-eigene "Weiter"-Aktion (`TextInputAction.next` +
      `FeldNavigationHelper`, seit Run 323/323a korrekt). Die
      Pfeiltasten sind Safaris eigene Vor-/Zurück-Navigation zwischen
      Formularfeldern und laufen ins Leere: Flutter Web nutzt ohne
      `AutofillGroup` (hier nicht verwendet) ein einziges verstecktes
      HTML-Inputfeld für alle Felder — der Browser sieht dadurch kein
      "nächstes Feld" im DOM. Nur mit größerer Architekturänderung
      behebbar (echte Einzel-Inputs je Feld). Kein Blocker: Zielplattform
      ist durchgängig Android, diese iOS-Safari-spezifische Leiste tritt
      dort in dieser Form i. d. R. nicht auf. *(dokumentiert Run 323b)*

- [x] **Kein Screen-Flip** App soll beim Drehen des Smartphones
      hochkant bleiben. Die Manifest-/SystemChrome-Sperre (siehe
      `main.dart`, `web/manifest.json`) wird von iOS/Safari
      unzuverlässig umgesetzt (bestätigt fehlerhaft, Run 319b) — auf
      der eigentlichen Zielplattform (vorkonfigurierte Android-Geräte)
      tritt das Problem laut Paco-Test aber nicht auf. Da iOS nur
      Pacos private Testumgebung ist, gilt der Punkt auf der
      Zielplattform als erledigt. *(Run 357)*

- [x] **Kartensumme ↔ EC-Gesamtbetrag nach manuellem Nachtrag** Seit
      Run 274f4 gibt es in der Kartenarten-Tabelle einen "+
      Kartenart"-Button zum nachträglichen Einblenden nicht erkannter
      Kartenarten. Geklärt (keine Code-Änderung nötig): Der
      Warnhinweis "Kartensumme stimmt nicht mit dem eingetragenen
      EC-Gesamtbetrag überein" (`schritt2_ui_builder.dart`,
      `summePasstNicht`) reagiert bereits live auf den Vergleich und
      verschwindet automatisch, sobald ein Nachtrag beide Werte
      angleicht. Der EC-Gesamtbetrag bleibt bewusst ein unabhängig
      vom Scan eingelesener Wert statt einer berechneten Summe —
      sonst ginge die Kreuzvalidierung gegen Scan-Fehler bei
      einzelnen Kartenarten verloren. *(Run 357)*

- [x] **Sendebestätigung nach Flurbocash-Versand als Popup statt
      Snackbar** Nach erfolgreichem Versand (`_doApiUpload()` in
      tagesabschluss_schritt3_seite.dart, analog `_erneuthSenden()` in
      verlauf_detail_seite.dart) erschien die Bestätigung nur als
      SnackBar — konnte übersehen/weggewischt werden.
      *(Run 437)* Umgesetzt wie beschrieben, über den bereits
      vorhandenen `zeigeInfoDialog()`-Helfer (loeschen_dialog.dart).
      Zusätzlich, im selben Run mitgezogen (Paco-Feedback beim Testen
      von Run 436): auch der CORS-Fallback-Hinweis ("Upload gesendet —
      Empfang nicht bestätigbar") wurde auf denselben Popup-Stil
      umgestellt, mit eigenem Titel "Senden nicht sicher bestätigt"
      und erklärendem Text — war im ursprünglichen TODO-Punkt nicht
      erwähnt, aber dieselbe Übersehbarkeits-Problematik. Der echte
      Fehlschlag-Fall (Exception außerhalb CORS) bleibt bewusst
      SnackBar (bereits gut sichtbar, mit Retry-Möglichkeit direkt auf
      derselben Seite).

---

## 🟡 Mittlere Features (eigenständige Funktionsblöcke)

### BelegScan & EC-Kachel *(Phase A, Runs 275–281)*

- [x] **Scan-Metadaten in der EC-Kachel nur im Dev-Modus anzeigen**
      Der auf-/zuklappbare "Scan-Metadaten"-Block (Datum, Uhrzeit,
      Beleg-Nr. von/bis) war bisher unabhängig vom Dev-Modus immer
      sichtbar. *(Run 413)* `_baueMetadatenBlock()`
      (tagesabschluss_schritt2_seite.dart) liefert jetzt
      `SizedBox.shrink()`, solange das bereits vorhandene
      `_devModusAktiv`-Feld `false` ist — kein Eingriff in
      `Schritt2MetadatenBlock` selbst nötig.

- [x] **Prüf-Popup entfernen — Fehler direkt in der Kachel** Fragliche
      Daten werden in der Sub-Kachel direkt hervorgehoben und
      korrigierbar gemacht. *(Run 304d3/304d4 — Hervorhebung; Run 307 —
      Popup selbst entfernt. Das "Fertig-Button ausgegraut"-Verhalten
      bleibt offen, siehe "Fertig-Button-Gate" unten.)* Hinweis: Seit
      Run 318 gibt es ein neues, anders motiviertes Prüf-Popup
      (Bestätigung vor der Übernahme, nicht Fehlerprüfung) — kein
      Widerspruch zu diesem abgehakten Punkt, siehe CHANGELOG Run 318.

- [x] **Fertig-Button-Gate** Fertig-Button bleibt ausgegraut solange ein Datenfeld
      leer oder nicht korrekt ist. Tap auf ausgegrauten Button: Hinweis
      "Daten noch nicht vollständig — bitte korrigieren." — Variante: Button
      ausgrauen entfiel, da der "Weiter"-Button bereits reaktiv auf leere
      Pflichtfelder prüft. Stattdessen echte Lücke geschlossen: die
      Pflichtfeld-Prüfung lief bisher nur für den ersten EC-Beleg
      (`.first`); im Mehrbeleg-Modus wurden TID/Gesamt-Betrag weiterer
      Belege vor "Weiter" gar nicht geprüft. `_pruefePflichtfelderVorSchritt3()`
      prüft jetzt alle vorhandenen EC-Belege. *(Run 313e)*

- [x] **Plausibilitätsprüfung deaktivierbar** Nicht mehr nötig — die Prüfung
      (Kartensumme = Gesamtbetrag laut Beleg) ist bereits nur ein weicher
      Hinweis, kein Blocker (seit Run 304d4). Eine Deaktivierung hätte nur
      kosmetischen Effekt. Aktiv gelassen, da sie verhindert, dass eine
      falsche Kartenaufschlüsselung unbemerkt an Flurbocash geht.

- [x] **Belegscan Metadaten** zuklappbar machen. *(bereits umgesetzt —
      `_baueMetadatenBlock()` mit `_metadatenAufgeklappt`-Toggle)*

- [x] **KI-Prompt verbessern** KI soll nur relevante Daten lesen, nichts
      hineininterpretieren und keine Bemerkungen zu Schreibgerät, Belegrissen o. Ä.
      Im Prompt auf Zeilen-Zuordnung hinweisen — manchmal rutscht ein Kartenbetrag
      zu einer falschen Kartenart. Bereits umgesetzt: aktueller System-Prompt
      (`beleg_scan_service.dart`) verbietet Schätzen/Interpolieren/Ergänzen
      explizit, verlangt strikte Zeilen-Zuordnung ("nicht anhand von
      Reihenfolge... zuordnen") und beschränkt "hinweis" ausschließlich
      auf den Summen-Abgleich (kein Freitext, keine visuellen
      Einschätzungen). *(geprüft Run 319b)*

- [x] **EC-Terminal ohne Umsatz: muss es einen Beleg drucken?**
      (Notiz 3) OFFENE FACHFRAGE, nicht von der App zu beantworten —
      mit Steuerberatung/Buchhaltung klären (fiskalisch). App-Stand
      (Run 492, siehe TODO_ERLEDIGT.md): Je eingetragenem Terminal ist
      Pflicht: Betrag ODER Knopf "heute keine Umsätze" (geht als
      `no_sales: true` mit 0-Beträgen an FC). Die App erzwingt NICHT,
      dass ein Beleg gescannt/fotografiert wird — manuelle Eingabe
      ohne Foto reicht. Falls die Antwort lautet "jeder Umsatz braucht
      einen Beleg": zusätzlich Foto-Pflicht bei Betrag > 0 einführen
      (eigene Entscheidung).
      ENTSCHIEDEN (Paco, 2026-10-23): Auch bei 0 Umsatz wird ein Beleg
      benötigt. Damit passt der Knopf "heute keine Umsätze" (Pflicht
      ohne Foto) nicht mehr — offen: Knopf entfernen und stattdessen
      den 0-€-Kassenschnitt scannen, oder Knopf behalten und ein Foto
      verlangen? Beim Umbau prüfen, ob ein gescannter 0-€-Beleg (keine
      Kartenart-Zeilen) überhaupt als Terminal an FC geht.
      ENTSCHIEDEN (Paco, 2026-10-25): Knopf "heute keine Umsätze"
      entfällt; auch bei 0 € wird der Kassenschnitt gescannt.
      ERLEDIGT (Run 495a): Knopf entfernt. "Keine Umsätze" gilt jetzt,
      wenn für das Terminal 0,00 € als EC-Gesamtbetrag erfasst ist —
      gescannt (geht mit Foto + no_sales an FC; vorher hätte ein
      gescannter 0-€-Bon FC gar nicht erreicht) oder, wenn der Scan
      nicht geht, von Hand (Paco 2026-10-27). Bei Handeingabe hängt
      Schritt 3 automatisch "TID xxx: Beleg konnte nicht gescannt
      werden – 0,00 € von Hand eingetragen." an den Kommentar an.
      Schritt-2-Entwurf speichert keineUmsaetzeTids nicht mehr (wird
      abgeleitet). *(Run 495a)*

### Personalgetränke-Kachel *(Schritt 2)*

- [x] **Hinweiszeilen in Personalgetränke-Kachel** *(Run 422)* Ergebnis
      weicht vom ursprünglichen Plan ab: Statt "Schwund gebont?" mit
      eigener Checkbox (neues bool-Feld) wollte Paco zwei reine
      Hinweiszeilen ohne Logik: "Artikel gestundet?" und "Denk' ans
      Kellnerportemonnaie." (letzte Zeile in Rot, `AppFarben.
      differenzNegativ`). Kein neuer State, keine Persistenz-Änderung,
      keine Erweiterung von TagesabschlussFinal.

### Einstellungen & Konfiguration *(Phase C)*

- [x] **Auto-Fill: konfigurierte TID pro Standort statt fest verdrahtet**
      (Paco-Notiz 2026-08-30) `_autoFillDev()` setzte für JEDEN Standort
      hart die erste SB-TID `54017635`, unabhängig davon für welches
      Kino der MA gerade testet.
      *(Run 409)* Umgesetzt wie ENTSCHIEDEN (Option A, siehe
      TODO_ERLEDIGT.md-Historie/CHANGELOG Run 409): neue reine Methode
      `TerminalIdsConfigService.aktiveTid(kinoKuerzel, konfiguration)`
      liefert den ersten Eintrag der TID-Liste als aktive TID.
      `_autoFillDev()` nutzt jetzt die für `widget.kinoId` tatsächlich
      aktive TID statt der hartcodierten SB-TID. Deckt SB/CO/AT sauber
      ab; BT (2 aktive TIDs) und GO (noch Platzhalter) bleiben wie
      erwartet unvollständig, bis diese Standorte tatsächlich gebaut
      bzw. von Yannick bestätigt sind — kein Sonderfall dafür eingebaut.
      Fünf neue Tests in terminal_ids_config_service_test.dart.

- [x] **Standort-Betriebsmodus (Admin)** Im Verwaltungsbereich einstellbar,
      für welchen Standort das Gerät arbeitet: „Alle" oder ein festes Kino.
      Ist ein einzelner Standort gewählt, entfällt für MA die Kinoauswahl
      UND der Textbutton "Kino wechseln" auf der Startseite wird
      ausgeblendet — er erscheint nur, wenn "Alle" eingestellt ist. Wie
      geplant umgesetzt. Speicherung lokal auf dem Gerät (SharedPreferences,
      kein Backend). Datenschutzhinweise-Link ist seit Run 321 bereits
      zusätzlich auf startmenue_seite.dart vorhanden, bleibt also auch bei
      entfallender Kinoauswahl erreichbar. *(Run 325)*

- [x] **BelegScan-Service-URL editierbar** Neues TextField "Service-URL"
      im Admin-Bereich (Abschnitt "KI-Belegscan (Anthropic)"), über dem
      Anthropic-API-Key-Feld — analog zu Upload-URL/location_id/API-Key.
      `BelegScanService.ladeWorkerUrl()` liest den Wert aus
      SharedPreferences (Key `belegscan_service_url`), Fallback auf
      `standardWorkerUrl` (bisher hart codiert als `_workerUrl`) wenn
      leer/nicht gesetzt. *(Run 332; entdeckt bei Testfeedback zu
      Run 329, dort als eigener TODO-Punkt aufgenommen.)*

- [x] **PIN-Schutz Verwaltungsbereich** PIN (1929/Session) + location_id +
      API-Key-Felder in Runs 287/291/292 umgesetzt. Basis-URL-Feld
      ("Upload-URL", SharedPreferences-Key `api_upload_url`) war entgegen
      dem bisherigen TODO.md-Stand bereits seit Run 292 vorhanden — bei
      der Run-329-Recherche festgestellt, TODO.md-Eintrag war veraltet.
      Kein neuer Code nötig. *(Runs 287/291/292; TID-Whitelist +
      Buchhaltungs-E-Mail sind eigene, weiterhin offene Punkte.)*

- [x] **Admin-Passwort** Bleibt bei PIN 1929 (Session) — kein Wechsel zu
      festem Passwort gewünscht.

- [x] **Fallback-Export bei fehlgeschlagenem Upload** Nicht nötig — die
      Abrechnung wird bereits unabhängig vom Upload-Ergebnis automatisch im
      Verlauf gespeichert (siehe "Automatisches Geräte-Backup beim Senden"
      weiter unten). Ein zusätzlicher Datei-Export wäre nur bei konkretem
      Bedarf sinnvoll (z. B. Weitergabe an Buchhaltung bei Langzeitausfall
      des Uploads).

- [x] **TID-Abgleich gegen config/terminal_ids.json (Warnung)** Ausgelöst
      durch Diagnose zu falsch ankommenden Flurbocash-Beträgen. Neuer
      `TerminalIdsConfigService` lädt config/terminal_ids.json (jetzt als
      Asset gelistet); `ApiUploadService.pruefeTerminalIdsGegenKonfiguration()`
      vergleicht die zu sendenden TIDs damit und liefert Warnungen statt
      zu blockieren — die Referenzliste ist laut Punkt "Registrierte TIDs
      pro Standort" oben noch nicht von Yannick bestätigt, ein harter Block
      hätte also potenziell korrekte Abrechnungen verhindern können.
      `ApiUploadService.upload()` liefert jetzt `Future<List<String>>`
      (Warnungen), Schritt 3 hängt sie an die Erfolgs-SnackBar an, ohne den
      Versand zu stoppen. Abweichung vom ursprünglich geplanten Punkt
      "TID-Whitelist konfigurierbar + Abgleich beim Scannen": Prüfung
      liegt jetzt beim Upload (Schritt 3), nicht beim Scannen (Schritt 2),
      und die TIDs kommen weiterhin aus der statischen JSON-Datei, nicht
      aus editierbaren Einstellungen-Feldern. Diese zwei Teilaspekte
      bleiben als eigener, kleinerer Punkt in TODO.md offen. *(Run 399)*

- [x] **(erledigt Run 488)** **TID-Whitelist editierbar** Der eigentliche Abgleich (TID gegen
      `config/terminal_ids.json`) ist seit Run 399 umgesetzt, seit
      Run 399a6 direkt im Bestätigungs-Popup nach dem BelegScan in
      Schritt 2 sichtbar statt erst beim Upload in Schritt 3 — der MA
      sieht eine Abweichung damit sofort. Seit Run 414 ist der Abgleich
      an allen drei Stellen (Scan-Popup, Weiter-Button Schritt 2→3,
      Senden) blockierend statt nur ein weicher Hinweis (Paco-
      Entscheidung: TID ist eindeutig, falsche Ziffer wird abgelehnt).
      Im Scan-Popup bleibt "übernehmen" bei Abweichung aktiv (Run 414a,
      Korrektur zu Run 414), übernimmt dabei aber bewusst nicht die
      erkannte falsche TID — Feld bleibt leer, zeigt automatisch den
      "TID unleserlich"-Zustand (rot) und wird fokussiert, MA trägt die
      TID manuell nach.
      Weiterhin offen: eigene, editierbare Felder pro Standort in den
      Einstellungen statt der statischen JSON-Datei (siehe auch
      blockierten Punkt "Registrierte TIDs pro Standort" oben — Werte
      bis auf SB von Yannick noch nicht bestätigt; da der Abgleich jetzt
      blockierend ist, hat eine falsche/unvollständige Referenzliste
      ein höheres Gewicht als vorher).

- [x] **(erledigt Run 488)** **TIDs aus der App raus in die Einstellungen** Yannick (14.10.):
      TIDs dürfen nicht im Code stehen. `config/terminal_ids.json` wird
      als Asset ausgeliefert (in der PWA öffentlich abrufbar). Klären,
      ob er das auch meint; dann alle TIDs pro Gerät/Standort in die
      Einstellungen (TID-Prüfung + Auto-Fill Schritt 2 umstellen). Die
      Kinokassen-TID ist seit Run 486 schon eine Einstellung.

- [x] **(erledigt Run 490/492: Pflicht + "heute keine Umsätze", Paco 2026-10-16)** **SB: alle drei Terminal-Belege Pflicht** (aus Run 486) Weil der
      Kartenumsatz der Kinokasse ins Kino SOLL einfließt, darf deren
      Beleg nicht fehlen. Pflicht für alle 3 SB-Geräte plus Hintertür,
      falls ein Beleg technisch nicht zu ziehen ist — Paco überlegt noch.
      Verschoben aus TODO.md im Analyse-Run Handnotizen (Run 493d,
      2026-10-22) — die drei Punkte waren schon als erledigt markiert,
      standen aber noch in TODO.md. Nachgeprüft: config/terminal_ids.json
      ist gelöscht und nicht mehr in pubspec.yaml gelistet, TIDs kommen
      nur noch aus den Geräte-Einstellungen (Key `terminals_<kinoId>`,
      terminal_ids_config_service.dart); der Alt-Key der
      Kinokassen-TID (Run 486) wird weiter gelesen, damit vor Ort
      eingegebene Werte erhalten bleiben.

### Flurbocash API-Integration *(Phase E — wartet auf IT)*

- [x] **location_id ins Kino-Modell** *(Run 493)* Umgesetzt als zwei
      Felder (Sandbox/Live) plus Admin-Schalter "Livesystem"; das
      Einstellungsfeld bleibt als Override je Umgebung. Live-IDs für
      SB/AT/BT fehlen noch (fragen_yannick.md 1.10), bis dahin dort nur
      per Override.

- [x] **0-EUR-Terminal-Upload ohne Fehlermeldung** In
      `api_upload_service.dart` (`_terminalsListe()`) wurde bei
      leerer `zahlungsartenAufschluesselung` bisher immer ein
      Terminal-Eintrag mit lauter 0-Beträgen hochgeladen — auch
      wenn `ecUmsatzGesamtCent > 0` war (z. B. MA trägt beim
      EC-Beleg nur den Gesamtbetrag ein, ohne je eine
      Kartenart-Zeile auszufüllen). Jetzt harter Fehler: Exception
      mit Betrag in der Meldung, läuft über den bestehenden
      Catch-Block in Schritt 3 als SnackBar. Bundle-Fix im selben
      Codepfad: reine Bargeldtage senden jetzt ein leeres
      terminals-Array statt eines Phantom-Eintrags mit leerer
      Terminal-ID. Kein Fallback auf ein geschätztes Kartenfeld
      (bewusst verworfen — die API hat kein "unbekannt"-Feld,
      eine feste Kartenart zu raten wäre falsche Buchhaltungsdaten).
      *(Run 386; entdeckt bei Codebasis-Analyse 2026-08-16.)*

- [x] **Belegfoto als base64 an Flurbocash** Yannick hat den Vertrag per
      Beispiel-PUT geliefert (2026-08-26): `terminals[].receipt_photo`
      (base64, unveränderte JPEG-Rohbytes vom Kamera-Foto) +
      `terminals[].receipt_media_type`. `BelegScanService.scan()` gibt
      das beim KI-Call bereits kodierte Foto jetzt mit zurück (Record
      statt nur `BelegScanErgebnis`), Schritt 2 hält es pro Beleg-Index
      parallel zu `_ecBelegLabels` (TID) vor, `TagesabschlussFinal` trägt
      es dauerhaft (auch für Verlauf/Wiederversand). In
      `api_upload_service.dart` wird das Foto pro TID zugeordnet
      (`_fotoProTid()`) und nur mitgeschickt, wenn eins vorliegt; bei
      zwei Beleg-Scans derselben TID gewinnt der zuletzt gescannte
      (nicht summierbar wie die Kartenbeträge). Zusätzlich im selben Run
      ergänzt, weil fachlich zusammengehörig: `note` (Kommentarfeld,
      im Dev-Modus automatisch um "testdaten" ergänzt, damit
      Auto-Fill-Testabrechnungen für Yannick erkennbar bleiben) und
      `sent_at` (ISO-Zeitstempel des Sendevorgangs, laut Yannick
      serverseitig ignoriert falls FC das Feld nicht braucht).
      `EXTERNAL_API_Schauburg_de.md` entsprechend aktualisiert. Verlauf
      zeigt gescannte Belege zusätzlich als antippbare Miniaturansicht
      mit Vollbild-Zoom (`verlauf_detail_seite.dart`); ein Export/Teilen-
      Button dafür ist noch offen — siehe TODO.md, wartet auf Freigabe
      für ein Umsetzungsdetail (neue Dependency vs. Web-Download).
      *(Run 399a)*

- [x] **Terminals bei doppelter TID am selben Tag** Von Yannick
      beantwortet (`.dev/flurbocash stuff/fragen_yannick.md`, Frage 2.1,
      2026-08-26): zwei EC-Belege derselben TID sollen als zwei
      separate `terminals[]`-Einträge übertragen werden, nicht zu
      einer Zeile summiert. Beim Live-Test von Run 399a durch Paco
      (zwei Belege TID 54017635, SB) tatsächlich als Bug aufgefallen:
      `_terminalsListe()` summierte beide Belege in eine Zeile. Fix:
      `ZahlungsartErgebnis` bekommt ein neues `belegIndex`-Feld
      (gesetzt in `_baueZahlungsartenListe()`), `_terminalsListe()`
      gruppiert primär danach statt nach TID-Text — jeder Beleg wird
      ein eigener Eintrag, auch bei gleicher TID. `_fotoProTid()` zu
      `_fotoProGruppe()` erweitert (gleiches Schema), wodurch auch die
      "letztes Foto gewinnt bei gleicher TID"-Unschärfe aus Run 399a
      für neue Daten entfällt — jeder Beleg hat jetzt ohnehin nur sein
      eigenes Foto. Für vor diesem Fix gespeicherte Abrechnungen ohne
      `belegIndex` (z. B. "Erneut senden" aus dem Verlauf) bleibt die
      alte TID-Gruppierung als Fallback erhalten. *(Run 399a3)*

- [x] **Schutz vor doppeltem Versand derselben Abrechnung** Konkreter
      Bug beim Code-Durchspiel der Szenarien "2x versandt"/"korrigiert +
      erneut versandt"/"gar nicht versandt" gefunden (2026-08-29): In
      tagesabschluss_schritt3_seite.dart war der Sende-Button nur
      während des Auto-Saves gesperrt (`buttonGesperrt =
      _autoSaveLaeuft`), nicht während des laufenden Uploads. Ein
      zweiter, schneller Tap während die erste Anfrage noch offen war,
      löste tatsächlich einen zweiten, parallelen `_doApiUpload()`-Aufruf
      aus. Fix: `buttonGesperrt` um `_apiUploadLaeuft` erweitert, analog
      zum bereits korrekten Muster in verlauf_detail_seite.dart
      (`_erneutSenden()`, dort schon immer über `_sendet` gesperrt).
      EINSCHRÄNKUNG: Der Fall "erneuter Versand nach unklarem
      Netzwerk-Ergebnis" (App neu geöffnet, Status unklar) ist damit
      NICHT abgedeckt.
      KORRIGIERT (2026-08-30): Die ursprüngliche Notiz hier ("Flurbocash
      scheint das gutmütig zu behandeln, PUT überschreibt denselben
      reportId") war eine unverifizierte Vermutung und ist FALSCH — per
      `.dev/flurbocash stuff/EXTERNAL_API_Schauburg_de.md` bestätigt:
      ohne explizit gesetztes `settlement_number` legt jeder PUT-Aufruf
      eine ZUSÄTZLICHE Abrechnung an (bis zu 4/Tag), überschreibt NICHT
      die vorherige. Ein erneuter Versand nach unklarem Ergebnis ist
      also serverseitig NICHT automatisch harmlos. Siehe TODO.md,
      Punkt "'Erneut senden' → Korrektur-Call" — dort mit den Details
      und dem Hinweis, dass ein Fix erst nach Pacos eigenen
      Sandbox-Tests verschiedener Szenarien angegangen wird. *(Run 400,
      Korrektur 2026-08-30)*

- [x] **Kommentar: Sendezeitpunkt erst unmittelbar beim Senden ergaenzen/
      ersetzen** (Paco-Notiz 2026-08-30) ERLEDIGT (Run 453, Paco-Testfund
      2026-09-18): Der Mechanismus war zwischenzeitlich mit Run 441
      komplett von Schritt 2 nach Schritt 3 gewandert
      (tagesabschluss_schritt3_seite.dart), der urspruengliche Punkt hier
      bezog sich noch auf die alten Schritt-2-Funktionsnamen
      (`_wendeDevModusKommentarAn()`/`_anmerkungFuerUebertragung()`),
      die es dort nicht mehr gibt — das Grundproblem (Zeitstempel zeigt
      Oeffnungszeit statt Sendezeit) bestand aber unveraendert fort.
      Fix: neue Methode `_aktualisiereTestdatenZeitstempelVorVersand()`
      erkennt den bekannten "testdaten d.M. EEE HH:mm"-Praefix per RegExp
      und ersetzt NUR diesen (evtl. angehaengter eigener Text bleibt
      erhalten), aufgerufen direkt nach der Sende-Bestaetigung, vor dem
      eigentlichen Versand (`_doApiUpload()` bzw. dem Pfad ohne aktiven
      Online-Versand) — Zeitstempel wird also weiterhin genau einmal
      geschrieben, Sende-Signatur-Logik aus Run 401 bleibt korrekt. Ein
      separates `_erneutSenden()` existiert in Schritt 3 nicht mehr, war
      also nicht zusaetzlich zu beruecksichtigen.

### Stapel-Scanner *(Phase D/E — wartet auf IT)*

### App-Update / PWA

- [x] **Fallback auf letzte Version bei fehlgeschlagenem Update-Check**
      Erledigt als Nebeneffekt von Run 411 (Update-Erkennung komplett
      auf `version.json`-Vergleich umgestellt statt Service-Worker-
      Events, siehe Memory `project_sw_update_deprecated`). Neue Logik
      prüft `navigator.onLine` vor jedem Check und fängt fehlgeschlagene
      Fetches ab — bei fehlendem Netz oder Fehler bleibt die App
      stillschweigend bei der aktuell geladenen Version, kein Reload
      wird ausgelöst. *(Run 411, 2026-09-01)*

- [x] **Update-Reload nicht mitten in der Abrechnung** Ursprünglich:
      Update-Reload passierte SOFORT und ungefragt, auch mitten in
      einer offenen Abrechnung (Paco-Test 2026-08-27, "das ist doof").
      Gelöst in Run 412 nach Pacos Entscheidung: der lokale 20s-Poll
      (`sw_update_service_web.dart`) läuft jetzt weiter statt sich nach
      dem ersten Treffer abzuschalten; `onUpdate()` liefert `bool` und
      lädt nur neu, wenn laut neuem `UpdateReloadGuard`
      (`lib/services/update_reload_guard.dart`, rein lesender
      NavigatorObserver) gerade Kinoauswahl oder Startmenü sichtbar
      ist — sonst wird beim nächsten Tick erneut gefragt. Bewusst KEIN
      neuer Auslöser (kein Reload-Versuch bei Navigation) — die
      Prüf-Häufigkeit (Start/Vordergrund, max. 1x/Tag) aus Run 411
      bleibt unverändert, nur der Reload-Zeitpunkt wird zusätzlich
      gegen die sichtbare Seite geprüft. *(Run 412, 2026-09-01)*

### Verlauf

- [x] **Bargeld-Kachel: bereinigter Bar-Bestand statt Kassenbestand
      gesamt im Titelbereich** (Paco-Notiz 2026-08-30, per Screenshot
      präzisiert) Die "Bargeld"-Kachel zeigte im Titelbereich
      `subtitle: _euro(a.kassenbestandGesamtCent)` — den gezählten
      Gesamtbestand VOR Abzug des Wechselgelds, nicht den tatsächlichen
      Bar-Umsatz.
      *(Run 408)* Umgesetzt wie beschrieben: reiner Werte-Austausch auf
      `a.barBestandAbzglWechselgeldCent`, Label "Bargeld" und die
      aufklappbaren Unterzeilen (inkl. "Kassenbestand gesamt" mit dem
      alten Wert) unverändert. Neuer Widget-Test mit bewusst
      unterschiedlichen Werten für beide Felder ergänzt.

- [x] **Verlauf-Detail: Button-Text "Erneut senden" auch für nie
      gesendete Einträge** In verlauf_detail_seite.dart zeigte der
      Sende-Button immer den Text "Erneut senden", auch wenn
      `_gesendetAm == null` (Eintrag trägt das rote
      NichtGesendetBadge, wurde also noch NIE gesendet) — irreführend.
      Gefunden beim Durchspielen des Szenarios "gar nicht versandt"
      (2026-08-29).
      *(Run 407)* Umgesetzt wie beschrieben: Button zeigt jetzt
      "Jetzt senden" bei `_gesendetAm == null`, sonst weiterhin
      "Erneut senden". Zwei neue Widget-Tests ergänzt.

- [x] **Übertragungs-Flag je Verlaufseintrag** Neues Feld `gesendetAm`
      (DateTime?, nullable) in `TagesabschlussFinal`. Wird nach
      erfolgreichem Upload (inkl. CORS-Sonderfall, der schon vorher
      als "gesendet" galt) über die neue Methode
      `LokalerSpeicher.markiereAlsGesendet(kinoId, createdAt,
      zeitpunkt)` am gespeicherten Eintrag gesetzt — Abgleich über
      `createdAt`, damit Kinos mit mehreren Abrechnungen/Tag (z. B.
      Bar Tabak) den richtigen Eintrag treffen. Neues Badge
      "Noch nicht gesendet" (`nicht_gesendet_badge.dart`, neutrales
      Grau statt Orange, da Orange als Führungsfarbe reserviert ist)
      in `verlauf_seite.dart` (Liste) und `verlauf_detail_seite.dart`
      (Detail-Titel). Alte, vor diesem Run gespeicherte Einträge
      haben `gesendetAm == null` und erscheinen daher pauschal als
      "noch nicht gesendet", unabhängig vom tatsächlichen früheren
      Sende-Erfolg — rückwirkend nicht rekonstruierbar. *(Run 387)*

### Weitere Features

- [x] **Automatisches Geräte-Backup beim Senden** Abrechnung wird
      lokal gespeichert, unabhängig vom Upload-Ergebnis. *(bereits
      umgesetzt — `_autoSaveImHintergrund()` in
      tagesabschluss_schritt3_seite.dart speichert automatisch beim
      Erreichen von Schritt 3, noch vor SENDEN; Schritt 3 hat keine
      editierbaren Felder, die danach noch verloren gehen könnten.)*

- [x] **Verlauf — 30-Tage-Bereinigung** Abgeschlossene Abrechnungen
      automatisch nach 30 Tagen löschen (Datenschutz). *(Run 311)*

- [x] **Getränkeliste: Abhaken bei "nur benötigte anzeigen"** Im
      Filtermodus "nur benötigte anzeigen" bekommt jede Zeile eine
      runde Checkbox; abgehakte Einträge wandern ans Ende der
      gefilterten Liste, unabgehakte behalten ihre Reihenfolge. Bei
      "alle anzeigen" keine Checkbox, Grundreihenfolge unverändert.
      Abhak-Status bewusst nicht persistiert (reine
      Session-Sortierhilfe). *(Run 328)*

---

## 🔴 Größere Umbauten

- [x] **Fehlendes Auto-Save nachziehen** Codebasis-Analyse (2026-08-16)
      fand drei Stellen ohne `_speichereEntwurf()`-Aufruf — eingegebene
      Werte gingen dort bei App-Neustart verloren: Schritt 1
      `_entferneKupferLose()`/`_entferneKupferRollen()` (setzten
      Kupfer-Werte auf 0 zurück, ohne den Entwurf zu speichern) und
      Schritt 2 `onZeileBetragGeaendert` (Kartenart-Einzelbetrag-Feld
      in der aufgeklappten Kartenarten-Tabelle). Alle drei ergänzt —
      Schritt 1 analog zum bestehenden Muster als `await
      _speichereEntwurf()` in den jetzt async Methoden, Schritt 2
      analog zu den benachbarten Zeilen-Callbacks als
      Fire-and-forget-Aufruf ohne await. *(Run 385)*

---

## ✅ Validierungen & Plausibilitätsprüfungen

### Stückelung — Harte Fehler
- [x] Scheinfeld nicht durch Nennwert teilbar (z. B. 75 € im 50-€-Feld) —
      entfällt: Scheine/Rollen werden als Stückzahl (Ganzzahl) erfasst,
      nicht als Betrag. Bei einem Stückzahl-Feld ist eine nicht durch
      den Nennwert teilbare Eingabe technisch nicht möglich.
      *(geprüft Run 313d)*

- [x] Negativer Betrag in irgendeinem Zählfeld — entfällt:
      `GanzzahlEingabefeld` filtert Eingaben mit
      `FilteringTextInputFormatter.digitsOnly` (auch bei Paste) —
      ein Minuszeichen kann im Stückzahl-Feld technisch nicht
      eingegeben werden. Einziger Verwendungsort:
      `schritt1_ui_builder.dart`. *(geprüft Run 314)*

- *(Münzfeld-Teilbarkeit: bereits implementiert)*

### Stückelung — Weiche Warnungen
- [x] 500 € / 200 €-Scheine vorhanden — entfällt: Die App kennt in
      `StueckelungKonfiguration.scheine` gar keine 200-€- oder
      500-€-Denomination (nur 100/50/20/10/5 €) — ein solcher
      Schein kann nirgends erfasst werden. *(geprüft Run 314)*

### Soll-Felder
- [x] Kino-Soll = 0 — Bestätigung erforderlich *(Run 317)*

- [x] Soll-Felder leer beim Abschluss-Start — Pflichtfeld: war
      bereits umgesetzt (`_pruefePflichtfelderVorSchritt3()` prüft
      Kino- und Bistro-SOLL), TODO-Punkt war veraltet. *(geprüft
      Run 316)*

### EC-Umsatz
- [x] EC = 0 an normalem Betriebstag — Bestätigung *(Run 317)*

### Differenz / Kassenstand
- [x] Differenz Anfangsbestand ≠ 0 — abweichend von der
      ursprünglichen Planung (weicher Hinweis > 20 € beim Zählen)
      auf Bestätigungssperre umgestellt: Ein passiver Hinweis beim
      Zählen hätte das eigentliche Problem (MA übersieht/ignoriert
      die Differenz) nicht gelöst. Stattdessen prüft
      `_pruefeDifferenzUndBestaetigeVerlassen()` in
      `wechselgeld_pruefen_seite.dart` beim Verlassen der Seite, ob
      die Differenz zum Wechselgeld-Sollwert exakt 0 ist — jede
      Abweichung, kein Schwellwert. Bei Abweichung: Bestätigungsdialog
      "Trotzdem fortfahren?". Der Dialog öffnet sich vor (nicht nach)
      dem Abschluss-Menü "Was möchtest du als nächstes tun?".
      Deckte ursprünglich nur den Fertig-Button ab — Zurück-Pfeil und
      Haus-Button umgingen die Prüfung komplett. Seit Run 319a via
      `PopScope` (Zurück-Pfeil/System-Zurück) und geprüftem
      Haus-Button auf allen drei Ausgängen der Seite aktiv.
      *(Run 314 → korrigiert in Run 314a, Timing korrigiert in
      Run 314a2)*

### Belege / Ausgaben
- [x] Beleg angelegt, Betrag = 0 oder leer — Pflichtfeld *(Run 317)*

### Zeitliche Plausibilität

### Fehlerstufen

| Stufe | Verhalten |
|---|---|
| Harter Fehler | Weiter nicht möglich |
| Bestätigung | Weiter nach explizitem „Ja, stimmt so" |
| Weicher Hinweis | Hinweis angezeigt, Weiter jederzeit möglich |

---

## ↔️ Roadmap / Post-MVP

---

## 🧹 Aufräumen Run 515b (1.12.2026)

TODO.md gegen Code, Git-Historie und Yannick-Antworten geprüft (Paco: "go
Projekt"). Diese Punkte waren erledigt oder durch Entscheidungen
überholt. In Klammern der Abschnitt, in dem sie in TODO.md standen.

**ÜBERHOLT** (Blockiert — wartet auf IT) – Mitarbeitername-Eingabe in Run 298a entfernt, es gibt nichts zu senden; übrige Felder laut Yannick nicht nötig.
- [ ] **Weitere Abrechnungsfelder** Kino-Soll, Bistro-Soll, Ausgaben,
      Differenz werden laut Yannick NICHT benötigt (Flurbocash zieht
      sich `system_total_cents` selbst aus dem Kassensystem; siehe
      `.dev/flurbocash stuff/fragen_yannick.md`, Frage 2.2, beantwortet).
      Offen bleibt nur noch: Mitarbeitername — laut Frage 2.3 war das
      als zusätzliches freies JSON-Feld mitgeplant (analog zu `note`/
      `sent_at`, seit Run 399a umgesetzt), aber bisher nicht in
      `settlementsBody()` ergänzt.

**ÜBERHOLT** (Blockiert — wartet auf IT) – Yannick: Stapelscanner wird nicht gebraucht (fragen_yannick.md 5.2).
- [ ] **Stapel-Scanner: Übertragungsformat** Wie sollen gesammelte EC-Belege
      an Flurbocash gehen — einzeln (je ein 2-Call-Flow) oder als Batch?
      Separater Endpunkt oder derselbe wie die Tagesabrechnung?

**ÜBERHOLT** (Audit 494 / A) – Entscheidung 25.11.: Repo wird nach Umzug privat; Entfernen aus .dev/ in Run 513 bewusst verworfen.
- [ ] **A2 HOCH: Echte Belege und TIDs öffentlich** In .dev/
      kassenberichte dummies/img/ liegen echte Kassenschnitt-Fotos
      (Stichprobe IMG_3606.JPG: Atlantis, TID lesbar, Umsätze, Datum);
      dazu "Schauburgs TID Dummys"-Screenshots. Außerdem stehen alle
      TIDs in der Git-Historie (gelöschte config/terminal_ids.json,
      Run-488-Bericht/CHANGELOG-Stände). Fix: Dateien aus dem Repo
      nehmen (lokal behalten, .gitignore). ENTSCHEIDUNG: Git-Historie
      bereinigen (Neuschreiben + Force-Push, betrifft alle Klone) oder
      nur künftig sauber halten? Ggf. mit Yannick klären, wie kritisch
      öffentlich bekannte TIDs sind.
      ENTSCHIEDEN (Paco, 25.11.2026): Repo wird nach dem Umzug auf den
      Kino-Server privat (siehe .dev/stand.md). Damit ist auch die
      Historie nicht mehr öffentlich; kein Neuschreiben, Dateien bis dahin
      nicht extra entfernen (bringt bei öffentlicher Historie nichts).

**ÜBERHOLT** (Audit 494 / A) – Hängt an A2, erledigt sich durch privates Repo.
- [ ] **A4 NIEDRIG: Weitere Spuren** Sandbox-Adresse von FC in
      TODO.md/Doku, Anfang eines FC-API-Keys ("fck_2a843e19...") in
      einer alten Doku-Fassung (Run 274l). Ohne vollständigen Key
      wertlos, beim Aufräumen von A2 mit erledigen.

**ERLEDIGT** (Audit 494 / D) – Leere Überschrift: D2 Run 509, Zeitlimit Flurbocash 90 s (Run 510), Belegscan 60 s (Run 513).
### D — Netzwerk ohne Zeitlimit

**ÜBERHOLT** (Mittlere Features / BelegScan) – Yannick: nein, läuft über das Kommentarfeld (fragen_yannick.md 4.3).
- [ ] **Prüfen-Flag für Buchhaltung** Erst mit IT klären ob gewünscht und
      wie es übermittelt wird (Flurbocash-Feld, E-Mail o. Ä.). Dann einplanen.

**ÜBERHOLT** (Mittlere Features / BelegScan) – Yannick 14.10.: ignorieren, kommt selten vor (fragen_yannick.md 2.11).
- [ ] **Storno auf Belegen** Noch nie vorgekommen, aber die App muss
      Stornos erkennen können.

**ERLEDIGT** (Mittlere Features / BelegScan) – Runs 488/490/492/498: TIDs je Standort, Dialog "Beleg fehlt" mit TID-Liste.
- [ ] **Vollständigkeits-Check: fehlende Terminal-Belege** Paco-Wunsch
      (2026-09-07): Prüfung, ob am Ende von Schritt 2 alle für den
      Standort erwarteten Terminal-Belege bereits eingescannt wurden;
      falls nicht, Hinweis in der Art "Es fehlen noch Terminal-Nr.
      XXXXX und YYYYYYY" — nur per Button "Verstanden" bestätigbar
      (kein SnackBar-Wisch-weg; `beleg_scan_bestaetigen_dialog.dart`
      als bestehendes Vorbild für einen Bestätigungs-Dialog).
      BEWUSST ZURÜCKGESTELLT (Paco, 2026-09-07): Der Umstieg auf die
      drei neuen SB-Terminals ist noch unruhig — die neuen Geräte
      können vorerst nur Girocard, keine Kreditkarte, weshalb SB ab
      heute sowohl die neuen als auch das alte Terminal parallel für
      Zahlungen nutzt. Eine reine "sind alle TIDs aus
      config/terminal_ids.json für diesen Standort gescannt"-Prüfung
      würde deshalb ständig fälschlich warnen (z. B. wenn an einem Tag
      keine Kreditkarten-Zahlung anfiel und das alte Terminal darum
      gar nicht benutzt wurde). Vor einer Umsetzung muss erst geklärt
      werden, wie "erwartet" von "an diesem Tag ggf. gar nicht genutzt"
      unterschieden wird — sonst nervt der Hinweis mehr, als er hilft.

**ÜBERHOLT** (Mittlere Features / Flurbocash) – Korrektur-Call Runs 477–479 erledigt; 4x-Limit laut Yannick 14.10. ignorieren (fragen_yannick.md 3.3), kein Mailversand.
- [ ] **"Erneut senden" → Korrektur-Call + Max-4-Fehlermeldung**
      `settlement_number: 1` statt neuem Eintrag. Bei `400 "maximum reached"`:
      verständliche Meldung + Textbutton "Info an Buchhaltung senden".
      VERALTET (Paco-Entscheidung 2026-08-26): kein Mailversand für
      Fallbacks vorgesehen — der Mail-Teil dieses Punkts entfällt.
      Weiterhin offen: welcher Fallback beim 4x-Limit stattdessen
      erscheinen soll (siehe .dev/flurbocash stuff/fragen_yannick.md,
      Frage 3.4).
      KORRIGIERT (2026-08-30, jetzt anhand `.dev/flurbocash stuff/
      EXTERNAL_API_Schauburg_de.md` verifiziert, nicht mehr nur
      vermutet): Die Notiz vom 2026-08-29 hier war falsch. Laut Doku
      (Zeile 64-69) steuert `settlement_number` explizit, was ein PUT
      auf `/settlements` bewirkt — WEGLASSEN legt eine NEUE Abrechnung
      an (naechste freie Nummer, 1-4 pro Tag), nur ein gesetzter Wert
      1-4 UEBERSCHREIBT eine bestehende. `settlementsBody()`
      (api_upload_service.dart) setzt dieses Feld aktuell NIE. Jeder
      Sendevorgang — Erstversand, "Erneut senden" nach einer Korrektur,
      oder ein Doppel-Tap vor dem Run-400-Fix — legt bei Flurbocash also
      tatsaechlich eine ZUSAETZLICHE Abrechnung an statt die vorherige
      zu ersetzen. Die Server-Antwort-Felder `entered_total_cents` (Summe
      ueber ALLE bisher fuer den Tag eingereichten Abrechnungen) und
      `discrepancy_cents` zeigen das direkt: bei Paco am 2026-08-30 mit
      Testdaten beobachtet (entered 3.757,20 € vs. system 1.545,00 €,
      passt zu mehrfachem Testsenden ohne settlement_number).
      Noch nicht Run-reif: Paco will vorher selbst verschiedene
      Szenarien in der Sandbox durchspielen (Korrektur senden,
      versehentlich doppelt senden, neue Abrechnung z. B. bei Bar Tabak
      mit seinen 2 taeglichen Abrechnungen), um zu verstehen was
      tatsaechlich gebraucht wird, bevor ein Loesungsansatz feststeht
      (z. B. "immer settlement_number 1" wuerde fuer Bar Tabak mit 2
      echten Abrechnungen/Tag vermutlich nicht reichen). Aktueller
      Fokus liegt ohnehin auf MA-Bedienfuehrung/Dateneingabe-
      Korrektheit, nicht auf diesem Thema (siehe Hinweis am Dateianfang).
      Ergänzung Paco-Idee (2026-08-22): lokale Verlauf-Seite soll bei
      einer Korrektur nicht nur `gesendetAm` am bestehenden Eintrag
      aktualisieren, sondern einen zusätzlichen, eigenen
      Verlaufseintrag anlegen — mit "Heute"-Badge (falls zutreffend)
      UND einem neuen "Korr."-Badge, damit der ursprüngliche und der
      Korrektur-Versand beide sichtbar und unterscheidbar bleiben.
      Betrifft primär die lokale Datenhaltung/UI (verlauf_seite.dart,
      verlauf_detail_seite.dart, TagesabschlussFinal), weitgehend
      unabhängig von der offenen `settlement_number`-Frage oben — aber
      inhaltlich verwandt, da beides denselben "Erneut senden"-Vorgang
      betrifft. Vor Umsetzung klären, ob/wie sich das mit der
      Mehrfach-Abrechnung-Logik für Kinos mit `maxAbrechnungenProTag`
      > 1 (aktuell nur Bar Tabak) verträgt.
      Zusatz (Run 399b): seit Run 399b zeigt
      `LokalerSpeicher.ladeFinaleTagesabschluesseNeuesteProTag()`
      im Verlauf und auf der Startseite pro Kalendertag grundsätzlich
      nur noch den zuletzt erstellten Eintrag an (Paco-Entscheidung,
      ausgelöst durch einen liegengebliebenen Testdaten-/Korrektur-
      Eintrag im Verlauf). Ein zusätzlicher Korrektur-Verlaufseintrag
      würde bei der Umsetzung dieses Punkts also ebenfalls
      ausgeblendet, sofern er älter ist als der Haupteintrag —
      diese Filterung muss beim Umsetzen entweder mit einbezogen
      oder für Korrektur-Einträge gezielt umgangen werden.
      Stand Run 477: Der Korrektur-Call selbst ist umgesetzt (vom
      Server bestätigte settlement_number wird pro Kino + Abrechnungstag
      gemerkt, jeder weitere Versand des Tages überschreibt, siehe
      CHANGELOG). Run 478: Button/Popup heißen bei einer Korrektur
      "Korrektur an Büro senden"/"Korrektur gesendet"; wurde die
      gemerkte Abrechnung in FC gelöscht, legt die App automatisch neu
      an. Run 479: "Korr."-Idee in vereinfachter Form umgesetzt
      (Paco-Entscheidung 2026-09-26): kein zusätzlicher Verlaufseintrag,
      sondern ein Badge "Korrigiert" am einen Eintrag des Tages; das
      Original bleibt lokal nicht erhalten. Offen bleibt hier nur noch
      die Fallback-Meldung beim 4x-Limit.

**ÜBERHOLT** (Mittlere Features / Stapel-Scanner) – Yannick: Stapelscanner wird nicht gebraucht (fragen_yannick.md 5.2).
### Stapel-Scanner *(Phase D/E — wartet auf IT)*

- [ ] **Stapel-Scanner: Seite & Grundstruktur** Eigene Seite im
      Verwaltungsbereich (hinter PIN). MA scannt reihenweise Belege, gespeichert
      wie Verlauf. Nutzt EC-Kachel-Komponente aus Phase A. Senden-Button als Dummy.
      Setzt TID-Whitelist und CORS-Freigabe voraus.

- [ ] **Stapel-Scanner: echter Versand** Dummy-Button durch echten
      Flurbocash-Call ersetzen. Format abhängig von Yannick-Antwort.

**ERLEDIGT** (Mittlere Features / Verlauf) – Run 506: GesendetBadge in Verlauf und Verlauf-Detail.
- [ ] **Grünes "gesendet"-Badge im Verlauf** Aktuell gibt es nur ein
      negatives `NichtGesendetBadge` (angezeigt wenn
      `eintrag.gesendetAm == null`), aber kein positives Badge für
      erfolgreich gesendete Einträge — der Zustand "gesendet" ist nur
      am Fehlen des roten Badges erkennbar. Neues grünes Badge analog
      zu `NichtGesendetBadge`/`HeuteBadge` ergänzen
      (`verlauf_seite.dart`, `verlauf_detail_seite.dart`).
      Zur Klarstellung (Prüfung 2026-08-22): Der frühere Bug
      "erfolgreich gesendete Einträge zeigen weiterhin 'noch nicht
      gesendet'" ist NICHT mehr offen — bereits in Run 396
      vollständig behoben (beide Ursachen: markiereAlsGesendet() im
      falschen mounted-Block + Verlauf-Liste lud nach "Erneut
      senden" nicht neu). Dieser Punkt hier ist rein additiv (neues
      positives Badge), kein Bugfix.

**ERLEDIGT** (Validierungen / Stückelung hart) – Nur Vermerk "bereits implementiert", kein offener Punkt.
### Stückelung — Harte Fehler
- *(Münzfeld-Teilbarkeit: bereits implementiert)*

**ÜBERHOLT** (Validierungen) – Run 317 bewusst verworfen.
- [ ] Gesamtbarbestand nach Wechselgeld überschreitet Schwellwert (z. B. 3.000 €)
      *(Run 317: bewusst weggelassen — Schritt-1-Übersicht macht den Wert
      bereits sichtbar, Dialog wäre meist falsch-positiv.)*

**ÜBERHOLT** (Validierungen) – Run 317 bewusst verworfen.
- [ ] Einzelne Denomination > 80 % des Gesamtbestands
      *(Run 317: bewusst weggelassen — beim physischen Zählen offensichtlich,
      zu edge-case für MA-Alltag.)*

**ÜBERHOLT** (Validierungen) – Run 316 umgesetzt, 316a wieder entfernt (Gondel); nur auf Wunsch der Kinoleitung wieder aufnehmen.
- [ ] Bistro-Soll > Kino-Soll — weicher Hinweis: in Run 316
      umgesetzt, in Run 316a wieder entfernt. Grund: Prämisse
      trifft nicht standortübergreifend zu — in der Gondel gibt
      es Restaurant-Umsatz aus der Küche, dort kann Bistro-Soll
      legitim höher sein als Kino-Soll. Vorerst bewusst offen
      gelassen (MA prüfen Eingabe manuell); bei Bedarf durch die
      Kino-Leitung ggf. später standortabhängig wieder einführen.

**ÜBERHOLT** (Validierungen) – Run 317 bewusst verworfen.
- [ ] EC-Betrag > Gesamt-Soll — harter Fehler
      *(Run 317: weggelassen — im Ziffern-Modus kein realistisches Risiko.)*

**ERLEDIGT** (Validierungen) – Runs 490/492: Sperre "Beleg fehlt" für alle eingetragenen TIDs.
- [ ] **Hinweis, wenn nicht alle Terminals erfasst wurden** (Paco,
      2026-09-25) Vor dem Senden einen Hinweistext zeigen, wenn für
      den Standort nicht alle Terminals gescannt bzw. eingegeben
      wurden (Abgleich z. B. gegen config/terminal_ids.json). Erst
      umsetzen, wenn die Einrichtung der neuen Terminals
      abgeschlossen ist. Bis dahin muss die MA bei einer zu großen
      Differenz selbst prüfen, ob sie an alle Kassenschnitte gedacht
      hat.

**ÜBERHOLT** (Validierungen) – Ersetzt durch Run 505: roter Hinweis ab 30 € Minus, keine Bestätigung.
- [ ] Differenz Soll/Ist überschreitet Schwellwert (± 50 €) — Bestätigung
      *(Run 317: weggelassen — Schritt 3 zeigt Differenz bereits rot/grün,
      Dialog wäre redundante Friction.)*

**ÜBERHOLT** (Validierungen) – Run 317 bewusst verworfen.
- [ ] Ist > Soll — Warnung mit Erklärungstext
      *(Run 317: weggelassen — grüne Differenz in Schritt 3 reicht.)*

**ÜBERHOLT** (Validierungen) – Run 317 bewusst verworfen.
- [ ] Ausgaben > Barbestand — harter Fehler
      *(Run 317: weggelassen — im Ziffern-Modus kein realistisches Risiko.)*
