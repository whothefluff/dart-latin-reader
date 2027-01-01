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
import 'downloaded_files.dart';
import 'library_writer.dart';
import 'persistent_library.dart';

part 'database.g.dart';

// A content hash selects the bundled database and names its installed copy
// ignore: do_not_use_environment
const _bundledDatabaseId = String.fromEnvironment('BUNDLED_DATABASE_ID');

const _useBundledDatabase = _bundledDatabaseId != '';

// The commits on main give the builds from it an order, and any other build has none
// ignore: do_not_use_environment
const _libraryRevision = int.fromEnvironment('LIBRARY_REVISION');

const bool _isBuiltFromMain = _libraryRevision > 0;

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

  /// Counts one more, unless the app has ended before its last change.
  void add() {
    if (ref.mounted) {
      state++;
    }
  }

  //
}

/// Keeps one db connection open for the lifetime of the app
@Riverpod(keepAlive: true)
Future<AppDb> dbConnection(Ref ref) async {
  final file = await ref.watch(libraryFileProvider.future);
  final writer = await ref.watch(libraryWriterProvider.future);
  final library = await ref.watch(persistentLibraryProvider.future);
  final database = AppDb(executor: _openInBackground(file));
  // Ensure the connection closes if the provider is ever destroyed
  ref.onDispose(() {
    log.info(() => 'Closing DB connection');
    unawaited(database.close());
  });
  // The first query opens the file, and fills the one of a local build
  await database.customSelect('SELECT 1').get();
  if (_useBundledDatabase && !_isBuiltFromMain) {
    await _checkBundledDataVersion(database);
  }
  unawaited(_bringUpToDate(library, writer));
  return database;
}

/// The database file with the installed library
@Riverpod(keepAlive: true)
Future<File> libraryFile(Ref ref) async {
  sqlite3.tempDirectory = (await getTemporaryDirectory()).path;
  final library = await ref.watch(persistentLibraryProvider.future);
  final file = library != null ? await library.prepare() : await _databaseFile();
  log.info(() => 'Using database at ${file.path}');
  if (_useBundledDatabase) {
    await deleteOldBundledDatabases(file);
  }
  return file;
}

/// The library of the builds from `main`, or `null` in any other build
@Riverpod(keepAlive: true)
Future<PersistentLibrary?> persistentLibrary(Ref _) async => _isBuiltFromMain
    ? PersistentLibrary(
        directory: await getApplicationSupportDirectory(),
        bundleRevision: _libraryRevision,
        copyBundle: _copyBundledDatabase,
        downloads: const NoDownloadedFiles(),
      )
    : null;

/// Ends the last session's work, and takes the newer data of this version of the app.
Future<void> _bringUpToDate(PersistentLibrary? library, LibraryWriter writer) async {
  // An open read can have left the last session's journal full
  await writer.emptyJournal();
  try {
    await library?.takeTheBundle(writer);
  } on Object catch (error, stack) {
    log.severe('The library stays without the newer data of this version', error, stack);
  }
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
      final temporary = File('${file.path}.tmp');
      await _copyBundledDatabase(temporary);
      await temporary.rename(file.path);
    }
  } else {
    throw StateError(
      'Bundled builds require BUNDLED_DATABASE_ID containing letters, digits, "-" or "_".',
    );
  }
}

Future<void> _copyBundledDatabase(File copy) async {
  final data = await rootBundle.load('${util.path}data.db');
  await copy.parent.create(recursive: true);
  await copy.writeAsBytes(Uint8List.sublistView(data), flush: true);
}

/// Deletes the copies of other bundled databases beside [current], with their journals.
Future<void> deleteOldBundledDatabases(File current) async {
  await for (final file in current.parent.list(followLinks: false)) {
    if (file is File &&
        !file.path.startsWith(current.path) && // its own journal has that path too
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
