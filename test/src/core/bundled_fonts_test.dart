import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:latin_reader/src/core/bundled_fonts.dart';

const List<FontWeight> _weightsOnTheReadersPage = [FontWeight.w400, FontWeight.w500];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every bundled font loads without a network', () async {
    GoogleFontsLite.config.allowRuntimeFetching = false;
    final styles = bundledFonts
        .expand(
          (font) => _weightsOnTheReadersPage.map(
            (weight) => GoogleFontsLite.getFont(font.family, fontWeight: weight),
          ),
        )
        .toList();

    await expectLater(GoogleFontsLite.pendingFonts(styles), completes);
  });
}
