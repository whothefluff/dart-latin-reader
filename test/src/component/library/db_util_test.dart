import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/db_util.dart' as libr_util;
import 'package:latin_reader/src/external/db_util.dart' as util;

import 'library_fixture.dart';

/// CSV files written by the test, by name
class _CsvFiles implements util.CsvSource {
  const _CsvFiles(
    this._files,
  );

  final Map<String, String> _files;

  @override
  Future<String> loadString(String fileName) async => _files[fileName]!;
  //
}

void main() {
  test('the import keeps an approximate Roman day approximate', () async {
    final db = await smallLibrary(
      csvSource: const _CsvFiles({
        'work_content_roman_days.csv':
            'workId,fromIndex,toIndex,position,reference,referenceMonth,offsetDays,month,dayOfMonth,'
            'isApproximate,isAnAlternative\n'
            '$fables,0,7,0,ides,5,-5,5,10,True,False\n',
      }),
    );

    await libr_util.operations
        .singleWhere((operation) => operation.id == 'WorkContentRomanDays')
        .insert(db);

    final rows = await db
        .customSelect('SELECT isApproximate, isAnAlternative FROM WorkContentRomanDays')
        .get();
    expect(rows.map((row) => row.data.values.toList()), [
      [1, 0],
    ]);
  });
}
