import 'package:flutter/material.dart';
import 'package:kino_bar_app/config/app_version.dart';
import 'package:kino_bar_app/config/feature_flags.dart';
import 'package:kino_bar_app/domain/ungesendete_abrechnungen.dart';
import 'package:kino_bar_app/models/kino.dart';
import 'package:kino_bar_app/models/tagesabschluss_final.dart';
import 'package:kino_bar_app/theme/app_farben.dart';
import 'package:kino_bar_app/pages/kinoauswahl_seite.dart';
import 'package:kino_bar_app/pages/datenschutz_seite.dart';
import 'package:kino_bar_app/pages/einstellungen_seite.dart';
import 'package:kino_bar_app/pages/kurzeinstieg_seite.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt1_seite.dart';
import 'package:kino_bar_app/pages/uebertrag_umschlag_seite.dart';
import 'package:kino_bar_app/pages/verlauf_detail_seite.dart';
import 'package:kino_bar_app/pages/verlauf_seite.dart';
import 'package:kino_bar_app/pages/getraenke_auffuellen_seite.dart';
import 'package:kino_bar_app/pages/wechselgeld_pruefen_seite.dart';
import 'package:kino_bar_app/services/geraete_einrichtung.dart';
import 'package:kino_bar_app/storage/lokaler_speicher.dart';
import 'package:kino_bar_app/utils/datums_helper.dart';
import 'package:kino_bar_app/utils/route_observer.dart';

class StartmenueSeite extends StatefulWidget {
  const StartmenueSeite({super.key, required this.kino});

  static const String routenName = '/start-menu';

  final Kino kino;

  @override
  State<StartmenueSeite> createState() => _StartmenueSeiteState();
}

/// Lädt "heutige Abschlüsse" und "Standort-Modus" zentral und hält sie über
/// RouteAware aktuell: Kehrt man von einer anderen Seite (z. B. Verlauf,
/// nach Löschen/Erstellen einer Abrechnung) per pop() zur Startseite zurück,
/// wird die bereits existierende Widget-Instanz NICHT neu erzeugt — ein
/// simples initState()-Laden (oder ein FutureBuilder mit inline erzeugtem
/// Future) bliebe daher auf dem veralteten Stand hängen. didPopNext() löst
/// stattdessen ein frisches Nachladen aus.
class _StartmenueSeiteState extends State<StartmenueSeite> with RouteAware {
  List<TagesabschlussFinal>? _heutigeAbschluesse;
  String? _standortModus;
  bool _abrechnungHeuteGesendet = false;
  bool _versandHeuteNichtBestaetigt = false;
  // Was auf diesem Gerät für den Standort noch fehlt (Run 511).
  List<String> _fehlendeEinrichtung = const <String>[];
  // Ungesendete Abrechnungen früherer Tage (Run 525, Audit A3).
  List<TagesabschlussFinal> _ungesendeteFruehereTage =
      const <TagesabschlussFinal>[];

  Kino get kino => widget.kino;

  // Run 523 (V1a): Kommt die App aus dem Hintergrund zurück (z. B. am
  // nächsten Morgen, ohne dass zwischendurch navigiert wurde), Status neu
  // prüfen — sonst blieb der grüne Haken vom Vortag stehen.
  late final AppLifecycleListener _lebenszyklus;

  @override
  void initState() {
    super.initState();
    _lebenszyklus = AppLifecycleListener(onResume: _beiRueckkehrInDieApp);
    _ladeDaten();
  }

  /// Nur, wenn das Startmenü gerade oben liegt: liegt eine andere Seite
  /// darüber, lädt [didPopNext] ohnehin beim Zurückkehren neu, und ein
  /// Standortwechsel-Umleiten aus [_ladeDaten] würde sonst die obere
  /// Seite ersetzen.
  void _beiRueckkehrInDieApp() {
    if (!mounted) return;
    if (ModalRoute.of(context)?.isCurrent ?? true) _ladeDaten();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ModalRoute<dynamic>? route = ModalRoute.of(context);
    if (route is PageRoute<dynamic>) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    _lebenszyklus.dispose();
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    _ladeDaten();
  }

