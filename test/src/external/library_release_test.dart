import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show QueryExecutor, QueryInterceptor, Variable;
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/work_edition.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/library_changes.dart';
import 'package:latin_reader/src/external/library_release.dart';
import 'package:path/path.dart' as p;

import 'two_works_fixture.dart';

/// Carmina altera with an `aura` in place of its `vel`.
class const _CorrectedFilesOfCarminaAltera() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await filesOfCarminaAlteraByFictor.loadString(fileName);
    return csvData.replaceAll(',21,vel,', ',21,aura,');
  }

  //
}

/// Carmina altera without its dates.
class const _FilesOfCarminaAlteraWithoutDates() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async => fileName == 'work_content_roman_days.csv'
      ? ''
      : await filesOfCarminaAlteraByFictor.loadString(fileName);
  //
}

/// The morphology and the dictionary with an analysis too many, of `ad`.
class _ReferenceFilesWithAnotherAdAnd(super.work) extends ReferenceFilesAnd {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await super.loadString(fileName);
    return fileName == 'morphological_details.csv'
        ? '${csvData.trimRight()}\nad,1,aurum,,False'
        : csvData;
  }

  //
}

/// The morphology and the dictionary with `vinum`, a form of neither work.
class _ReferenceFilesWithVinumAnd(super.work) extends ReferenceFilesAnd {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = (await super.loadString(fileName)).trimRight();
    return switch (fileName) {
      'morphological_details.csv' => '$csvData\nvinum,0,vinum,,False',
      'morphological_detail_inflections.csv' =>
        '$csvData\nvinum,0,0,noun,vīn,um,,neuter,singular,2nd,nominative,,,,',
      _ => csvData,
    };
  }

  //
}

/// The morphology and the dictionary with an earlier inflection of an entry.
class _ReferenceFilesWithAnotherEntryAnd(super.work) extends ReferenceFilesAnd {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await super.loadString(fileName);
    return fileName == 'dictionary_entries.csv' ? csvData.replaceAll('"a, um"', 'a') : csvData;
  }

  //
}

/// The works of each statement that deletes or counts their forms.
class _WorksOfTheCounts() extends QueryInterceptor {
  //
  final ofEachDelete = <List<Object?>>[];
  final ofEachCount = <List<Object?>>[];

  @override
  Future<void> runCustom(QueryExecutor executor, String statement, List<Object?> args) {
    if (statement.contains('DELETE FROM ScopedFormFreq')) {
      ofEachDelete.add(_worksIn(args));
    } else if (statement.contains('INSERT INTO ScopedFormFreq')) {
      ofEachCount.add(_worksIn(args));
    }
    return super.runCustom(executor, statement, args);
  }

  static List<Object?> _worksIn(List<Object?> args) => jsonDecode(args.single! as String) as List;

  //
}

const _zipSha256 = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';

typedef _Work = ({WorkEdition edition, util.CsvSource files});

const _Work _prima = (edition: editionOfCarminaPrima, files: filesOfCarminaPrima);
const _Work _altera = (edition: editionOfCarminaAltera, files: filesOfCarminaAlteraByFictor);
const _Work _correctedAltera = (
  edition: editionOfCarminaAltera,
  files: _CorrectedFilesOfCarminaAltera(),
);
const _Work _alteraWithoutDates = (
  edition: editionOfCarminaAltera,
  files: _FilesOfCarminaAlteraWithoutDates(),
);
const _Work _altera2 = (
  edition: anotherEditionOfCarminaAltera,
  files: filesOfCarminaAlteraInAnotherEdition,
);

