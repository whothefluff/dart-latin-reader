import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/app_config.dart';
import 'package:latin_reader/src/component/library/work_edition.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_oracle.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/downloaded_files.dart';
import 'package:latin_reader/src/external/library_changes.dart';
import 'package:latin_reader/src/external/library_writer.dart';
import 'package:latin_reader/src/external/persistent_library.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:latin_reader/src/external/release_file.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' show Database, sqlite3;

import 'two_works_fixture.dart';

/// The files of Carmina altera on the device, and the reference data of any revision.
class const _FilesOfCarminaAltera() implements DownloadedFiles {
  //
  @override
  Future<ReleaseFiles> filesOf(
    List<WorkEdition> editions, {
    required int? referenceDataRevision,
  }) async => (
    referenceData: referenceDataRevision == null
        ? null
        : (revision: referenceDataRevision, files: ReferenceFilesAnd(null)),
    works: editions
        .map(
          (edition) => edition.urn == editionOfCarminaAltera.urn
              ? (edition: edition, files: filesOfCarminaAlteraByFictor)
              : throw MissingFilesException(
                  editions,
                  referenceDataRevision: referenceDataRevision,
                ),
        )
        .toList(),
  );
  //
}

/// Files without the works of any edition.
class const _NoWorkAtAll() implements DownloadedFiles {
  //
  @override
  Future<ReleaseFiles> filesOf(
    List<WorkEdition> editions, {
    required int? referenceDataRevision,
  }) async => (referenceData: null, works: const <WorkFiles>[]);
  //
}

/// A program that locks the file of its argument until the end of its input.
const _otherInstance = '''
import 'dart:io';

Future<void> main(List<String> arguments) async {
  final file = await File(arguments.single).open(mode: FileMode.write);
  await file.lock();
  stdout.writeln('locked');
  await stdin.drain<void>();
  await file.close();
}
''';

const _zipSha256 = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';

/// Gives [library] rows out of another derivation, over the same imported ones.
void _deriveOtherwise(Database library) =>
    library.execute('UPDATE LibraryVersions SET derivationVersion = 0');

/// Takes an imported column away, and leaves SQLite's `user_version`, the same with and without it.
void _takeIsNumberWordAway(Database library) => library
  ..execute('DROP VIEW "morphology.NumberWordInflections"')
  ..execute('ALTER TABLE MorphologicalDetails DROP COLUMN isNumberWord');

