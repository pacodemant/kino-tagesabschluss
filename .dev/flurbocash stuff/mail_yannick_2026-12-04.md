# Mail an Yannick, gesendet 4.12.2026 (Run 524e)

Archiv: Bis Run 524f stand dieser Entwurf in .dev/stand.md.
Antwort erbeten bis ca. 18.12.2026.

github.io-Grund ergänzt, WLAN-Frage auf einen Satz gekürzt 4.12.
(Run 524d).
Kino-Konto-Absatz gekürzt 3.12. (Run 522a): keine Einrichtungsschritte
und kein Hilfe-Angebot, Yannick ist ITler (Paco).
Belegscan-Konto ergänzt 3.12. (Run 519a, nur Key nötig, keine
Service-URL: mit Key geht der Scan direkt an Anthropic).
Punkt 1 gestrafft 3.12. (Run 518b).
Gekürzt 3.12. (Run 518a): Lösch-Frage, Port-Klammer, "nicht sicher"-
Satz, Begründungen, die Yannick kennt, und "Papier" raus.
Geprüft 3.12. (Run 517c): Repo-Adresse ergänzt, Holen/Ausliefern
getrennt, CORS für Test-App, Verbindungen im internen WLAN,
Widerspruch "Testversand" zu Phase 3 behoben, Termin für die
gemeinsame Prüfung am 4./5.1.

Betreff: Kassenabrechnung – was für den Start noch fehlt

Hallo Yannick,

die App ist für den Start in SB, AT und CO so weit fertig. Damit wir
live gehen können, brauche ich noch vier Dinge von dir:

1. Hosting: Ich nehme deinen Vorschlag (a). Die Releases liegen hier:
   https://github.com/pacodemant/kino-tagesabschluss/releases
   Jedes enthält kassenabrechnung-web.zip mit dem fertigen Webordner
   (index.html oben), gebaut für https://kassenabrechnung.c137-prime.de/.
   Das Repo wird später privat, dann bekommst du einen Leseschlüssel.
   Dazu drei Fragen bzw. Bitten:

   - Geht ein dringendes Update auch sofort statt erst nachts?
   - Gibst du die neue Adresse in Flurbocash für CORS frei (Sandbox
     und Live)? pacodemant.github.io bitte in der Sandbox zusätzlich
     freigegeben lassen (dort teste ich neue Versionen).
   - index.html, flutter_bootstrap.js und main.dart.js bitte mit
     "Cache-Control: no-cache" ausliefern.
2. Live-Zugangsdaten: die Live-URL von Flurbocash und die
   Live-API-Keys für SB, AT und CO.
   Außerdem die Live-location_ids: Von dir habe ich bisher nur GO (3)
   und CO (5). Welche haben SB, AT und BT?
   Kommen die Handys im Schauburg-AP an allen drei Standorten an
   kassenabrechnung.c137-prime.de, Flurbocash (live) und
   api.anthropic.com?
3. Smartphones für AT und CO: Welches Modell, und wann sind sie da?
   Bekommt die SB auch ein neues?
4. Termin: Wir haben Montag, den 4.1.2027 vereinbart. Damit ich die
   Handys vorher in Ruhe einrichten und von der neuen Adresse aus
   einen Testversand in die Sandbox machen kann, bräuchte ich 1 und 2
   bis etwa 18.12. Klappt das? AT und CO folgen, sobald die Handys da
   sind.
   Die erste echte Abrechnung im Livesystem ist dann die vom 4.1.
   Hast du am 5.1. kurz Zeit, mit mir in Flurbocash nachzusehen, ob
   sie vollständig angekommen ist?

Für die Beleg-Scans brauchst Du noch ein eigenes KI-Konto. Ein API-Key für alle Standorte reicht. Noch läuft es über meinen Account, das genügt noch bis zum Start im Januar.

LG . Paco