void main() {
  late Directory directory;

  setUp(() {
    directory = Directory.systemTemp.createTempSync('latin_reader_release_');
    addTearDown(() => directory.deleteSync(recursive: true));
  });

  /// Opens a library with [works] in the order of their installs, all of the revision [revision].
  Future<AppDb> libraryWith(
    List<_Work> works, {
    required int revision,
    ReferenceFilesAnd? referenceFiles,
    File? file,
    QueryInterceptor? interceptor,
  }) async {
    final files = referenceFiles ?? ReferenceFilesAnd(null);
    final db = await openPopulated(files, file: file, interceptor: interceptor);
    await recordRevisions(
      db,
      bundleRevision: revision,
      referenceDataRevision: revision,
      editions: const [],
    );
    await works.fold(
      Future<void>.value(),
      (previous, work) => previous.then((_) async {
        files.work = work.files;
        await installWorks(db, [work.edition.inRevision(revision)]);
      }),
    );
    addTearDown(db.close);
    return db;
  }

  Future<File> release(
    List<_Work> works, {
    required int revision,
    ReferenceFilesAnd? referenceFiles,
  }) async {
    final file = File(p.join(directory.path, 'release-${directory.listSync().length}.db'));
    final db = await libraryWith(
      works,
      revision: revision,
      referenceFiles: referenceFiles,
      file: file,
    );
    await db.close();
    return file;
  }

  Future<Map<String, List<String>>> rowsWith(List<_Work> works) async =>
      await rowsByTable(await libraryWith(works, revision: 1));

  Future<Map<String, int>> revisionsIn(AppDb db) async {
    final editions = await db.select(db.installedEditions).get();
    final versions = await db.select(db.libraryVersions).getSingle();
    return {
      ...Map.fromEntries(editions.map((edition) => MapEntry(edition.workId, edition.revision))),
      'bundle': versions.bundleRevision,
      'reference data': versions.referenceDataRevision,
    };
  }

  Future<List<String>> partsOfSpeechOf(AppDb db, String form) async {
    final rows = await db
        .customSelect(
          'SELECT partOfSpeech FROM ConcordanceDetailInflections WHERE form = ?',
          variables: [Variable(form)],
        )
        .get();
    return rows.map((row) => row.read<String>('partOfSpeech')).toList();
  }

  test('gives an earlier library the rows of the full build', () async {
    final db = await libraryWith(
      [_prima, _altera],
      revision: 1,
      referenceFiles: EarlierReferenceFilesAnd(null),
    );
    expect(await rowsByTable(db), isNot(await rowsWith([_prima, _altera])));

    await takeRelease(db, await release([_prima, _altera], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima, _altera]));
    expect(await revisionsIn(db), {
      carminaPrima: 2,
      carminaAltera: 2,
      'bundle': 2,
      'reference data': 2,
    });
  });

  test('derives the rows of one work at a time', () async {
    final counts = _WorksOfTheCounts();
    final db = await libraryWith(
      [_prima, _altera],
      revision: 1,
      referenceFiles: EarlierReferenceFilesAnd(null),
      interceptor: counts,
    );
    counts.ofEachDelete.clear();
    counts.ofEachCount.clear();

    await takeRelease(db, await release([], revision: 2));

    const eachWorkAlone = [
      [carminaPrima],
      [carminaAltera],
    ];
    // The delete of the outdated editions is about no work in this release
    final deletesOfWorks = counts.ofEachDelete.where((works) => works.isNotEmpty);
    expect(deletesOfWorks, unorderedEquals(eachWorkAlone));
    expect(counts.ofEachCount, unorderedEquals(eachWorkAlone));
  });

  test('brings another analysis under the same key to a work outside of it', () async {
    final db = await libraryWith(
      [_altera],
      revision: 1,
      referenceFiles: EarlierReferenceFilesAnd(null),
    );
    expect(await partsOfSpeechOf(db, 'et'), ['adverb']);

    await takeRelease(db, await release([], revision: 2));

    expect(await partsOfSpeechOf(db, 'et'), ['conjunction']);
    expect(await rowsByTable(db), await rowsWith([_altera]));
  });

  test('takes an analysis away from a work outside of it', () async {
    final db = await libraryWith(
      [_prima],
      revision: 1,
      referenceFiles: _ReferenceFilesWithAnotherAdAnd(null),
    );
    expect(await rowsByTable(db), isNot(await rowsWith([_prima])));

    await takeRelease(db, await release([], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima]));
  });

  test('brings a form outside of every text', () async {
    final db = await libraryWith([_prima], revision: 1);

    await takeRelease(
      db,
      await release([], revision: 2, referenceFiles: _ReferenceFilesWithVinumAnd(null)),
    );

    final expected = await libraryWith(
      [_prima],
      revision: 1,
      referenceFiles: _ReferenceFilesWithVinumAnd(null),
    );
    expect(await rowsByTable(db), await rowsByTable(expected));
  });

  test('takes away a form outside of every text', () async {
    final db = await libraryWith(
      [_prima],
      revision: 1,
      referenceFiles: _ReferenceFilesWithVinumAnd(null),
    );

    await takeRelease(db, await release([], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima]));
  });

  test('brings another entry of the dictionary beside unchanged analyses', () async {
    final db = await libraryWith(
      [_prima, _altera],
      revision: 1,
      referenceFiles: _ReferenceFilesWithAnotherEntryAnd(null),
    );
    expect(await rowsByTable(db), isNot(await rowsWith([_prima, _altera])));

    await takeRelease(db, await release([], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima, _altera]));
  });

  test('takes rows away from a text', () async {
    final db = await libraryWith([_prima, _altera], revision: 1);

    await takeRelease(db, await release([_alteraWithoutDates], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima, _alteraWithoutDates]));
  });

  test('without a work leaves the way open for a later correction of its text', () async {
    final db = await libraryWith(
      [_prima, _altera],
      revision: 1,
      referenceFiles: EarlierReferenceFilesAnd(null),
    );

    // The new version of the app has one work alone, out of a revision that corrects both
    await takeRelease(db, await release([_prima], revision: 5));

    expect(await rowsByTable(db), await rowsWith([_prima, _altera]));
    expect(await revisionsIn(db), {
      carminaPrima: 5,
      carminaAltera: 1,
      'bundle': 5,
      'reference data': 5,
    });

    await takeRelease(db, await release([_correctedAltera], revision: 5));

    expect(await rowsByTable(db), await rowsWith([_prima, _correctedAltera]));
    expect((await revisionsIn(db))[carminaAltera], 5);
  });

  test('brings a new work, and none of those removed by the user', () async {
    final db = await libraryWith([_prima], revision: 1);
    await removeWork(db, carminaPrima);

    await takeRelease(db, await release([_prima, _altera], revision: 2));

    final works = await db.select(db.works).get();
    expect(works.map((work) => work.id), [carminaAltera]);
  });

  test('brings a new work of an earlier revision, with the analyses of the library', () async {
    final db = await libraryWith([_prima], revision: 5);

    await takeRelease(
      db,
      await release([_prima, _altera], revision: 2, referenceFiles: EarlierReferenceFilesAnd(null)),
    );

    expect(await rowsByTable(db), await rowsWith([_prima, _altera]));
    expect(await revisionsIn(db), {
      carminaPrima: 5,
      carminaAltera: 2,
      'bundle': 5,
      'reference data': 5,
    });
  });

  test('leaves an author with a work of a later revision without a change', () async {
    final db = await libraryWith([_prima], revision: 5);
    await db.customStatement("UPDATE Authors SET about = 'A poet with a later text.'");

    await takeRelease(db, await release([_altera], revision: 2));

    final authors = await db.select(db.authors).get();
    expect(authors.map((author) => author.about), ['A poet with a later text.']);
  });

  test('gives an author with a work of the same revision the rows of the release', () async {
    final db = await libraryWith([_prima, _altera], revision: 2);
    await db.customStatement("UPDATE Authors SET about = 'A poet with an earlier text.'");

    await takeRelease(db, await release([_prima, _altera2], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima, _altera2]));
  });

  test('puts another edition of a work in the place of its earlier one', () async {
    final db = await libraryWith([_prima, _altera], revision: 1);

    await takeRelease(db, await release([_altera2], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima, _altera2]));
  });

  test('keeps a work under the id of its earlier edition', () async {
    final db = await libraryWith([_altera], revision: 1);

    await takeRelease(db, await release([_altera2], revision: 2));

    final work = await db.libraryDrift
        .getLibraryWorkDetails(idOfAnyEdition: carminaAltera)
        .getSingle();
    expect((work.id, work.permanentId), (anotherEditionOfCarminaAltera.workId, carminaAltera));
  });

  test('takes another text of the same revision, for this format', () async {
    final db = await libraryWith([_prima, _altera], revision: 2);

    await takeRelease(db, await release([_prima, _altera2], revision: 2));

    expect(await rowsByTable(db), await rowsWith([_prima, _altera2]));
  });

  test('leaves the files of a text on record beside the same text without them', () async {
    final db = await libraryWith([_prima], revision: 2);
    await db.customStatement("UPDATE InstalledEditions SET zipSha256 = '$_zipSha256'");

    await takeRelease(db, await release([_prima], revision: 2));

    final editions = await db.select(db.installedEditions).get();
    expect(editions.map((edition) => edition.zipSha256), [_zipSha256]);
  });

  test('without a change makes no search table, shared table or statistic again', () async {
    final db = await libraryWith([_prima, _altera], revision: 1);
    await db.customStatement('DELETE FROM SearchableDictionaryEntries');
    await db.customStatement('DELETE FROM SearchableMorphDetInflections');
    await db.customStatement('DELETE FROM ConcordanceSpellingsWithSemivowels');
    await db.customStatement("UPDATE sqlite_stat1 SET stat = '1 1 1'");
    Future<List<List<Object?>>> rows() async => (await db.customSelect('''
          SELECT 'dictionary', COUNT( * ) FROM SearchableDictionaryEntries
          UNION ALL
          SELECT 'morphology', COUNT( * ) FROM SearchableMorphDetInflections
          UNION ALL
          SELECT 'spellings', COUNT( * ) FROM ConcordanceSpellingsWithSemivowels
          UNION ALL
          SELECT DISTINCT 'statistics', stat FROM sqlite_stat1
        ''').get()).map((row) => row.data.values.toList()).toList();
    final before = await rows();

    await takeRelease(db, await release([_prima, _altera], revision: 2));

    expect(await rows(), before);
    expect(await revisionsIn(db), {
      carminaPrima: 2,
      carminaAltera: 2,
      'bundle': 2,
      'reference data': 2,
    });
  });

  test('changes nothing in a library of a later revision', () async {
    final db = await libraryWith([_prima, _correctedAltera], revision: 5);
    final before = await rowsByTable(db);

    await takeRelease(
      db,
      await release([_altera], revision: 2, referenceFiles: EarlierReferenceFilesAnd(null)),
    );

    expect(await rowsByTable(db), before);
    expect((await revisionsIn(db))[carminaAltera], 5);
  });

  test('leaves the library whole after a failure', () async {
    final db = await libraryWith(
      [_prima, _altera],
      revision: 1,
      referenceFiles: EarlierReferenceFilesAnd(null),
    );
    final before = await rowsByTable(db);
    final file = await release([_correctedAltera], revision: 2);
    final damaged = await openPopulated(const TwoWorksCsvFiles(), file: file);
    await damaged.customStatement('PRAGMA foreign_keys = OFF');
    await damaged.customStatement("DELETE FROM MorphologicalDetails WHERE form = 'levis'");
    await damaged.close();

    await expectLater(takeRelease(db, file), throwsA(isA<Error>()));

    expect(await rowsByTable(db), before);
    expect((await revisionsIn(db))[carminaAltera], 1);
  });
}