void main() {
  late Directory directory;
  late File library;

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    directory = Directory.systemTemp.createTempSync('latin_reader_persistent_');
    // Windows deletes no open file, and this process has its locks until its end
    addTearDown(
      () => directory
          .listSync()
          .where((file) => p.extension(file.path) != '.lock')
          .forEach((file) => file.deleteSync(recursive: true)),
    );
    library = File(p.join(directory.path, 'library.db'));
  });

  /// Makes the database that comes with the app of [revision].
  Future<File> bundle(
    int revision, {
    List<WorkEdition> editions = const [editionOfCarminaPrima],
    ReferenceFilesAnd? files,
  }) async {
    final file = File(p.join(Directory(p.join(directory.path, 'bundles')).path, '$revision.db'));
    file.parent.createSync();
    final db = await openPopulated(files ?? ReferenceFilesAnd(filesOfCarminaPrima), file: file);
    await recordRevisions(
      db,
      bundleRevision: revision,
      referenceDataRevision: revision,
      editions: editions.map((edition) => edition.inRevision(revision)).toList(),
    );
    await db.close();
    return file;
  }

  PersistentLibrary appOf(
    int revision,
    File bundle, {
    DownloadedFiles downloads = const NoDownloadedFiles(),
  }) => PersistentLibrary(
    directory: directory,
    bundleRevision: revision,
    copyBundle: (copy) async => await bundle.copy(copy.path),
    downloads: downloads,
  );

  LibraryWriter writer() => LibraryWriter(library.path, onCommit: () {});

  Future<void> installCarminaAltera({int revision = 1, String? zipSha256}) => writer().install(
    [
      WorkEdition(
        workId: carminaAltera,
        urn: editionOfCarminaAltera.urn,
        zipSha256: zipSha256,
        revision: revision,
      ),
    ],
    filesOfCarminaAlteraByFictor,
    canonicalAuthorIds: const {},
  );

  Future<T> inTheLibrary<T>(Future<T> Function(AppDb db) read) async {
    final db = AppDb(
      executor: NativeDatabase(library, setup: util.setUpLibraryConnection),
      populateFromCsv: false,
    );
    try {
      return await read(db);
    } finally {
      await db.close();
    }
  }

  void changeTheLibrary(void Function(Database library) change) {
    final connection = sqlite3.open(library.path);
    change(connection);
    connection.close();
  }

  Future<Map<String, int>> revisions() => inTheLibrary((db) async {
    final editions = await db.select(db.installedEditions).get();
    final versions = await db.select(db.libraryVersions).getSingle();
    return {
      ...Map.fromEntries(editions.map((edition) => MapEntry(edition.workId, edition.revision))),
      'bundle': versions.bundleRevision,
      'reference data': versions.referenceDataRevision,
    };
  });

  Future<Map<String, List<String>>> rowsOfAFullBuildFrom(util.CsvSource files) async {
    final fullBuild = await openPopulated(files);
    addTearDown(fullBuild.close);
    return await rowsByTable(fullBuild);
  }

  List<String> filesInTheDirectory() => directory
      .listSync()
      .whereType<File>()
      .map((file) => p.basename(file.path))
      .where((name) => !name.startsWith('library.db-') && !name.endsWith('.lock'))
      .toList();

  /// Leaves [journal] with the last change of a dead session.
  void dieAfter(void Function(Database library) change, {required File journal}) {
    final session = sqlite3.open(library.path)..execute('PRAGMA journal_mode = WAL');
    change(session);
    // A session that ends well takes its journal along
    final copy = File('${library.path}-wal').copySync('${library.path}.journal');
    session.close();
    copy.renameSync(journal.path);
  }

  test('a first launch installs the bundled library, over the journal of a deleted one', () async {
    final app = appOf(1, await bundle(1));
    await app.prepare();
    dieAfter(
      (library) => library.execute('DELETE FROM AuthorAbbreviations'),
      journal: File('${library.path}-wal'),
    );
    library.deleteSync();

    await app.prepare();

    expect(
      await inTheLibrary(rowsByTable),
      await rowsOfAFullBuildFrom(ReferenceFilesAnd(filesOfCarminaPrima)),
    );
    expect(filesInTheDirectory(), ['library.db']);
  });

  test("another instance's library opens only after the end of that instance", () async {
    final program = File(p.join(directory.path, 'other_instance.dart'))
      ..writeAsStringSync(_otherInstance);
    final dart = p.join(Platform.environment['FLUTTER_ROOT']!, 'bin/cache/dart-sdk/bin/dart');
    final otherInstance = await Process.start(dart, [
      program.path,
      p.join(directory.path, 'library.lock'),
    ]);
    addTearDown(otherInstance.kill);
    await otherInstance.stdout.first;
    final app = appOf(1, await bundle(1));

    await expectLater(app.prepare(), throwsA(isA<FileSystemException>()));
    expect(library.existsSync(), isFalse);

    await otherInstance.stdin.close();
    await otherInstance.exitCode;
    await app.prepare();

    expect(library.existsSync(), isTrue);
  });

  group('a version of the app with the same schema', () {
    setUp(() async {
      await appOf(
        1,
        await bundle(1, files: EarlierReferenceFilesAnd(filesOfCarminaPrima)),
      ).prepare();
      await installCarminaAltera();
    });

    test('keeps the library at its launch, and then takes the newer data', () async {
      final app = appOf(5, await bundle(5));

      await app.prepare();

      expect((await revisions())['bundle'], 1);

      await app.takeTheBundle(writer());

      expect(await revisions(), {
        carminaPrima: 5,
        carminaAltera: 1,
        'bundle': 5,
        'reference data': 5,
      });
      expect(
        await inTheLibrary(rowsByTable),
        await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()),
      );
      expect(filesInTheDirectory(), ['library.db']);
    });

    test('takes the newer data after its launch, and its open providers read again', () async {
      await AppConfig.instance.load();
      final app = appOf(5, await bundle(5));
      final container = ProviderContainer.test(
        retry: neverRetry,
        overrides: [
          libraryFileProvider.overrideWith((_) => app.prepare()),
          persistentLibraryProvider.overrideWith((_) async => app),
        ],
      );
      final update = Completer<void>();
      container.listen(libraryCommitsProvider, (_, _) => update.complete());

      await container.read(dbProvider.future);
      await update.future;

      final db = await container.read(dbProvider.future);
      final versions = await db.select(db.libraryVersions).getSingle();
      expect(versions.bundleRevision, 5);
    });

    test('takes a bundle once', () async {
      final newerBundle = await bundle(5);
      await appOf(5, newerBundle).takeTheBundle(writer());
      newerBundle.deleteSync();

      await expectLater(appOf(5, newerBundle).takeTheBundle(writer()), completes);
      await expectLater(appOf(4, newerBundle).takeTheBundle(writer()), completes);
    });

    test('tries again after a failure', () async {
      final newerBundle = await bundle(5);
      await expectLater(
        appOf(5, File('${newerBundle.path}.missing')).takeTheBundle(writer()),
        throwsException,
      );

      await appOf(5, newerBundle).takeTheBundle(writer());

      expect((await revisions())['bundle'], 5);
    });
  });

  group('a version of the app with another derivation', () {
    setUp(() async {
      await appOf(1, await bundle(1)).prepare();
    });

    test('brings a work out of the earlier library, without its files', () async {
      await installCarminaAltera();
      changeTheLibrary(
        (library) => library
          ..execute('DROP TABLE ScopedLookupLemmas')
          ..execute('UPDATE LibraryVersions SET derivationVersion = 0'),
      );

      await appOf(5, await bundle(5)).prepare();

      expect(await revisions(), {
        carminaPrima: 5,
        carminaAltera: 1,
        'bundle': 5,
        'reference data': 5,
      });
      expect(
        await inTheLibrary(rowsByTable),
        await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()),
      );
      expect(filesInTheDirectory(), ['library.db']);
    });

    test('keeps a work under the id of its earlier edition', () async {
      await installCarminaAltera();
      changeTheLibrary(_deriveOtherwise);

      await appOf(
        5,
        await bundle(
          5,
          editions: const [anotherEditionOfCarminaAltera],
          files: ReferenceFilesAnd(filesOfCarminaAlteraInAnotherEdition),
        ),
      ).prepare();

      final laterId = anotherEditionOfCarminaAltera.workId;
      final works = await inTheLibrary(
        (db) => Future.wait(
          [carminaAltera, laterId].map(
            (id) => db.libraryDrift.getLibraryWorkDetails(idOfAnyEdition: id).getSingle(),
          ),
        ),
      );
      expect(works.map((work) => (work.id, work.permanentId)).toSet(), {(laterId, carminaAltera)});
    });

    test('brings a later text about an author, beside an unchanged work', () async {
      changeTheLibrary(
        (library) => library
          ..execute("UPDATE Authors SET about = 'A poet with a later text.'")
          ..execute('UPDATE InstalledEditions SET revision = 7'),
      );
      changeTheLibrary(_deriveOtherwise);

      await appOf(5, await bundle(5)).prepare();

      expect((await revisions())[carminaPrima], 7);
      final authors = await inTheLibrary((db) => db.select(db.authors).get());
      expect(authors.map((author) => author.about), ['A poet with a later text.']);
    });

    test('brings later reference data out of the earlier library', () async {
      changeTheLibrary(
        (library) => library.execute('UPDATE LibraryVersions SET referenceDataRevision = 7'),
      );
      changeTheLibrary(_deriveOtherwise);

      await appOf(
        5,
        await bundle(5, files: EarlierReferenceFilesAnd(filesOfCarminaPrima)),
      ).prepare();

      expect((await revisions())['reference data'], 7);
      expect(
        await inTheLibrary(rowsByTable),
        await rowsOfAFullBuildFrom(ReferenceFilesAnd(filesOfCarminaPrima)),
      );
    });

    test('keeps the text of its bundle over another one of the same revision', () async {
      changeTheLibrary(
        (library) => library
          ..execute("UPDATE WorkContents SET sourceReference = 'earlier format' WHERE idx = 0")
          ..execute('UPDATE InstalledEditions SET revision = 5'),
      );
      changeTheLibrary(_deriveOtherwise);

      await appOf(5, await bundle(5)).prepare();

      expect(
        await inTheLibrary(rowsByTable),
        await rowsOfAFullBuildFrom(ReferenceFilesAnd(filesOfCarminaPrima)),
      );
    });

    test('keeps a removed work away', () async {
      await writer().remove(carminaPrima);
      changeTheLibrary(_deriveOtherwise);

      await appOf(5, await bundle(5)).prepare();

      expect(await revisions(), {'bundle': 5, 'reference data': 5});
      final removed = await inTheLibrary((db) => db.select(db.removedWorks).get());
      expect(removed.map((work) => work.workUrn), [editionOfCarminaPrima.workUrn]);
    });
  });

  group('a version of the app with another import', () {
    setUp(() async {
      await appOf(1, await bundle(1)).prepare();
    });

    test('brings a downloaded work into the new library', () async {
      await installCarminaAltera();
      changeTheLibrary(_takeIsNumberWordAway);

      await appOf(5, await bundle(5), downloads: const _FilesOfCarminaAltera()).prepare();

      expect(await revisions(), {
        carminaPrima: 5,
        carminaAltera: 1,
        'bundle': 5,
        'reference data': 5,
      });
      expect(
        await inTheLibrary(rowsByTable),
        await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()),
      );
      expect(filesInTheDirectory(), ['library.db']);
    });

    test('has a new work of its bundle under its id', () async {
      changeTheLibrary(_takeIsNumberWordAway);
      final newBundle = await bundle(
        5,
        editions: const [editionOfCarminaPrima, editionOfCarminaAltera],
        files: ReferenceFilesAnd(const TwoWorksCsvFiles()),
      );

      await appOf(5, newBundle).prepare();

      final work = await inTheLibrary(
        (db) => db.libraryDrift.getLibraryWorkDetails(idOfAnyEdition: carminaAltera).getSingle(),
      );
      expect(work.name, 'Carmina Altera');
    });

    test('replaces a library whose rows alone are of another version', () async {
      changeTheLibrary(
        (library) => library.execute('UPDATE LibraryVersions SET importVersion = 0'),
      );

      await appOf(5, await bundle(5)).prepare();

      expect((await revisions())['bundle'], 5);
    });

    test('brings the last change out of a journal', () async {
      await installCarminaAltera();
      changeTheLibrary(_takeIsNumberWordAway);
      final beforeTheChange = library.readAsBytesSync();
      dieAfter(
        (library) => library.execute(
          "INSERT INTO RemovedWorks VALUES ( 'urn:cts:latinLit:fict0001.fict003' )",
        ),
        journal: File('${library.path}-wal'),
      );
      library.writeAsBytesSync(beforeTheChange);

      await appOf(5, await bundle(5), downloads: const _FilesOfCarminaAltera()).prepare();

      final removed = await inTheLibrary((db) => db.select(db.removedWorks).get());
      expect(removed.map((work) => work.workUrn), ['urn:cts:latinLit:fict0001.fict003']);
    });

    test('brings later reference data from its files', () async {
      final earlierBundle = await bundle(5, files: EarlierReferenceFilesAnd(filesOfCarminaPrima));
      changeTheLibrary(
        (library) => library
          ..execute("UPDATE DictionaryEntries SET inflection = 'of an earlier import'")
          ..execute('UPDATE LibraryVersions SET referenceDataRevision = 7, importVersion = 0'),
      );

      await appOf(5, earlierBundle, downloads: const _FilesOfCarminaAltera()).prepare();

      expect(await revisions(), {carminaPrima: 5, 'bundle': 5, 'reference data': 7});
      expect(
        await inTheLibrary(rowsByTable),
        await rowsOfAFullBuildFrom(ReferenceFilesAnd(filesOfCarminaPrima)),
      );
    });

    test(
      'needs no files for a text that the bundle has too, and can still take its later author',
      () async {
        await installCarminaAltera(revision: 7, zipSha256: _zipSha256);
        changeTheLibrary(_takeIsNumberWordAway);
        const sameEdition = WorkEdition(
          workId: carminaAltera,
          urn: 'urn:cts:latinLit:fict0001.fict002.invented-lat1',
          zipSha256: _zipSha256,
          revision: 5,
        );
        final bundleWithBoth = await bundle(
          5,
          editions: const [editionOfCarminaPrima, sameEdition],
          files: ReferenceFilesAnd(const TwoWorksCsvFiles()),
        );

        await appOf(5, bundleWithBoth).prepare();

        expect(await revisions(), {
          carminaPrima: 5,
          carminaAltera: 5,
          'bundle': 5,
          'reference data': 5,
        });

        final laterRelease = await bundle(
          7,
          editions: const [editionOfCarminaPrima, sameEdition],
          files: ReferenceFilesAnd(const TwoWorksCsvFiles()),
        );
        sqlite3.open(laterRelease.path)
          ..execute("UPDATE Authors SET about = 'A poet with a later text.'")
          ..close();
        await writer().takeRelease(laterRelease);

        final authors = await inTheLibrary((db) => db.select(db.authors).get());
        expect(authors.map((author) => author.about), ['A poet with a later text.']);
      },
    );

    test("leaves the library in its place without a work's files, until they are there", () async {
      await installCarminaAltera();
      await writer().remove(carminaPrima);
      changeTheLibrary(
        (library) =>
            library..execute("UPDATE sqlite_stat1 SET stat = '1 1 1' WHERE tbl = 'WorkContents'"),
      );
      changeTheLibrary(_takeIsNumberWordAway);
      final before = library.readAsBytesSync();
      final newerBundle = await bundle(5);

      await expectLater(
        appOf(5, newerBundle).prepare(),
        throwsA(
          isA<MissingFilesException>().having(
            (exception) => '$exception',
            'the message',
            contains(editionOfCarminaAltera.urn),
          ),
        ),
      );

      expect(library.readAsBytesSync(), before);
      expect(filesInTheDirectory(), ['library.db']);

      await appOf(5, newerBundle, downloads: const _FilesOfCarminaAltera()).prepare();

      expect((await revisions()).keys, [carminaAltera, 'bundle', 'reference data']);
    });

    test('leaves the library in its place rather than lose a work', () async {
      await installCarminaAltera();
      changeTheLibrary(_takeIsNumberWordAway);
      final before = library.readAsBytesSync();

      await expectLater(
        appOf(5, await bundle(5), downloads: const _NoWorkAtAll()).prepare(),
        throwsA(isA<DbIntegrityError>()),
      );

      expect(library.readAsBytesSync(), before);
      expect(filesInTheDirectory(), ['library.db']);
    });

    test('leaves the library in its place while another connection has it open', () async {
      changeTheLibrary(_takeIsNumberWordAway);
      final otherConnection = sqlite3.open(library.path);
      addTearDown(otherConnection.close);
      otherConnection
        ..execute('PRAGMA journal_mode = WAL')
        ..select('SELECT id FROM Works');
      final newerBundle = await bundle(5);

      await expectLater(appOf(5, newerBundle).prepare(), throwsA(anything));

      expect(
        otherConnection.select('SELECT bundleRevision FROM LibraryVersions').single.values,
        [1],
      );

      otherConnection.close();
      await appOf(5, newerBundle).prepare();

      expect((await revisions())['bundle'], 5);
    });

    test('starts again after an interrupted try', () async {
      await installCarminaAltera();
      changeTheLibrary(_takeIsNumberWordAway);
      final newerBundle = await bundle(5);
      newerBundle.copySync(p.join(directory.path, 'new-library.db'));
      library
        ..copySync(p.join(directory.path, 'new-library.db-wal'))
        ..copySync(p.join(directory.path, 'release.db'));

      await appOf(5, newerBundle, downloads: const _FilesOfCarminaAltera()).prepare();

      expect(
        await inTheLibrary(rowsByTable),
        await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()),
      );
      expect(filesInTheDirectory(), ['library.db']);
    });
  });
}
