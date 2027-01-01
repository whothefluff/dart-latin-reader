import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/work_edition.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/library_changes.dart';

import 'two_works_fixture.dart';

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

  Future<void> installCarminaPrima() async {
    files.work = filesOfCarminaPrima;
    await installWorks(db, [editionOfCarminaPrima]);
  }

  Future<void> installCarminaAltera() async {
    files.work = filesOfCarminaAlteraByFictor;
    await installWorks(db, [editionOfCarminaAltera]);
  }

  Future<void> install(WorkEdition edition, util.CsvSource work) async {
    files.work = work;
    await installWorks(db, [edition]);
  }

  Future<List<String>> urnsOfRemovedWorks() async {
    final removed = await db.select(db.removedWorks).get();
    return removed.map((work) => work.workUrn).toList();
  }

  Future<Map<String, List<String>>> rowsOfAFullBuildFrom(util.CsvSource csvSource) async {
    final fullBuild = await openPopulated(csvSource);
    addTearDown(fullBuild.close);
    return await rowsByTable(fullBuild);
  }

  group('installWorks', () {
    test('gives the rows of the full build, in the order of the aggregate', () async {
      await installCarminaPrima();
      await installCarminaAltera();

      expect(await rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });

    test('gives the rows of the full build, in the opposite order', () async {
      await installCarminaAltera();
      await installCarminaPrima();

      expect(await rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });

    test('records the edition of each work', () async {
      await installCarminaPrima();
      await installCarminaAltera();

      final editions = await db.select(db.installedEditions).get();
      expect(editions.map((edition) => (edition.workId, edition.workUrn, edition.editionUrn)), [
        (carminaPrima, 'urn:cts:latinLit:fict0001.fict001', editionOfCarminaPrima.urn),
        (carminaAltera, 'urn:cts:latinLit:fict0001.fict002', editionOfCarminaAltera.urn),
      ]);
    });

    test('keeps a work under the id of every edition', () async {
      await installCarminaAltera();
      await removeWork(db, carminaAltera);
      files.work = filesOfCarminaAlteraInAnotherEdition;
      await installWorks(db, [anotherEditionOfCarminaAltera]);

      final works = await Future.wait(
        [carminaAltera, anotherEditionOfCarminaAltera.workId].map(
          (id) => db.libraryDrift.getLibraryWorkDetails(idOfAnyEdition: id).getSingle(),
        ),
      );
      expect(works.map((work) => work.id).toSet(), {anotherEditionOfCarminaAltera.workId});
      expect(works.map((work) => work.permanentId).toSet(), {carminaAltera});
    });

    test('gives an author the rows of his latest work, installed last', () async {
      await install(editionOfCarminaPrima.inRevision(2), filesOfCarminaPrima);
      await install(
        editionOfCarminaAltera.inRevision(5),
        const FilesWithALaterFictor(filesOfCarminaAlteraByFictor),
      );

      await expectALaterFictor(db);
    });

    test('gives an author the rows of his latest work, installed first', () async {
      await install(
        editionOfCarminaPrima.inRevision(5),
        const FilesWithALaterFictor(filesOfCarminaPrima),
      );
      await install(editionOfCarminaAltera.inRevision(2), filesOfCarminaAlteraByFictor);

      await expectALaterFictor(db);
    });

    test('leaves the library whole after a failure', () async {
      await installCarminaPrima();
      final before = await rowsByTable(db);

      await expectLater(installCarminaPrima(), throwsException);

      expect(await rowsByTable(db), before);
    });

    test('takes no files of another work', () async {
      final before = await rowsByTable(db);
      files.work = filesOfCarminaAlteraByFictor;

      await expectLater(installWorks(db, [editionOfCarminaPrima]), throwsStateError);

      expect(await rowsByTable(db), before);
    });
  });

  group('removeWork', () {
    setUp(() async {
      await installCarminaPrima();
      await installCarminaAltera();
    });

    test('leaves the rows of a full build without the first work', () async {
      await removeWork(db, carminaPrima);

      final fullBuild = await rowsOfAFullBuildFrom(ReferenceFilesAnd(filesOfCarminaAlteraByFictor));
      expect((await rowsByTable(db)).withoutLemmaCounts, fullBuild.withoutLemmaCounts);
    });

    test('leaves the rows of a full build without the second work', () async {
      await removeWork(db, carminaAltera);

      final fullBuild = await rowsOfAFullBuildFrom(ReferenceFilesAnd(filesOfCarminaPrima));
      expect((await rowsByTable(db)).withoutLemmaCounts, fullBuild.withoutLemmaCounts);
    });

    test('leaves the rows of a library without works after the last one', () async {
      await removeWork(db, carminaPrima);
      await removeWork(db, carminaAltera);

      final fullBuild = await rowsOfAFullBuildFrom(ReferenceFilesAnd(null));
      expect((await rowsByTable(db)).withoutLemmaCounts, fullBuild.withoutLemmaCounts);
    });

    test('records the work, until its next install', () async {
      expect(await urnsOfRemovedWorks(), isEmpty);

      await removeWork(db, carminaPrima);

      expect(await urnsOfRemovedWorks(), [editionOfCarminaPrima.workUrn]);

      await installCarminaPrima();

      expect(await urnsOfRemovedWorks(), isEmpty);
    });

    test('leaves the lemma counts of every work', () async {
      final before = await rowsByTable(db);

      await removeWork(db, carminaPrima);

      expect((await rowsByTable(db))['ScopedLemmaFreq'], before['ScopedLemmaFreq']);
    });

    test('makes room for new lemma counts of the same work', () async {
      await removeWork(db, carminaPrima);
      await db.customStatement(
        'UPDATE ScopedLemmaFreq SET possibleOccurrences = possibleOccurrences + 1 '
        "WHERE workId = UNHEX( '$carminaPrima', '-' )",
      );

      await installCarminaPrima();

      expect(await rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });

    test('makes room for the same work again', () async {
      await removeWork(db, carminaPrima);
      await installCarminaPrima();

      expect(await rowsByTable(db), await rowsOfAFullBuildFrom(const TwoWorksCsvFiles()));
    });
  });

  test('a full build, with the macronizations of its import, takes both changes too', () async {
    final filesOfTheFullBuild = ReferenceFilesAnd(const TwoWorksCsvFiles());
    final fullBuild = await openPopulated(filesOfTheFullBuild);
    addTearDown(fullBuild.close);
    final before = await rowsByTable(fullBuild);

    await removeWork(fullBuild, carminaPrima);

    final withoutTheWork = await rowsOfAFullBuildFrom(
      ReferenceFilesAnd(filesOfCarminaAlteraByFictor),
    );
    expect((await rowsByTable(fullBuild)).withoutLemmaCounts, withoutTheWork.withoutLemmaCounts);

    filesOfTheFullBuild.work = filesOfCarminaPrima;
    await installWorks(fullBuild, [editionOfCarminaPrima]);

    expect(await rowsByTable(fullBuild), before);
  });
}
