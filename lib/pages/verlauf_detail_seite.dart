import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:kino_bar_app/config/feature_flags.dart';
import 'package:kino_bar_app/domain/tagesabschluss_berechnung.dart';
import 'package:kino_bar_app/domain/ungesendete_abrechnungen.dart';
import 'package:kino_bar_app/domain/usecases/stueckelung_konfiguration.dart';
import 'package:kino_bar_app/models/kassenzeile.dart';
import 'package:kino_bar_app/models/kino.dart';
import 'package:kino_bar_app/models/terminal_eintrag.dart';
import 'package:kino_bar_app/theme/app_farben.dart';
import 'package:kino_bar_app/models/tagesabschluss_final.dart';
import 'package:kino_bar_app/pages/tagesabschluss_schritt3/sections/schritt3_soll_section.dart';
import 'package:kino_bar_app/services/admin_session.dart';
import 'package:kino_bar_app/services/api_upload_service.dart';
import 'package:kino_bar_app/services/terminal_ids_config_service.dart';
import 'package:kino_bar_app/storage/lokaler_speicher.dart';
import 'package:kino_bar_app/storage/sende_protokoll.dart';
import 'package:kino_bar_app/utils/datums_helper.dart';
import 'package:kino_bar_app/widgets/gesendet_badge.dart';
import 'package:kino_bar_app/widgets/heute_badge.dart';
import 'package:kino_bar_app/widgets/korrigiert_badge.dart';
import 'package:kino_bar_app/widgets/info_zeile.dart';
import 'package:kino_bar_app/widgets/loeschen_dialog.dart';
import 'package:kino_bar_app/widgets/nicht_gesendet_badge.dart';
import 'package:kino_bar_app/widgets/tagesabschluss_scaffold.dart';
import 'package:kino_bar_app/widgets/uebertrag_umschlag_inhalt.dart';
import 'package:kino_bar_app/widgets/uebertrag_umschlag_kachel.dart';

class VerlaufDetailSeite extends StatefulWidget {
  const VerlaufDetailSeite({super.key, required this.abschluss});

  static const String routenName = '/verlauf-detail';

  final TagesabschlussFinal abschluss;

  @override
  State<VerlaufDetailSeite> createState() => _VerlaufDetailSeiteState();
}

class _VerlaufDetailSeiteState extends State<VerlaufDetailSeite> {
  bool _loescht = false;
  bool _sendet = false;
  late DateTime? _gesendetAm = widget.abschluss.gesendetAm;

  // Für diesen Abrechnungstag wurde eine Korrektur an Flurbocash gesendet
  // (Run 479, "Korrigiert"-Badge).
  bool _korrigiert = false;

  // SB: für die TID in "davon Kartenterminal" (Run 493c).
  List<TerminalEintrag> _terminals = const <TerminalEintrag>[];

  @override
  void initState() {
    super.initState();
    if (UebertragUmschlagInhalt.hatSbUmschlag(widget.abschluss.kinoId)) {
      TerminalIdsConfigService.ladeTerminals(widget.abschluss.kinoId).then((
        List<TerminalEintrag> terminals,
      ) {
        if (mounted) setState(() => _terminals = terminals);
      });
    }
    ApiUploadService.tagWurdeKorrigiert(
      widget.abschluss.kinoId,
      widget.abschluss.datum,
    ).then((bool korrigiert) {
      if (mounted && korrigiert) setState(() => _korrigiert = true);
    });
  }

  // Lookup-Maps aus StueckelungKonfiguration, einmalig gebaut
  static final Map<String, Kassenzeile> _scheineLookup = <String, Kassenzeile>{
    for (final Kassenzeile z in StueckelungKonfiguration.scheine) z.id: z,
  };
  static final Map<String, Kassenzeile> _rollenLookup = <String, Kassenzeile>{
    for (final Kassenzeile z in StueckelungKonfiguration.rollen) z.id: z,
  };

  String _euro(int cent) => TagesabschlussFormatierung.formatiereEuro(cent);
  String _euroMitVorzeichen(int cent) =>
      TagesabschlussFormatierung.formatiereEuroMitVorzeichen(cent);
  String _deutschesDatum(DateTime datum) =>
      TagesabschlussFormatierung.deutschesDatum(datum);

