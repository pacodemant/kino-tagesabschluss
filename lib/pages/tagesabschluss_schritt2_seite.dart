import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:kino_bar_app/models/kassenzeile.dart';
import 'package:kino_bar_app/domain/kartenart_abgleich.dart';
import 'package:kino_bar_app/domain/tagesabschluss_berechnung.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt3_seite.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:kino_bar_app/models/beleg_scan_ergebnis.dart';
import 'package:kino_bar_app/models/kino.dart';
import 'package:kino_bar_app/models/terminal_eintrag.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/controller/schritt2_fokus_helper.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/controller/schritt2_zahlungsart_entwurf.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/controller/schritt2_terminal_felder.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/models/ausgaben_zeile.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/models/zahlungsart_zeile.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/sections/schritt2_ec_beleg_sub_kacheln.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/sections/schritt2_ec_beleg_terminal_id_zeile.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/sections/schritt2_ec_belege_kachel_section.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/scroll/schritt2_scroll_helper.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/ui/schritt2_ui_builder.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/ui/schritt2_body_content.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt2/ui/schritt2_gruppen_orchestrierung.dart';
import 'package:kino_bar_app/services/api_upload_service.dart';
import 'package:kino_bar_app/services/beleg_scan_service.dart';
import 'package:kino_bar_app/services/terminal_ids_config_service.dart';
import 'package:kino_bar_app/services/zahlungsarten_config_service.dart';
import 'package:kino_bar_app/services/dev_modus.dart';
import 'package:kino_bar_app/widgets/loeschen_dialog.dart';
import 'package:kino_bar_app/widgets/uebertrag_umschlag_inhalt.dart';
import 'package:kino_bar_app/widgets/dev_tools_panel.dart';
import 'package:kino_bar_app/storage/lokaler_speicher.dart';
import 'package:kino_bar_app/utils/datums_helper.dart';
import 'package:kino_bar_app/theme/app_farben.dart';
import 'package:kino_bar_app/utils/beleg_foto_komprimierung.dart';
import 'package:kino_bar_app/utils/controller_dispose_mixin.dart';
import 'package:kino_bar_app/utils/feld_navigation_helper.dart';
import 'package:kino_bar_app/utils/schritt_auswahl_bottom_sheet_helper.dart';
import 'package:kino_bar_app/utils/tid_eingabe.dart';
import 'package:kino_bar_app/widgets/beleg_scan_bestaetigen_dialog.dart';
import 'package:kino_bar_app/widgets/hinweis_snackbar.dart';
import 'package:kino_bar_app/widgets/help_button.dart';
import 'package:kino_bar_app/widgets/seitenwechsel_warnung_helper.dart';
import 'package:kino_bar_app/widgets/tagesabschluss_header.dart';
import 'package:kino_bar_app/widgets/tagesabschluss_scaffold.dart';

class TagesabschlussSchritt2Argumente {
  const TagesabschlussSchritt2Argumente({
    required this.kinoId,
    required this.kinoName,
    required this.scheineCent,
    required this.loseMuenzenCent,
    required this.rollenCent,
    required this.umschlaegeCent,
    required this.wechselgeldSollwertCent,
    required this.barBestandAbzglWechselgeldCent,
    this.wechselgeldEntnahmeCent,
    this.wechselgeldEntnahmeGrund,
    required this.stueckzahlen,
    required this.loseMuenzenNachArtCent,
    this.umschlaege,
    this.zielSchrittBeimSprung,
  });

  final String kinoId;
  final String kinoName;
  final int scheineCent;
  final int loseMuenzenCent;
  final int rollenCent;
  final int umschlaegeCent;
  final int wechselgeldSollwertCent;
  final int barBestandAbzglWechselgeldCent;
  final int? wechselgeldEntnahmeCent;
  final String? wechselgeldEntnahmeGrund;
  final Map<String, int> stueckzahlen;
  final Map<String, int> loseMuenzenNachArtCent;
  final List<UmschlagEintrag>? umschlaege;
  /// Nur beim AppBar-Schritt-Sprung gesetzt (z.B. 3 oder 4): sobald diese
  /// Seite aufgebaut ist, wird automatisch weitergesprungen — mit den
  /// gleichen Bestätigungs-/Pflichtfeld-Dialogen wie beim regulären
  /// "Weiter"-Button. Bleibt null bei normaler Navigation.
  final int? zielSchrittBeimSprung;
}

class TagesabschlussSchritt2Seite extends StatefulWidget {
  const TagesabschlussSchritt2Seite({
    super.key,
    required this.kinoId,
    required this.kinoName,
    required this.scheineCent,
    required this.loseMuenzenCent,
    required this.rollenCent,
    required this.umschlaegeCent,
    required this.wechselgeldSollwertCent,
    required this.barBestandAbzglWechselgeldCent,
    this.wechselgeldEntnahmeCent,
    this.wechselgeldEntnahmeGrund,
    required this.stueckzahlen,
    required this.loseMuenzenNachArtCent,
    this.umschlaege,
    this.zielSchrittBeimSprung,
  });

  static const String routenName = '/closure-step-2';

  final String kinoId;
  final String kinoName;
  final int scheineCent;
  final int loseMuenzenCent;
  final int rollenCent;
  final int umschlaegeCent;
  final int wechselgeldSollwertCent;
  final int barBestandAbzglWechselgeldCent;
  final int? wechselgeldEntnahmeCent;
  final String? wechselgeldEntnahmeGrund;
  final Map<String, int> stueckzahlen;
  final Map<String, int> loseMuenzenNachArtCent;
  final List<UmschlagEintrag>? umschlaege;
  final int? zielSchrittBeimSprung;

  @override
  State<TagesabschlussSchritt2Seite> createState() =>
      _TagesabschlussSchritt2SeiteState();
}

