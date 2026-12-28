import 'dart:io';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:latin_reader/src/core/bundled_fonts.dart';
import 'package:latin_reader/src/core/font_previews.dart';
import 'package:latin_reader/src/core/fonts_for_macronized_latin.dart';

double _widthOfThePreviewLine(TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: fontPreviewLine, style: style),
    textDirection: TextDirection.ltr,
  )..layout();
  return painter.width;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('each font for macronized Latin has a preview, with nothing else but their licenses', () {
    final files = Directory('assets/font_previews').listSync().map((file) => file.uri.path);

    expect(
      files,
      unorderedEquals([
        ...fontsForMacronizedLatin.map(fontPreviewPath),
        ...fontPreviewLicensePaths,
      ]),
    );
  });

  test('the preview of a bundled font is as wide as the font itself', () async {
    GoogleFontsLite.config.allowRuntimeFetching = false;
    final families = bundledFonts.map((font) => font.family);
    await GoogleFontsLite.pendingFonts(families.map(GoogleFontsLite.getFont).toList());
    await Future.wait(families.map(loadFontPreview));

    Map<String, double> widths(TextStyle Function(String family) styleOf) => Map.fromEntries(
      families.map((family) => MapEntry(family, _widthOfThePreviewLine(styleOf(family)))),
    );

    expect(widths(fontPreviewStyle), widths(GoogleFontsLite.getFont));
  });
}
