import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'bundled_fonts.dart';
import 'font_previews.dart';

void registerLicenses() {
  registerFontLicenses();
  registerFontPreviewLicenses();
  registerPictureLicenses();
}

void registerFontLicenses() {
  LicenseRegistry.addLicense(
    () => Stream.fromIterable(bundledFonts).asyncMap(
      (f) async => LicenseEntryWithLineBreaks(['fonts'], await rootBundle.loadString(f.oflPath)),
    ),
  );
}

void registerFontPreviewLicenses() {
  LicenseRegistry.addLicense(
    () => Stream.fromIterable(fontPreviewLicensePaths).asyncMap(
      (path) async => LicenseEntryWithLineBreaks(
        ['font previews'],
        await rootBundle.loadString(path),
      ),
    ),
  );
}

void registerPictureLicenses() {
  LicenseRegistry.addLicense(
    () => Stream.value(
      const LicenseEntryWithLineBreaks(
        ['picture of Julius Caesar'],
        '"Retrato de Julio César" by Ángel M. Felicísimo, CC BY 2.0, cropped.\n\n'
        'https://commons.wikimedia.org/wiki/File:Retrato_de_Julio_C%C3%A9sar_(26724093101).jpg\n\n'
        'https://creativecommons.org/licenses/by/2.0/',
      ),
    ),
  );
}
