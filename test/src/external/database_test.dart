import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' show Database, SqliteException, sqlite3;

class const _TwoWorksCsvFiles() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) =>
      File(p.join('test', 'fixtures', 'two_works_by_one_author', fileName)).readAsString();
  //
}

/// The files of the works and their morphology, and none of the dictionaries that come after them.
class const _CsvFilesWithoutDictionaries() extends _TwoWorksCsvFiles {
  //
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
      addTearDown(database.close);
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

  test('goes on with an open read during a commit by another connection', () {
    final directory = Directory.systemTemp.createTempSync('latin_reader_database_');
    addTearDown(() => directory.deleteSync(recursive: true));
    final path = p.join(directory.path, 'data.db');
    final writer = _openUntilTheEnd(path);
    util.setUpLibraryConnection(writer);
    final reader = _openUntilTheEnd(path);
    util.setUpLibraryConnection(reader);
    writer
      ..execute('CREATE TABLE WorkContents( idx INTEGER )')
      ..execute('INSERT INTO WorkContents VALUES ( 0 )');
    reader.execute('BEGIN');
    expect(_countTokens(reader), 1);

    writer.execute('INSERT INTO WorkContents VALUES ( 1 )');

    expect(_countTokens(reader), 1);

    reader.execute('COMMIT');

    expect(_countTokens(reader), 2);
  });

  test('waits for another connection from its first lock on', () {
    final directory = Directory.systemTemp.createTempSync('latin_reader_database_');
    addTearDown(() => directory.deleteSync(recursive: true));
    final path = p.join(directory.path, 'data.db');
    _openUntilTheEnd(path)
      ..execute('CREATE TABLE WorkContents( idx INTEGER )')
      ..execute('BEGIN EXCLUSIVE');
    final database = _openUntilTheEnd(path);

    expect(() => util.setUpLibraryConnection(database), throwsA(isA<SqliteException>()));

    expect(database.select('PRAGMA busy_timeout').single.values.single, 5000);
  });

  test('waits for another connection before a read alone too', () {
    final directory = Directory.systemTemp.createTempSync('latin_reader_database_');
    addTearDown(() => directory.deleteSync(recursive: true));
    final file = File(p.join(directory.path, 'data.db'));
    _openUntilTheEnd(file.path).execute('CREATE TABLE WorkContents( idx INTEGER )');

    final database = util.openToRead(file);
    addTearDown(database.close);

    expect(database.select('PRAGMA busy_timeout').single.values.single, 5000);
    expect(
      () => database.execute('INSERT INTO WorkContents VALUES ( 0 )'),
      throwsA(isA<SqliteException>()),
    );
  });

  test('the cleanup leaves the copy of the present bundle and its journal', () async {
    final directory = Directory.systemTemp.createTempSync('latin_reader_database_');
    addTearDown(() => directory.deleteSync(recursive: true));
    File fileNamed(String name) => File(p.join(directory.path, name));
    const presentCopy = 'bundled-data-b2.db';
    const presentFiles = {presentCopy, '$presentCopy-wal', '$presentCopy-shm', 'library.db'};
    [
      ...presentFiles,
      'bundled-data-a1.db',
      'bundled-data-a1.db-wal',
      'bundled-data-a1.db-shm',
    ].map(fileNamed).forEach((file) => file.createSync());

    await deleteOldBundledDatabases(fileNamed(presentCopy));

    expect(
      directory.listSync().map((file) => p.basename(file.path)),
      unorderedEquals(presentFiles),
    );
  });

  test('opens beside another client with the file in WAL mode', () async {
    final directory = Directory.systemTemp.createTempSync('latin_reader_database_');
    addTearDown(() => directory.deleteSync(recursive: true));
    final path = p.join(directory.path, 'data.db');
    await _launchOver(_openUntilTheEnd(path), const _TwoWorksCsvFiles());
    final otherClient = _openUntilTheEnd(path)..execute('PRAGMA journal_mode = WAL');
    // A client in WAL mode locks out a change of mode only after its first read
    expect(_countTokens(otherClient), 43);

    final database = _openUntilTheEnd(path);
    await _launchOver(database, const _TwoWorksCsvFiles());

    expect(_countTokens(database), 43);
  });
}

/// Opens the file at [path], and closes it at the end of the test.
Database _openUntilTheEnd(String path) {
  final database = sqlite3.open(path);
  addTearDown(database.close);
  return database;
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
