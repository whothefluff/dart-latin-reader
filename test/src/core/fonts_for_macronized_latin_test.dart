import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:latin_reader/src/core/bundled_fonts.dart';
import 'package:latin_reader/src/core/fonts_for_macronized_latin.dart';

void main() {
  test('google_fonts has every font for macronized Latin', () {
    expect(GoogleFontsLite.fontsMap.keys, containsAll(fontsForMacronizedLatin));
  });

  test('every bundled font is one for macronized Latin', () {
    expect(fontsForMacronizedLatin, containsAll(bundledFonts.map((font) => font.family)));
  });
}
