import 'dart:math';

import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';

const _fieldDelimiterInPlaceOfDetection = ',';

const _rowsPerSlice = 10000;
const int _charactersPerChunk = 1 << 20;

@immutable
extension type const CsvParser(CsvDecoder c) implements CsvDecoder {
  const new withNumbersAndBooleansTyped()
    : this(
        const CsvDecoder(fieldDelimiter: _fieldDelimiterInPlaceOfDetection, dynamicTyping: true),
      );

  const new withEveryCellAsText()
    : this(const CsvDecoder(fieldDelimiter: _fieldDelimiterInPlaceOfDetection));

  /// Returns the rows under the header a slice at a time, for files too long to hold every row in
  /// memory.
  Stream<List<List<dynamic>>> slicesUnderTheHeader(String csvData) async* {
    final chunks = Iterable.generate(
      (csvData.length / _charactersPerChunk).ceil(),
      (i) => csvData.substring(
        i * _charactersPerChunk,
        min((i + 1) * _charactersPerChunk, csvData.length),
      ),
    );
    var slice = <List<dynamic>>[];
    await for (final row in Stream.fromIterable(chunks).transform(this).skip(1)) {
      slice.add(row);
      if (slice.length == _rowsPerSlice) {
        yield slice;
        slice = [];
      }
    }
    yield slice;
  }
}
