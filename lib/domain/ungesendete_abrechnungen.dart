import 'package:kino_bar_app/models/tagesabschluss_final.dart';
import 'package:kino_bar_app/utils/datums_helper.dart';

/// Run 525 (Audit A3): Findet Abrechnungen früherer Tage, die nie an
/// Flurbocash gesendet wurden. Vorher zeigte das Startmenü nur für den
/// heutigen Abrechnungstag rot/grün — ab 5 Uhr verschwand eine in der
/// Nacht gescheiterte (oder gar nicht ausgelöste) Sendung aus dem Blick,
/// sichtbar blieb sie nur noch als Badge im Verlauf.
class UngesendeteAbrechnungen {
  const UngesendeteAbrechnungen._();

  /// So weit zurück wird gesucht. Ältere Einträge (z. B. aus der Testzeit)
  /// lösen keinen Hinweis mehr aus.
  static const int maxTageZurueck = 7;

  /// [verlauf] wie aus LokalerSpeicher.ladeFinaleTagesabschluesseNeuesteProTag
  /// (ein Eintrag je Tag). Liefert die ungesendeten Einträge der letzten
  /// [maxTageZurueck] Tage vor dem heutigen Abrechnungstag, neueste zuerst.
  /// Der heutige Tag zählt nicht: dafür gibt es den roten/grünen Status am
  /// Kassenabrechnungs-Knopf, und die Abrechnung kann noch laufen.
  static List<TagesabschlussFinal> fruehererTage(
    List<TagesabschlussFinal> verlauf, {
    DateTime? jetzt,
  }) {
    final String heuteIso = DatumsHelper.logischesIsoDatum(jetzt: jetzt);
    final List<TagesabschlussFinal> treffer = verlauf.where((
      TagesabschlussFinal eintrag,
    ) {
      if (eintrag.gesendetAm != null) return false;
      return DatumsHelper.isoDatum(eintrag.datum).compareTo(heuteIso) < 0 &&
          imSendeZeitraum(eintrag.datum, jetzt: jetzt);
    }).toList();
    treffer.sort(
      (TagesabschlussFinal a, TagesabschlussFinal b) =>
          b.datum.compareTo(a.datum),
    );
    return treffer;
  }

  /// Run 526 (Audit A6): Ob eine Abrechnung vom Tag [datum] noch von
  /// jeder MA aus dem Verlauf gesendet werden darf — heute und die
  /// [maxTageZurueck] Tage davor. Ältere (z. B. Test-Einträge aus der
  /// Sandbox-Zeit) nur noch mit entsperrtem Admin.
  static bool imSendeZeitraum(DateTime datum, {DateTime? jetzt}) {
    final DateTime heute = DatumsHelper.logischerAbrechnungsTag(jetzt: jetzt);
    // DateTime normalisiert einen negativen Tag in den Vormonat; über
    // ISO-Strings verglichen, damit Sommer-/Winterzeit keine Rolle spielt.
    final String grenzeIso = DatumsHelper.isoDatum(
      DateTime(heute.year, heute.month, heute.day - maxTageZurueck),
    );
    return DatumsHelper.isoDatum(datum).compareTo(grenzeIso) >= 0;
  }
}
