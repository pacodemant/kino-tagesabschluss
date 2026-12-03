import 'package:kino_bar_app/models/kino.dart';
import 'package:kino_bar_app/services/api_upload_service.dart';
import 'package:kino_bar_app/services/beleg_scan_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Ergebnis einer PIN-Eingabe im Admin-Dialog (Run 524).
enum AdminPinErgebnis {
  /// Eigene PIN dieses Handys richtig: Admin-Bereich öffnen.
  richtig,

  /// Handy hat noch keine eigene PIN, Start-PIN richtig: jetzt eine
  /// eigene PIN festlegen lassen.
  eigenePinFestlegen,

  /// Falsch (auch die Start-PIN, sobald eine eigene PIN existiert).
  falsch,
}

/// Admin-PIN je Gerät (Run 524, Audit A3, Paco-Idee 25.10./26.11.).
///
/// Die Start-PIN steht im Code und ist damit öffentlich lesbar. Sie
/// wirkt deshalb nur auf einem Handy OHNE eigene PIN und erlaubt dort
/// nur, eine eigene PIN festzulegen. Die eigene PIN liegt nur auf dem
/// Handy. "PIN vergessen" löscht sie zusammen mit allen Zugangsdaten
/// (Keys) — wer danach mit der Start-PIN hineinkommt, findet keine Keys
/// mehr vor. Verlauf, TIDs und übrige Einstellungen bleiben.
/// Eine PIN ohne Server schützt nur vor versehentlichem Bedienen.
class AdminPin {
  const AdminPin._();

  // Run 524a: 1234 statt 1929, damit Paco 1929 als eigene PIN festlegen
  // kann.
  static const String startPin = '1234';
  static const int laenge = 4;
  static const String prefKey = 'admin_pin_geraet';

  /// Alter, kinoübergreifender Flurbocash-Key (Fallback in
  /// ApiUploadService._ladeKonfigWerte).
  static const String _alterFlurbocashKey = 'api_upload_key';

  static Future<String?> laden() async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    final String? pin = speicher.getString(prefKey);
    return (pin == null || pin.isEmpty) ? null : pin;
  }

  static Future<AdminPinErgebnis> pruefe(String eingabe) async {
    final String? eigene = await laden();
    if (eigene != null) {
      return eingabe == eigene
          ? AdminPinErgebnis.richtig
          : AdminPinErgebnis.falsch;
    }
    return eingabe == startPin
        ? AdminPinErgebnis.eigenePinFestlegen
        : AdminPinErgebnis.falsch;
  }

  /// Genau [laenge] Ziffern und nicht die (öffentliche) Start-PIN.
  static bool istGueltigeNeuePin(String pin) =>
      RegExp('^\\d{$laenge}\$').hasMatch(pin) && pin != startPin;

  static Future<void> speichern(String pin) async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.setString(prefKey, pin);
  }

  /// "PIN vergessen": eigene PIN und alle Keys auf diesem Handy löschen.
  static Future<void> zuruecksetzen() async {
    final SharedPreferences speicher = await SharedPreferences.getInstance();
    await speicher.remove(prefKey);
    await speicher.remove(BelegScanService.anthropicKeyPrefKey);
    await speicher.remove(_alterFlurbocashKey);
    for (final Kino kino in KinoRepository.kinos) {
      await speicher.remove(ApiUploadService.apiKeyPrefKey(kino.id));
    }
  }
}
