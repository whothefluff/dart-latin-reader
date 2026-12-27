import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';

const _fieldDelimiterInPlaceOfDetection = ',';

@immutable
extension type const CsvParser(CsvDecoder c) implements CsvDecoder {
  const new withNumbersAndBooleansTyped()
    : this(
        const CsvDecoder(fieldDelimiter: _fieldDelimiterInPlaceOfDetection, dynamicTyping: true),
      );

  const new withEveryCellAsText()
    : this(const CsvDecoder(fieldDelimiter: _fieldDelimiterInPlaceOfDetection));
}
