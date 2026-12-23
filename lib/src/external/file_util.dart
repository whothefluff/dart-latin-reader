import 'package:csv/csv.dart';
import 'package:csv/csv_settings_autodetection.dart';
import 'package:flutter/foundation.dart';

const windowsLineEnding = '\r\n';
const unixLineEnding = '\n';
const oldMacLineEnding = '\r';

@immutable
extension type const CsvParser(CsvToListConverter c) implements CsvToListConverter {
  const CsvParser.withAutoDetectedSettings()
    : this(
        const CsvToListConverter(
          csvSettingsDetector: FirstOccurrenceSettingsDetector(
            eols: [
              windowsLineEnding,
              unixLineEnding,
              oldMacLineEnding,
            ],
          ),
        ),
      );
}
