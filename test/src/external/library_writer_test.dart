import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:drift/drift.dart' show ApplyInterceptor, QueryExecutor, QueryInterceptor;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/app_config.dart';
import 'package:latin_reader/src/component/library/authors_api.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/morph_analysis/morphological_details_api.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/library_changes.dart';
import 'package:latin_reader/src/external/library_writer.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' show Database, SqlExtendedError, SqliteException, sqlite3;

import 'two_works_fixture.dart';

const Map<String, String> _canonicalAuthorIds = {
  fictorInCarminaAltera: fictorInCarminaPrimaAndTheAggregate,
};

/// The app's providers over the library in [file].
ProviderContainer _launchOver(File file) => ProviderContainer.test(
  retry: neverRetry,
  overrides: [libraryFileProvider.overrideWith((_) => file)],
);

Future<List<String>> _shownWorks(ProviderContainer container) async {
  final catalog = await container.read(libraryCatalogProvider.future);
  return catalog.authors.expand((author) => author.works).map((work) => work.name).toList();
}

Future<List<String>> _shownPartsOfSpeech(ProviderContainer container, String form) async {
  final keys = await container.read(morphologicalAnalysisKeysProvider(form).future);
  final analyses = await container.read(morphologicalAnalysesProvider(keys).future);
  return analyses.map((analysis) => analysis.partOfSpeech).toList();
}

/// Fails each checkpoint like a disk without room, and tells [_checkpoints] about it.
class _FailingCheckpoints(final SendPort _checkpoints) extends QueryInterceptor {
  //
  @override
  Future<List<Map<String, Object?>>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => statement.contains('wal_checkpoint')
      ? _failTheCheckpoint()
      : super.runSelect(executor, statement, args);

  Never _failTheCheckpoint() {
    _checkpoints.send('checkpoint');
    throw SqliteException(
      extendedResultCode: SqlExtendedError.SQLITE_IOERR_WRITE,
      message: 'disk I/O error',
    );
  }

  //
}

QueryExecutor Function(File library) _openWithFailingCheckpoints(SendPort checkpoints) =>
    (library) => NativeDatabase(
      library,
      setup: util.setUpLibraryConnection,
    ).interceptWith(_FailingCheckpoints(checkpoints));

File _journalOf(File library) => File('${library.path}-wal');

/// Begins a read of the library that lasts until [_endRead].
Database _beginRead(File library) {
  final reader = sqlite3.open(library.path);
  addTearDown(reader.close);
  return reader
    ..execute('BEGIN')
    ..select('SELECT id FROM Works');
}

void _endRead(Database reader) => reader.execute('COMMIT');

