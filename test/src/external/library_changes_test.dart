import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/library_changes.dart';

import 'two_works_fixture.dart';

/// Carmina altera's own files, under the author's id of the aggregate.
class const _FilesOfCarminaAlteraWithTheCanonicalAuthorId() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await filesOfCarminaAltera.loadString(fileName);
    return csvData.replaceAll(fictorInCarminaAltera, fictorInCarminaPrimaAndTheAggregate);
  }

  //
}

const _filesOfCarminaAltera = _FilesOfCarminaAlteraWithTheCanonicalAuthorId();

/// Returns each table's rows in an order of their own.
///
/// The macronizations of an import have no use after it, and `DataVersion` has a date.
Future<Map<String, List<String>>> _rowsByTable(AppDb db) async {
  final tables = db.allTables.map((table) => table.actualTableName).toSet().difference({
    'UnambiguousMacronizations',
    'WorkMacronizations',
    'DataVersion',
  });
  return Map.fromEntries(
    await Future.wait(
      tables.map((table) async {
        final rows = await db.customSelect('SELECT * FROM "$table"').get();
        return MapEntry(table, rows.map((row) => '${row.data}').toList()..sort());
      }),
    ),
  );
}

extension on Map<String, List<String>> {
  //
  /// The tables that a removal takes the work's rows from.
  Map<String, List<String>> get withoutLemmaCounts => Map.of(this)..remove('ScopedLemmaFreq');
  //
}

void main() {
  late AppDb db;
  late ReferenceFilesAnd files;

  setUp(() async {
    files = ReferenceFilesAnd(null);
    db = await openPopulated(files);
    addTearDown(db.close);
  });

  Future<void> install(util.CsvSource work) async {
    files.work = work;
    await installWorks(db);
  }

  Future<Map<String, List<String>>> rowsOfAFullBuildFrom(util.CsvSource csvSource) async {
    final fullBuild = await openPopulated(csvSource);
    addTearDown(fullBuild.close);
    return await _rowsByTable(fullBuild);
  }

  group('installWorks', () {
    test('gives the rows of the full build, in the order of the aggregate', () async {
      await install(filesOfCarminaPrima);
      await install(_filesOfCarminaAltera);

      expect(await _rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });

    test('gives the rows of the full build, in the opposite order', () async {
      await install(_filesOfCarminaAltera);
      await install(filesOfCarminaPrima);

      expect(await _rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });

    test('leaves the library whole after a failure', () async {
      await install(filesOfCarminaPrima);
      final before = await _rowsByTable(db);

      await expectLater(install(filesOfCarminaPrima), throwsException);

      expect(await _rowsByTable(db), before);
    });
  });

  group('removeWork', () {
    setUp(() async {
      await install(filesOfCarminaPrima);
      await install(_filesOfCarminaAltera);
    });

    test('leaves the rows of a full build without the first work', () async {
      await removeWork(db, carminaPrima);

      final fullBuild = await rowsOfAFullBuildFrom(ReferenceFilesAnd(_filesOfCarminaAltera));
      expect((await _rowsByTable(db)).withoutLemmaCounts, fullBuild.withoutLemmaCounts);
    });

    test('leaves the rows of a full build without the second work', () async {
      await removeWork(db, carminaAltera);

      final fullBuild = await rowsOfAFullBuildFrom(ReferenceFilesAnd(filesOfCarminaPrima));
      expect((await _rowsByTable(db)).withoutLemmaCounts, fullBuild.withoutLemmaCounts);
    });

    test('leaves the rows of a library without works after the last one', () async {
      await removeWork(db, carminaPrima);
      await removeWork(db, carminaAltera);

      final fullBuild = await rowsOfAFullBuildFrom(ReferenceFilesAnd(null));
      expect((await _rowsByTable(db)).withoutLemmaCounts, fullBuild.withoutLemmaCounts);
    });

    test('leaves the lemma counts of every work', () async {
      final before = await _rowsByTable(db);

      await removeWork(db, carminaPrima);

      expect((await _rowsByTable(db))['ScopedLemmaFreq'], before['ScopedLemmaFreq']);
    });

    test('makes room for new lemma counts of the same work', () async {
      await removeWork(db, carminaPrima);
      await db.customStatement(
        'UPDATE ScopedLemmaFreq SET possibleOccurrences = possibleOccurrences + 1 '
        "WHERE workId = UNHEX( '$carminaPrima', '-' )",
      );

      await install(filesOfCarminaPrima);

      expect(await _rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });

    test('makes room for the same work again', () async {
      await removeWork(db, carminaPrima);
      await install(filesOfCarminaPrima);

      expect(await _rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });
  });

  test('a full build, with the macronizations of its import, takes both changes too', () async {
    final filesOfTheFullBuild = ReferenceFilesAnd(const TwoWorksCsvFiles());
    final fullBuild = await openPopulated(filesOfTheFullBuild);
    addTearDown(fullBuild.close);
    final before = await _rowsByTable(fullBuild);

    await removeWork(fullBuild, carminaPrima);

    final withoutTheWork = await rowsOfAFullBuildFrom(ReferenceFilesAnd(_filesOfCarminaAltera));
    expect((await _rowsByTable(fullBuild)).withoutLemmaCounts, withoutTheWork.withoutLemmaCounts);

    filesOfTheFullBuild.work = filesOfCarminaPrima;
    await installWorks(fullBuild);

    expect(await _rowsByTable(fullBuild), before);
  });
}
