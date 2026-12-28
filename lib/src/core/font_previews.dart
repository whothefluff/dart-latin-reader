import 'dart:async';

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

const fontPreviewLicensePaths = [
  'assets/font_previews/OFL.txt',
  'assets/font_previews/Apache.txt',
  'assets/font_previews/UFL.txt',
];

final Map<String, Future<void>> _loadByGoogleFont = {};

String fontPreviewPath(String googleFont) =>
    'assets/font_previews/${googleFont.replaceAll(' ', '')}.ttf';

/// Returns the style of [googleFont]'s bundled preview, and starts its load.
TextStyle fontPreviewStyle(String googleFont) {
  unawaited(loadFontPreview(googleFont));
  return TextStyle(fontFamily: _previewFamily(googleFont));
}

/// Loads [googleFont]'s bundled preview, once in the app's life.
Future<void> loadFontPreview(String googleFont) => _loadByGoogleFont.putIfAbsent(googleFont, () {
  final preview = FontLoader(_previewFamily(googleFont))
    ..addFont(rootBundle.load(fontPreviewPath(googleFont)));
  return preview.load();
});

// The name of the whole font belongs to google_fonts
String _previewFamily(String googleFont) => 'Preview of $googleFont';
