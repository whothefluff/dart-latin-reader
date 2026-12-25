import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' show Database, sqlite3;

class _TwoWorksCsvFiles implements util.CsvSource {
  const _TwoWorksCsvFiles();

  @override
  Future<String> loadString(String fileName) =>
      File(p.join('test', 'fixtures', 'two_works_by_one_author', fileName)).readAsString();
  //
}

/// The files of the works and their morphology, and none of the dictionaries that come after them.
class _CsvFilesWithoutDictionaries extends _TwoWorksCsvFiles {
  const _CsvFilesWithoutDictionaries();

  @override
  Future<String> loadString(String fileName) => fileName == 'dictionaries.csv'
      ? throw FileSystemException('Missing on purpose', fileName)
      : super.loadString(fileName);
  //
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('a first population that fails halfway', () {
    late Database database;

    setUp(() async {
      database = sqlite3.openInMemory();
      addTearDown(database.dispose);
      await expectLater(
        _launchOver(database, const _CsvFilesWithoutDictionaries()),
        throwsA(isA<FileSystemException>()),
      );
    });

    test('leaves no token behind', () {
      expect(_countTokens(database), 0);
    });

    test('runs again at the next launch', () async {
      await _launchOver(database, const _TwoWorksCsvFiles());

      expect(_countTokens(database), 43);
    });
  });
}

/// Opens the app's own database over [database], with a population from [csvFiles], and closes it.
Future<void> _launchOver(Database database, util.CsvSource csvFiles) async {
  final db = AppDb(
    executor: NativeDatabase.opened(
      database,
      setup: util.setupRegExp,
      closeUnderlyingOnClose: false,
    ),
    populateFromCsv: true,
    csvSource: csvFiles,
  );
  try {
    // The first query opens the database
    await db.customSelect('SELECT 1').get();
  } finally {
    await db.close();
  }
}

int _countTokens(Database database) =>
    database.select('SELECT COUNT( * ) FROM WorkContents').single.values.single! as int;
