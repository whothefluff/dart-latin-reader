import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/file_util.dart';

const _parser = CsvParser.withEveryCellAsText();

/// Rows with a comma, quotation marks and a line break in a cell, longer together than one chunk.
String _csvDataOf(int rowCount) =>
    'idx,word\n${List.generate(rowCount, (i) => '$i,"a, ""b""\n${'c' * 100}"\n').join()}';

void main() {
  group('slicesUnderTheHeader', () {
    test('has the rows of the whole file, and never more than 10,000 in a slice', () async {
      final csvData = _csvDataOf(25000);

      final slices = await _parser.slicesUnderTheHeader(csvData).toList();

      expect(slices.map((slice) => slice.length), [10000, 10000, 5000]);
      expect(slices.expand((slice) => slice), _parser.convert(csvData).skip(1));
    });

    test('has no rows for a header alone, or for an empty file', () async {
      expect(await _parser.slicesUnderTheHeader('idx,word\n').toList(), [isEmpty]);
      expect(await _parser.slicesUnderTheHeader('').toList(), [isEmpty]);
    });
  });
}