void main() {
  late File library;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await AppConfig.instance.load();
    final directory = Directory.systemTemp.createTempSync('latin_reader_library_');
    addTearDown(() => directory.deleteSync(recursive: true));
    library = File(p.join(directory.path, 'data.db'));
    final db = await openPopulated(EarlierReferenceFilesAnd(filesOfCarminaPrima), file: library);
    await recordRevisions(
      db,
      bundleRevision: 1,
      referenceDataRevision: 1,
      editions: [editionOfCarminaPrima],
    );
    await db.close();
  });

  test('shows a new work from the commit on, while an open read holds up the checkpoint, and '
      'imports it once', () async {
    final container = _launchOver(library);
    expect(await _shownWorks(container), ['Carmina Prima']);
    final reader = _beginRead(library);
    final writer = await container.read(libraryWriterProvider.future);
    final commit = Completer<void>();
    container.listen(libraryCommitsProvider, (_, _) => commit.complete());

    final change = writer.install(
      [editionOfCarminaAltera],
      filesOfCarminaAltera,
      canonicalAuthorIds: _canonicalAuthorIds,
    );
    await commit.future;

    expect(await _shownWorks(container), ['Carmina Altera', 'Carmina Prima']);

    await change;

    expect(_journalOf(library).lengthSync(), greaterThan(0));

    _endRead(reader);
    await writer.emptyJournal();

    expect(_journalOf(library).lengthSync(), 0);
    expect(container.read(libraryCommitsProvider), 1);
    expect(await _shownWorks(container), ['Carmina Altera', 'Carmina Prima']);
  });

  test('shows the new work and the other analysis of a release from the commit on, while an open '
      'read holds up the checkpoint', () async {
    final release = File(p.join(library.parent.path, 'release.db'));
    final db = await openPopulated(const TwoWorksCsvFiles(), file: release);
    await recordRevisions(
      db,
      bundleRevision: 2,
      referenceDataRevision: 2,
      editions: [editionOfCarminaPrima, editionOfCarminaAltera],
    );
    await db.close();
    final container = _launchOver(library);
    expect(await _shownWorks(container), ['Carmina Prima']);
    expect(await _shownPartsOfSpeech(container, 'et'), ['adverb']);
    final reader = _beginRead(library);
    final writer = await container.read(libraryWriterProvider.future);
    final commit = Completer<void>();
    container.listen(libraryCommitsProvider, (_, _) => commit.complete());

    final change = writer.takeRelease(release);
    await commit.future;

    expect(await _shownWorks(container), ['Carmina Altera', 'Carmina Prima']);
    expect(await _shownPartsOfSpeech(container, 'et'), ['conjunction']);

    await change;

    expect(_journalOf(library).lengthSync(), greaterThan(0));

    _endRead(reader);
  });

  test("gives two works' author one id", () async {
    final container = _launchOver(library);
    final writer = await container.read(libraryWriterProvider.future);

    await writer.install(
      [editionOfCarminaAltera],
      filesOfCarminaAltera,
      canonicalAuthorIds: _canonicalAuthorIds,
    );

    final authors = await container.read(authorsProvider.future);
    expect(authors.map((author) => (author.id, author.numberOfWorks)), [
      (fictorInCarminaPrimaAndTheAggregate, 2),
    ]);
  });

  test('takes a removed work off the list', () async {
    final container = _launchOver(library);
    expect(await _shownWorks(container), ['Carmina Prima']);
    final writer = await container.read(libraryWriterProvider.future);

    await writer.remove(carminaPrima);

    expect(await _shownWorks(container), isEmpty);
  });

  test('announces no commit after a failed change', () async {
    final container = _launchOver(library);
    final writer = await container.read(libraryWriterProvider.future);

    await expectLater(
      writer.install([editionOfCarminaPrima], filesOfCarminaPrima, canonicalAuthorIds: const {}),
      throwsException,
    );

    expect(container.read(libraryCommitsProvider), 0);
    expect(await _shownWorks(container), ['Carmina Prima']);
  });

  group('with a checkpoint that fails', () {
    late List<String> events;
    late LibraryWriter writer;

    setUp(() {
      events = [];
      final checkpoints = ReceivePort()..listen((event) => events.add(event as String));
      addTearDown(checkpoints.close);
      writer = LibraryWriter(
        library.path,
        onCommit: () => events.add('commit'),
        open: _openWithFailingCheckpoints(checkpoints.sendPort),
      );
    });

    test('a change ends well, and is announced before the checkpoint', () async {
      await writer.remove(carminaPrima);

      expect(events, ['commit', 'checkpoint']);
      expect(await _shownWorks(_launchOver(library)), isEmpty);
    });

    test('a change without a commit still fails', () async {
      await expectLater(
        writer.install([editionOfCarminaPrima], filesOfCarminaPrima, canonicalAuthorIds: const {}),
        throwsException,
      );

      expect(events, isEmpty);
    });

    test('the try at the launch ends well', () async {
      await writer.emptyJournal();

      expect(events, ['checkpoint']);
    });
  });

  test('empties the journal of an earlier session at the launch', () async {
    final earlierSession = sqlite3.open(library.path);
    addTearDown(earlierSession.close);
    earlierSession.execute("UPDATE Works SET about = 'With a new text'");
    // A session that dies leaves its journal, and one that ends well takes it along
    final leftBehind = await library.copy('${library.path}.left');
    await _journalOf(library).copy(_journalOf(leftBehind).path);
    expect(_journalOf(leftBehind).lengthSync(), greaterThan(0));

    await _launchOver(leftBehind).read(dbProvider.future);
    await Future.doWhile(() async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return _journalOf(leftBehind).lengthSync() > 0;
    }).timeout(const Duration(seconds: 5));
  });
}