  Future<void> _ladeDaten() async {
    final List<TagesabschlussFinal> heutige =
        await LokalerSpeicher.ladeHeutigeFinaleTagesabschluesse(kino.id);
    final String? standortModus = await LokalerSpeicher.ladeStandortModus();
    final bool abrechnungHeuteGesendet =
        await _pruefeAbrechnungHeuteGesendet();
    final bool versandHeuteNichtBestaetigt =
        await _pruefeVersandHeuteNichtBestaetigt();
    List<String> fehlendeEinrichtung = const <String>[];
    try {
      fehlendeEinrichtung = await GeraeteEinrichtung.fehlendePunkte(kino.id);
    } catch (_) {
      // Nur ein Hinweis — darf das Startmenü nie blockieren.
    }
    List<TagesabschlussFinal> ungesendeteFruehereTage =
        const <TagesabschlussFinal>[];
    try {
      // Ohne Flurbocash-Anbindung wird nie gesendet — dann kein Hinweis.
      if (await FeatureFlags.apiUploadAktiv()) {
        ungesendeteFruehereTage = UngesendeteAbrechnungen.fruehererTage(
          await LokalerSpeicher.ladeFinaleTagesabschluesseNeuesteProTag(
            kino.id,
          ),
        );
      }
    } catch (_) {
      // Nur ein Hinweis — darf das Startmenü nie blockieren.
    }
    if (!mounted) {
      return;
    }
    // Standort wurde in den Einstellungen gewechselt, während diese Seite
    // im Navigator-Stack lag (z. B. per Zurück-Navigation erreicht) — die
    // Widget-Instanz zeigt noch den alten Standort, also auf die Seite
    // des jetzt aktiven Standorts umleiten statt die veraltete zu zeigen.
    if (standortModus != null && standortModus != kino.id) {
      Navigator.of(context).pushReplacementNamed(
        StartmenueSeite.routenName,
        arguments: standortModus,
      );
      return;
    }
    setState(() {
      _heutigeAbschluesse = heutige;
      _standortModus = standortModus;
      _abrechnungHeuteGesendet = abrechnungHeuteGesendet;
      _versandHeuteNichtBestaetigt = versandHeuteNichtBestaetigt;
      _fehlendeEinrichtung = fehlendeEinrichtung;
      _ungesendeteFruehereTage = ungesendeteFruehereTage;
    });
  }

  /// Die Sende-Bestätigung aus Schritt 3 speichert seit Run 402 neben der
  /// Signatur (siehe _sendeSignatur() in tagesabschluss_schritt3_seite.dart,
  /// enthält seit Run 401 kein Datumsfeld mehr) separat das logische
  /// Sendedatum — hier wird nur geprüft, ob dieses Datum zum heutigen
  /// logischen Datum passt, ohne die vollen Abschlussdaten neu laden zu
  /// müssen.
  Future<bool> _pruefeAbrechnungHeuteGesendet() async {
    final String? gespeichertesDatum =
        await LokalerSpeicher.ladeSendeBestaetigungDatum(kino.id);
    if (gespeichertesDatum == null) {
      return false;
    }
    return gespeichertesDatum == DatumsHelper.logischesIsoDatum();
  }

  /// Analog zu [_pruefeAbrechnungHeuteGesendet], aber für den
  /// Warn-Status aus LokalerSpeicher.markiereVersandNichtBestaetigt()
  /// (Run 448) — ein heute versuchter, aber nicht bestätigter Versand.
  Future<bool> _pruefeVersandHeuteNichtBestaetigt() async {
    final String? gespeichertesDatum =
        await LokalerSpeicher.ladeVersandNichtBestaetigtDatum(kino.id);
    if (gespeichertesDatum == null) {
      return false;
    }
    return gespeichertesDatum == DatumsHelper.logischesIsoDatum();
  }

