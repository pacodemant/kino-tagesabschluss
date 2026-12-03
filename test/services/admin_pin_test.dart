import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/services/admin_pin.dart';
import 'package:kino_bar_app/services/api_upload_service.dart';
import 'package:kino_bar_app/services/beleg_scan_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Run 524: Admin-PIN je Gerät.
void main() {
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('Ohne eigene PIN: Start-PIN führt zum Festlegen, andere falsch',
      () async {
    expect(await AdminPin.pruefe(AdminPin.startPin),
        AdminPinErgebnis.eigenePinFestlegen);
    expect(await AdminPin.pruefe('5555'), AdminPinErgebnis.falsch);
  });

  test('Mit eigener PIN: nur diese öffnet, die Start-PIN nicht mehr',
      () async {
    await AdminPin.speichern('4711');

    expect(await AdminPin.pruefe('4711'), AdminPinErgebnis.richtig);
    expect(await AdminPin.pruefe(AdminPin.startPin), AdminPinErgebnis.falsch);
  });

  test('Neue PIN: genau 4 Ziffern und nicht die Start-PIN', () {
    expect(AdminPin.istGueltigeNeuePin('4711'), isTrue);
    // Run 524a: Pacos gewohnte PIN geht als eigene PIN.
    expect(AdminPin.istGueltigeNeuePin('1929'), isTrue);
    expect(AdminPin.istGueltigeNeuePin(AdminPin.startPin), isFalse);
    expect(AdminPin.istGueltigeNeuePin('471'), isFalse);
    expect(AdminPin.istGueltigeNeuePin('47a1'), isFalse);
  });

  test('PIN vergessen: PIN und alle Keys weg, übrige Einstellungen bleiben',
      () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      AdminPin.prefKey: '4711',
      BelegScanService.anthropicKeyPrefKey: 'anthropic-key',
      ApiUploadService.apiKeyPrefKey('kino_01'): 'fc-key-sb',
      ApiUploadService.apiKeyPrefKey('kino_03'): 'fc-key-at',
      'api_upload_key': 'alter-key',
      ApiUploadService.apiUploadUrlPrefKey: 'https://sandbox.example',
    });

    await AdminPin.zuruecksetzen();

    final SharedPreferences speicher = await SharedPreferences.getInstance();
    expect(await AdminPin.laden(), isNull);
    expect(speicher.getString(BelegScanService.anthropicKeyPrefKey), isNull);
    expect(speicher.getString(ApiUploadService.apiKeyPrefKey('kino_01')),
        isNull);
    expect(speicher.getString(ApiUploadService.apiKeyPrefKey('kino_03')),
        isNull);
    expect(speicher.getString('api_upload_key'), isNull);
    expect(speicher.getString(ApiUploadService.apiUploadUrlPrefKey),
        'https://sandbox.example');
    // Danach gilt wieder die Start-PIN zum Festlegen.
    expect(await AdminPin.pruefe(AdminPin.startPin),
        AdminPinErgebnis.eigenePinFestlegen);
  });
}