  Future<void> _erneuthSenden() async {
    if (_sendet) return;

    // Run 526 (Audit A6): Schritt 3 sendet nur mit eingeschalteter
    // Flurbocash-Anbindung — der Verlauf ging bisher trotzdem an die
    // eingestellte Adresse.
    if (!await FeatureFlags.apiUploadAktiv()) {
      if (!mounted) return;
      await zeigeInfoDialog(
        context,
        titel: 'Senden ist ausgeschaltet',
        inhalt: const Text(
          'Die Flurbocash-Anbindung ist auf diesem Handy ausgeschaltet. '
          'Bitte der Leitung Bescheid geben.',
        ),
      );
      return;
    }
    // Run 526 (Audit A6): Alte Einträge (z. B. aus der Testzeit) nicht
    // versehentlich ins Livesystem — nur noch die Leitung (Admin) darf.
    if (!UngesendeteAbrechnungen.imSendeZeitraum(widget.abschluss.datum) &&
        !AdminSession.entsperrt) {
      if (!mounted) return;
      await zeigeInfoDialog(
        context,
        titel: 'Abrechnung zu alt',
        inhalt: const Text(
          'Abrechnungen, die älter als '
          '${UngesendeteAbrechnungen.maxTageZurueck} Tage sind, kann nur '
          'die Leitung senden. Bitte der Leitung Bescheid geben.',
        ),
      );
      return;
    }

    // Run 477: Hinweis, wenn für diesen Abrechnungstag schon bestätigt
    // gesendet wurde — FC überschreibt dann statt doppelt anzulegen.
    bool istKorrektur = false;
    try {
      istKorrektur = await ApiUploadService.ladeTagesZuordnung(
            widget.abschluss.kinoId,
            widget.abschluss.datum,
          ) !=
          null;
    } catch (_) {
      // Nur ein Hinweistext, der Versand entscheidet unabhängig davon.
    }
    if (!mounted) return;

    final bool? bestaetigt = await zeigeBestaetigungsDialog(
      context,
      titel: istKorrektur ? 'Korrektur senden?' : 'Erneut senden?',
      inhalt: istKorrektur
          ? 'Diese Abrechnung erneut an die Zentrale senden? Die bereits '
              'gesendete Abrechnung dieses Tages wird dadurch ersetzt.'
          : 'Diese Abrechnung erneut an die Zentrale senden?',
      bestaetigenText: 'Senden',
    );
    if (bestaetigt != true || !mounted) {
      return;
    }

    setState(() => _sendet = true);

    try {
      // Wurde für diesen Abrechnungstag schon bestätigt gesendet,
      // korrigiert FC die vorhandene Abrechnung (Run 477, siehe
      // ApiUploadService.upload).
      final FlurbocashUploadErgebnis ergebnis =
          await ApiUploadService.upload(widget.abschluss);
      await SendeProtokoll.eintragen('Versand erfolgreich (Verlauf-Detail)');
      // Eigener try/catch (Run 450, analog tagesabschluss_schritt3_seite.
      // dart, _doApiUpload()): Der Versand oben war bereits erfolgreich —
      // ein Fehler bei diesem rein lokalen Merker darf das nicht mehr als
      // "nicht bestätigt" melden.
      try {
        final DateTime sendezeitpunkt = DateTime.now();
        await LokalerSpeicher.markiereAlsGesendet(
          widget.abschluss.kinoId,
          widget.abschluss.createdAt,
          sendezeitpunkt,
        );
        // Run 523 (V1b): grüner Haken im Startmenü, wenn es die heutige
        // Abrechnung war; roter Status nur für diesen Tag gelöscht.
        await LokalerSpeicher.vermerkeVersandAusVerlauf(
          widget.abschluss.kinoId,
          isoDatum: DatumsHelper.isoDatum(widget.abschluss.datum),
          signatur: ApiUploadService.sendeSignatur(widget.abschluss),
          zeitpunkt: sendezeitpunkt,
        );
      } catch (lokalerFehler) {
        debugPrint('Lokaler Sende-Merker fehlgeschlagen: $lokalerFehler');
        await SendeProtokoll.eintragen(
          'Lokaler Sende-Merker FEHLGESCHLAGEN (Verlauf-Detail): '
          '$lokalerFehler',
        );
      }

      if (mounted) {
        setState(() {
          _gesendetAm = DateTime.now();
          if (ergebnis.warKorrektur) _korrigiert = true;
        });
        // Popup mit Pflicht-Bestätigung statt SnackBar (Run 437,
        // analog tagesabschluss_schritt3_seite.dart, _doApiUpload()).
        await zeigeInfoDialog(
          context,
          titel: ergebnis.warKorrektur
              ? 'Korrektur gesendet'
              : 'Abrechnung gesendet',
          inhalt: Text(
            (ergebnis.warKorrektur
                ? 'Die Korrektur wurde erfolgreich an die Zentrale '
                    '(Flurbocash) übertragen und ersetzt die zuvor '
                    'gesendete Abrechnung.'
                : 'Die Abrechnung wurde erfolgreich an die Zentrale '
                    '(Flurbocash) übertragen.')
                + (ergebnis.ohneAbrechnungsnummer
                    ? '\n\n'
                        '${FlurbocashUploadErgebnis.ohneAbrechnungsnummerHinweis}'
                    : ''),
          ),
        );
      }
    } catch (e) {
      await SendeProtokoll.eintragen(
        'Versand NICHT bestätigt (Verlauf-Detail): '
        '${SendeProtokoll.fehlerText(e)}',
      );
      // Run 448: derselbe Fix wie in tagesabschluss_schritt3_seite.dart,
      // _doApiUpload() — CORS-artiger Fehler und echter Netzwerkfehler
      // sind von hier aus nicht unterscheidbar (siehe ApiUploadService.
      // isCorsArtFehler) und werden deshalb beide als NICHT bestätigt
      // behandelt, statt fälschlich als erledigt markiert zu werden.
      // Run 523 (V1b): mit dem Tag DIESER Abrechnung statt "heute" —
      // ein Fehlversuch für einen alten Tag färbte sonst das Startmenü
      // von heute rot.
      await LokalerSpeicher.markiereVersandNichtBestaetigt(
        widget.abschluss.kinoId,
        isoDatum: DatumsHelper.isoDatum(widget.abschluss.datum),
      );
      if (mounted) {
        final bool unklar = ApiUploadService.isCorsArtFehler(e);
        final String meldung;
        if (unklar) {
          // Einfache Sprache für MA (Paco-Testfeedback zu Run 448,
          // analog tagesabschluss_schritt3_seite.dart).
          meldung =
              'Die Abrechnung konnte nicht sicher an die Zentrale '
              '(Flurbocash) übertragen werden — vermutlich gab es gerade '
              'keine Internetverbindung. Bitte später noch einmal '
              'versuchen.';
        } else {
          final String fehler = e.toString();
          final String anzeige =
              fehler.length > 120 ? '${fehler.substring(0, 120)}…' : fehler;
          meldung =
              'Die Abrechnung konnte nicht an die Zentrale (Flurbocash) '
              'übertragen werden. Bitte später noch einmal versuchen.\n\n'
              'Fehlermeldung (fürs Büro): $anzeige';
        }
        // Popup statt SnackBar (analog Run 448,
        // tagesabschluss_schritt3_seite.dart) — soll wirklich
        // wahrgenommen werden.
        await zeigeInfoDialog(
          context,
          titel: 'Versand nicht bestätigt',
          inhalt: Text(meldung),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _sendet = false);
      }
    }
  }

