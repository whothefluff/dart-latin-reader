import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';

const _fieldDelimiterInPlaceOfDetection = ',';

@immutable
extension type const CsvParser(CsvDecoder c) implements CsvDecoder {
  const CsvParser.withNumbersAndBooleansTyped()
    : this(
        const CsvDecoder(fieldDelimiter: _fieldDelimiterInPlaceOfDetection, dynamicTyping: true),
      );

  const CsvParser.withEveryCellAsText()
    : this(const CsvDecoder(fieldDelimiter: _fieldDelimiterInPlaceOfDetection));
}