class _TagesabschlussSchritt2SeiteState
    extends State<TagesabschlussSchritt2Seite>
    with ControllerDisposeMixin {
  static const double _devToolsPanelHoehe = 68;
  final FeldNavigationHelper _navHelper = const FeldNavigationHelper();
  final Schritt2FokusHelper _fokusHelper = const Schritt2FokusHelper();
  final Schritt2ScrollHelper _scrollHelper = const Schritt2ScrollHelper();
  final SchrittAuswahlBottomSheetHelper _schrittAuswahlHelper =
      const SchrittAuswahlBottomSheetHelper();
  final Schritt2GruppenOrchestrierung _gruppenOrchestrierung =
      const Schritt2GruppenOrchestrierung();

  final TextEditingController _kinoSollController = TextEditingController();
  final TextEditingController _bistroSollController = TextEditingController();
  final TextEditingController _differenzAnfangsbestandController =
      TextEditingController();
  final FocusNode _kinoSollFocusNode = FocusNode();
  final FocusNode _bistroSollFocusNode = FocusNode();
  final FocusNode _differenzAnfangsbestandFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  final TapGestureRecognizer _belegdatenBearbeitenRecognizer =
      TapGestureRecognizer();
  final List<TextEditingController> _ecBelegController = <TextEditingController>[];
  final List<TextEditingController> _ecBelegLabelController = <TextEditingController>[];
  final List<FocusNode> _ecBelegFocusNode = <FocusNode>[];
  final List<FocusNode> _ecBelegLabelFocusNode = <FocusNode>[];
  final List<int> _ecBelegIds = <int>[];
  int _naechsteEcBelegId = 1;
  final List<String> _ecBelegLabels = <String>[];
  // Beleg-Foto (base64 + media_type) je Beleg-Index, parallel zu
  // _ecBelegLabels — '' = kein Foto (z. B. TID manuell statt gescannt
  // eingetragen).
  final List<String> _ecBelegFotosBase64 = <String>[];
  final List<String> _ecBelegFotosMediaTypen = <String>[];
  final List<bool> _ecUnterkachelAufgeklappt = <bool>[];
  final List<bool> _ecUnterkachelEditModus = <bool>[];
  final List<bool> _ecBelegScanGescannt = <bool>[];

  // Per-Beleg: Zahlungsarten und Scan-Status
  List<String> _zahlungsartKonfigNamen = <String>[];
  // Wird in initState gesetzt und in _autoFillDev() abgewartet, damit das
  // Dev-Auto-Fill nicht auf eine noch leere _zahlungsartKonfigNamen-Liste
  // trifft, wenn der Config-Asset-Fetch (im Web ein echter HTTP-Request,
  // siehe ZahlungsartenConfigService) noch nicht fertig ist.
  late final Future<List<String>> _zahlungsartKonfigFuture;
  final List<List<ZahlungsartZeile>> _zahlungsartZeilen = <List<ZahlungsartZeile>>[];
  final List<bool> _scanHatStattgefunden = <bool>[];
  final List<int?> _kartenartenGesamtBetragCent = <int?>[];
  final List<TextEditingController> _kartenartenGesamtBetragController = <TextEditingController>[];
  final List<FocusNode> _kartenartenGesamtBetragFocusNode = <FocusNode>[];
  final List<bool> _metadatenAufgeklappt = <bool>[];
  final List<bool> _metadatenNurAnzeige = <bool>[];

  final List<AusgabenZeile> _ausgaben = <AusgabenZeile>[];
  int _naechsteAusgabeId = 1;

  int _kinoSollCent = 0;
  int _bistroSollCent = 0;
  int _differenzAnfangsbestandCent = 0;
  final List<int> _ecBelegeCent = <int>[];
  bool _devToolsOffen = false;
  bool _devModusAktiv = false;
  int? _scanBelegIndex;
  bool get _scanLaeuft => _scanBelegIndex != null;

  /// Ob widget.kinoId ein eigenes Bistro-SOLL hat (seit Run 424 aus
  /// Kino.hatBistro; vorher als kinoId=='kino_04'-Vergleich an 4
  /// Stellen in dieser Datei dupliziert). Betrifft NUR das Bistro-SOLL
  /// -Feld (die Personalgetraenke-Kachel steht seit Run 492d in
  /// Schritt 1).
  bool get _hatBistro => KinoRepository.nachId(widget.kinoId)?.hatBistro ?? true;
  bool _validierungAusgeloest = false;
  bool _kinoSollBeruehrt = false;
  bool _bistroSollBeruehrt = false;
  bool _kartenartenGesamt1Beruehrt = false;
  bool _ecBelegLabel1Beruehrt = false;
  bool _laedt = true;
  DateTime _letzteAenderung = DateTime.now();

  // Scan-Metadaten
  String? _scanTerminalId;
  String? _scanDatum;
  String? _scanUhrzeit;
  String? _scanBelegNrVon;
  String? _scanBelegNrBis;
  final TextEditingController _scanDatumController = TextEditingController();
  final TextEditingController _scanUhrzeitController =
      TextEditingController();
  final TextEditingController _scanBelegNrVonController =
      TextEditingController();
  final TextEditingController _scanBelegNrBisController =
      TextEditingController();
  final FocusNode _scanDatumFocusNode = FocusNode();
  final FocusNode _scanUhrzeitFocusNode = FocusNode();
  final FocusNode _scanBelegNrVonFocusNode = FocusNode();
  final FocusNode _scanBelegNrBisFocusNode = FocusNode();

  // EC-Kachel
  bool _ecKachelAufgeklappt = false;

  /// Einmal beim Seitenaufbau geladen, damit sich eine TID reaktiv (ohne
  /// erneuten Async-Aufruf bei jedem build()) gegen die in den
  /// Einstellungen eingetragenen TIDs (Run 488) prüfen lässt — siehe
  /// _tidPasstNichtZurKonfiguration().
  List<String>? _erlaubteTids;

  /// Terminals des Standorts aus den Einstellungen (Run 490): ein EC-Feld
  /// je Gerät bei neuer Abrechnung, Gerätenummer im Beleg-Titel, Scan
  /// landet im Feld seiner TID, Hinweis bei fehlendem Beleg.
  List<TerminalEintrag> _terminals = const <TerminalEintrag>[];

  /// TIDs mit "Kein Beleg möglich" (Run 498): Terminal konnte keinen
  /// Kassenschnitt drucken. Im Entwurf gespeichert.
  final Set<String> _keinBelegMoeglichTids = <String>{};

  @override
  void initState() {
    super.initState();
    _verknuepfeFeldNavigationSchritt2(_kinoSollFocusNode);
    _verknuepfeFeldNavigationSchritt2(_bistroSollFocusNode);
    _verknuepfeFeldNavigationSchritt2(_differenzAnfangsbestandFocusNode);
    _setzeEcBelegAnzahl(1);
    _setzeAusgabenAnzahl(1);
    DevModus.istAktiv().then((bool aktiv) {
      setState(() {
        _devModusAktiv = aktiv;
      });
    });
    TerminalIdsConfigService.ladeTerminals(widget.kinoId).then((
      List<TerminalEintrag> terminals,
    ) {
      if (mounted) {
        setState(() {
          _terminals = terminals;
          _erlaubteTids =
              terminals.map((TerminalEintrag t) => t.tid).toList();
        });
      }
    });
    _scrollController.addListener(_beiScrollAenderung);
    FocusManager.instance.addListener(_beiGlobalerFokusAenderung);
    for (final FocusNode fn in <FocusNode>[
      _scanDatumFocusNode,
      _scanUhrzeitFocusNode,
      _scanBelegNrVonFocusNode,
      _scanBelegNrBisFocusNode,
    ]) {
      fn.addListener(() {
        if (mounted) setState(() {});
      });
    }
    _zahlungsartKonfigFuture = ZahlungsartenConfigService.laden();
    _zahlungsartKonfigFuture.then((List<String> liste) async {
      if (!mounted) return;
      _zahlungsartKonfigNamen = liste;
      setState(() {
        // Alle bestehenden Belege (mindestens Beleg 0) mit Konfigzeilen befüllen
        for (int b = 0; b < _zahlungsartZeilen.length; b++) {
          for (final ZahlungsartZeile z in _zahlungsartZeilen[b]) {
            z.dispose();
          }
          _zahlungsartZeilen[b] = List<ZahlungsartZeile>.generate(
            liste.length,
            (int i) => ZahlungsartZeile(liste[i]),
          );
        }
      });
      for (final List<ZahlungsartZeile> belegZeilen in _zahlungsartZeilen) {
        for (final ZahlungsartZeile zeile in belegZeilen) {
          zeile.betragFocusNode.addListener(() { if (mounted) setState(() {}); });
          _verknuepfeFeldNavigationSchritt2(zeile.betragFocusNode);
        }
      }
      await _ladeEntwurf();
      if (!mounted) return;
      _autoFokussiereNachLaden();
      if (widget.zielSchrittBeimSprung != null) {
        _weiterZuSchritt3(zielSchrittBeimSprung: widget.zielSchrittBeimSprung);
      }
    });
  }

  // Loest bei jeder Fokusaenderung im gesamten App-Baum ein setState aus,
  // damit z.B. der Next-Button auch ohne virtuelle Tastatur (Desktop-
  // Browser) sichtbar wird, sobald ein Feld fokussiert ist.
  void _beiGlobalerFokusAenderung() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_beiGlobalerFokusAenderung);
    _kinoSollController.dispose();
    _bistroSollController.dispose();
    _differenzAnfangsbestandController.dispose();
    _kinoSollFocusNode.dispose();
    _bistroSollFocusNode.dispose();
    _differenzAnfangsbestandFocusNode.dispose();
    _scrollController.dispose();
    _belegdatenBearbeitenRecognizer.dispose();
    _scanDatumController.dispose();
    _scanUhrzeitController.dispose();
    _scanBelegNrVonController.dispose();
    _scanBelegNrBisController.dispose();
    _scanDatumFocusNode.dispose();
    _scanUhrzeitFocusNode.dispose();
    _scanBelegNrVonFocusNode.dispose();
    _scanBelegNrBisFocusNode.dispose();
    disposeControllers(_kartenartenGesamtBetragController);
    disposeFocusNodes(_kartenartenGesamtBetragFocusNode);
    disposeControllers(_ecBelegController);
    disposeControllers(_ecBelegLabelController);
    disposeFocusNodes(_ecBelegFocusNode);
    disposeFocusNodes(_ecBelegLabelFocusNode);
    for (final AusgabenZeile zeile in _ausgaben) {
      zeile.dispose();
    }
    for (final List<ZahlungsartZeile> belegZeilen in _zahlungsartZeilen) {
      for (final ZahlungsartZeile zeile in belegZeilen) {
        zeile.dispose();
      }
    }
    super.dispose();
  }

  /// Setzt nach dem Wiederherstellen eines Entwurfs den Zustand der
  /// Zahlungsart-Zeilen eines Belegs. Bei vollständigen/konsistenten Daten
  /// (Summe der Zeilen == Gesamtbetrag) bleibt die Tabelle als
  /// Zusammenfassung (shown). Bei unvollständigen Daten (z. B. bereits eine
  /// Kartenart erfasst, aber der Gesamtbetrag noch leer) wird der Beleg
  /// direkt aufgeklappt zur Bearbeitung angezeigt, analog zu
  /// _manuellBearbeitenAktivieren()/_pruefePflichtfelderVorSchritt3() —
  /// sonst wirkt die Kachel nach dem Neuladen fälschlich vollständig,
  /// obwohl z. B. das Pflichtfeld "Gesamt (laut Beleg)" noch leer ist.
  void _wendeZahlungsartZustandNachLadenAn(int belegIndex) {
    if (belegIndex >= _zahlungsartZeilen.length) return;
    final List<ZahlungsartZeile> zeilen = _zahlungsartZeilen[belegIndex];
    final int summeCent = zeilen.fold<int>(
      0,
      (int summe, ZahlungsartZeile z) => summe + (z.betragCentWert ?? 0),
    );
    final int? gesBetrag = belegIndex < _kartenartenGesamtBetragCent.length
        ? _kartenartenGesamtBetragCent[belegIndex]
        : null;
    final bool vollstaendig = gesBetrag != null && summeCent == gesBetrag;
    if (vollstaendig) {
      for (final ZahlungsartZeile zeile in zeilen) {
        if (zeile.betragCentWert != null) {
          zeile.zustand = ZeilenZustand.shown;
        }
      }
      return;
    }
    if (summeCent == 0) return;
    for (final ZahlungsartZeile zeile in zeilen) {
      zeile.zustand = ZeilenZustand.editing;
    }
    // Run 499: Unterkachel bleibt zu, die Weiter-Prüfung öffnet sie bei
    // Bedarf.
  }

  /// Neue Abrechnung ohne Entwurf von heute (Run 490): ein EC-Feld je in
  /// den Einstellungen eingetragenem Terminal, TID vorausgefüllt. Ohne
  /// Terminals bleibt es bei einem leeren Feld wie bisher.
  Future<void> _bereiteTerminalFelderVor() async {
    final List<TerminalEintrag> terminals =
        await TerminalIdsConfigService.ladeTerminals(widget.kinoId);
    if (!mounted || terminals.isEmpty) return;
    setState(() {
      _terminals = terminals;
      _erlaubteTids = terminals.map((TerminalEintrag t) => t.tid).toList();
      _setzeEcBelegAnzahl(terminals.length);
      for (int i = 0; i < terminals.length; i++) {
        _ecBelegLabels[i] = terminals[i].tid;
        _setzeControllerText(_ecBelegLabelController[i], terminals[i].tid);
        // Zugeklappt: Scannen geht direkt über den Kamera-Knopf im Titel.
        if (terminals.length > 1) {
          _ecUnterkachelAufgeklappt[i] = false;
          _ecUnterkachelEditModus[i] = false;
        }
      }
      // Run 497: EC-Kachel offen, damit alle Terminals (zugeklappt) als
      // zu scannende Belege sichtbar sind.
      if (terminals.length > 1) _ecKachelAufgeklappt = true;
    });
  }

  /// Gerätenummer zur TID [label] aus den Einstellungen, sonst null.
  String? _geraeteNummer(String label) {
    final String tid = TidEingabe.bereinige(label);
    for (final TerminalEintrag t in _terminals) {
      if (t.tid == tid && t.nummer.isNotEmpty) return t.nummer;
    }
    return null;
  }

  /// Siehe [Schritt2TerminalFelder.istLeererTerminalPlatz] (Run 490).
  bool _istLeererTerminalPlatz(int j) =>
      Schritt2TerminalFelder.istLeererTerminalPlatz(
        terminals: _terminals,
        feldAnzahl: _ecBelegController.length,
        label: _ecBelegLabels[j],
        betragCent: _ecBelegeCent[j],
        gescannt: j < _scanHatStattgefunden.length && _scanHatStattgefunden[j],
        gesamtBetragText: _kartenartenGesamtBetragController[j].text,
      );

  /// Feld [j] gilt als "keine Umsätze" (Run 492): TID eingetragen und
  /// EC-Gesamtbetrag ausdrücklich 0,00 € — gescannt oder, wenn der Scan
  /// nicht ging, von Hand eingetragen. Seit Run 495a ohne eigenen Knopf
  /// (Paco 2026-10-25: auch bei 0 € wird der Kassenschnitt gescannt).
  bool _keineUmsaetzeAktiv(int j) {
    final String tid = TidEingabe.bereinige(_ecBelegLabels[j]);
    return tid.isNotEmpty &&
        _ecBelegeCent[j] == 0 &&
        j < _kartenartenGesamtBetragCent.length &&
        _kartenartenGesamtBetragCent[j] == 0;
  }

  /// Feld [j] ist als "Kein Beleg möglich" markiert (Run 498) und hat
  /// weiterhin keinen Beleg — ein erfasster Betrag geht vor.
  bool _keinBelegMoeglichAktiv(int j) {
    final String tid = TidEingabe.bereinige(_ecBelegLabels[j]);
    return tid.isNotEmpty &&
        _keinBelegMoeglichTids.contains(tid) &&
        _ecBelegeCent[j] == 0 &&
        !_keineUmsaetzeAktiv(j);
  }

  /// Hebt "Kein Beleg möglich" für Feld [j] auf (Run 498).
  void _keinBelegAufheben(int j) {
    setState(() {
      _keinBelegMoeglichTids.remove(TidEingabe.bereinige(_ecBelegLabels[j]));
      _letzteAenderung = DateTime.now();
    });
    _speichereEntwurf();
  }

  /// Feld [j] eines eingetragenen Terminals hat weder Betrag noch
  /// 0,00 € noch "Kein Beleg möglich" → Beleg fehlt (Pflicht vor
  /// Schritt 3).
  bool _terminalBelegFehlt(int j) {
    final String tid = TidEingabe.bereinige(_ecBelegLabels[j]);
    return tid.isNotEmpty &&
        _terminals.any((TerminalEintrag t) => t.tid == tid) &&
        _ecBelegeCent[j] == 0 &&
        !_keineUmsaetzeAktiv(j) &&
        !_keinBelegMoeglichAktiv(j);
  }

  /// Vermerke, die erst beim Senden an den Kommentar kommen (Run 498):
  /// 0,00 € von Hand (Run 495a) und "Kein Beleg möglich".
  List<String> _sendeVermerke() => <String>[
        for (final String tid in _nichtGescannteKeineUmsaetzeTids())
          Schritt2TerminalFelder.scanVermerk(tid),
        for (int j = 0; j < _ecBelegLabels.length; j++)
          if (_keinBelegMoeglichAktiv(j))
            Schritt2TerminalFelder.keinBelegVermerk(
              TidEingabe.bereinige(_ecBelegLabels[j]),
              _geraeteNummer(_ecBelegLabels[j]),
            ),
      ];

  /// "keine Umsätze"-TIDs, deren 0,00 € von Hand statt per Scan kamen —
  /// Schritt 3 vermerkt sie im Kommentar (Run 495a).
  List<String> _nichtGescannteKeineUmsaetzeTids() => <String>[
        for (int j = 0; j < _ecBelegLabels.length; j++)
          if (_keineUmsaetzeAktiv(j) &&
              !(j < _scanHatStattgefunden.length && _scanHatStattgefunden[j]))
            TidEingabe.bereinige(_ecBelegLabels[j]),
      ];

  /// Pflicht vor Schritt 3 (Run 492, Paco: alle Terminals Pflicht): jedes
  /// eingetragene Terminal braucht einen Betrag oder 0,00 € (seit Run
  /// 495a statt Knopf "heute keine Umsätze"). Fehlt das Feld eines Terminals (gelöscht), wird es wieder
  /// angelegt. Ohne eingetragene Terminals keine Prüfung.
  Future<bool> _pruefeAlleTerminalsErfasst() async {
    if (_terminals.isEmpty) return true;
    for (final TerminalEintrag t in _terminals) {
      final bool hatFeld = _ecBelegLabels
          .any((String l) => TidEingabe.bereinige(l) == t.tid);
      if (hatFeld) continue;
      final int frei = _ecBelegController.length == 1 &&
              _ecBelegLabels[0].trim().isEmpty &&
              _ecBelegeCent[0] == 0
          ? 0
          : -1;
      if (frei < 0) _ecBelegHinzufuegen();
      final int j = frei < 0 ? _ecBelegController.length - 1 : 0;
      setState(() {
        _ecBelegLabels[j] = t.tid;
        _setzeControllerText(_ecBelegLabelController[j], t.tid);
      });
    }
    final List<int> offen = <int>[
      for (int j = 0; j < _ecBelegController.length; j++)
        if (_terminalBelegFehlt(j)) j,
    ];
    if (offen.isEmpty) return true;
    // Run 497: nur die EC-Kachel öffnen; die Unterkacheln bleiben zu,
    // Gerät + TID und Kamera stehen im Titel.
    setState(() => _ecKachelAufgeklappt = true);
    final List<String> offeneTids = <String>[
      for (final int j in offen) TidEingabe.bereinige(_ecBelegLabels[j]),
    ];
    final Set<String> angehakt = <String>{};
    // true = weiter, String = "manuell eingeben" für diese TID (Run 499).
    final Object? weiter = await showDialog<Object>(
      context: context,
      builder: (BuildContext ctx) => StatefulBuilder(
        builder: (BuildContext ctx, StateSetter setDialogState) =>
            AlertDialog(
          title: const Text('Beleg fehlt'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Bitte für jedes Terminal den Kassenschnitt scannen – '
                  'auch ohne Umsatz. Geht der Scan nicht, 0,00 € als '
                  'EC-Gesamtbetrag eintragen.\n\n'
                  'Kein Beleg erfasst für:',
                ),
                for (final String tid in offeneTids) ...<Widget>[
                  const SizedBox(height: 8),
                  Text(
                    '${_geraeteNummer(tid) == null ? '' : 'Gerät ${_geraeteNummer(tid)} · '}TID $tid',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      key: ValueKey<String>('manuell_$tid'),
                      onPressed: () => Navigator.of(ctx).pop(tid),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text('manuell eingeben'),
                    ),
                  ),
                  CheckboxListTile(
                    key: ValueKey<String>('kein_beleg_$tid'),
                    value: angehakt.contains(tid),
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text('Kein Beleg möglich'),
                    onChanged: (bool? an) => setDialogState(() {
                      if (an == true) {
                        angehakt.add(tid);
                      } else {
                        angehakt.remove(tid);
                      }
                    }),
                  ),
                ],
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Zurück'),
            ),
            ElevatedButton(
              onPressed: angehakt.length == offeneTids.length
                  ? () => Navigator.of(ctx).pop(true)
                  : null,
              child: const Text('Weiter'),
            ),
          ],
        ),
      ),
    );
    if (!mounted) return false;
    if (weiter is String) {
      final int j = offen[offeneTids.indexOf(weiter)];
      setState(() => _oeffneBelegZurBearbeitung(j));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || j >= _kartenartenGesamtBetragFocusNode.length) return;
        final FocusNode fokus = _kartenartenGesamtBetragFocusNode[j];
        FocusScope.of(context).requestFocus(fokus);
        _macheFehlerfeldSichtbar(fokus);
      });
      return false;
    }
    if (weiter != true) return false;
    setState(() {
      _keinBelegMoeglichTids.addAll(offeneTids);
      _letzteAenderung = DateTime.now();
    });
    _speichereEntwurf();
    return true;
  }

  Future<void> _ladeEntwurf() async {
    final Map<String, dynamic>? daten =
        await LokalerSpeicher.ladeSchritt2Entwurf(widget.kinoId);
    if (daten == null || !mounted) {
      if (mounted) setState(() { _laedt = false; });
      await _bereiteTerminalFelderVor();
      return;
    }
    final String? gespeichertesDatum = daten['isoDatum'] as String?;
    if (gespeichertesDatum != DatumsHelper.logischesIsoDatum()) {
      setState(() { _laedt = false; });
      await _bereiteTerminalFelderVor();
      return;
    }

    final int kinoSollCent = (daten['kinoSollCent'] as num?)?.toInt() ?? 0;
    final int bistroSollCent = (daten['bistroSollCent'] as num?)?.toInt() ?? 0;
    final int differenzAnfangsbestandCent =
        (daten['differenzAnfangsbestandCent'] as num?)?.toInt() ?? 0;

    final List<int> ecBelege = <int>[];
    final Object? ecRoh = daten['ecBelegeCent'];
    if (ecRoh is List<dynamic>) {
      for (final dynamic wert in ecRoh) {
        ecBelege.add((wert as num?)?.toInt() ?? 0);
      }
    }
    if (ecBelege.isEmpty) {
      ecBelege.add(0);
    }

    final List<String> ecBelegeLabelsListe = <String>[];
    final Object? ecLabelsRoh = daten['ecBelegeLabels'];
    if (ecLabelsRoh is List<dynamic>) {
      for (final dynamic wert in ecLabelsRoh) {
        ecBelegeLabelsListe.add(TidEingabe.bereinige(wert?.toString() ?? ''));
      }
    }
    while (ecBelegeLabelsListe.length < ecBelege.length) {
      ecBelegeLabelsListe.add('');
    }

    final List<String> ecBelegeFotosBase64Liste = <String>[];
    final Object? ecFotosBase64Roh = daten['ecBelegeFotosBase64'];
    if (ecFotosBase64Roh is List<dynamic>) {
      for (final dynamic wert in ecFotosBase64Roh) {
        ecBelegeFotosBase64Liste.add(wert?.toString() ?? '');
      }
    }
    while (ecBelegeFotosBase64Liste.length < ecBelege.length) {
      ecBelegeFotosBase64Liste.add('');
    }

    final List<String> ecBelegeFotosMediaTypenListe = <String>[];
    final Object? ecFotosMediaTypenRoh = daten['ecBelegeFotosMediaTypen'];
    if (ecFotosMediaTypenRoh is List<dynamic>) {
      for (final dynamic wert in ecFotosMediaTypenRoh) {
        ecBelegeFotosMediaTypenListe.add(wert?.toString() ?? '');
      }
    }
    while (ecBelegeFotosMediaTypenListe.length < ecBelege.length) {
      ecBelegeFotosMediaTypenListe.add('');
    }

    // Ausgaben-Einzelposten laden; Fallback auf altes ausgabenCent-Feld
    List<int> ausgabenBetraege = <int>[];
    List<String> ausgabenLabelListe = <String>[];
    final Object? ausgabenBetraegeRoh = daten['ausgabenBetraegeCent'];
    if (ausgabenBetraegeRoh is List<dynamic>) {
      for (final dynamic wert in ausgabenBetraegeRoh) {
        ausgabenBetraege.add((wert as num?)?.toInt() ?? 0);
      }
    }
    final Object? ausgabenLabelsRoh = daten['ausgabenLabels'];
    if (ausgabenLabelsRoh is List<dynamic>) {
      for (final dynamic wert in ausgabenLabelsRoh) {
        ausgabenLabelListe.add(wert?.toString() ?? '');
      }
    }
    if (ausgabenBetraege.isEmpty) {
      final int altCent = (daten['ausgabenCent'] as num?)?.toInt() ?? 0;
      ausgabenBetraege.add(altCent);
      ausgabenLabelListe.add('');
    }
    while (ausgabenLabelListe.length < ausgabenBetraege.length) {
      ausgabenLabelListe.add('');
    }

    setState(() {
      _laedt = false;
      _setzeEcBelegAnzahl(ecBelege.length);
      _setzeAusgabenAnzahl(ausgabenBetraege.length);
      _kinoSollCent = kinoSollCent;
      _bistroSollCent = bistroSollCent;
      _differenzAnfangsbestandCent = differenzAnfangsbestandCent;
      for (int i = 0; i < ecBelege.length; i++) {
        _ecBelegeCent[i] = ecBelege[i];
        _ecBelegLabels[i] = ecBelegeLabelsListe[i];
        _ecBelegFotosBase64[i] = ecBelegeFotosBase64Liste[i];
        _ecBelegFotosMediaTypen[i] = ecBelegeFotosMediaTypenListe[i];
        // Run 497/499: Unterkacheln nach dem Laden zugeklappt.
        if (ecBelege.length > 1) _ecUnterkachelAufgeklappt[i] = false;
      }
      for (int i = 0; i < ausgabenBetraege.length; i++) {
        _ausgaben[i].betragCent = ausgabenBetraege[i];
        _ausgaben[i].label = ausgabenLabelListe[i];
      }
      // scanHatStattgefunden: neu List<bool>, rückwärtskompatibel bool
      final Object? scanRoh = daten['scanHatStattgefunden'];
      if (scanRoh is List<dynamic>) {
        for (int b = 0; b < _scanHatStattgefunden.length && b < scanRoh.length; b++) {
          _scanHatStattgefunden[b] = (scanRoh[b] as bool?) ?? false;
        }
      } else {
        if (_scanHatStattgefunden.isNotEmpty) {
          _scanHatStattgefunden[0] = (scanRoh as bool?) ?? false;
        }
      }
      _keinBelegMoeglichTids.clear();
      final Object? keinBelegRoh = daten['keinBelegMoeglichTids'];
      if (keinBelegRoh is List<dynamic>) {
        _keinBelegMoeglichTids.addAll(keinBelegRoh.whereType<String>());
      }
      _scanTerminalId = daten['scanTerminalId'] as String?;
      _scanDatum = daten['scanDatum'] as String?;
      _scanUhrzeit = daten['scanUhrzeit'] as String?;
      _scanBelegNrVon = daten['scanBelegNrVon'] as String?;
      _scanBelegNrBis = daten['scanBelegNrBis'] as String?;
      // kartenartenGesamtBetragCent: neu List<int?>, rückwärtskompatibel int?
      final Object? gesBetragRoh = daten['kartenartenGesamtBetragCent'];
      if (gesBetragRoh is List<dynamic>) {
        for (int b = 0; b < _kartenartenGesamtBetragCent.length && b < gesBetragRoh.length; b++) {
          _kartenartenGesamtBetragCent[b] = (gesBetragRoh[b] as num?)?.toInt();
        }
      } else if (_kartenartenGesamtBetragCent.isNotEmpty) {
        _kartenartenGesamtBetragCent[0] = (gesBetragRoh as num?)?.toInt();
      }
      if ((_scanHatStattgefunden.isNotEmpty && _scanHatStattgefunden[0]) ||
          ecBelege[0] != 0 ||
          ecBelegeLabelsListe[0].isNotEmpty) {
        _ecKachelAufgeklappt = true;
      }
    });

    if (kinoSollCent != 0) {
      _setzeControllerText(
        _kinoSollController,
        TagesabschlussFormatierung.formatiereEuroEingabe(kinoSollCent),
      );
    }
    if (bistroSollCent != 0) {
      _setzeControllerText(
        _bistroSollController,
        TagesabschlussFormatierung.formatiereEuroEingabe(bistroSollCent),
      );
    }
    if (differenzAnfangsbestandCent != 0) {
      _setzeControllerText(
        _differenzAnfangsbestandController,
        _differenzAnzeigeText(differenzAnfangsbestandCent),
      );
    }
    if (_scanDatum != null) {
      _setzeControllerText(_scanDatumController, _scanDatum!);
    }
    if (_scanUhrzeit != null) {
      _setzeControllerText(_scanUhrzeitController, _scanUhrzeit!);
    }
    if (_scanBelegNrVon != null) {
      _setzeControllerText(_scanBelegNrVonController, _scanBelegNrVon!);
    }
    if (_scanBelegNrBis != null) {
      _setzeControllerText(_scanBelegNrBisController, _scanBelegNrBis!);
    }
    for (int b = 0; b < _kartenartenGesamtBetragController.length; b++) {
      final int? bet = _kartenartenGesamtBetragCent[b];
      if (bet != null) {
        _setzeControllerText(
          _kartenartenGesamtBetragController[b],
          TagesabschlussFormatierung.formatiereEuroEingabe(bet),
        );
      }
    }
    for (int i = 0; i < ecBelege.length; i++) {
      _setzeControllerText(
        _ecBelegController[i],
        TagesabschlussFormatierung.formatiereEuroEingabe(ecBelege[i]),
      );
      if (ecBelegeLabelsListe[i].isNotEmpty) {
        _setzeControllerText(_ecBelegLabelController[i], ecBelegeLabelsListe[i]);
      }
    }
    for (int i = 0; i < ausgabenBetraege.length; i++) {
      if (ausgabenBetraege[i] != 0) {
        _setzeControllerText(
          _ausgaben[i].betragController,
          TagesabschlussFormatierung.formatiereEuroEingabe(ausgabenBetraege[i]),
        );
      }
      if (ausgabenLabelListe[i].isNotEmpty) {
        _setzeControllerText(_ausgaben[i].labelController, ausgabenLabelListe[i]);
      }
    }

    // Zahlungsarten-Tabelle pro Beleg wiederherstellen. Seit Run 483 nach
    // Kartenart-Namen (siehe Schritt2ZahlungsartEntwurf), das alte
    // Positions-Format nur noch als abgesicherter Fallback.
    final Object? nachNameRoh = daten[Schritt2ZahlungsartEntwurf.entwurfKey];
    final Object? betragRoh = daten[Schritt2ZahlungsartEntwurf.altEntwurfKey];
    if (!mounted) return;
    if (nachNameRoh is List<dynamic>) {
      setState(() {
        for (int b = 0;
            b < _zahlungsartZeilen.length && b < nachNameRoh.length;
            b++) {
          final Object? bRoh = nachNameRoh[b];
          if (bRoh is! List<dynamic>) continue;
          _zahlungsartZeilen[b] = Schritt2ZahlungsartEntwurf.wiederherstellen(
            _zahlungsartZeilen[b],
            bRoh,
          );
          _wendeZahlungsartZustandNachLadenAn(b);
        }
      });
    } else if (betragRoh is List<dynamic> && betragRoh.isNotEmpty) {
      // Neues Format: List<List<dynamic>>  –  altes Format: List<dynamic> (nur Beleg 0)
      final List<List<dynamic>> proBeleg = betragRoh.first is List<dynamic>
          ? betragRoh.whereType<List<dynamic>>().toList()
          : <List<dynamic>>[betragRoh];
      setState(() {
        for (int b = 0;
            b < _zahlungsartZeilen.length && b < proBeleg.length;
            b++) {
          final bool uebernommen =
              Schritt2ZahlungsartEntwurf.wiederherstellenAltformat(
            _zahlungsartZeilen[b],
            proBeleg[b],
            scanHatStattgefunden:
                b < _scanHatStattgefunden.length && _scanHatStattgefunden[b],
          );
          if (uebernommen) _wendeZahlungsartZustandNachLadenAn(b);
        }
      });
    }
    for (final List<ZahlungsartZeile> belegZeilen in _zahlungsartZeilen) {
      for (final ZahlungsartZeile zeile in belegZeilen) {
        final int? betrag = zeile.betragCentWert;
        if (betrag != null) {
          _setzeControllerText(
            zeile.betragController,
            TagesabschlussFormatierung.formatiereEuroEingabe(betrag),
          );
        }
      }
    }
  }

  Future<void> _speichereEntwurf() async {
    await LokalerSpeicher.speichereSchritt2Entwurf(
      widget.kinoId,
      <String, dynamic>{
        'kinoId': widget.kinoId,
        'isoDatum': DatumsHelper.logischesIsoDatum(),
        'kinoSollCent': _kinoSollCent,
        'bistroSollCent': _bistroSollCent,
        'ausgabenCent': TagesabschlussBerechnung.summeCentBetraege(
          _ausgaben.map((AusgabenZeile z) => z.betragCent),
        ),
        'ausgabenBetraegeCent':
            _ausgaben.map((AusgabenZeile z) => z.betragCent).toList(),
        'ausgabenLabels': _ausgaben.map((AusgabenZeile z) => z.label).toList(),
        'differenzAnfangsbestandCent': _differenzAnfangsbestandCent,
        'ecBelegeCent': List<int>.from(_ecBelegeCent),
        'ecBelegeLabels': List<String>.from(_ecBelegLabels),
        'ecBelegeFotosBase64': List<String>.from(_ecBelegFotosBase64),
        'ecBelegeFotosMediaTypen': List<String>.from(_ecBelegFotosMediaTypen),
        'scanHatStattgefunden': List<bool>.from(_scanHatStattgefunden),
        'keinBelegMoeglichTids': _keinBelegMoeglichTids.toList(),
        'scanTerminalId': _scanTerminalId,
        'scanDatum': _scanDatum,
        'scanUhrzeit': _scanUhrzeit,
        'scanBelegNrVon': _scanBelegNrVon,
        'scanBelegNrBis': _scanBelegNrBis,
        'kartenartenGesamtBetragCent': List<int?>.from(_kartenartenGesamtBetragCent),
        Schritt2ZahlungsartEntwurf.entwurfKey:
            Schritt2ZahlungsartEntwurf.zumSpeichern(_zahlungsartZeilen),
      },
    );
  }

  /// Gibt den Anzeigetext für das Differenz-Feld zurück (mit Minuszeichen wenn negativ).
  String _differenzAnzeigeText(int cent) {
    if (cent == 0) return '';
    return TagesabschlussFormatierung.formatiereEuroEingabe(cent);
  }

  /// Negiert den Differenz-Anfangsbestand-Wert; ignoriert 0; aktualisiert Controller-Anzeige.
  void _vorzeichenToggleDifferenz() {
    if (_differenzAnfangsbestandCent == 0) return;
    setState(() {
      _letzteAenderung = DateTime.now();
      _differenzAnfangsbestandCent = -_differenzAnfangsbestandCent;
    });
    _setzeControllerText(
      _differenzAnfangsbestandController,
      _differenzAnzeigeText(_differenzAnfangsbestandCent),
    );
    _speichereEntwurf();
  }

  void _beiDifferenzAnfangsbestandGeaendert(String wert) {
    final int absolutWert = _parsiereBetragCent(wert);
    final bool istNegativ = _differenzAnfangsbestandCent < 0;
    final int neuerWert = istNegativ ? -absolutWert : absolutWert;
    setState(() {
      _letzteAenderung = DateTime.now();
      _differenzAnfangsbestandCent = neuerWert;
    });
    // Der Formatter des Feldes kennt nur Ziffern und entfernt ein "-" bei
    // jeder echten Tastatur-Eingabe wieder (siehe betrag_cent_eingabefeld.
    // dart). Damit Anzeige und _differenzAnfangsbestandCent (einzige
    // Wahrheitsquelle) nie auseinanderlaufen, wird die Anzeige nach jeder
    // Änderung explizit aus dem gespeicherten Wert neu gesetzt.
    if (istNegativ) {
      _setzeControllerText(
        _differenzAnfangsbestandController,
        _differenzAnzeigeText(neuerWert),
      );
    }
    _speichereEntwurf();
  }

  void _beiKinoSollGeaendert(String wert) {
    setState(() {
      _letzteAenderung = DateTime.now();
      _kinoSollBeruehrt = true;
      _kinoSollCent = _parsiereBetragCent(wert);
    });
    _speichereEntwurf();
  }

  void _beiBistroSollGeaendert(String wert) {
    setState(() {
      _letzteAenderung = DateTime.now();
      _bistroSollBeruehrt = true;
      _bistroSollCent = _parsiereBetragCent(wert);
    });
    _speichereEntwurf();
  }

  void _weitererBelegLinkGedrueckt() {
    setState(() => _ecKachelAufgeklappt = true);
    _ecBelegHinzufuegen();
  }

  String _kopfDatumUhrzeit() {
    return DateFormat(
      "EEEE, d.M.yy, 'Stand' H:mm 'Uhr'",
      'de_DE',
    ).format(_letzteAenderung);
  }

  /// zielSchrittBeimSprung: nur beim AppBar-Schritt-Sprung von Schritt 1
  /// oder 2 aus zu Schritt 4 gesetzt — wird 1:1 an Schritt 3 weitergereicht,
  /// damit diese sich nach dem Aufbau automatisch weiter zu Schritt 4
  /// bewegt. Die Pflichtfeld-/Bestätigungs-Dialoge unten greifen dabei
  /// unverändert, auch beim Sprung — bricht der MA einen Dialog ab, bleibt
  /// er auf dieser (echten, ausfüllbaren) Seite stehen.
  Future<void> _weiterZuSchritt3({int? zielSchrittBeimSprung}) async {
    if (!await _pruefeAlleTerminalsErfasst()) return;
    if (!mounted) return;
    if (!await _pruefePflichtfelderVorSchritt3()) {
      return;
    }
    if (!mounted) return;

    // V5: Kino-Soll = 0
    if (_kinoSollCent == 0) {
      final bool? bestaetigt = await showDialog<bool>(
        context: context,
        builder: (BuildContext ctx) => AlertDialog(
          content:
              const Text('Kino-Soll ist 0 € — ist das korrekt?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Korrigieren'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Ja, stimmt so'),
            ),
          ],
        ),
      );
      if (!mounted) return;
      if (bestaetigt != true) {
        FocusScope.of(context).requestFocus(_kinoSollFocusNode);
        return;
      }
    }

    // V7: EC = 0
    if (TagesabschlussBerechnung.istEcNull(_ecBelegeCent)) {
      final bool? weiter = await showDialog<bool>(
        context: context,
        builder: (BuildContext ctx) => AlertDialog(
          content: const Text(
            'Kein EC-Umsatz erfasst — nur wenn heute '
            'ausschließlich bar bezahlt wurde.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Korrigieren'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Trotzdem weiter'),
            ),
          ],
        ),
      );
      if (!mounted) return;
      if (weiter != true) return;
    }

    Navigator.of(context).pushNamed(
      TagesabschlussSchritt3Seite.routenName,
      arguments: _baueSchritt3Argumente(
        zielSchrittBeimSprung: zielSchrittBeimSprung,
      ),
    );
  }

  TagesabschlussSchritt3Argumente _baueSchritt3Argumente({
    int? zielSchrittBeimSprung,
  }) {
    return TagesabschlussSchritt3Argumente(
      kinoId: widget.kinoId,
      kinoName: widget.kinoName,
      scheineCent: widget.scheineCent,
      loseMuenzenCent: widget.loseMuenzenCent,
      rollenCent: widget.rollenCent,
      umschlaegeCent: widget.umschlaegeCent,
      wechselgeldSollwertCent: widget.wechselgeldSollwertCent,
      wechselgeldEntnahmeCent: widget.wechselgeldEntnahmeCent,
      wechselgeldEntnahmeGrund: widget.wechselgeldEntnahmeGrund,
      kinoSollCent: _kinoSollCent,
      bistroSollCent: _bistroSollCent,
      ausgabenCent: TagesabschlussBerechnung.summeCentBetraege(
        _ausgaben.map((AusgabenZeile z) => z.betragCent),
      ),
      ecBelegeCent: List<int>.from(_ecBelegeCent),
      differenzAnfangsbestandCent: _differenzAnfangsbestandCent,
      stueckzahlen: widget.stueckzahlen,
      loseMuenzenNachArtCent: widget.loseMuenzenNachArtCent,
      umschlaege: widget.umschlaege,
      ausgabenBetraegeCent:
          _ausgaben.map((AusgabenZeile z) => z.betragCent).toList(),
      ausgabenLabels: _ausgaben.map((AusgabenZeile z) => z.label).toList(),
      ecBelegeLabels: List<String>.from(_ecBelegLabels),
      keineUmsaetzeTids: <String>[
        for (int j = 0; j < _ecBelegLabels.length; j++)
          if (_keineUmsaetzeAktiv(j)) TidEingabe.bereinige(_ecBelegLabels[j]),
      ],
      keinBelegMoeglichTids: <String>[
        for (int j = 0; j < _ecBelegLabels.length; j++)
          if (_keinBelegMoeglichAktiv(j))
            TidEingabe.bereinige(_ecBelegLabels[j]),
      ],
      sendeVermerke: _sendeVermerke(),
      terminalId: _scanTerminalId,
      belegNrVon: _scanBelegNrVon,
      belegNrBis: _scanBelegNrBis,
      ecUhrzeit: _scanUhrzeit,
      zahlungsartenAufschluesselung: _baueZahlungsartenListe(),
      ecBelegeFotosBase64: List<String>.from(_ecBelegFotosBase64),
      ecBelegeFotosMediaTypen: List<String>.from(_ecBelegFotosMediaTypen),
      zielSchrittBeimSprung: zielSchrittBeimSprung,
    );
  }

  /// AppBar-Schritt-Sprung: ruft exakt den regulären "Weiter"-Übergang auf
  /// (inkl. Pflichtfeld-/Bestätigungs-Dialoge) — bei Sprung zu Schritt 4
  /// bekommt Schritt 3 das Ziel mit, damit sie sich nach dem Aufbau
  /// selbst automatisch weiterbewegt (siehe zielSchrittBeimSprung).
  void _springeZuSchritt(int zielSchrittNr) {
    _weiterZuSchritt3(zielSchrittBeimSprung: zielSchrittNr == 4 ? 4 : null);
  }

  /// Öffnet Beleg [i] zum Bearbeiten (Kachel, Unterkachel, Kartenarten)
  /// — seit Run 499 nur noch für den Beleg mit gefundenem Fehler bzw. auf
  /// Wunsch ("manuell eingeben"), sonst bleiben Unterkacheln zu.
  void _oeffneBelegZurBearbeitung(int i) {
    _ecKachelAufgeklappt = true;
    if (i < _ecUnterkachelAufgeklappt.length) {
      _ecUnterkachelAufgeklappt[i] = true;
    }
    if (i < _ecUnterkachelEditModus.length) {
      _ecUnterkachelEditModus[i] = true;
    }
    if (i < _zahlungsartZeilen.length) {
      for (final ZahlungsartZeile zeile in _zahlungsartZeilen[i]) {
        zeile.zustand = ZeilenZustand.editing;
      }
    }
  }

  Future<bool> _pruefePflichtfelderVorSchritt3() async {
    setState(() => _validierungAusgeloest = true);

    // V3: Ausgaben mit Label aber Betrag = 0
    for (int i = 0; i < _ausgaben.length; i++) {
      if (_ausgaben[i].label.trim().isNotEmpty &&
          _ausgaben[i].betragCent == 0) {
        await _zeigeValidierungsfehlerUndFokussiere(
          fokusNode: _ausgaben[i].betragFocusNode,
          feldBezeichnung: 'Betrag für „${_ausgaben[i].label}"',
        );
        return false;
      }
    }

    final List<
            ({
              TextEditingController controller,
              FocusNode fokus,
              String bezeichnung
            })>
        pflichtfelder = <
            ({
              TextEditingController controller,
              FocusNode fokus,
              String bezeichnung
            })>[
      (
        controller: _kinoSollController,
        fokus: _kinoSollFocusNode,
        bezeichnung: 'Kino-Soll',
      ),
      if (_hatBistro)
        (
          controller: _bistroSollController,
          fokus: _bistroSollFocusNode,
          bezeichnung: 'Bistro-Soll',
        ),
      for (int i = 0; i < _ecBelegController.length; i++)
        if (!_keinBelegMoeglichAktiv(i)) ...<
          ({
            TextEditingController controller,
            FocusNode fokus,
            String bezeichnung
          })>[
        (
          controller: _ecBelegLabelController[i],
          fokus: _ecBelegLabelFocusNode[i],
          bezeichnung: 'Terminal-ID',
        ),
        (
          controller: _kartenartenGesamtBetragController[i],
          fokus: _kartenartenGesamtBetragFocusNode[i],
          bezeichnung: 'EC-Gesamtbetrag',
        ),
      ],
    ];

    for (final ({
      TextEditingController controller,
      FocusNode fokus,
      String bezeichnung
    }) feld in pflichtfelder) {
      if (feld.controller.text.trim().isEmpty) {
        final int labelIndex = _ecBelegLabelController.indexOf(feld.controller);
        final int belegIndex = labelIndex >= 0
            ? labelIndex
            : _kartenartenGesamtBetragController.indexOf(feld.controller);
        if (belegIndex >= 0) {
          setState(() => _oeffneBelegZurBearbeitung(belegIndex));
        }
        await _zeigeValidierungsfehlerUndFokussiere(
          fokusNode: feld.fokus,
          feldBezeichnung: feld.bezeichnung,
        );
        return false;
      }
    }

    for (int i = 0; i < _ecBelegLabelController.length; i++) {
      final String tid = _ecBelegLabelController[i].text.trim();
      if (tid.isEmpty) continue;
      final List<String> warnungen = await _pruefeTidGegenKonfiguration(tid);
      if (warnungen.isNotEmpty) {
        if (!mounted) return false;
        setState(() {
          // Kachel im Mehrbeleg-Modus aufklappen + editierbar machen, damit
          // die TID nach dem Fehler-Dialog direkt fokussiert/korrigiert
          // werden kann, statt erst "Belegdaten bearbeiten" antippen zu
          // müssen (Run 414a3).
          if (i < _ecUnterkachelAufgeklappt.length) {
            _ecUnterkachelAufgeklappt[i] = true;
          }
          if (i < _ecUnterkachelEditModus.length) {
            _ecUnterkachelEditModus[i] = true;
          }
        });
        await _zeigeTidFehlerUndFokussiere(
          warnung: warnungen.first,
          fokusNode: _ecBelegLabelFocusNode[i],
        );
        return false;
      }
    }

    // Run 528 (Audit B1): Kartenarten je Beleg schon hier prüfen — vorher
    // fiel ein Unterschied erst beim Senden in Schritt 3 auf.
    for (int i = 0; i < _zahlungsartZeilen.length; i++) {
      if (i >= _ecBelegeCent.length || _keinBelegMoeglichAktiv(i)) continue;
      final List<ZahlungsartZeile> zeilen = _zahlungsartZeilen[i];
      final ZahlungsartZeile? ohneName = zeilen
          .where((ZahlungsartZeile z) =>
              z.istUnbekannt &&
              z.name.trim().isEmpty &&
              z.betragCentWert != null)
          .firstOrNull;
      final int ecGesamtCent = _ecBelegeCent[i];
      final bool summeOk = KartenartAbgleich.summePasst(
        ecGesamtCent: ecGesamtCent,
        zeilenBetraegeCent:
            zeilen.map((ZahlungsartZeile z) => z.betragCentWert),
      );
      if (ohneName == null && summeOk) continue;

      setState(() => _oeffneBelegZurBearbeitung(i));
      final String tid = TidEingabe.bereinige(
        i < _ecBelegLabels.length ? _ecBelegLabels[i] : '',
      );
      final String beiTerminal = tid.isEmpty ? '' : ' (Terminal $tid)';
      final String meldung;
      final FocusNode fokus;
      if (ohneName != null) {
        meldung = 'Bitte für '
            '${TagesabschlussFormatierung.formatiereEuro(ohneName.betragCentWert!)}'
            ' die Kartenart auswählen$beiTerminal.';
        fokus = ohneName.betragFocusNode;
      } else {
        final int summe = zeilen.fold<int>(
          0,
          (int s, ZahlungsartZeile z) => s + (z.betragCentWert ?? 0),
        );
        meldung = 'Die Kartenarten ergeben zusammen '
            '${TagesabschlussFormatierung.formatiereEuro(summe)}, laut Beleg '
            'sind es ${TagesabschlussFormatierung.formatiereEuro(ecGesamtCent)}'
            '$beiTerminal. Bitte die Beträge je Kartenart prüfen.';
        final ZahlungsartZeile? ersteZeile = zeilen
            .where((ZahlungsartZeile z) => z.zustand != ZeilenZustand.hidden)
            .firstOrNull;
        fokus = ersteZeile?.betragFocusNode ??
            _kartenartenGesamtBetragFocusNode[i];
      }
      await _zeigeTidFehlerUndFokussiere(warnung: meldung, fokusNode: fokus);
      return false;
    }
    return true;
  }

  Future<void> _zeigeTidFehlerUndFokussiere({
    required String warnung,
    required FocusNode fokusNode,
  }) async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        content: Text(warnung),
        actions: <Widget>[
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Ändern'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    FocusScope.of(context).requestFocus(fokusNode);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _macheFehlerfeldSichtbar(fokusNode);
    });
  }

  bool _istPflichtfeldLeer(TextEditingController controller) {
    return controller.text.trim().isEmpty;
  }

  String? _pflichtfeldFehlertext({
    required bool feldBeruehrt,
    required TextEditingController controller,
    String fehlertext = 'Pflichtfeld',
  }) {
    final bool fehlerSichtbar = _validierungAusgeloest || feldBeruehrt;
    if (!fehlerSichtbar || !_istPflichtfeldLeer(controller)) {
      return null;
    }
    return fehlertext;
  }

  Future<void> _zeigeValidierungsfehlerUndFokussiere({
    required FocusNode fokusNode,
    String feldBezeichnung = 'Dieses Feld',
  }) async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        content:
            Text('„$feldBezeichnung" ist ein Pflichtfeld — bitte ausfüllen.'),
        actions: <Widget>[
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Ändern'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    FocusScope.of(context).requestFocus(fokusNode);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _macheFehlerfeldSichtbar(fokusNode);
    });
  }

  void _macheFehlerfeldSichtbar(FocusNode fokusNode) {
    final BuildContext? feldKontext = fokusNode.context;
    if (feldKontext == null) {
      return;
    }
    Scrollable.ensureVisible(
      feldKontext,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: 0.08,
    );
  }

  void _ecBelegHinzufuegen() {
    setState(() {
      _letzteAenderung = DateTime.now();
      for (int j = 0; j < _ecUnterkachelAufgeklappt.length; j++) {
        // Kacheln mit ungelöstem TID-Fehler (Scan ohne passende TID, siehe
        // Run 414a, oder TID passt nicht zur Konfiguration, siehe Run 414a3)
        // bleiben aufgeklappt, damit sie nicht unbemerkt verschwinden, wenn
        // ein weiterer Beleg hinzugefügt wird.
        if (!_ecBelegHatTidProblem(j)) {
          _ecUnterkachelAufgeklappt[j] = false;
        }
      }
      final int prevIdx = _ecUnterkachelEditModus.length - 1;
      if (prevIdx >= 0 &&
          (_ecBelegeCent[prevIdx] > 0 || _ecBelegLabels[prevIdx].isNotEmpty)) {
        _ecUnterkachelEditModus[prevIdx] = false;
      }
      _ecBelegController.add(TextEditingController());
      _ecBelegLabelController.add(TextEditingController());
      _ecBelegFocusNode.add(FocusNode());
      final FocusNode neueEcBelegLabelFn = FocusNode();
      _verknuepfeFeldNavigationSchritt2(neueEcBelegLabelFn);
      _ecBelegLabelFocusNode.add(neueEcBelegLabelFn);
      _ecBelegeCent.add(0);
      _ecBelegLabels.add('');
      _ecBelegFotosBase64.add('');
      _ecBelegFotosMediaTypen.add('');
      _ecBelegIds.add(_naechsteEcBelegId++);
      _ecUnterkachelAufgeklappt.add(true);
      // Neuer Beleg startet im Mehrbeleg-Modus sofort editierbar (TID direkt eingebbar).
      _ecUnterkachelEditModus.add(true);
      _ecBelegScanGescannt.add(false);
      // per-Beleg
      _zahlungsartZeilen.add(
        _zahlungsartKonfigNamen.isEmpty
            ? <ZahlungsartZeile>[]
            : List<ZahlungsartZeile>.generate(
                _zahlungsartKonfigNamen.length,
                (int i) {
                  final ZahlungsartZeile zeile =
                      ZahlungsartZeile(_zahlungsartKonfigNamen[i]);
                  _verknuepfeFeldNavigationSchritt2(zeile.betragFocusNode);
                  return zeile;
                },
              ),
      );
      _scanHatStattgefunden.add(false);
      _kartenartenGesamtBetragCent.add(null);
      _kartenartenGesamtBetragController.add(TextEditingController());
      final FocusNode neuerKartenartenGesamtBetragFn = FocusNode();
      _verknuepfeFeldNavigationSchritt2(neuerKartenartenGesamtBetragFn);
      neuerKartenartenGesamtBetragFn.addListener(() {
        if (mounted) setState(() {});
      });
      _kartenartenGesamtBetragFocusNode.add(neuerKartenartenGesamtBetragFn);
      _metadatenAufgeklappt.add(false);
      _metadatenNurAnzeige.add(false);
    });
    _speichereEntwurf();
  }

  /// Mülleimer einer Unterkachel (Run 499): Beleg eines eingetragenen
  /// Terminals wird auf den Anfangszustand zurückgesetzt (TID bleibt),
  /// zusätzliche Belege werden wie bisher entfernt.
  void _ecBelegEntfernenOderZuruecksetzen(int index) {
    if (index < 0 || index >= _ecBelegController.length) return;
    final String tid = TidEingabe.bereinige(_ecBelegLabels[index]);
    final bool istTerminal =
        _terminals.any((TerminalEintrag t) => t.tid == tid);
    final int gleicheTid = _ecBelegLabels
        .where((String l) => TidEingabe.bereinige(l) == tid)
        .length;
    if (!istTerminal || gleicheTid > 1) {
      _ecBelegEntfernen(index);
      return;
    }
    setState(() {
      _letzteAenderung = DateTime.now();
      _keinBelegMoeglichTids.remove(tid);
      _ecBelegeCent[index] = 0;
      _setzeControllerText(_ecBelegController[index], '');
      if (index < _ecBelegFotosBase64.length) _ecBelegFotosBase64[index] = '';
      if (index < _ecBelegFotosMediaTypen.length) {
        _ecBelegFotosMediaTypen[index] = '';
      }
      if (index < _ecBelegScanGescannt.length) {
        _ecBelegScanGescannt[index] = false;
      }
      if (index < _scanHatStattgefunden.length) {
        _scanHatStattgefunden[index] = false;
      }
      _bereinigUnbekannteZeilen(index);
      if (index < _zahlungsartZeilen.length) {
        for (final ZahlungsartZeile zeile in _zahlungsartZeilen[index]) {
          zeile.reset();
        }
      }
      if (index < _kartenartenGesamtBetragCent.length) {
        _kartenartenGesamtBetragCent[index] = null;
      }
      if (index < _kartenartenGesamtBetragController.length) {
        _setzeControllerText(_kartenartenGesamtBetragController[index], '');
      }
      if (index < _metadatenAufgeklappt.length) {
        _metadatenAufgeklappt[index] = false;
      }
      if (index < _metadatenNurAnzeige.length) {
        _metadatenNurAnzeige[index] = false;
      }
      if (index < _ecUnterkachelEditModus.length) {
        _ecUnterkachelEditModus[index] = false;
      }
      if (index < _ecUnterkachelAufgeklappt.length) {
        _ecUnterkachelAufgeklappt[index] = false;
      }
    });
    _speichereEntwurf();
  }

  void _ecBelegEntfernen(int index) {
    if (_ecBelegController.length <= 1 ||
        index < 0 ||
        index >= _ecBelegController.length) {
      return;
    }
    setState(() {
      _letzteAenderung = DateTime.now();
      _ecBelegController.removeAt(index).dispose();
      _ecBelegLabelController.removeAt(index).dispose();
      _ecBelegFocusNode.removeAt(index).dispose();
      _ecBelegLabelFocusNode.removeAt(index).dispose();
      _ecBelegeCent.removeAt(index);
      _ecBelegLabels.removeAt(index);
      if (index < _ecBelegFotosBase64.length) _ecBelegFotosBase64.removeAt(index);
      if (index < _ecBelegFotosMediaTypen.length) _ecBelegFotosMediaTypen.removeAt(index);
      _ecBelegIds.removeAt(index);
      if (index < _ecUnterkachelAufgeklappt.length) _ecUnterkachelAufgeklappt.removeAt(index);
      if (index < _ecUnterkachelEditModus.length) _ecUnterkachelEditModus.removeAt(index);
      if (index < _ecBelegScanGescannt.length) _ecBelegScanGescannt.removeAt(index);
      // per-Beleg
      if (index < _zahlungsartZeilen.length) {
        for (final ZahlungsartZeile z in _zahlungsartZeilen[index]) {
          z.dispose();
        }
        _zahlungsartZeilen.removeAt(index);
      }
      if (index < _scanHatStattgefunden.length) _scanHatStattgefunden.removeAt(index);
      if (index < _kartenartenGesamtBetragCent.length) _kartenartenGesamtBetragCent.removeAt(index);
      if (index < _kartenartenGesamtBetragController.length) _kartenartenGesamtBetragController.removeAt(index).dispose();
      if (index < _kartenartenGesamtBetragFocusNode.length) _kartenartenGesamtBetragFocusNode.removeAt(index).dispose();
      if (index < _metadatenAufgeklappt.length) _metadatenAufgeklappt.removeAt(index);
      if (index < _metadatenNurAnzeige.length) _metadatenNurAnzeige.removeAt(index);
    });
    _speichereEntwurf();
  }

  int _parsiereBetragCent(String wert) =>
      TagesabschlussBerechnung.parseCentZiffern(wert);

  void _setzeControllerText(TextEditingController controller, String text) {
    controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _setzeEcBelegAnzahl(int anzahl) {
    while (_ecBelegController.length > anzahl) {
      _ecBelegController.removeLast().dispose();
      _ecBelegLabelController.removeLast().dispose();
      _ecBelegFocusNode.removeLast().dispose();
      _ecBelegLabelFocusNode.removeLast().dispose();
      _ecBelegeCent.removeLast();
      _ecBelegLabels.removeLast();
      if (_ecBelegFotosBase64.isNotEmpty) _ecBelegFotosBase64.removeLast();
      if (_ecBelegFotosMediaTypen.isNotEmpty) _ecBelegFotosMediaTypen.removeLast();
      _ecBelegIds.removeLast();
      if (_ecUnterkachelAufgeklappt.isNotEmpty) _ecUnterkachelAufgeklappt.removeLast();
      if (_ecUnterkachelEditModus.isNotEmpty) _ecUnterkachelEditModus.removeLast();
      if (_ecBelegScanGescannt.isNotEmpty) _ecBelegScanGescannt.removeLast();
      // per-Beleg
      if (_zahlungsartZeilen.isNotEmpty) {
        for (final ZahlungsartZeile z in _zahlungsartZeilen.last) {
          z.dispose();
        }
        _zahlungsartZeilen.removeLast();
      }
      if (_scanHatStattgefunden.isNotEmpty) _scanHatStattgefunden.removeLast();
      if (_kartenartenGesamtBetragCent.isNotEmpty) _kartenartenGesamtBetragCent.removeLast();
      if (_kartenartenGesamtBetragController.isNotEmpty) _kartenartenGesamtBetragController.removeLast().dispose();
      if (_kartenartenGesamtBetragFocusNode.isNotEmpty) _kartenartenGesamtBetragFocusNode.removeLast().dispose();
      if (_metadatenAufgeklappt.isNotEmpty) _metadatenAufgeklappt.removeLast();
      if (_metadatenNurAnzeige.isNotEmpty) _metadatenNurAnzeige.removeLast();
    }
    while (_ecBelegController.length < anzahl) {
      _ecBelegController.add(TextEditingController());
      _ecBelegLabelController.add(TextEditingController());
      _ecBelegFocusNode.add(FocusNode());
      final FocusNode ecBelegLabelFn = FocusNode()
        ..addListener(() {
          if (mounted) setState(() {});
        });
      _verknuepfeFeldNavigationSchritt2(ecBelegLabelFn);
      _ecBelegLabelFocusNode.add(ecBelegLabelFn);
      _ecBelegeCent.add(0);
      _ecBelegLabels.add('');
      _ecBelegFotosBase64.add('');
      _ecBelegFotosMediaTypen.add('');
      _ecBelegIds.add(_naechsteEcBelegId++);
      _ecUnterkachelAufgeklappt.add(true);
      _ecUnterkachelEditModus.add(false);
      _ecBelegScanGescannt.add(false);
      // per-Beleg
      _zahlungsartZeilen.add(
        _zahlungsartKonfigNamen.isEmpty
            ? <ZahlungsartZeile>[]
            : List<ZahlungsartZeile>.generate(
                _zahlungsartKonfigNamen.length,
                (int i) {
                  final ZahlungsartZeile zeile =
                      ZahlungsartZeile(_zahlungsartKonfigNamen[i]);
                  _verknuepfeFeldNavigationSchritt2(zeile.betragFocusNode);
                  return zeile;
                },
              ),
      );
      _scanHatStattgefunden.add(false);
      _kartenartenGesamtBetragCent.add(null);
      _kartenartenGesamtBetragController.add(TextEditingController());
      final FocusNode kartenartenGesamtBetragFn = FocusNode();
      _verknuepfeFeldNavigationSchritt2(kartenartenGesamtBetragFn);
      kartenartenGesamtBetragFn.addListener(() {
        if (mounted) setState(() {});
      });
      _kartenartenGesamtBetragFocusNode.add(kartenartenGesamtBetragFn);
      _metadatenAufgeklappt.add(false);
      _metadatenNurAnzeige.add(false);
    }
  }

  void _beiAusgabenLabelGeaendert(int index, String wert) {
    setState(() {
      _letzteAenderung = DateTime.now();
      _ausgaben[index].label = wert;
    });
    _speichereEntwurf();
  }

  void _ausgabenLabelLoeschen(int index) {
    _ausgaben[index].labelController.clear();
    setState(() {
      _ausgaben[index].label = '';
    });
    _speichereEntwurf();
    _ausgaben[index].labelFocusNode.requestFocus();
  }

  void _beiAusgabenBetragGeaendert(int index, String wert) {
    setState(() {
      _letzteAenderung = DateTime.now();
      _ausgaben[index].betragCent = _parsiereBetragCent(wert);
    });
    _speichereEntwurf();
  }

  void _ausgabeHinzufuegen() {
    setState(() {
      _letzteAenderung = DateTime.now();
      final AusgabenZeile zeile = AusgabenZeile(id: _naechsteAusgabeId++);
      _verknuepfeFeldNavigationSchritt2(zeile.betragFocusNode);
      _verknuepfeFeldNavigationSchritt2(zeile.labelFocusNode);
      _ausgaben.add(zeile);
    });
    _speichereEntwurf();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _ausgaben.isNotEmpty) {
        FocusScope.of(context).requestFocus(_ausgaben.last.labelFocusNode);
      }
    });
  }

  void _ausgabeEntfernen(int index) {
    if (_ausgaben.length <= 1 || index < 0 || index >= _ausgaben.length) {
      return;
    }
    setState(() {
      _letzteAenderung = DateTime.now();
      _ausgaben.removeAt(index).dispose();
    });
    _speichereEntwurf();
  }

  void _setzeAusgabenAnzahl(int anzahl) {
    while (_ausgaben.length > anzahl) {
      _ausgaben.removeLast().dispose();
    }
    while (_ausgaben.length < anzahl) {
      final AusgabenZeile zeile = AusgabenZeile(id: _naechsteAusgabeId++);
      _verknuepfeFeldNavigationSchritt2(zeile.betragFocusNode);
      zeile.labelFocusNode.addListener(() {
        if (mounted) setState(() {});
      });
      _verknuepfeFeldNavigationSchritt2(zeile.labelFocusNode);
      _ausgaben.add(zeile);
    }
  }

  Future<void> _autoFillDev() async {
    final Map<String, dynamic>? daten =
        await LokalerSpeicher.ladeAutoFillSchritt2(widget.kinoId);
    // TIDs aus den Einstellungen, nie aus dem Code (Run 491, Yannick).
    final List<TerminalEintrag> terminals =
        await TerminalIdsConfigService.ladeTerminals(widget.kinoId);
    // Ohne dieses Warten kann der Zahlungsarten-Namensabgleich unten ins
    // Leere laufen, wenn der Asset-Fetch aus initState() (im Web ein
    // HTTP-Request) beim Tippen auf Auto-Fill noch nicht fertig ist —
    // _zahlungsartZeilen[0] wäre dann noch leer, alle Kartenarten-Beträge
    // blieben 0 (Symptom: nur Gesamtbetrag gefüllt, Kartenarten fehlen).
    await _zahlungsartKonfigFuture;
    if (!mounted) {
      return;
    }
    await _leereAlleFelder();
    if (!mounted) {
      return;
    }
    final int kinoSollGesamt =
        (daten?['kinoSollCent'] as num?)?.toInt() ?? 0;
    final int bistroSoll =
        (daten?['bistroSollCent'] as num?)?.toInt() ?? 0;
    final int ausgaben =
        (daten?['ausgabenCent'] as num?)?.toInt() ?? 0;
    final int ecBeleg =
        (daten?['ecBelegCent'] as num?)?.toInt() ?? 0;
    final int differenz =
        (daten?['differenzAnfangsbestandCent'] as num?)?.toInt() ?? 0;

    // Run 491: EC-Testsumme auf alle eingetragenen Terminals verteilen. Der
    // Anteil des KK-Terminals steckt nicht im Ticket-Umsatz (Run 486) und
    // wird daher vom Kino SOLL abgezogen, damit die Test-Kasse aufgeht.
    final List<int> anteile = Schritt2TerminalFelder.devAufteilung(
      ecBeleg,
      terminals.length,
    );
    int kkAnteil = 0;
    for (int i = 0; i < terminals.length; i++) {
      if (terminals[i].kinokasse) kkAnteil += anteile[i];
    }
    final int kinoSoll = kinoSollGesamt - kkAnteil;

    setState(() {
      _kinoSollCent = kinoSoll;
      _bistroSollCent = bistroSoll;
      _differenzAnfangsbestandCent = differenz;

      _setzeEcBelegAnzahl(anteile.length);
      for (int i = 0; i < anteile.length; i++) {
        final String tid = i < terminals.length ? terminals[i].tid : '';
        final String betragText = anteile[i] != 0
            ? TagesabschlussFormatierung.formatiereEuroEingabe(anteile[i])
            : '';
        _ecBelegeCent[i] = anteile[i];
        _ecBelegLabels[i] = tid;
        _kartenartenGesamtBetragCent[i] = anteile[i];
        _setzeControllerText(_ecBelegController[i], betragText);
        _setzeControllerText(_ecBelegLabelController[i], tid);
        _setzeControllerText(_kartenartenGesamtBetragController[i], betragText);
        if (anteile.length > 1) _ecUnterkachelAufgeklappt[i] = false;
      }
      _kartenartenGesamt1Beruehrt = true;
      _ecBelegLabel1Beruehrt = true;

      _setzeAusgabenAnzahl(1);
      _ausgaben[0].betragCent = ausgaben;
      _ausgaben[0].label = '';

      _setzeControllerText(
        _kinoSollController,
        kinoSoll != 0
            ? TagesabschlussFormatierung.formatiereEuroEingabe(kinoSoll)
            : '',
      );
      _setzeControllerText(
        _bistroSollController,
        bistroSoll != 0
            ? TagesabschlussFormatierung.formatiereEuroEingabe(bistroSoll)
            : '',
      );
      _setzeControllerText(
        _ausgaben[0].betragController,
        ausgaben != 0
            ? TagesabschlussFormatierung.formatiereEuroEingabe(ausgaben)
            : '',
      );
      _setzeControllerText(_ausgaben[0].labelController, '');
      _setzeControllerText(_differenzAnfangsbestandController, '');
      // Mehrere Terminals: je Beleg ein anderer Kartenmix (Run 492a).
      if (anteile.length > 1) {
        for (int i = 0; i < anteile.length && i < _zahlungsartZeilen.length; i++) {
          final Map<String, int> karten =
              Schritt2TerminalFelder.devKartenAufteilung(anteile[i], i);
          for (final ZahlungsartZeile zeile in _zahlungsartZeilen[i]) {
            final int? betrag = karten[zeile.name];
            if (betrag == null || betrag == 0) continue;
            zeile.betragCentWert = betrag;
            zeile.zustand = ZeilenZustand.shown;
            _setzeControllerText(
              zeile.betragController,
              TagesabschlussFormatierung.formatiereEuroEingabe(betrag),
            );
          }
        }
      }
      // Ein Beleg: Zahlungsarten aus Auto-Fill-Daten (wie bisher)
      if (anteile.length == 1 && _zahlungsartZeilen.isNotEmpty) {
        final List<dynamic>? zahlungsartenNamen =
            daten?['zahlungsartenNamen'] as List<dynamic>?;
        final List<dynamic>? zahlungsartenBetragCent =
            daten?['zahlungsartenBetragCent'] as List<dynamic>?;
        if (zahlungsartenNamen != null) {
          for (int k = 0; k < zahlungsartenNamen.length; k++) {
            final String name = zahlungsartenNamen[k] as String;
            final int? betrag = k < (zahlungsartenBetragCent?.length ?? 0)
                ? (zahlungsartenBetragCent![k] as num?)?.toInt()
                : null;
            final int zeilenIdx =
                _zahlungsartZeilen[0].indexWhere((ZahlungsartZeile z) => z.name == name);
            if (zeilenIdx >= 0 && betrag != null) {
              _zahlungsartZeilen[0][zeilenIdx].betragCentWert = betrag;
              _zahlungsartZeilen[0][zeilenIdx].zustand = ZeilenZustand.shown;
              _setzeControllerText(
                _zahlungsartZeilen[0][zeilenIdx].betragController,
                TagesabschlussFormatierung.formatiereEuroEingabe(betrag),
              );
            }
          }
        }
      }
    });
    _speichereEntwurf();
  }

  void _leereAlleFelderDev() {
    FocusScope.of(context).unfocus();
    setState(() {
      _kinoSollCent = 0;
      _bistroSollCent = 0;
      _differenzAnfangsbestandCent = 0;

      _setzeEcBelegAnzahl(1);
      _ecBelegeCent[0] = 0;
      _ecBelegLabels[0] = '';
      if (_ecBelegFotosBase64.isNotEmpty) _ecBelegFotosBase64[0] = '';
      if (_ecBelegFotosMediaTypen.isNotEmpty) _ecBelegFotosMediaTypen[0] = '';

      _setzeAusgabenAnzahl(1);
      _ausgaben[0].betragCent = 0;
      _ausgaben[0].label = '';

      _setzeControllerText(_kinoSollController, '');
      _setzeControllerText(_bistroSollController, '');
      _setzeControllerText(_ausgaben[0].betragController, '');
      _setzeControllerText(_ausgaben[0].labelController, '');
      _setzeControllerText(_differenzAnfangsbestandController, '');
      _setzeControllerText(_ecBelegController[0], '');
      _setzeControllerText(_ecBelegLabelController[0], '');
      _scanTerminalId = null;
      _scanDatum = null;
      _scanUhrzeit = null;
      _scanBelegNrVon = null;
      _scanBelegNrBis = null;
      _setzeControllerText(_scanDatumController, '');
      _setzeControllerText(_scanUhrzeitController, '');
      _setzeControllerText(_scanBelegNrVonController, '');
      _setzeControllerText(_scanBelegNrBisController, '');
      if (_scanHatStattgefunden.isNotEmpty) _scanHatStattgefunden[0] = false;
      _bereinigUnbekannteZeilen(0);
      if (_zahlungsartZeilen.isNotEmpty) {
        for (final ZahlungsartZeile zeile in _zahlungsartZeilen[0]) {
          zeile.reset();
        }
      }
      if (_metadatenNurAnzeige.isNotEmpty) _metadatenNurAnzeige[0] = false;
      if (_metadatenAufgeklappt.isNotEmpty) _metadatenAufgeklappt[0] = false;
      if (_kartenartenGesamtBetragCent.isNotEmpty) _kartenartenGesamtBetragCent[0] = null;
      if (_kartenartenGesamtBetragController.isNotEmpty) _setzeControllerText(_kartenartenGesamtBetragController[0], '');
    });
  }

  Future<void> _leereAlleFelder() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _keinBelegMoeglichTids.clear();
      _kinoSollCent = 0;
      _bistroSollCent = 0;
      _differenzAnfangsbestandCent = 0;
      _kinoSollBeruehrt = false;
      _bistroSollBeruehrt = false;
      _kartenartenGesamt1Beruehrt = false;
      _ecBelegLabel1Beruehrt = false;
      _validierungAusgeloest = false;

      _setzeEcBelegAnzahl(1);
      _ecBelegeCent[0] = 0;
      _ecBelegLabels[0] = '';
      if (_ecBelegFotosBase64.isNotEmpty) _ecBelegFotosBase64[0] = '';
      if (_ecBelegFotosMediaTypen.isNotEmpty) _ecBelegFotosMediaTypen[0] = '';

      _setzeAusgabenAnzahl(1);
      _ausgaben[0].betragCent = 0;
      _ausgaben[0].label = '';

      _setzeControllerText(_kinoSollController, '');
      _setzeControllerText(_bistroSollController, '');
      _setzeControllerText(_differenzAnfangsbestandController, '');
      _setzeControllerText(_ecBelegController[0], '');
      _setzeControllerText(_ecBelegLabelController[0], '');
      _setzeControllerText(_ausgaben[0].betragController, '');
      _setzeControllerText(_ausgaben[0].labelController, '');
      _scanTerminalId = null;
      _scanDatum = null;
      _scanUhrzeit = null;
      _scanBelegNrVon = null;
      _scanBelegNrBis = null;
      _setzeControllerText(_scanDatumController, '');
      _setzeControllerText(_scanUhrzeitController, '');
      _setzeControllerText(_scanBelegNrVonController, '');
      _setzeControllerText(_scanBelegNrBisController, '');
      if (_scanHatStattgefunden.isNotEmpty) _scanHatStattgefunden[0] = false;
      _bereinigUnbekannteZeilen(0);
      if (_zahlungsartZeilen.isNotEmpty) {
        for (final ZahlungsartZeile zeile in _zahlungsartZeilen[0]) {
          zeile.reset();
        }
      }
      if (_metadatenNurAnzeige.isNotEmpty) _metadatenNurAnzeige[0] = false;
      if (_metadatenAufgeklappt.isNotEmpty) _metadatenAufgeklappt[0] = false;
      if (_kartenartenGesamtBetragCent.isNotEmpty) _kartenartenGesamtBetragCent[0] = null;
      if (_kartenartenGesamtBetragController.isNotEmpty) _setzeControllerText(_kartenartenGesamtBetragController[0], '');
    });
    await LokalerSpeicher.loescheSchritt2Entwurf(widget.kinoId);
  }

  Future<void> _starteEcBelegScan({int belegIndex = 0}) async {
    final List<ConnectivityResult> verbindung =
        await Connectivity().checkConnectivity();
    if (verbindung.contains(ConnectivityResult.none)) {
      if (!mounted) return;
      zeigeHinweisSnackBar(
        context,
        'Kein Internet – Scan nicht möglich.',
      );
      return;
    }
    bool wiederholen;
    do {
      wiederholen = false;
      final XFile? bild = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxWidth: BelegFotoKomprimierung.aufnahmeMaxKantenlaengePixel,
        maxHeight: BelegFotoKomprimierung.aufnahmeMaxKantenlaengePixel,
        imageQuality: BelegFotoKomprimierung.aufnahmeJpegQualitaet,
      );
      if (bild == null) return;
      setState(() => _scanBelegIndex = belegIndex);
      BelegScanErgebnis? originalErgebnis;
      try {
        final ({
          BelegScanErgebnis ergebnis,
          String fotoBase64,
          String fotoMediaType,
        }) scanResultat = await BelegScanService.scan(bild);
        final BelegScanErgebnis ergebnis = scanResultat.ergebnis;
        originalErgebnis = ergebnis;
        if (!mounted) return;
        setState(() => _scanBelegIndex = null);
        if (ergebnis.keinTerminalBeleg) {
          final bool? nochmal = await showDialog<bool>(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext ctx) => AlertDialog(
              title: const Text('Kein Terminal-Beleg'),
              content: const Text(
                'Das Foto zeigt keinen EC-Terminal-Beleg, '
                'oder die Aufnahme ist unscharf, zu dunkel '
                'oder unvollständig.',
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: const Text('Abbrechen'),
                ),
                OutlinedButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text('nochmal'),
                      SizedBox(width: 6),
                      Icon(Icons.camera_alt_outlined, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          );
          if (!mounted) return;
          if (nochmal == true) {
            wiederholen = true;
            continue;
          }
          return;
        }
        final BelegScanErgebnis geprueftes = ergebnis;
        final int zielIndex = Schritt2TerminalFelder.zielIndex(
          gescannteTid: geprueftes.terminalId,
          belegIndex: belegIndex,
          labels: _ecBelegLabels,
          istLeer: _istLeererTerminalPlatz,
        );
        if (Schritt2TerminalFelder.tidTauschen(
          zielIndex: zielIndex,
          belegIndex: belegIndex,
          istLeer: _istLeererTerminalPlatz,
        )) {
          // Run 502: Beleg bleibt in der angetippten Kachel, die TIDs der
          // beiden noch leeren Kacheln tauschen den Platz.
          final int b = belegIndex;
          setState(() {
            final String tid = _ecBelegLabels[b];
            _ecBelegLabels[b] = _ecBelegLabels[zielIndex];
            _ecBelegLabels[zielIndex] = tid;
            _setzeControllerText(_ecBelegLabelController[b], _ecBelegLabels[b]);
            _setzeControllerText(
              _ecBelegLabelController[zielIndex],
              _ecBelegLabels[zielIndex],
            );
          });
        } else {
          belegIndex = zielIndex;
        }
        final List<BelegScanZeilenVorschau> vorschauZeilen =
            _baueScanVorschauZeilen(geprueftes, belegIndex);
        final String? tidKonfigWarnung =
            await _pruefeTidKonfigWarnung(geprueftes.terminalId);
        if (!mounted) return;
        final bool uebernehmen = await zeigeBelegScanBestaetigenDialog(
          context,
          ergebnis: geprueftes,
          zeilen: vorschauZeilen,
          tidKonfigWarnung: tidKonfigWarnung,
        );
        if (!mounted) return;
        if (!uebernehmen) {
          wiederholen = true;
          continue;
        }
        final bool hatUnlesbareDaten =
            belegScanHatUnlesbareDaten(geprueftes, vorschauZeilen);
        setState(() {
          // Run 498: ein neuer Scan hebt "Kein Beleg möglich" auf.
          _keinBelegMoeglichTids
            ..remove(TidEingabe.bereinige(_ecBelegLabels[belegIndex]))
            ..remove(TidEingabe.bereinige(geprueftes.terminalId ?? ''));
          if (geprueftes.gesamtBetragCent != null) {
            _ecBelegeCent[belegIndex] = geprueftes.gesamtBetragCent!;
            _setzeControllerText(
              _ecBelegController[belegIndex],
              TagesabschlussFormatierung.formatiereEuroEingabe(
                  geprueftes.gesamtBetragCent!),
            );
            if (belegIndex == 0) _kartenartenGesamt1Beruehrt = true;
          }
          if (belegIndex < _ecBelegFotosBase64.length) {
            _ecBelegFotosBase64[belegIndex] = scanResultat.fotoBase64;
          }
          if (belegIndex < _ecBelegFotosMediaTypen.length) {
            _ecBelegFotosMediaTypen[belegIndex] = scanResultat.fotoMediaType;
          }
          _scanTerminalId = _feldWertOderNull(geprueftes.terminalId);
          if (_scanTerminalId != null && tidKonfigWarnung == null) {
            _ecBelegLabels[belegIndex] = _scanTerminalId!;
            _setzeControllerText(
                _ecBelegLabelController[belegIndex], _scanTerminalId!);
            if (belegIndex == 0) _ecBelegLabel1Beruehrt = true;
          } else if (tidKonfigWarnung != null) {
            // TID gescannt, passt aber nicht zur Konfiguration — Feld
            // bewusst leer lassen statt der ungueltigen TID, MA traegt
            // die richtige TID manuell nach (siehe Warnhinweis im Popup).
            _ecBelegLabels[belegIndex] = '';
            _setzeControllerText(_ecBelegLabelController[belegIndex], '');
            if (belegIndex == 0) _ecBelegLabel1Beruehrt = true;
          }
          if (belegIndex < _ecUnterkachelEditModus.length) {
            _ecUnterkachelEditModus[belegIndex] = false;
          }
          if (belegIndex < _ecBelegScanGescannt.length) {
            _ecBelegScanGescannt[belegIndex] = true;
          }
          // Run 497/499: nach dem Scan zugeklappt (Ergebnis stand im
          // Dialog "Scan-Ergebnis prüfen"); Fehler zeigt der rote Titel,
          // die Weiter-Prüfung öffnet die Unterkachel bei Bedarf.
          if (belegIndex < _ecUnterkachelAufgeklappt.length) {
            _ecUnterkachelAufgeklappt[belegIndex] = false;
          }
          _scanDatum = _feldWertOderNull(geprueftes.datum);
          _scanUhrzeit = _feldWertOderNull(geprueftes.uhrzeit);
          _scanBelegNrVon = _feldWertOderNull(geprueftes.belegNrVon);
          _scanBelegNrBis = _feldWertOderNull(geprueftes.belegNrBis);
          _setzeControllerText(_scanDatumController, _scanDatum ?? '');
          _setzeControllerText(_scanUhrzeitController, _scanUhrzeit ?? '');
          _setzeControllerText(
              _scanBelegNrVonController, _scanBelegNrVon ?? '');
          _setzeControllerText(
              _scanBelegNrBisController, _scanBelegNrBis ?? '');
          _scanHatStattgefunden[belegIndex] = true;
          _ecKachelAufgeklappt = true;
          _bereinigUnbekannteZeilen(belegIndex);
          for (final ZahlungsartZeile zeile in _zahlungsartZeilen[belegIndex]) {
            zeile.reset();
          }
          _sortiereZahlungsartenNachBeleg(geprueftes.zahlungsarten, belegIndex);
          _preFillZahlungsartenFromScan(geprueftes, originalErgebnis, belegIndex);
          if (hatUnlesbareDaten || tidKonfigWarnung != null) {
            if (belegIndex < _ecUnterkachelEditModus.length) {
              _ecUnterkachelEditModus[belegIndex] = true;
            }
            // Nur die tatsächlich betroffenen Zeilen öffnen: erkannte
            // Kartenart mit unlesbarem Betrag, sowie die "unbekannte
            // Kartenart"-Zeile. Kartenarten ohne Umsatz bleiben hidden
            // und weiterhin nur über den "+"-Chip erreichbar.
            for (final ZahlungsartZeile zeile in _zahlungsartZeilen[belegIndex]) {
              if (zeile.istUnbekannt ||
                  (zeile.zustand == ZeilenZustand.shown &&
                      _istZeileImplausibel(zeile, belegIndex))) {
                zeile.zustand = ZeilenZustand.editing;
              }
            }
          }
          _kartenartenGesamtBetragCent[belegIndex] = geprueftes.gesamtBetragCent;
          _setzeControllerText(
            _kartenartenGesamtBetragController[belegIndex],
            _kartenartenGesamtBetragCent[belegIndex] != null
                ? TagesabschlussFormatierung
                    .formatiereEuroEingabe(_kartenartenGesamtBetragCent[belegIndex]!)
                : '',
          );
          _metadatenNurAnzeige[belegIndex] = true;
          _metadatenAufgeklappt[belegIndex] = false;
          _letzteAenderung = DateTime.now();
        });
        _speichereEntwurf();
        if (tidKonfigWarnung != null && mounted) {
          FocusScope.of(context).requestFocus(_ecBelegLabelFocusNode[belegIndex]);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _macheFehlerfeldSichtbar(_ecBelegLabelFocusNode[belegIndex]);
          });
        }
      } on BelegScanException catch (e) {
        if (!mounted) return;
        // Run 520: Hinweise für die Mitarbeiter (Einrichtung, Key,
        // Guthaben, Netz) markiert der Service selbst (fuerNutzer), statt
        // sie hier am Textanfang zu erkennen.
        if (e.fuerNutzer) {
          zeigeHinweisSnackBarRich(context, <TextSpan>[
            TextSpan(text: e.message),
            // Der Satz zur manuellen Eingabe nur, wenn die Meldung ihn
            // nicht schon enthält.
            if (!e.message.contains('manuell'))
              const TextSpan(
                text: '\nBeleg kann auch manuell eingegeben werden.',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
          ]);
        } else {
          zeigeHinweisSnackBar(
            context,
            'Scan nicht lesbar – bitte erneut versuchen\n'
            '(z.B. unscharf, zu dunkel oder kein Beleg) oder Beleg '
            'manuell eingeben.',
          );
        }
      } catch (_) {
        if (!mounted) return;
        zeigeHinweisSnackBar(
          context,
          'Scan nicht lesbar – bitte erneut versuchen\n'
          '(z.B. unscharf, zu dunkel oder kein Beleg) oder Beleg '
          'manuell eingeben.',
        );
      } finally {
        if (mounted) setState(() => _scanBelegIndex = null);
      }
    } while (wiederholen);
  }

  String? _feldWertOderNull(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return value.trim();
  }

  /// Gleicht eine gescannte TID gegen die eingetragenen TIDs ab — dieselbe,
  /// bewusst nicht blockierende Prüf-Logik wie beim Upload in Schritt 3
  /// (ApiUploadService.pruefeTerminalIdsGegenKonfiguration).
  Future<List<String>> _pruefeTidGegenKonfiguration(String tid) async {
    final Kino? kino = KinoRepository.nachId(widget.kinoId);
    return ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
      <String>[tid],
      kino,
      await TerminalIdsConfigService.ladeTids(widget.kinoId),
    );
  }

  /// Prüft die vom Scan erkannte TID noch VOR dem Bestätigungs-Popup gegen
  /// die eingetragenen TIDs, damit der MA eine Abweichung schon dort
  /// sieht (siehe TODO.md "TID-Whitelist editierbar + Prüfung beim
  /// Scannen") statt erst am Ende der Abrechnung. Liefert null, wenn die
  /// TID nicht lesbar war (dafür markiert das Popup die TID bereits eigen-
  /// ständig rot) oder wenn sie zu den erlaubten TIDs des Standorts passt.
  Future<String?> _pruefeTidKonfigWarnung(String? tid) async {
    final String? bereinigt = _feldWertOderNull(tid);
    if (bereinigt == null) return null;
    final List<String> warnungen =
        await _pruefeTidGegenKonfiguration(bereinigt);
    return warnungen.isEmpty ? null : warnungen.first;
  }

  /// true, wenn [tid] nicht leer ist, aber nicht zu den fuer diesen Standort
  /// in den Einstellungen eingetragenen TIDs passt — synchron, da
  /// _erlaubteTids bereits in initState() geladen wird. Nutzt
  /// dieselbe, bereits getestete Pruef-Logik wie beim Scan/Weiter/Senden.
  bool _tidPasstNichtZurKonfiguration(String tid) {
    final String bereinigt = tid.trim();
    if (bereinigt.isEmpty || _erlaubteTids == null) return false;
    final Kino? kino = KinoRepository.nachId(widget.kinoId);
    return ApiUploadService.pruefeTerminalIdsGegenKonfiguration(
      <String>[bereinigt],
      kino,
      _erlaubteTids!,
    ).isNotEmpty;
  }

  /// true, wenn diese TID ein ungelöstes Problem hat: leer/unleserlich nach
  /// einem Scan, ODER (unabhängig vom Fokus) nicht zur Konfiguration passt.
  /// Bewusst NICHT fokus-abhängig, da dies u. a. steuert, ob das Feld im
  /// 1-Beleg-Modus editierbar statt nur lesbar angezeigt wird
  /// (ecBeleg0ZeigeReadModus) — ein Umschalten auf Lese-Modus genau in dem
  /// Moment, in dem das Feld fokussiert wird, würde das Textfeld unter der
  /// MA verschwinden lassen.
  bool _ecBelegHatTidProblem(int i) {
    final bool warScan = i < _ecBelegScanGescannt.length && _ecBelegScanGescannt[i];
    final String label = i < _ecBelegLabels.length ? _ecBelegLabels[i] : '';
    if (warScan && (label.isEmpty || label.trim().toLowerCase() == 'unleserlich')) {
      return true;
    }
    return _tidPasstNichtZurKonfiguration(label);
  }

  /// true, wenn die TID eines Belegs rot hervorgehoben werden soll: entweder
  /// nach einem Scan ohne lesbare TID (bestehend), oder — unabhängig davon,
  /// ob gescannt oder manuell eingetragen — wenn die vorhandene TID nicht
  /// zur Konfiguration passt (Run 414a3, ergänzt zum bestehenden Verhalten).
  /// Der Konfig-Abgleich wird bewusst nur geprüft, solange das TID-Feld
  /// NICHT fokussiert ist (Konvention aus Run 374: Prüfung bei Feld-
  /// Verlassen statt bei jedem Tastendruck, sonst würde jede unvollständige
  /// Eingabe während des Tippens rot erscheinen).
  bool _subKachelTidUnleserlich(int i) {
    final bool warScan = i < _ecBelegScanGescannt.length && _ecBelegScanGescannt[i];
    final String label = i < _ecBelegLabels.length ? _ecBelegLabels[i] : '';
    if (warScan && (label.isEmpty || label.trim().toLowerCase() == 'unleserlich')) {
      return true;
    }
    final bool hatFokus =
        i < _ecBelegLabelFocusNode.length && _ecBelegLabelFocusNode[i].hasFocus;
    if (hatFokus) return false;
    return _tidPasstNichtZurKonfiguration(label);
  }

  bool _ersterBelegIstLeer() {
    return !_scanHatStattgefunden.any((bool b) => b) &&
        !_scanLaeuft &&
        TagesabschlussBerechnung.summeCentBetraege(_ecBelegeCent) == 0;
  }

  /// Öffnet beim ersten (noch leeren) Beleg direkt alle Kartenart-Zeilen zur
  /// Bearbeitung, damit die manuelle Eingabe ohne Zwischenschritt möglich ist.
  void _oeffneErstenBelegZurBearbeitungFallsLeer() {
    if (_ersterBelegIstLeer() && _zahlungsartZeilen.isNotEmpty) {
      for (final ZahlungsartZeile zeile in _zahlungsartZeilen[0]) {
        zeile.zustand = ZeilenZustand.editing;
      }
    }
  }

  void _ecKachelToggleAufgeklappt() {
    final bool wirdGeoeffnet = !_ecKachelAufgeklappt;
    setState(() {
      _ecKachelAufgeklappt = !_ecKachelAufgeklappt;
      if (wirdGeoeffnet) {
        _oeffneErstenBelegZurBearbeitungFallsLeer();
      } else {
        // Beim Zuklappen der Hauptkachel auch alle Sub-Kacheln und
        // Scan-Metadaten-Bloecke zuklappen, damit sie beim naechsten
        // Aufklappen nicht ungewollt schon offen sind.
        for (int i = 0; i < _ecUnterkachelAufgeklappt.length; i++) {
          _ecUnterkachelAufgeklappt[i] = false;
        }
        for (int i = 0; i < _metadatenAufgeklappt.length; i++) {
          _metadatenAufgeklappt[i] = false;
        }
      }
    });
  }

  void _manuellEingebenTap() {
    setState(() {
      _ecKachelAufgeklappt = true;
      _oeffneErstenBelegZurBearbeitungFallsLeer();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        FocusScope.of(context).requestFocus(_ecBelegLabelFocusNode.first);
      }
    });
  }

  void _beiEcBelegLabel1Geaendert(String wert) {
    setState(() {
      _letzteAenderung = DateTime.now();
      _ecBelegLabels[0] = wert;
      _ecBelegLabel1Beruehrt = true;
    });
    _speichereEntwurf();
  }

  void _ecBelegLabel1Loeschen() {
    _ecBelegLabelController[0].clear();
    setState(() {
      _ecBelegLabels[0] = '';
    });
    _speichereEntwurf();
    _ecBelegLabelFocusNode[0].requestFocus();
  }

  void _ecUnterkachelToggleAufgeklappt(int belegIndex) {
    setState(() {
      final bool wirdGeschlossen = _ecUnterkachelAufgeklappt[belegIndex];
      _ecUnterkachelAufgeklappt[belegIndex] = !wirdGeschlossen;
      // Beim Zuklappen der Sub-Kachel auch noch offene Scan-Metadaten
      // wieder zuklappen, statt sie beim naechsten Aufklappen offen
      // vorzufinden.
      if (wirdGeschlossen && belegIndex < _metadatenAufgeklappt.length) {
        _metadatenAufgeklappt[belegIndex] = false;
      }
    });
  }

  void _beiSubKachelTidGeaendert(int belegIndex, String wert) {
    setState(() {
      _letzteAenderung = DateTime.now();
      _ecBelegLabels[belegIndex] = wert;
    });
    _speichereEntwurf();
  }

  bool _hatZahlungsartZeilenFuerBeleg(int belegIndex) {
    return _zahlungsartZeilen.length > belegIndex &&
        _zahlungsartZeilen[belegIndex].isNotEmpty;
  }

  bool _hatScanStattgefundenFuerBeleg(int belegIndex) {
    return _scanHatStattgefunden.length > belegIndex &&
        _scanHatStattgefunden[belegIndex];
  }

  void _ecUnterkachelFertig(int belegIndex) {
    setState(() {
      _ecUnterkachelEditModus[belegIndex] = false;
      _kartenartenFertig(belegIndex);
    });
  }

  void _manuellBearbeitenAktivieren(int i) {
    setState(() {
      if (i < _ecUnterkachelEditModus.length) {
        _ecUnterkachelEditModus[i] = true;
      }
      if (i < _zahlungsartZeilen.length) {
        for (final ZahlungsartZeile z in _zahlungsartZeilen[i]) {
          z.zustand = ZeilenZustand.editing;
        }
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && i < _ecBelegLabelFocusNode.length) {
        FocusScope.of(context).requestFocus(_ecBelegLabelFocusNode[i]);
      }
    });
  }

  // Run 528 (Audit B1): Vergleich ohne Leerzeichen/Bindestriche, siehe
  // KartenartAbgleich.
  bool _matchKartenart(String configName, String belegArt) =>
      KartenartAbgleich.passt(configName, belegArt);

  /// Kartenart vom Beleg, die zu keiner Zeile passt (Run 528, Audit B1):
  /// wird wie eine namenlose zur Zeile "Unbekannte Kartenart" mit
  /// Auswahlliste, statt still wegzufallen.
  bool _kartenartOhneZeile(String belegArt, List<ZahlungsartZeile> zeilen) {
    if (belegArt.trim().isEmpty) return true;
    return !zeilen.any(
      (ZahlungsartZeile zeile) =>
          !zeile.istUnbekannt && _matchKartenart(zeile.name, belegArt),
    );
  }

  /// Baut eine reine Lese-Vorschau der Scan-Zahlungsarten für das
  /// Bestätigungs-Popup, ohne `_zahlungsartZeilen` zu verändern.
  List<BelegScanZeilenVorschau> _baueScanVorschauZeilen(
      BelegScanErgebnis ergebnis, int belegIndex) {
    final List<BelegScanZeilenVorschau> vorschau = <BelegScanZeilenVorschau>[];
    final List<ZahlungsartZeile> zeilen =
        belegIndex < _zahlungsartZeilen.length
            ? _zahlungsartZeilen[belegIndex]
            : const <ZahlungsartZeile>[];
    for (final ZahlungsartErgebnis z in ergebnis.zahlungsarten) {
      if (z.art.trim().isEmpty) {
        vorschau.add(BelegScanZeilenVorschau(
          name: 'Unbekannte Kartenart',
          betragCent: z.betragCent,
          nichtLesbar: z.betragCent == null,
          nameNichtLesbar: true,
        ));
        continue;
      }
      if (_kartenartOhneZeile(z.art, zeilen)) {
        vorschau.add(BelegScanZeilenVorschau(
          name: 'Unbekannte Kartenart „${z.art.trim()}“',
          betragCent: z.betragCent,
          nichtLesbar: z.betragCent == null,
          nameNichtLesbar: true,
        ));
        continue;
      }
      String name = z.art;
      for (final ZahlungsartZeile zeile in zeilen) {
        if (_matchKartenart(zeile.name, z.art)) {
          name = zeile.name;
          break;
        }
      }
      vorschau.add(BelegScanZeilenVorschau(
        name: name,
        betragCent: z.betragCent,
        nichtLesbar: z.betragCent == null,
      ));
    }
    return vorschau;
  }

  void _bereinigUnbekannteZeilen(int belegIndex) {
    if (belegIndex >= _zahlungsartZeilen.length) return;
    final List<ZahlungsartZeile> zuEntfernen = _zahlungsartZeilen[belegIndex]
        .where((ZahlungsartZeile z) => z.istUnbekannt)
        .toList();
    for (final ZahlungsartZeile z in zuEntfernen) {
      z.dispose();
    }
    _zahlungsartZeilen[belegIndex]
        .removeWhere((ZahlungsartZeile z) => z.istUnbekannt);
  }

  List<String> _dropdownOptionenFuerUnbekannte(int zeileIndex, int belegIndex) {
    if (belegIndex >= _zahlungsartZeilen.length) return <String>[];
    final List<ZahlungsartZeile> zeilen = _zahlungsartZeilen[belegIndex];
    final Set<String> bereitsGewaehlt = <String>{};
    for (int i = 0; i < zeilen.length; i++) {
      if (i == zeileIndex) continue;
      final ZahlungsartZeile z = zeilen[i];
      if (z.istUnbekannt && z.name.isNotEmpty) {
        bereitsGewaehlt.add(z.name);
      }
    }
    return zeilen
        .where((ZahlungsartZeile z) =>
            !z.istUnbekannt &&
            z.zustand == ZeilenZustand.hidden &&
            !bereitsGewaehlt.contains(z.name))
        .map((ZahlungsartZeile z) => z.name)
        .toList();
  }

  void _sortiereZahlungsartenNachBeleg(
      List<ZahlungsartErgebnis> belegArten, int belegIndex) {
    if (belegIndex >= _zahlungsartZeilen.length) return;
    final List<ZahlungsartZeile> zeilen = _zahlungsartZeilen[belegIndex];
    final List<ZahlungsartZeile> sortiert = <ZahlungsartZeile>[];
    for (final ZahlungsartErgebnis z in belegArten) {
      for (final ZahlungsartZeile zeile in zeilen) {
        if (!sortiert.contains(zeile) && _matchKartenart(zeile.name, z.art)) {
          sortiert.add(zeile);
          break;
        }
      }
    }
    for (final ZahlungsartZeile zeile in zeilen) {
      if (!sortiert.contains(zeile)) sortiert.add(zeile);
    }
    _zahlungsartZeilen[belegIndex] = sortiert;
  }

  void _preFillZahlungsartenFromScan(
    BelegScanErgebnis geprueftes,
    BelegScanErgebnis? original,
    int belegIndex,
  ) {
    if (belegIndex >= _zahlungsartZeilen.length) return;
    for (final ZahlungsartZeile zeile in _zahlungsartZeilen[belegIndex]) {
      ZahlungsartErgebnis? matching;
      for (final ZahlungsartErgebnis z in geprueftes.zahlungsarten) {
        if (_matchKartenart(zeile.name, z.art)) {
          matching = z;
          break;
        }
      }
      if (matching == null) {
        zeile.zustand = ZeilenZustand.hidden;
        zeile.nichtPlausibel = false;
        continue;
      }
      zeile.zustand = ZeilenZustand.shown;

      if (matching.betragCent != null) {
        zeile.betragCentWert = matching.betragCent;
        _setzeControllerText(
          zeile.betragController,
          TagesabschlussFormatierung.formatiereEuroEingabe(matching.betragCent!),
        );
      } else {
        zeile.betragCentWert = null;
        _setzeControllerText(zeile.betragController, '');
      }

      bool origNichtPlausibel = false;
      if (original != null) {
        for (final ZahlungsartErgebnis z in original.zahlungsarten) {
          if (_matchKartenart(zeile.name, z.art)) {
            origNichtPlausibel = z.betragCent == null;
            break;
          }
        }
      }
      zeile.nichtPlausibel = origNichtPlausibel;
    }

    final List<ZahlungsartZeile> bekannteZeilen =
        List<ZahlungsartZeile>.of(_zahlungsartZeilen[belegIndex]);
    for (final ZahlungsartErgebnis z in geprueftes.zahlungsarten) {
      if (z.betragCent != null && _kartenartOhneZeile(z.art, bekannteZeilen)) {
        final ZahlungsartZeile unbekannte =
            ZahlungsartZeile('', istUnbekannt: true);
        unbekannte.betragFocusNode
            .addListener(() { if (mounted) setState(() {}); });
        _verknuepfeFeldNavigationSchritt2(unbekannte.betragFocusNode);
        unbekannte.betragCentWert = z.betragCent;
        _setzeControllerText(
          unbekannte.betragController,
          TagesabschlussFormatierung.formatiereEuroEingabe(z.betragCent!),
        );
        _zahlungsartZeilen[belegIndex].insert(0, unbekannte);
      }
    }
  }

  /// Rot markiert werden nur echte Scan-Problemfälle (Kartenart laut Rohdaten
  /// erkannt, aber Betrag nicht lesbar) — solange noch kein Betrag nachgetragen
  /// wurde. Zeilen, die schlicht nicht auf dem Beleg stehen oder 0 enthalten,
  /// bleiben unmarkiert.
  bool _istZeileImplausibel(ZahlungsartZeile zeile, int belegIndex) {
    return zeile.nichtPlausibel && zeile.betragCentWert == null;
  }

  List<ZahlungsartErgebnis>? _baueZahlungsartenListe() {
    final List<ZahlungsartErgebnis> liste = <ZahlungsartErgebnis>[];
    for (int belegIndex = 0; belegIndex < _zahlungsartZeilen.length; belegIndex++) {
      final String tid =
          belegIndex < _ecBelegLabels.length ? _ecBelegLabels[belegIndex] : '';
      for (final ZahlungsartZeile zeile in _zahlungsartZeilen[belegIndex]) {
        if (zeile.betragCentWert == null) continue;
        liste.add(ZahlungsartErgebnis(
          art: zeile.name,
          betragCent: zeile.betragCentWert,
          tid: tid.isEmpty ? null : tid,
          belegIndex: belegIndex,
        ));
      }
    }
    return liste.isEmpty ? null : liste;
  }

  Future<void> _bestaetigeUndLeereEingaben() async {
    final bool? bestaetigt = await zeigeBestaetigungsDialog(
      context,
      titel: 'Eingaben löschen?',
      inhalt: 'Alle Felder in Schritt 2 werden zurückgesetzt.',
    );
    if (bestaetigt != true || !mounted) {
      return;
    }
    await _leereAlleFelder();
    // Run 498: wieder ein Feld je eingetragenem Terminal (Run 490/497).
    if (mounted) await _bereiteTerminalFelderVor();
  }

  List<FocusNode> _fokusReihenfolgeSchritt2() {
    final List<FocusNode> reihenfolge = _fokusHelper.fokusReihenfolge(
      differenzAnfangsbestandFocusNode: _differenzAnfangsbestandFocusNode,
      kinoSollFocusNode: _kinoSollFocusNode,
      bistroSollFocusNode: _bistroSollFocusNode,
      ausgabenLabelFocusNode:
          _ausgaben.map((AusgabenZeile z) => z.labelFocusNode).toList(),
      ausgabenBetragFocusNode:
          _ausgaben.map((AusgabenZeile z) => z.betragFocusNode).toList(),
      ecBelegLabelFocusNode: _ecBelegLabelFocusNode,
      kartenartenGesamtBetragFocusNode: _kartenartenGesamtBetragFocusNode,
      zahlungsartZeilen: _zahlungsartZeilen,
    );
    // Kein Bistro-SOLL-Feld fuer dieses Kino gebaut (siehe Kino-SOLL-
    // Card) -> zugehoerigen FocusNode aus der Fokus-Reihenfolge nehmen,
    // sonst landet "Weiter" auf einem FocusNode ohne Widget im Baum.
    if (!_hatBistro) {
      reihenfolge.remove(_bistroSollFocusNode);
    }
    return reihenfolge;
  }

  bool _istLetztesFeldSchritt2(FocusNode focusNode) {
    return _navHelper.istLetztesFeld(_fokusReihenfolgeSchritt2(), focusNode);
  }

  FocusNode? _naechstesFeldSchritt2(FocusNode focusNode) {
    return _navHelper.feldNachVorne(_fokusReihenfolgeSchritt2(), focusNode);
  }

  TextInputAction _textInputActionFuerSchritt2(FocusNode focusNode) {
    return _navHelper.textInputActionFuer(_istLetztesFeldSchritt2(focusNode));
  }

  void _beiEingabeAbgeschlossenSchritt2(FocusNode focusNode) {
    _fokusHelper.beiEingabeAbgeschlossen(
      context: context,
      naechstesFeld: _naechstesFeldSchritt2(focusNode),
      fokussiereFeld: _fokussiereFeldSchritt2,
    );
  }

  void _fokussiereFeldSchritt2(FocusNode ziel) {
    _fokusHelper.fokussiereFeld(
      context: context,
      ziel: ziel,
      scrolleZurMitteNachFokus: _scrolleZurMitteNachFokus,
    );
  }

  void _verknuepfeFeldNavigationSchritt2(FocusNode fokusNode) {
    _fokusHelper.verknuepfeFeldNavigation(
      fokusNode: fokusNode,
      navHelper: _navHelper,
      context: context,
      reihenfolge: _fokusReihenfolgeSchritt2,
      fokussiere: _fokussiereFeldSchritt2,
    );
  }

  Future<void> _scrolleZurMitteNachFokus(FocusNode fn) {
    return _navHelper.scrolleZurMitteNachFokus(
      fn: fn,
      istMounted: () => mounted,
      context: context,
      scrollController: _scrollController,
      findRenderObject: (FocusNode fokusNode) =>
          fokusNode.context?.findRenderObject(),
    );
  }

  FocusNode? _erstesLeeresFeld() {
    return _fokusHelper.erstesLeeresFeld(
      kinoSollFocusNode: _kinoSollFocusNode,
      kinoSollController: _kinoSollController,
      bistroSollFocusNode: _bistroSollFocusNode,
      bistroSollController: _bistroSollController,
      differenzAnfangsbestandFocusNode: _differenzAnfangsbestandFocusNode,
      differenzAnfangsbestandController: _differenzAnfangsbestandController,
      ausgabenLabelFocusNode:
          _ausgaben.map((AusgabenZeile z) => z.labelFocusNode).toList(),
      ausgabenLabelController:
          _ausgaben.map((AusgabenZeile z) => z.labelController).toList(),
      ausgabenBetragFocusNode:
          _ausgaben.map((AusgabenZeile z) => z.betragFocusNode).toList(),
      ausgabenBetragController:
          _ausgaben.map((AusgabenZeile z) => z.betragController).toList(),
      ecBelegLabelFocusNode: _ecBelegLabelFocusNode,
      ecBelegLabelController: _ecBelegLabelController,
      kartenartenGesamtBetragFocusNode: _kartenartenGesamtBetragFocusNode,
      kartenartenGesamtBetragController: _kartenartenGesamtBetragController,
      zahlungsartZeilen: _zahlungsartZeilen,
      fokusReihenfolge: _fokusReihenfolgeSchritt2(),
    );
  }

  void _autoFokussiereNachLaden() {
    _fokusHelper.autoFokussiereNachLaden(
      istMounted: () => mounted,
      erstesLeeresFeld: _erstesLeeresFeld,
      context: context,
    );
  }

  void _beiScrollAenderung() {
    if (!mounted) return;
    setState(() {});
  }

  void _beiScrollMetrikAenderung() {
    if (!mounted) return;
    setState(() {});
  }

  bool _istDownButtonSichtbar() =>
      _scrollHelper.istDownButtonSichtbar(scrollController: _scrollController);

  void _scrolleNachUnten() =>
      _scrollHelper.scrolleNachUnten(scrollController: _scrollController);

  Future<void> _loescheKartenDaten() async {
    final bool? bestaetigt = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogCtx) => AlertDialog(
        title: const Text('Kartendaten löschen?'),
        content: const Text('Kartendaten wirklich löschen?'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: const Text('Löschen'),
          ),
        ],
      ),
    );
    if (bestaetigt != true || !mounted) {
      return;
    }
    setState(() {
      _scanTerminalId = null;
      _scanDatum = null;
      _scanUhrzeit = null;
      _scanBelegNrVon = null;
      _scanBelegNrBis = null;
      _setzeControllerText(_scanDatumController, '');
      _setzeControllerText(_scanUhrzeitController, '');
      _setzeControllerText(_scanBelegNrVonController, '');
      _setzeControllerText(_scanBelegNrBisController, '');
      _setzeEcBelegAnzahl(1);
      if (_ecUnterkachelEditModus.isNotEmpty) {
        _ecUnterkachelEditModus[0] = true;
      }
      _ecBelegeCent[0] = 0;
      _setzeControllerText(_ecBelegController[0], '');
      _kartenartenGesamt1Beruehrt = false;
      _ecBelegLabels[0] = '';
      if (_ecBelegFotosBase64.isNotEmpty) _ecBelegFotosBase64[0] = '';
      if (_ecBelegFotosMediaTypen.isNotEmpty) _ecBelegFotosMediaTypen[0] = '';
      _setzeControllerText(_ecBelegLabelController[0], '');
      _ecBelegLabel1Beruehrt = false;
      if (_scanHatStattgefunden.isNotEmpty) _scanHatStattgefunden[0] = false;
      _bereinigUnbekannteZeilen(0);
      if (_zahlungsartZeilen.isNotEmpty) {
        for (final ZahlungsartZeile zeile in _zahlungsartZeilen[0]) {
          zeile.reset();
        }
      }
      if (_metadatenNurAnzeige.isNotEmpty) _metadatenNurAnzeige[0] = false;
      if (_metadatenAufgeklappt.isNotEmpty) _metadatenAufgeklappt[0] = false;
      if (_kartenartenGesamtBetragCent.isNotEmpty) _kartenartenGesamtBetragCent[0] = null;
      if (_kartenartenGesamtBetragController.isNotEmpty) _setzeControllerText(_kartenartenGesamtBetragController[0], '');
      _keinBelegMoeglichTids.clear();
      _letzteAenderung = DateTime.now();
    });
    // Run 498: wieder ein Feld je eingetragenem Terminal (Run 490/497).
    await _bereiteTerminalFelderVor();
    _speichereEntwurf();
  }

  Widget _baueEingabeZeile({
    required String label,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
    required FocusNode focusNode,
    String? fehlermeldungText,
    bool optional = false,
    bool zeigeLoeschen = false,
    VoidCallback? onLoeschen,
    int? farbeNachWert,
    bool zeigeLabel = true,
    bool zeigeAdditionsButton = true,
  }) {
    return Schritt2EingabeZeile(
      label: label,
      controller: controller,
      onChanged: onChanged,
      focusNode: focusNode,
      textInputActionErmitteln: _textInputActionFuerSchritt2,
      beiEingabeAbgeschlossen: _beiEingabeAbgeschlossenSchritt2,
      fehlermeldungText: fehlermeldungText,
      optional: optional,
      zeigeLoeschen: zeigeLoeschen,
      onLoeschen: onLoeschen,
      farbeNachWert: farbeNachWert,
      zeigeLabel: zeigeLabel,
      zeigeAdditionsButton: zeigeAdditionsButton,
    );
  }

  void _zeigeSchrittSlider() {
    _schrittAuswahlHelper.zeigeSchrittAuswahlBottomSheet(
      context: context,
      aktuellerSchritt: 2,
      springeZuSchritt: _springeZuSchritt,
      bestaetigeVerlassen: () => bestaetigeSeitenwechselFallsNoetig(
        context,
        hatAusgefuellteFelder: _hatAusgefuellteFelder,
      ),
    );
  }

  /// Für die Seitenwechsel-Rückfrage: true, sobald irgendein Betrag/Text
  /// auf dieser Seite ungleich 0/leer ist.
  bool get _hatAusgefuellteFelder {
    if (_kinoSollCent != 0 ||
        _bistroSollCent != 0 ||
        _differenzAnfangsbestandCent != 0) {
      return true;
    }
    if (_ecBelegeCent.any((int c) => c != 0)) return true;
    if (_ausgaben.any((AusgabenZeile z) => z.betragCent != 0)) return true;
    if (_ecBelegLabels.any((String s) => s.trim().isNotEmpty)) return true;
    if (_ausgaben.any((AusgabenZeile z) => z.label.trim().isNotEmpty)) {
      return true;
    }
    return false;
  }

  Widget _baueMetadatenBlock(int belegIndex) {
    if (!_devModusAktiv) return const SizedBox.shrink();
    final bool aufgeklappt = belegIndex < _metadatenAufgeklappt.length
        ? _metadatenAufgeklappt[belegIndex]
        : false;
    final bool nurAnzeige = belegIndex < _metadatenNurAnzeige.length
        ? _metadatenNurAnzeige[belegIndex]
        : false;
    return Schritt2MetadatenBlock(
      aufgeklappt: aufgeklappt,
      nurAnzeige: nurAnzeige,
      onToggleAufgeklappt: () => setState(() {
        if (belegIndex < _metadatenAufgeklappt.length) {
          _metadatenAufgeklappt[belegIndex] = !_metadatenAufgeklappt[belegIndex];
        }
      }),
      onToggleNurAnzeige: () {
        setState(() {
          if (belegIndex < _metadatenNurAnzeige.length) {
            _metadatenNurAnzeige[belegIndex] = !_metadatenNurAnzeige[belegIndex];
          }
        });
        if (belegIndex < _metadatenNurAnzeige.length &&
            !_metadatenNurAnzeige[belegIndex]) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _scanDatumFocusNode.requestFocus();
          });
        }
      },
      scanDatum: _scanDatum,
      scanUhrzeit: _scanUhrzeit,
      scanBelegNrVon: _scanBelegNrVon,
      scanBelegNrBis: _scanBelegNrBis,
      scanDatumController: _scanDatumController,
      scanUhrzeitController: _scanUhrzeitController,
      scanBelegNrVonController: _scanBelegNrVonController,
      scanBelegNrBisController: _scanBelegNrBisController,
      scanDatumFocusNode: _scanDatumFocusNode,
      scanUhrzeitFocusNode: _scanUhrzeitFocusNode,
      scanBelegNrVonFocusNode: _scanBelegNrVonFocusNode,
      scanBelegNrBisFocusNode: _scanBelegNrBisFocusNode,
      onDatumGeaendert: (String wert) =>
          _scanMetadatenfeldGeaendert(wert, (String? w) => _scanDatum = w),
      onUhrzeitGeaendert: (String wert) =>
          _scanMetadatenfeldGeaendert(wert, (String? w) => _scanUhrzeit = w),
      onBelegNrVonGeaendert: (String wert) => _scanMetadatenfeldGeaendert(
          wert, (String? w) => _scanBelegNrVon = w),
      onBelegNrBisGeaendert: (String wert) => _scanMetadatenfeldGeaendert(
          wert, (String? w) => _scanBelegNrBis = w),
    );
  }

  void _scanMetadatenfeldGeaendert(
    String wert,
    void Function(String?) setter,
  ) {
    setState(() {
      _letzteAenderung = DateTime.now();
      setter(wert.trim().isEmpty ? null : wert);
    });
    _speichereEntwurf();
  }

  void _kartenartenFertig(int belegIndex) {
    if (belegIndex >= _zahlungsartZeilen.length) return;
    for (final ZahlungsartZeile z in _zahlungsartZeilen[belegIndex]) {
      if (z.zustand == ZeilenZustand.editing) {
        z.zustand = z.betragCentWert != null
            ? ZeilenZustand.shown
            : ZeilenZustand.hidden;
      }
    }
  }

  /// [zeigeEditButton]: false in den Unterkacheln (Mehrbeleg-Modus), dort
  /// hat jede Unterkachel ihren eigenen Link "Belegdaten bearbeiten", der
  /// zusaetzlich die TID freischaltet (Run 483b, vorher stand der Link
  /// dort doppelt).
  Widget _baueZahlungsartenTabelle(
    int belegIndex, {
    bool zeigeEditButton = true,
  }) {
    if (belegIndex >= _zahlungsartZeilen.length) return const SizedBox.shrink();
    final List<ZahlungsartZeile> zeilen = _zahlungsartZeilen[belegIndex];
    final bool editModus = zeilen.any((ZahlungsartZeile z) => z.zustand == ZeilenZustand.editing);
    final bool wurdeGescannt =
        belegIndex < _scanHatStattgefunden.length && _scanHatStattgefunden[belegIndex];
    final int? gesBetrag = belegIndex < _kartenartenGesamtBetragCent.length
        ? _kartenartenGesamtBetragCent[belegIndex]
        : null;
    int tabellenSummeCent = 0;
    for (final ZahlungsartZeile zeile in zeilen) {
      if (zeile.betragCentWert != null) tabellenSummeCent += zeile.betragCentWert!;
    }
    final int ecGesamtCent = belegIndex < _ecBelegeCent.length
        ? _ecBelegeCent[belegIndex]
        : 0;
    final bool summePasstNicht =
        tabellenSummeCent > 0 && ecGesamtCent > 0 && tabellenSummeCent != ecGesamtCent;
    final bool betragMismatch = gesBetrag != null && tabellenSummeCent != gesBetrag;
    final bool kartenartenHatFokus = zeilen.any(
      (ZahlungsartZeile z) => z.betragFocusNode.hasFocus,
    );
    final bool gesamtBetragHatFokus =
        belegIndex < _kartenartenGesamtBetragFocusNode.length &&
            _kartenartenGesamtBetragFocusNode[belegIndex].hasFocus;
    final bool irgendEineZeileInkonsistent = zeilen
        .where((ZahlungsartZeile z) => z.zustand != ZeilenZustand.hidden)
        .any((ZahlungsartZeile z) => _istZeileImplausibel(z, belegIndex));
    final TextEditingController gesamtBetragController =
        belegIndex < _kartenartenGesamtBetragController.length
            ? _kartenartenGesamtBetragController[belegIndex]
            : TextEditingController();
    final FocusNode? gesamtBetragFocusNode =
        belegIndex < _kartenartenGesamtBetragFocusNode.length
            ? _kartenartenGesamtBetragFocusNode[belegIndex]
            : null;
    final String? gesamtBetragErrorText =
        belegIndex < _kartenartenGesamtBetragController.length
            ? _pflichtfeldFehlertext(
                feldBeruehrt:
                    belegIndex == 0 ? _kartenartenGesamt1Beruehrt : false,
                controller: _kartenartenGesamtBetragController[belegIndex],
              )
            : null;

    return Schritt2ZahlungsartenTabelle(
      zeilen: zeilen,
      editModus: editModus,
      wurdeGescannt: wurdeGescannt,
      gesamtBetragCent: gesBetrag,
      tabellenSummeCent: tabellenSummeCent,
      summePasstNicht: summePasstNicht,
      betragMismatch: betragMismatch,
      kartenartenHatFokus: kartenartenHatFokus,
      gesamtBetragHatFokus: gesamtBetragHatFokus,
      irgendEineZeileInkonsistent: irgendEineZeileInkonsistent,
      gesamtBetragController: gesamtBetragController,
      gesamtBetragFocusNode: gesamtBetragFocusNode,
      gesamtBetragErrorText: gesamtBetragErrorText,
      // Vorher nur bei genau einem Beleg sichtbar (_ecBelegController.length
      // <= 1) — dadurch gab es im 2+-Beleg-Modus für keinen Beleg mehr einen
      // Weg, die Kartenarten-Zeilen manuell zu befüllen (Paco-Feedback).
      // Jetzt immer sichtbar, unabhängig von der Belegzahl — seit Run 483b
      // ausser in den Unterkacheln, die einen eigenen Link haben.
      zeigeKartenartenEditButton: zeigeEditButton,
      istZeileImplausibel: (ZahlungsartZeile z) =>
          _istZeileImplausibel(z, belegIndex),
      dropdownOptionenFuerZeile: (int i) =>
          _dropdownOptionenFuerUnbekannte(i, belegIndex),
      onZeileNameGeaendert: (ZahlungsartZeile zeile, String? wert) {
        setState(() {
          zeile.name = wert ?? '';
          _letzteAenderung = DateTime.now();
        });
        _speichereEntwurf();
      },
      onZeileBetragGeaendert: (ZahlungsartZeile zeile, String wert) {
        setState(() {
          zeile.betragCentWert = _parsiereBetragCent(wert);
        });
        _speichereEntwurf();
      },
      onGesamtBetragGeaendert: (String wert) {
        setState(() {
          if (belegIndex < _kartenartenGesamtBetragCent.length) {
            _kartenartenGesamtBetragCent[belegIndex] =
                wert.trim().isEmpty ? null : _parsiereBetragCent(wert);
            if (belegIndex < _ecBelegeCent.length) {
              _ecBelegeCent[belegIndex] =
                  _kartenartenGesamtBetragCent[belegIndex] ?? 0;
            }
          }
          if (belegIndex == 0) _kartenartenGesamt1Beruehrt = true;
          _letzteAenderung = DateTime.now();
        });
        _speichereEntwurf();
      },
      onEditButtonToggle: editModus
          ? () => setState(() => _kartenartenFertig(belegIndex))
          : () => setState(() {
                if (belegIndex < _zahlungsartZeilen.length) {
                  for (final ZahlungsartZeile z in _zahlungsartZeilen[belegIndex]) {
                    z.zustand = ZeilenZustand.editing;
                  }
                }
              }),
    );
  }

  List<Widget> _baueEcBelegeBereich() {
    final int ecGesamtCent = TagesabschlussBerechnung.summeCentBetraege(_ecBelegeCent);
    final bool hatEcBelege = _scanHatStattgefunden.any((bool b) => b) || ecGesamtCent > 0;
    final int belegeWithData = List.generate(_ecBelegController.length, (int j) => j)
        .where(
          (int j) =>
              (_ecBelegeCent[j] > 0 || _ecBelegLabels[j].isNotEmpty) &&
              !_istLeererTerminalPlatz(j) &&
              !_keineUmsaetzeAktiv(j),
        )
        .length;
    final bool ecBeleg0ZeigeReadModus =
        _scanHatStattgefunden.isNotEmpty &&
        _scanHatStattgefunden[0] &&
        _zahlungsartZeilen.isNotEmpty &&
        !_zahlungsartZeilen[0].any(
          (ZahlungsartZeile z) => z.zustand == ZeilenZustand.editing,
        ) &&
        !_ecBelegHatTidProblem(0);
    final Widget belegInhalt = _ecBelegController.length == 1
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Schritt2EcBelegTerminalIdZeile(
                zeigeReadModus: ecBeleg0ZeigeReadModus,
                label: _ecBelegLabels[0],
                betragCent: _ecBelegeCent[0],
                controller: _ecBelegLabelController[0],
                focusNode: _ecBelegLabelFocusNode[0],
                hintUnleserlich: _subKachelTidUnleserlich(0),
                fehlermeldungText: _pflichtfeldFehlertext(
                  feldBeruehrt: _ecBelegLabel1Beruehrt,
                  controller: _ecBelegLabelController[0],
                  fehlertext: 'Terminal-ID eingeben',
                ),
                textInputActionErmitteln: _textInputActionFuerSchritt2,
                beiEingabeAbgeschlossen: _beiEingabeAbgeschlossenSchritt2,
                onChanged: _beiEcBelegLabel1Geaendert,
                onLoeschen: _ecBelegLabel1Loeschen,
              ),
              if (_keinBelegMoeglichAktiv(0))
                Schritt2KeinBelegZeile(
                  onAufheben: () => _keinBelegAufheben(0),
                ),
              if (_scanHatStattgefunden.isNotEmpty && _scanHatStattgefunden[0])
                _baueMetadatenBlock(0),
              if (_zahlungsartZeilen.isNotEmpty &&
                  _zahlungsartZeilen[0].isNotEmpty)
                _baueZahlungsartenTabelle(0),
            ],
          )
        : Schritt2EcBelegSubKacheln(
            belegAnzahl: _ecBelegController.length,
            belegIds: _ecBelegIds,
            aufgeklapptListe: _ecUnterkachelAufgeklappt,
            onToggleAufgeklappt: _ecUnterkachelToggleAufgeklappt,
            editModusListe: _ecUnterkachelEditModus,
            scanBelegIndex: _scanBelegIndex,
            labelController: _ecBelegLabelController,
            labelFocusNode: _ecBelegLabelFocusNode,
            labels: _ecBelegLabels,
            nochLeer: (int j) =>
                _istLeererTerminalPlatz(j) && !_keinBelegMoeglichAktiv(j),
            keineUmsaetzeAktiv: _keineUmsaetzeAktiv,
            keinBelegMoeglich: _keinBelegMoeglichAktiv,
            onKeinBelegAufheben: _keinBelegAufheben,
            betraegeCent: _ecBelegeCent,
            tidUnleserlich: _subKachelTidUnleserlich,
            scanLaeuft: _scanLaeuft,
            onScanStarten: (int i) => _starteEcBelegScan(belegIndex: i),
            onTidGeaendert: _beiSubKachelTidGeaendert,
            onBestaetigtEntfernen: _ecBelegEntfernenOderZuruecksetzen,
            hatZahlungsartZeilen: _hatZahlungsartZeilenFuerBeleg,
            hatScanStattgefunden: _hatScanStattgefundenFuerBeleg,
            baueZahlungsartenTabelle: (int i) =>
                _baueZahlungsartenTabelle(i, zeigeEditButton: false),
            baueMetadatenBlock: _baueMetadatenBlock,
            onManuellBearbeitenAktivieren: _manuellBearbeitenAktivieren,
            onFertig: _ecUnterkachelFertig,
          );
    final Widget ecBelegeKachel = Schritt2EcBelegeKachelSection(
      aufgeklappt: _ecKachelAufgeklappt,
      onToggleAufgeklappt: _ecKachelToggleAufgeklappt,
      zeigeManuellEingebenLink:
          !_ecKachelAufgeklappt && _ersterBelegIstLeer(),
      onManuellEingebenTap: _manuellEingebenTap,
      scanLaeuft: _scanLaeuft,
      hatEcBelege: hatEcBelege,
      einBelegModus: _ecBelegController.length == 1,
      belegeWithData: belegeWithData,
      ecGesamtCent: ecGesamtCent,
      onScanStarten: () => _starteEcBelegScan(),
      onKartenDatenLoeschen: _loescheKartenDaten,
      belegdatenBearbeitenRecognizer: _belegdatenBearbeitenRecognizer,
      onBelegdatenBearbeitenTap: () => FocusScope.of(
        context,
      ).requestFocus(_ecBelegLabelFocusNode[0]),
      onEcBelegHinzufuegen: _ecBelegHinzufuegen,
      belegInhalt: belegInhalt,
    );
    final List<Widget> ecBelegeBereich = <Widget>[
                Stack(
                  children: <Widget>[
                ecBelegeKachel,
                  if (_scanLaeuft)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: AppFarben.appBarRot,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (!_ecKachelAufgeklappt && hatEcBelege)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: _weitererBelegLinkGedrueckt,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text('Weiteren Kassenschnitt hinzufügen'),
                    ),
                  ),
    ];
    return ecBelegeBereich;
  }

  @override
  Widget build(BuildContext context) {
    if (_laedt) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final bool tastaturOffen = MediaQuery.of(context).viewInsets.bottom > 0;
    // Ohne virtuelle Tastatur (z.B. Desktop-Browser) bleibt tastaturOffen
    // immer false -> zusaetzlich pruefen, ob ein Feld aus der Fokus-
    // Reihenfolge aktuell fokussiert ist, damit der Next-Button auch dort
    // erscheint.
    final bool feldFokussiert = _fokusReihenfolgeSchritt2()
        .any((FocusNode fn) => fn.hasFocus);
    final Widget devToolsBereich = IgnorePointer(
      ignoring: !_devModusAktiv || !_devToolsOffen,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 140),
        opacity: _devModusAktiv && _devToolsOffen ? 1 : 0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          height: _devModusAktiv && _devToolsOffen ? _devToolsPanelHoehe : 0,
          child: DevToolsPanel(
            onAutoFill: _autoFillDev,
            onLeeren: _leereAlleFelderDev,
          ),
        ),
      ),
    );
    final Schritt2SectionWidgets sections =
        _gruppenOrchestrierung.baueSections(
      kinoName: widget.kinoName,
      kopfDatumUhrzeit: _kopfDatumUhrzeit(),
      differenzAnfangsbestandEingabeZeile: _baueEingabeZeile(
        label: 'Differenz im Anfangsbestand',
        controller: _differenzAnfangsbestandController,
        focusNode: _differenzAnfangsbestandFocusNode,
        zeigeLabel: false,
        zeigeAdditionsButton: false,
        farbeNachWert: _differenzAnfangsbestandCent,
        onChanged: _beiDifferenzAnfangsbestandGeaendert,
      ),
      vorzeichenToggleDifferenz: _vorzeichenToggleDifferenz,
      kinoSollEingabeZeile: _baueEingabeZeile(
        // SB: "(KK)" = Kinokasse (Run 493c).
        label: !_hatBistro
            ? 'Gesamt SOLL'
            : UebertragUmschlagInhalt.hatSbUmschlag(widget.kinoId)
            ? 'Kino SOLL (KK)'
            : 'Kino SOLL',
        controller: _kinoSollController,
        focusNode: _kinoSollFocusNode,
        fehlermeldungText: _pflichtfeldFehlertext(
          feldBeruehrt: _kinoSollBeruehrt,
          controller: _kinoSollController,
        ),
        onChanged: _beiKinoSollGeaendert,
        zeigeAdditionsButton: false,
      ),
      bistroSollEingabeZeile: _hatBistro
          ? _baueEingabeZeile(
              label: 'Bistro SOLL',
              controller: _bistroSollController,
              focusNode: _bistroSollFocusNode,
              fehlermeldungText: _pflichtfeldFehlertext(
                feldBeruehrt: _bistroSollBeruehrt,
                controller: _bistroSollController,
              ),
              onChanged: _beiBistroSollGeaendert,
              zeigeAdditionsButton: false,
            )
          : null,
      ausgabenIds: _ausgaben.map((AusgabenZeile z) => z.id).toList(),
      ausgabenLabelController:
          _ausgaben.map((AusgabenZeile z) => z.labelController).toList(),
      ausgabenLabelFocusNode:
          _ausgaben.map((AusgabenZeile z) => z.labelFocusNode).toList(),
      ausgabenBetragController:
          _ausgaben.map((AusgabenZeile z) => z.betragController).toList(),
      ausgabenBetragFocusNode:
          _ausgaben.map((AusgabenZeile z) => z.betragFocusNode).toList(),
      textInputActionFuerSchritt2: _textInputActionFuerSchritt2,
      beiEingabeAbgeschlossen: _beiEingabeAbgeschlossenSchritt2,
      onAusgabenLabelGeaendert: _beiAusgabenLabelGeaendert,
      onAusgabenLabelGeloescht: _ausgabenLabelLoeschen,
      onAusgabenBetragGeaendert: _beiAusgabenBetragGeaendert,
      onAusgabeEntfernen: _ausgabeEntfernen,
      onAusgabeHinzufuegen: _ausgabeHinzufuegen,
    );
    final List<Widget> ecBelegeBereich = _baueEcBelegeBereich();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        final bool verlassen = await bestaetigeSeitenwechselFallsNoetig(
          context,
          hatAusgefuellteFelder: _hatAusgefuellteFelder,
        );
        if (verlassen && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: TagesabschlussScaffold(
      backgroundColor: AppFarben.seitenHintergrund,
      hausButtonBestaetigung: () => bestaetigeSeitenwechselFallsNoetig(
        context,
        hatAusgefuellteFelder: _hatAusgefuellteFelder,
      ),
      appBar: TagesabschlussHeader(
        schrittNummer: 2,
        schrittTitel: 'Umsätze',
        kinoName: widget.kinoName,
        onTap: _zeigeSchrittSlider,
        actions: <Widget>[
          const HelpButton(
            helpText:
                'Tragt die Umsätze ein: Kino- und Bistro-Soll aus dem '
                'Kassensystem, Ausgaben mit Quittung sowie die EC-Belege '
                '– die könnt ihr einfach fotografieren, die App liest die '
                'Beträge aus. Daraus errechnet die App die Differenz zum '
                'gezählten Bargeld.',
          ),
          TextButton(
            onPressed: _bestaetigeUndLeereEingaben,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white70,
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
            child: const Text('Löschen'),
          ),
          if (_devModusAktiv)
            IconButton(
              tooltip: 'DEV-Tools',
              onPressed: () {
                setState(() {
                  _devToolsOffen = !_devToolsOffen;
                });
              },
              icon: Icon(
                _devToolsOffen
                    ? Icons.developer_mode
                    : Icons.developer_mode_outlined,
              ),
            ),
        ],
      ),
      footerChild: SizedBox(
        height: 36,
        child: Row(
          children: <Widget>[
            if (tastaturOffen || feldFokussiert) ...<Widget>[
              TapRegion(
                groupId: EditableText,
                child: ElevatedButton(
                  onPressed: () => _navHelper.springeZuNaechstem(
                    context: context,
                    reihenfolge: _fokusReihenfolgeSchritt2(),
                    fokussiere: _fokussiereFeldSchritt2,
                    vorwaerts: true,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppFarben.appBarRot,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Weiter'),
                ),
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: ElevatedButton(
                // Personalgetränke-Blockade seit Run 492d in Schritt 1.
                onPressed: () => _weiterZuSchritt3(),
                style: AppFarben.footerButtonStyle,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const <Widget>[
                      Icon(Icons.arrow_forward),
                      SizedBox(width: 6),
                      Text('Übertrag auf Umschlag (3/4)'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      child: Schritt2BodyContent(
        scrollController: _scrollController,
        devToolsBereich: devToolsBereich,
        kopfSection: sections.kopf,
        differenzAnfangsbestandSection: sections.differenzAnfangsbestand,
        kinoSollUndAusgabenBereich: sections.kinoSollUndAusgaben,
        ecBelegeBereich: ecBelegeBereich,
        downButtonSichtbar: _istDownButtonSichtbar(),
        scrolleNachUnten: _scrolleNachUnten,
        beiScrollMetrikAenderung: _beiScrollMetrikAenderung,
      ),
      ),
    );
  }
}