  /// Roter Hinweis, wenn das Gerät nicht fertig eingerichtet ist (Run
  /// 511). Eine Zeile, Details per Antippen — damit er auch auf kleinen
  /// Handys nichts vom Startmenü verdrängt.
  Widget _einrichtungsHinweis(BuildContext context) {
    return InkWell(
      onTap: () => showDialog<void>(
        context: context,
        builder: (BuildContext dialogContext) => AlertDialog(
          title: const Text('Handy nicht fertig eingerichtet'),
          content: Text(
            '${_fehlendeEinrichtung.map((String p) => '• $p').join('\n')}'
            '\n\nSo kommen Abrechnungen eventuell nicht im Büro an. '
            'Bitte gib der Leitung Bescheid.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: <Widget>[
            Icon(Icons.error, color: Colors.red.shade700, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Handy nicht fertig eingerichtet – antippen',
                style: TextStyle(
                  color: Colors.red.shade700,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.red.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Roter Hinweis auf nicht gesendete Abrechnungen früherer Tage (Run
  /// 525, Audit A3). Eine Abrechnung: direkt deren Verlaufsseite mit
  /// "Jetzt senden"; mehrere: der Verlauf. Beim Zurückkehren lädt
  /// [didPopNext] neu, nach erfolgreichem Senden verschwindet der Hinweis.
  Widget _ungesendetHinweis(BuildContext context) {
    final List<TagesabschlussFinal> offen = _ungesendeteFruehereTage;
    final String text;
    if (offen.length == 1) {
      final DateTime tag = offen.first.datum;
      text = 'Abrechnung vom ${tag.day.toString().padLeft(2, '0')}.'
          '${tag.month.toString().padLeft(2, '0')}. nicht gesendet '
          '– antippen';
    } else {
      text = '${offen.length} Abrechnungen nicht gesendet – antippen';
    }
    return InkWell(
      onTap: () {
        if (offen.length == 1) {
          Navigator.of(context).pushNamed(
            VerlaufDetailSeite.routenName,
            arguments: offen.first,
          );
        } else {
          _oeffneVerlauf(context);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: <Widget>[
            Icon(Icons.error, color: Colors.red.shade700, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: Colors.red.shade700,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.red.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _oeffneTagesabschlussSchritt1(BuildContext context) {
    Navigator.of(context).pushNamed(
      TagesabschlussSchritt1Seite.routenName,
      arguments: TagesabschlussSchritt1Argumente(
        kinoId: kino.id,
        kinoName: kino.name,
      ),
    );
  }

  Future<void> _oeffneUebertragUmschlag(BuildContext context) async {
    final List<TagesabschlussFinal> heutige =
        _heutigeAbschluesse ?? <TagesabschlussFinal>[];

    if (heutige.isEmpty) {
      await showDialog<void>(
        context: context,
        builder: (BuildContext dialogContext) => AlertDialog(
          content: const Text('Du musst erst eine Abrechnung durchführen.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    // `heutige` kommt aus LokalerSpeicher.ladeHeutigeFinaleTagesabschluesse(),
    // die pro Kalendertag nur noch den zuletzt erstellten Eintrag liefert
    // (siehe ladeFinaleTagesabschluesseNeuesteProTag()) — fuer "heute" kann
    // die Liste also nie mehr als einen Eintrag enthalten, eine Auswahl
    // zwischen mehreren Abrechnungen ist damit nicht mehr noetig.
    Navigator.of(context).pushNamed(
      UebertragUmschlagSeite.routenName,
      arguments: heutige.first,
    );
  }

  void _oeffneEinstellungen(BuildContext context) {
    Navigator.of(context).pushNamed(EinstellungenSeite.routenName);
  }

  void _oeffneVerlauf(BuildContext context) {
    Navigator.of(context).pushNamed(VerlaufSeite.routenName, arguments: kino.id);
  }

  void _oeffneKurzeinstieg(BuildContext context) {
    Navigator.of(context).pushNamed(KurzeinstiegSeite.routenName);
  }

  void _oeffneWechselgeldPruefen(BuildContext context) {
    Navigator.of(context).pushNamed(
      WechselgeldPruefenSeite.routenName,
      arguments: kino.id,
    );
  }

  void _oeffneGetraenkeAuffuellen(BuildContext context) {
    Navigator.of(context).pushNamed(
      GetraenkeAuffuellenSeite.routenName,
      arguments: kino.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool uebertragAktiv =
        (_heutigeAbschluesse ?? <TagesabschlussFinal>[]).isNotEmpty;
    final bool zeigeKinoWechseln = _standortModus == null;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        backgroundColor: AppFarben.appBarRot,
        foregroundColor: Colors.white,
        title: Text(
          '${kino.name} Abrechnung',
          style: const TextStyle(fontWeight: FontWeight.normal),
        ),
        actions: <Widget>[
          if (zeigeKinoWechseln)
            TextButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).pushReplacementNamed(KinoauswahlSeite.routenName);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              child: const Text('Kino wechseln'),
            ),
        ],
      ),
      body: Stack(
        children: <Widget>[
          Positioned(
            left: 0,
            right: 0,
            bottom: -5,
            child: Opacity(
              opacity: 0.3,
              child: Image.asset(
                'assets/images/demo_people.png',
                fit: BoxFit.fitWidth,
                color: AppFarben.appBarRot,
                colorBlendMode: BlendMode.srcATop,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (_fehlendeEinrichtung.isNotEmpty)
                  _einrichtungsHinweis(context),
                if (_ungesendeteFruehereTage.isNotEmpty)
                  _ungesendetHinweis(context),
                if (_fehlendeEinrichtung.isEmpty &&
                    _ungesendeteFruehereTage.isEmpty)
                  const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => _oeffneTagesabschlussSchritt1(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppFarben.fokusFarbe,
                    foregroundColor: Colors.black87,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const Text('Kassenabrechnung (4 Schritte)'),
                      if (_abrechnungHeuteGesendet) ...<Widget>[
                        const SizedBox(width: 8),
                        const Icon(Icons.check_circle, color: Colors.green),
                      ] else if (_versandHeuteNichtBestaetigt) ...<Widget>[
                        // Heute wurde versucht zu senden, aber nicht
                        // bestätigt (Run 448) — bewusst ein anderes
                        // Icon-Symbol als der Haken, siehe
                        // tagesabschluss_schritt3_seite.dart.
                        const SizedBox(width: 8),
                        const Icon(Icons.error, color: Colors.red),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => _oeffneUebertragUmschlag(context),
                  style: uebertragAktiv
                      ? null
                      : ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade400,
                          foregroundColor: Colors.grey.shade700,
                        ),
                  child: const Text('Übertrag auf Umschlag'),
                ),
                if (kino.hatWechselgeld) ...<Widget>[
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => _oeffneWechselgeldPruefen(context),
                    child: const Text('Wechselgeld prüfen'),
                  ),
                ],
                if (kino.hatGetraenke) ...<Widget>[
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => _oeffneGetraenkeAuffuellen(context),
                    child: const Text('Getränke auffüllen'),
                  ),
                ],
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => _oeffneEinstellungen(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppFarben.appBarRotGedaempft,
                  ),
                  child: const Text('Einstellungen'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => _oeffneVerlauf(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppFarben.appBarRotGedaempft,
                  ),
                  child: const Text('Verlauf'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => _oeffneKurzeinstieg(context),
                  child: const Text('Hilfe'),
                ),
                const SizedBox(height: 12),
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.of(
                      context,
                    ).pushNamed(DatenschutzSeite.routenName),
                    child: const Text(
                      'Datenschutzhinweise',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppFarben.subtilerText,
                        decoration: TextDecoration.underline,
                        decorationColor: AppFarben.subtilerText,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                const Center(
                  child: Text(
                    AppVersion.text,
                    style: TextStyle(fontSize: 13, color: AppFarben.subtilerText),
                  ),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Image.asset(
                    'assets/images/qr_webapp_github.png',
                    width: 100,
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