  Future<void> _loescheEintrag() async {
    if (_loescht) {
      return;
    }

    final NavigatorState navigator = Navigator.of(context);

    final bool? bestaetigt = await zeigeLoeschenDialog(context);

    if (bestaetigt != true || !mounted) {
      return;
    }

    setState(() {
      _loescht = true;
    });

    await LokalerSpeicher.loescheFinalenTagesabschluss(
      widget.abschluss.kinoId,
      widget.abschluss.datum,
    );

    if (!mounted) {
      return;
    }
    navigator.pop(true);
  }

  // Eingerückte Unterzeile ohne Trennlinie
  Widget _unterzeile(String label, String wert) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 0, 4),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ),
          Text(
            wert,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  List<Widget> _scheinUnterzeilen(TagesabschlussFinal a) {
    final Map<String, int>? sz = a.scheineStueckzahlen;
    if (sz == null || sz.isEmpty) {
      return <Widget>[];
    }
    final List<MapEntry<String, int>> eintraege = sz.entries.toList()
      ..sort(
        (MapEntry<String, int> x, MapEntry<String, int> y) =>
            (_scheineLookup[y.key]?.einzelwertCent ?? 0).compareTo(
              _scheineLookup[x.key]?.einzelwertCent ?? 0,
            ),
      );
    return eintraege.map((MapEntry<String, int> e) {
      final Kassenzeile? zeile = _scheineLookup[e.key];
      if (zeile == null) {
        return const SizedBox.shrink();
      }
      return _unterzeile(
        '${zeile.bezeichnung}  ×  ${e.value}',
        _euro(zeile.einzelwertCent * e.value),
      );
    }).toList();
  }

  List<Widget> _rollenUnterzeilen(TagesabschlussFinal a) {
    final Map<String, int>? sz = a.rollenStueckzahlen;
    if (sz == null || sz.isEmpty) {
      return <Widget>[];
    }
    final List<MapEntry<String, int>> eintraege = sz.entries.toList()
      ..sort(
        (MapEntry<String, int> x, MapEntry<String, int> y) =>
            (_rollenLookup[y.key]?.einzelwertCent ?? 0).compareTo(
              _rollenLookup[x.key]?.einzelwertCent ?? 0,
            ),
      );
    return eintraege.map((MapEntry<String, int> e) {
      final Kassenzeile? zeile = _rollenLookup[e.key];
      if (zeile == null) {
        return const SizedBox.shrink();
      }
      // Bezeichnung kürzen: "2 € (50,00 €)" → "2 €"
      final String kurzLabel = zeile.bezeichnung.split(' (').first;
      return _unterzeile(
        '$kurzLabel  ×  ${e.value}',
        _euro(zeile.einzelwertCent * e.value),
      );
    }).toList();
  }

  List<Widget> _loseMuenzenUnterzeilen(TagesabschlussFinal a) {
    final List<Widget> result = <Widget>[];
    if (a.silberMuenzenCent != null) {
      result.add(_unterzeile('Silber', _euro(a.silberMuenzenCent!)));
    }
    if (a.kupferMuenzenCent != null) {
      result.add(_unterzeile('Kupfer', _euro(a.kupferMuenzenCent!)));
    }
    return result;
  }

  List<Widget> _umschlagUnterzeilen(TagesabschlussFinal a) {
    final List<int>? betraege = a.umschlagBetraegeCent;
    if (betraege != null && betraege.isNotEmpty) {
      return betraege.map((int c) => _unterzeile('', _euro(c))).toList();
    }
    if (a.umschlaegeCent > 0) {
      return <Widget>[_unterzeile('Gesamt', _euro(a.umschlaegeCent))];
    }
    return <Widget>[];
  }

  List<Widget> _ecBelegUnterzeilen(TagesabschlussFinal a) {
    final List<int> betraege = a.ecBelegeCent;
    if (betraege.length <= 1) {
      return <Widget>[];
    }
    return List<Widget>.generate(betraege.length, (int i) {
      final String label =
          a.ecBelegeLabels != null && i < a.ecBelegeLabels!.length && a.ecBelegeLabels![i].isNotEmpty
              ? a.ecBelegeLabels![i]
              : 'Beleg ${i + 1}';
      return _unterzeile(label, _euro(betraege[i]));
    });
  }

  /// Beleg-Foto-Miniaturen (falls beim Beleg-Scan vorhanden) — antippbar
  /// für die Vollbild-Ansicht. Unabhängig von der Beleg-Anzahl, im
  /// Gegensatz zu [_ecBelegUnterzeilen] (die nur ab 2 Belegen greift).
  Widget _belegFotoZeilen(TagesabschlussFinal a) {
    final List<String>? fotos = a.ecBelegeFotosBase64;
    if (fotos == null || fotos.isEmpty) {
      return const SizedBox.shrink();
    }
    final List<String>? mediaTypen = a.ecBelegeFotosMediaTypen;
    final List<Widget> thumbnails = <Widget>[];
    for (int i = 0; i < fotos.length; i++) {
      if (fotos[i].isEmpty) continue;
      final String mediaType =
          (mediaTypen != null && i < mediaTypen.length && mediaTypen[i].isNotEmpty)
              ? mediaTypen[i]
              : 'image/jpeg';
      final String label =
          a.ecBelegeLabels != null &&
                  i < a.ecBelegeLabels!.length &&
                  a.ecBelegeLabels![i].isNotEmpty
              ? a.ecBelegeLabels![i]
              : 'Beleg ${i + 1}';
      thumbnails.add(_belegFotoThumbnail(fotos[i], mediaType, label));
    }
    if (thumbnails.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 4, 0, 8),
      child: Wrap(spacing: 8, runSpacing: 8, children: thumbnails),
    );
  }

  Widget _belegFotoThumbnail(String base64Foto, String mediaType, String label) {
    final Uint8List bytes = base64Decode(base64Foto);
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => _zeigeBelegFotoVollbild(bytes, label),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.memory(
              bytes,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  void _zeigeBelegFotoVollbild(Uint8List bytes, String titel) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            title: Text(titel),
          ),
          body: Center(
            child: InteractiveViewer(
              maxScale: 5,
              child: Image.memory(bytes),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _ausgabenUnterzeilen(TagesabschlussFinal a) {
    final List<int>? betraege = a.ausgabenBetraegeCent;
    if (betraege != null && betraege.isNotEmpty) {
      return List<Widget>.generate(betraege.length, (int i) {
        final String label =
            a.ausgabenLabels != null && i < a.ausgabenLabels!.length
                ? a.ausgabenLabels![i]
                : 'Ausgabe ${i + 1}';
        return _unterzeile(label, _euro(betraege[i]));
      });
    }
    if (a.ausgabenCent > 0) {
      return <Widget>[_unterzeile('Gesamt', _euro(a.ausgabenCent))];
    }
    return <Widget>[];
  }

  @override
  Widget build(BuildContext context) {
    final TagesabschlussFinal a = widget.abschluss;
    final Color differenzFarbe =
        a.differenzGesamtCent >= 0 ? Colors.green.shade700 : Colors.red.shade700;

    final String isoDatum = DatumsHelper.isoDatum(a.datum);
    final bool istHeute = isoDatum == DatumsHelper.logischesIsoDatum();
    final String kuerzel = KinoRepository.nachId(a.kinoId)?.kuerzel ?? a.kinoName;
    final bool hatBistro = KinoRepository.nachId(a.kinoId)?.hatBistro ?? true;

    return TagesabschlussScaffold(
      backgroundColor: AppFarben.seitenHintergrund,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppFarben.appBarRot,
        foregroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'Abrechnungs-Verlauf $kuerzel',
                style: const TextStyle(fontSize: 14),
              ),
              Row(
                children: <Widget>[
                  Flexible(
                    child: Text(
                      _deutschesDatum(a.datum),
                      style: const TextStyle(fontWeight: FontWeight.normal),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (istHeute) ...<Widget>[
                    const SizedBox(width: 8),
                    const HeuteBadge(),
                  ],
                  if (_gesendetAm == null) ...<Widget>[
                    const SizedBox(width: 8),
                    const NichtGesendetBadge(),
                  ],
                  if (_gesendetAm != null) ...<Widget>[
                    const SizedBox(width: 8),
                    const GesendetBadge(),
                  ],
                  if (_gesendetAm != null && _korrigiert) ...<Widget>[
                    const SizedBox(width: 8),
                    const KorrigiertBadge(),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
      child: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: <Widget>[
                if (a.mitarbeiterName != null &&
                    a.mitarbeiterName!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 0, 0),
                    child: Text(
                      a.mitarbeiterName!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                if (a.anmerkung != null && a.anmerkung!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 6, 0, 0),
                    child: Text(
                      'Hinweis: ${a.anmerkung!}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),

                // Hinweis-Card – nur für vergangene Einträge
                if (!istHeute)
                  Card(
                    color: Colors.black,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      child: Text(
                        'Diese Abrechnung kann nicht mehr geändert werden.',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),

                // Abschnitt 1 – Geldzählung
                Card(
                  child: ExpansionTile(
                    title: const Text(
                      'Bargeld',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(_euro(a.barBestandAbzglWechselgeldCent)),
                    initiallyExpanded: false,
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    children: <Widget>[
                      InfoZeile(label: 'Scheine', wert: _euro(a.scheineCent)),
                      ..._scheinUnterzeilen(a),
                      InfoZeile(label: 'Münzrollen', wert: _euro(a.rollenCent)),
                      ..._rollenUnterzeilen(a),
                      InfoZeile(label: 'Lose Münzen', wert: _euro(a.loseMuenzenCent)),
                      ..._loseMuenzenUnterzeilen(a),
                      InfoZeile(label: 'Umschläge', wert: _euro(a.umschlaegeCent)),
                      ..._umschlagUnterzeilen(a),
                      InfoZeile(
                        label: 'Kassenbestand gesamt',
                        wert: _euro(a.kassenbestandGesamtCent),
                        fett: true,
                      ),
                      if ((a.wechselgeldEntnahmeCent ?? 0) > 0)
                        InfoZeile(
                          label: 'Wechselgeldentnahme'
                              '${a.wechselgeldEntnahmeGrund != null && a.wechselgeldEntnahmeGrund!.isNotEmpty ? ' (${a.wechselgeldEntnahmeGrund})' : ''}',
                          wert: '+ ${_euro(a.wechselgeldEntnahmeCent!)}',
                        ),
                      InfoZeile(
                        label: 'Wechselgeld',
                        wert: '− ${_euro(a.wechselgeldSollwertCent)}',
                      ),
                      InfoZeile(
                        label: 'Bar-Bestand bereinigt',
                        wert: _euro(a.barBestandAbzglWechselgeldCent),
                        fett: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 4),

                // Abschnitt 2 – Einnahmen
                Card(
                  child: ExpansionTile(
                    title: const Text(
                      'Umsätze',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(_euro(a.gesamtIstCent)),
                    initiallyExpanded: false,
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    children: <Widget>[
                      InfoZeile(
                        label: hatBistro ? 'Kino SOLL' : 'Gesamt SOLL',
                        wert: _euro(a.kinoSollUebertragCent),
                      ),
                      if (a.kinokasseKarteCent != 0)
                        KinokasseKarteHinweis(
                          kinokasseKarteCent: a.kinokasseKarteCent,
                          terminalTid:
                              UebertragUmschlagInhalt.hatSbUmschlag(a.kinoId)
                              ? UebertragUmschlagInhalt.kinokasseTid(_terminals)
                              : null,
                        ),
                      if (hatBistro)
                        InfoZeile(label: 'Bistro SOLL', wert: _euro(a.bistroSollCent)),
                      InfoZeile(label: 'Ausgaben', wert: _euro(a.ausgabenCent)),
                      ..._ausgabenUnterzeilen(a),
                      InfoZeile(label: 'EC-Umsatz gesamt', wert: _euro(a.ecUmsatzGesamtCent)),
                      ..._ecBelegUnterzeilen(a),
                      _belegFotoZeilen(a),
                    ],
                  ),
                ),

                const SizedBox(height: 4),

                // Abschnitt 3 – Ergebnis
                Card(
                  child: ExpansionTile(
                    title: const Text(
                      'Ergebnis/Differenz',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      _euroMitVorzeichen(a.differenzGesamtCent),
                      style: TextStyle(
                        color: a.differenzGesamtCent > 0
                            ? Colors.green.shade700
                            : a.differenzGesamtCent < 0
                                ? Colors.red.shade700
                                : Colors.black87,
                      ),
                    ),
                    initiallyExpanded: true,
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    children: <Widget>[
                      InfoZeile(
                        label: 'Gesamt SOLL',
                        wert: _euro(a.gesamtSollCent),
                        fett: true,
                      ),
                      InfoZeile(
                        label: 'Gesamt IST',
                        wert: _euro(a.gesamtIstCent),
                        fett: true,
                      ),
                      InfoZeile(
                        label: 'Differenz Kassenabrechnung',
                        wert: _euroMitVorzeichen(a.differenzGesamtCent),
                        fett: true,
                        farbe: differenzFarbe,
                      ),
                      InfoZeile(
                        label: 'Differenz Anfangsbestand',
                        wert: _euro(a.differenzAnfangsbestandCent),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 4),

                // Abschnitt 4 – Übertrag auf Umschlag (Run 487)
                UebertragUmschlagKachel(abschluss: a),

                const SizedBox(height: 24),
                SizedBox(
                  height: 44,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _sendet ? null : _erneuthSenden,
                    child: _sendet
                        ? const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text('Wird gesendet...'),
                            ],
                          )
                        : Text(
                            _gesendetAm == null
                                ? 'Jetzt senden'
                                : 'Erneut senden',
                          ),
                  ),
                ),
                if (AdminSession.entsperrt) ...<Widget>[
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 44,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: _loescht ? null : _loescheEintrag,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red.shade700,
                        side: BorderSide(color: Colors.red.shade300),
                      ),
                      child: Text(
                        _loescht ? 'Wird gelöscht...' : 'Eintrag löschen',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
