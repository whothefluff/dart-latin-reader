import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:latin_reader/src/core/bundled_fonts.dart';
import 'package:latin_reader/src/core/fonts_for_macronized_latin.dart';

const List<FontWeight> _weightsOnTheReadersPage = [FontWeight.w400, FontWeight.w500];

/// Returns the fingerprint of the installed google_fonts, with its own scores for the closest file.
String _fingerprintOfTheInstalledFiles() {
  final lines = GoogleFontsLite.fontsMap.entries.sortedBy((family) => family.key).map((family) {
    final hashes = _weightsOnTheReadersPage.map((weight) {
      final closest = minBy(family.value.entries, (file) {
        final steps = (file.key.fontWeight.value - weight.value).abs() ~/ 100;
        return file.key.fontStyle == FontStyle.normal ? steps : steps + 2;
      })!;
      return closest.value.expectedFileHash;
    });
    return [family.key, ...hashes].join(' ');
  });
  return '${sha256.convert(utf8.encode(lines.join('\n')))}';
}

void main() {
  test('google_fonts has every font for macronized Latin', () {
    expect(GoogleFontsLite.fontsMap.keys, containsAll(fontsForMacronizedLatin));
  });

  test('every bundled font is one for macronized Latin', () {
    expect(fontsForMacronizedLatin, containsAll(bundledFonts.map((font) => font.family)));
  });

  test("the fonts for macronized Latin come from the installed google_fonts' files", () {
    expect(
      _fingerprintOfTheInstalledFiles(),
      googleFontsFilesFingerprint,
      reason: 'Run tool/generate_fonts_for_macronized_latin.py for the new files of google_fonts',
    );
  });
}
