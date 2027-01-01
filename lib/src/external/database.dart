import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../../app_config.dart';
import '../../logger.dart';
import 'data_version.drift.dart';
import 'database.drift.dart';
import 'db_util.dart' as util;
import 'library_writer.dart';

part 'database.g.dart';

// A content hash selects the bundled database and names its installed copy
// ignore: do_not_use_environment
const _bundledDatabaseId = String.fromEnvironment('BUNDLED_DATABASE_ID');

const _useBundledDatabase = _bundledDatabaseId != '';

/// Provides the app's one db connection, again after each commit to the library.
///
/// So a commit reaches every provider with a read behind it, a cached one too.
@Riverpod(keepAlive: true)
Future<AppDb> db(Ref ref) async {
  ref.watch(libraryCommitsProvider);
  return await ref.watch(dbConnectionProvider.future);
}

/// Counts the commits to the library since the launch.
@Riverpod(keepAlive: true)
class LibraryCommitsNotifier() extends _$LibraryCommitsNotifier {
  //
  @override
  int build() => 0;

  void add() => state++;
  //
}

/// Keeps one db connection open for the lifetime of the app
@Riverpod(keepAlive: true)
Future<AppDb> dbConnection(Ref ref) async {
  final file = await ref.watch(libraryFileProvider.future);
  final writer = await ref.watch(libraryWriterProvider.future);
  final database = AppDb(executor: _openInBackground(file));
  // Ensure the connection closes if the provider is ever destroyed
  ref.onDispose(() {
    log.info(() => 'Closing DB connection');
    unawaited(database.close());
  });
  // The first query opens the file, and fills the one of a local build
  await database.customSelect('SELECT 1').get();
  if (_useBundledDatabase) {
    await _checkBundledDataVersion(database);
  }
  // An open read can have left the last session's journal full
  unawaited(writer.emptyJournal());
  return database;
}

/// The database file with the installed library
@Riverpod(keepAlive: true)
Future<File> libraryFile(Ref _) async {
  final file = await _databaseFile();
  log.info(() => 'Using database at ${file.path}');
  sqlite3.tempDirectory = (await getTemporaryDirectory()).path;
  return file;
}

@DriftDatabase(
  include: {
    'data_version.drift',
    'library_versions.drift',
    '../component/library/library.drift',
    '../component/dictionary/dictionary.drift',
    '../component/morph_analysis/morph_analysis.drift',
    '../component/word_frequency/word_frequency.drift',
    '../component/concordance/concordance.drift',
  },
)
class AppDb({
  required QueryExecutor executor,
  bool? populateFromCsv,
  final bool _startsEmpty = false,
  util.CsvSource? csvSource,
}) extends $AppDb {
  this : super(executor);

  final bool _populateFromCsv = populateFromCsv ?? !_useBundledDatabase;
  final util.CsvSource csvSource = csvSource ?? const util.BundledCsvSource();

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      if (_populateFromCsv || _startsEmpty) {
        log.fine(() => 'DB events - creation migration started');
        await transaction(() async {
          await m.createAll();
          // without it, drift stores the version only after a successful population
          await customStatement('PRAGMA user_version = $schemaVersion;');
        });
      } else {
        throw StateError('The bundled database is missing its schema.');
      }
    },
    beforeOpen: (_) => _initializeDatabase(),
  );

  Future<void> _initializeDatabase() async {
    try {
      log.fine(() => 'DB events - database ready');
      await customStatement('PRAGMA foreign_keys = ON;');
      if (_populateFromCsv) {
        await _populateDatabaseIfNeeded();
      }
      log.fine(() => 'Setting pragmas for normal DB operation');
      await customStatement('PRAGMA temp_store = MEMORY;');
    } on Object catch (error, stack) {
      log.severe('Database initialization failed', error, stack);
      rethrow;
    }
  }

  Future<void> _populateDatabaseIfNeeded() async {
    if (await util.shouldPopulate(this)) {
      log.info(() => 'Populating or updating database from CSVs');
      await util.populateDatabaseFromCsv(this);
      await util.updateDatabaseVersion(this);
      log.info(() => 'Database population complete.');
    } else {
      log.info(() => 'Skipping DB population');
    }
  }

  Future<LatestDataVersionData?> getLatestDataVersion() =>
      select(latestDataVersion).getSingleOrNull();

  @override
  int get schemaVersion => 1;
  //
}

QueryExecutor _openInBackground(File file) => NativeDatabase.createInBackground(
  file,
  logStatements: AppConfig.instance.logDbStatements,
  setup: util.setUpLibraryConnection,
);

Future<void> _checkBundledDataVersion(AppDb db) async {
  final expected = await util.getDataVersion();
  final actual = await util.getDbDataVersion(db);
  if (actual <= 0 || actual != expected) {
    throw StateError(
      'The bundled database has an invalid data version: $actual; expected $expected.',
    );
  }
}

Future<File> _databaseFile() async {
  final directory = _useBundledDatabase
      ? await getApplicationSupportDirectory()
      : await getApplicationCacheDirectory();
  const filename = _useBundledDatabase ? 'bundled-data-$_bundledDatabaseId.db' : 'data.db';
  final file = File(p.join(directory.path, filename));
  if (_useBundledDatabase) {
    await _installBundledDatabase(file);
  }
  return file;
}

/// Installs one copy of each database bundle, without loading any CSVs.
///
/// The temporary file keeps an interrupted copy from becoming the installed database.
Future<void> _installBundledDatabase(File file) async {
  if (RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(_bundledDatabaseId)) {
    if (!file.existsSync()) {
      log.info(() => 'Installing bundled database');
      final data = await rootBundle.load('${util.path}data.db');
      await file.parent.create(recursive: true);
      final temporary = File('${file.path}.tmp');
      await temporary.writeAsBytes(Uint8List.sublistView(data), flush: true);
      await temporary.rename(file.path);
      await _deleteOldBundledDatabases(file);
    }
  } else {
    throw StateError(
      'Bundled builds require BUNDLED_DATABASE_ID containing letters, digits, "-" or "_".',
    );
  }
}

Future<void> _deleteOldBundledDatabases(File current) async {
  await for (final file in current.parent.list(followLinks: false)) {
    if (file is File &&
        file.path != current.path &&
        p.basename(file.path).startsWith('bundled-data-')) {
      try {
        await file.delete();
      } on FileSystemException catch (error, stack) {
        // Windows refuses to delete a database that another build still has open
        log.warning(() => 'Could not delete old bundled database ${file.path}', error, stack);
      }
    }
  }
}
