import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Gilt für alle Tests (Flutter sucht diese Datei automatisch).
///
/// Run 518: Die Schrift Caveat liegt seit Run 518 in den App-Dateien
/// (assets/fonts/caveat/). google_fonts findet sie dadurch auch im Test
/// und lädt sie beim ersten Gebrauch nebenbei. Fällt das Ende des
/// Ladens hinter das Testende, meldet Flutter "An animation is still
/// running even after the widget tree was disposed". Deshalb hier alle
/// drei genutzten Stärken einmal vorab laden, bevor ein Test läuft.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  for (final FontWeight gewicht in <FontWeight>[
    FontWeight.w400,
    FontWeight.w500,
    FontWeight.w700,
  ]) {
    GoogleFonts.caveat(fontWeight: gewicht);
  }
  await GoogleFonts.pendingFonts();
  await testMain();
}
