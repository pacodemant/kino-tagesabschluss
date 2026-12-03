import 'package:flutter_test/flutter_test.dart';
import 'package:kino_bar_app/storage/lokaler_speicher.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Run 523 (V1b): Sendestatus nach "Erneut senden" aus dem Verlauf.
void main() {
  const String kino = 'kino_01';
  const String heute = '2026-12-03';
  const String alterTag = '2026-11-28';

  Future<void> sende(String isoDatum) =>
      LokalerSpeicher.vermerkeVersandAusVerlauf(
        kino,
        isoDatum: isoDatum,
        signatur: 'sig',
        zeitpunkt: DateTime(2026, 12, 3, 10),
        heutigesIsoDatum: heute,
      );

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('Heutige Abrechnung erneut gesendet: grüner Haken (Datum heute) '
      'und roter Status von heute gelöscht', () async {
    await LokalerSpeicher.markiereVersandNichtBestaetigt(
      kino,
      isoDatum: heute,
    );

    await sende(heute);

    expect(await LokalerSpeicher.ladeSendeBestaetigungDatum(kino), heute);
    expect(await LokalerSpeicher.ladeVersandNichtBestaetigtDatum(kino), null);
  });

  test('Alter Tag erneut gesendet: kein Haken für heute, roter Status '
      'von heute bleibt', () async {
    await LokalerSpeicher.markiereVersandNichtBestaetigt(
      kino,
      isoDatum: heute,
    );

    await sende(alterTag);

    expect(await LokalerSpeicher.ladeSendeBestaetigungDatum(kino), null);
    expect(await LokalerSpeicher.ladeVersandNichtBestaetigtDatum(kino), heute);
  });

  test('Alter Tag erneut gesendet: roter Status desselben Tags gelöscht',
      () async {
    await LokalerSpeicher.markiereVersandNichtBestaetigt(
      kino,
      isoDatum: alterTag,
    );

    await sende(alterTag);

    expect(await LokalerSpeicher.ladeVersandNichtBestaetigtDatum(kino), null);
  });
}
