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
    final DateTime heute = DatumsHelper.logischerAbrechnungsTag(jetzt: jetzt);
    final String heuteIso = DatumsHelper.isoDatum(heute);
    // DateTime normalisiert einen negativen Tag in den Vormonat; über
    // ISO-Strings verglichen, damit Sommer-/Winterzeit keine Rolle spielt.
    final String grenzeIso = DatumsHelper.isoDatum(
      DateTime(heute.year, heute.month, heute.day - maxTageZurueck),
    );
    final List<TagesabschlussFinal> treffer = verlauf.where((
      TagesabschlussFinal eintrag,
    ) {
      if (eintrag.gesendetAm != null) return false;
      final String tagIso = DatumsHelper.isoDatum(eintrag.datum);
      return tagIso.compareTo(heuteIso) < 0 &&
          tagIso.compareTo(grenzeIso) >= 0;
    }).toList();
    treffer.sort(
      (TagesabschlussFinal a, TagesabschlussFinal b) =>
          b.datum.compareTo(a.datum),
    );
    return treffer;
  }
}
