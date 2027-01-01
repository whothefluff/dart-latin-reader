import 'dart:convert';

import 'package:drift/drift.dart';

import '../../external/database.dart';
import '../../external/db_oracle.dart';
import '../../external/db_util.dart' show CsvSource;
import '../../external/file_util.dart';
import '../../external/populated_works.dart';
import '../../external/value_util.dart';
import 'library.drift.dart';
import 'proper_noun_state.dart';
import 'semivowel_orthography.dart';
import 'subdivision_type.dart';
import 'work_edition.dart';

/// Returns the ids of the works in the files of [csvSource].
Future<List<String>> workIdsIn(CsvSource csvSource) => _idsIn(csvSource, 'works.csv');

/// Returns the ids of the authors in the files of [csvSource].
Future<List<String>> authorIdsIn(CsvSource csvSource) => _idsIn(csvSource, 'authors.csv');

Future<List<String>> _idsIn(CsvSource csvSource, String fileName) async {
  final csvData = await csvSource.loadString(fileName);
  final rows = const CsvParser.withEveryCellAsText().convert(csvData);
  return rows.skip(1).map((row) => row[0].toString()).toList();
}

// Type not important
// ignore: specify_nonobvious_property_types
final operations = [
  (
    id: 'Authors',
    delete: (AppDb db) async {
      await db.delete(db.authors).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('authors.csv');
      final rows = const CsvParser.withNumbersAndBooleansTyped().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.authors,
          rows
              .skip(1)
              .map(
                (row) => AuthorsCompanion(
                  id: Value(row[0].toString()),
                  name: Value(row[1].toString()),
                  about: Value(row[2].toString()),
                  image: Value(base64Decode(row[3].toString())),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
  (
    id: 'AuthorAbbreviations',
    delete: (AppDb db) async {
      await db.delete(db.authorAbbreviations).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('author_abbreviations.csv');
      final rows = const CsvParser.withNumbersAndBooleansTyped().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.authorAbbreviations,
          rows
              .skip(1)
              .map(
                (row) => AuthorAbbreviationsCompanion(
                  authorId: Value(row[0].toString()),
                  id: Value(row[1] as int),
                  val: Value(row[2].toString()),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
  (
    id: 'Works',
    delete: (AppDb db) async {
      await db.delete(db.works).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('works.csv');
      final rows = const CsvParser.withNumbersAndBooleansTyped().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.works,
          rows
              .skip(1)
              .map(
                (row) => WorksCompanion(
                  id: Value(row[0].toString()),
                  name: Value(row[1].toString()),
                  about: Value(row[2].toString()),
                  uvLowercase: Value(SemivowelForm.fromIndicator(row[3].toString())),
                  uvCapitals: Value(SemivowelForm.fromIndicator(row[4].toString())),
                  ijLowercase: Value(SemivowelForm.fromIndicator(row[5].toString())),
                  ijCapitals: Value(SemivowelForm.fromIndicator(row[6].toString())),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
  (
    id: 'WorkAbbreviations',
    delete: (AppDb db) async {
      await db.delete(db.workAbbreviations).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('work_abbreviations.csv');
      final rows = const CsvParser.withNumbersAndBooleansTyped().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.workAbbreviations,
          rows
              .skip(1)
              .map(
                (row) => WorkAbbreviationsCompanion(
                  workId: Value(row[0].toString()),
                  id: Value(row[1] as int),
                  val: Value(row[2].toString()),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
  (
    id: 'WorkContents',
    delete: (AppDb db) async {
      await db.delete(db.workContents).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('work_contents.csv');
      final slices = const CsvParser.withEveryCellAsText().slicesUnderTheHeader(csvData);
      await for (final rows in slices) {
        await db.batch(
          (b) => b.insertAll(
            db.workContents,
            rows.map(
              (row) => WorkContentsCompanion(
                workId: Value(row[0].toString()),
                idx: Value(int.parse(row[1].toString())),
                word: Value(row[2].toString()),
                sourceReference: Value(row[3].toString()),
                properNounState: row[4].toString().isEmpty
                    ? const Value.absent()
                    : Value(ProperNounState.fromCode(int.parse(row[4].toString()))),
                tokenType: Value(int.parse(row[5].toString())),
                sentenceIdx: Value(int.parse(row[6].toString())),
                wordIdx: intValue(row[7].toString()),
                enclitic: stringValue(row[8].toString()),
                expansion: stringValue(row[9].toString()),
                ictusBitMask: Value(int.parse(row[10].toString())),
                italicBitMask: Value(int.parse(row[11].toString())),
                boldBitMask: Value(int.parse(row[12].toString())),
                overlineBitMask: Value(int.parse(row[13].toString())),
                boxBitMask: Value(int.parse(row[14].toString())),
                numeralValue: intValue(row[15].toString()),
                macronizedWord: const Value(''), // easier error tracking
                uncertaintyBitMask: const Value(-1), // fully uncertain until staging
              ),
            ),
            mode: InsertMode.insertOrRollback,
          ),
        );
      }
    },
  ),
  (
    id: 'WorkContentSubdivisions',
    delete: (AppDb db) async {
      await db.delete(db.workContentSubdivisions).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('work_content_subdivisions.csv');
      final slices = const CsvParser.withEveryCellAsText().slicesUnderTheHeader(csvData);
      await for (final rows in slices) {
        await db.batch(
          (b) => b.insertAll(
            db.workContentSubdivisions,
            rows.map(
              (row) => WorkContentSubdivisionsCompanion(
                workId: Value(row[0].toString()),
                node: Value(row[1].toString()),
                typ: Value(SubdivisionType.fromCode(row[2].toString())),
                cnt: Value(int.parse(row[3].toString())),
                name: Value(row[4].toString()),
                parent: stringValue(row[5].toString()),
                fromIndex: Value(int.parse(row[6].toString())),
                toIndex: Value(int.parse(row[7].toString())),
                editionLabel: stringValue(row[8].toString()),
              ),
            ),
            mode: InsertMode.insertOrRollback,
          ),
        );
      }
    },
  ),
  (
    id: 'ResolveTitles',
    delete: (_) async {},
    insert: (AppDb db, List<String> workIds) async {
      // TITL subdivisions are leaves that hold nothing but their title's tokens
      await db.customStatement(
        '''
      UPDATE WorkContents
        SET isTitle = TRUE
        FROM WorkContentSubdivisions AS Titles
        WHERE Titles.workId IN ( $populatedWorkIds )
              AND Titles.typ = 'TITL'
              AND WorkContents.workId = Titles.workId
              AND WorkContents.idx BETWEEN Titles.fromIndex AND Titles.toIndex
    ''',
        [jsonEncode(workIds)],
      );
    },
  ),
  (
    id: 'WorkContentSupplementary',
    delete: (AppDb db) async {
      await db.delete(db.workContentSupplementary).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('work_content_supplementary.csv');
      final rows = const CsvParser.withEveryCellAsText().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.workContentSupplementary,
          rows
              .skip(1)
              .map(
                (row) => WorkContentSupplementaryCompanion(
                  workId: Value(row[0].toString()),
                  typ: Value(row[1].toString()),
                  cnt: Value(int.parse(row[2].toString())),
                  fromIndex: Value(int.parse(row[3].toString())),
                  toIndex: Value(int.parse(row[4].toString())),
                  val: Value(row[5].toString()),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
  (
    id: 'WorkContentRomanDays',
    delete: (AppDb db) async {
      await db.delete(db.workContentRomanDays).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('work_content_roman_days.csv');
      final rows = const CsvParser.withEveryCellAsText().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.workContentRomanDays,
          rows
              .skip(1)
              .map(
                (row) => WorkContentRomanDaysCompanion(
                  workId: Value(row[0].toString()),
                  fromIndex: Value(int.parse(row[1].toString())),
                  toIndex: Value(int.parse(row[2].toString())),
                  position: Value(int.parse(row[3].toString())),
                  reference: Value(row[4].toString()),
                  referenceMonth: intValue(row[5].toString()),
                  offsetDays: Value(int.parse(row[6].toString())),
                  month: intValue(row[7].toString()),
                  dayOfMonth: intValue(row[8].toString()),
                  isApproximate: Value(bool.parse(row[9].toString(), caseSensitive: false)),
                  isAnAlternative: Value(bool.parse(row[10].toString(), caseSensitive: false)),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
  (
    id: 'UnambiguousMacronizations',
    delete: (AppDb db) async {
      await db.delete(db.unambiguousMacronizations).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('unambiguous_macronizations.csv');
      final rows = const CsvParser.withNumbersAndBooleansTyped().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.unambiguousMacronizations,
          rows
              .skip(1)
              .map(
                (row) => UnambiguousMacronizationsCompanion(
                  word: Value(row[0].toString()),
                  macronizedWord: Value(row[1].toString()),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
  (
    id: 'WorkMacronizations',
    delete: (AppDb db) async {
      await db.delete(db.workMacronizations).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('work_macronizations.csv');
      final slices = const CsvParser.withNumbersAndBooleansTyped().slicesUnderTheHeader(csvData);
      await for (final rows in slices) {
        await db.batch(
          (b) => b.insertAll(
            db.workMacronizations,
            rows.map(
              (row) => WorkMacronizationsCompanion(
                workId: Value(row[0].toString()),
                idx: Value(row[1] as int),
                macronizedWord: Value(row[2].toString()),
                uncertaintyBitMask: Value(row[3] as int),
              ),
            ),
            mode: InsertMode.insertOrRollback,
          ),
        );
      }
    },
  ),
  (
    id: 'ResolveMacronizations',
    delete: (_) async {},
    insert: (AppDb db, List<String> workIds) async {
      await db.customStatement(
        '''
      -- permanent regression tripwire: rows where table and oracle disagree
      UPDATE WorkContents
        SET macronizedWord = r_m.finalMacronizedWord,
            uncertaintyBitMask = r_m.uncertaintyBitMask
        FROM "library.staging.ResolvedMacronizations" r_m
        WHERE r_m.workId IN ( $populatedWorkIds )
              AND WorkContents.workId = r_m.workId
              AND WorkContents.idx = r_m.idx
    ''',
        [jsonEncode(workIds)],
      );
    },
  ),
  (
    id: 'AuthorsAndWorks',
    delete: (AppDb db) async {
      await db.delete(db.authorsAndWorks).go();
    },
    insert: (AppDb db, List<String> _) async {
      final csvData = await db.csvSource.loadString('authors_and_works.csv');
      final rows = const CsvParser.withNumbersAndBooleansTyped().convert(csvData);
      await db.batch(
        (b) => b.insertAll(
          db.authorsAndWorks,
          rows
              .skip(1)
              .map(
                (row) => AuthorsAndWorksCompanion(
                  authorId: Value(row[0].toString()),
                  workId: Value(row[1].toString()),
                ),
              ),
          mode: InsertMode.insertOrRollback,
        ),
      );
    },
  ),
];

/// Deletes the authors with an id in [authorIds], and leaves their works.
Future<void> deleteAuthors(AppDb db, List<String> authorIds) async {
  await (db.delete(
    db.authorAbbreviations,
  )..where((abbreviation) => abbreviation.authorId.isInValues(authorIds))).go();
  await (db.delete(db.authors)..where((author) => author.id.isInValues(authorIds))).go();
}

/// Rows of `Authors` and of `AuthorAbbreviations`.
typedef AuthorRows = ({List<Author> authors, List<AuthorAbbreviation> abbreviations});

/// Returns the rows of the present authors in [authorIds].
Future<AuthorRows> readAuthors(AppDb db, List<String> authorIds) async => (
  authors: await (db.select(
    db.authors,
  )..where((author) => author.id.isInValues(authorIds))).get(),
  abbreviations: await (db.select(
    db.authorAbbreviations,
  )..where((abbreviation) => abbreviation.authorId.isInValues(authorIds))).get(),
);

/// Replaces the rows of the authors in [authorIds] with those in [rows].
Future<void> replaceAuthors(AppDb db, List<String> authorIds, AuthorRows rows) async {
  await deleteAuthors(db, authorIds);
  await db.batch(
    (b) => b
      ..insertAll(db.authors, rows.authors.where((author) => authorIds.contains(author.id)))
      ..insertAll(
        db.authorAbbreviations,
        rows.abbreviations.where((abbreviation) => authorIds.contains(abbreviation.authorId)),
      ),
  );
}

/// Deletes the authors without an installed work.
Future<void> deleteAuthorsWithoutAWork(AppDb db) async {
  await db.customStatement('''
    DELETE FROM AuthorAbbreviations
        WHERE authorId NOT IN ( SELECT authorId FROM AuthorsAndWorks )
  ''');
  await db.customStatement('''
    DELETE FROM Authors
        WHERE id NOT IN ( SELECT authorId FROM AuthorsAndWorks )
  ''');
}

/// Records [editions] beside their works, and none of those works as removed any more.
Future<void> recordEditions(AppDb db, List<WorkEdition> editions) async {
  await db.batch(
    (b) => b
      ..insertAll(
        db.installedEditions,
        editions.map(
          (edition) => InstalledEditionsCompanion(
            workId: Value(edition.workId),
            workUrn: Value(edition.workUrn),
            editionUrn: Value(edition.urn),
            zipSha256: Value(edition.zipSha256),
            revision: Value(edition.revision),
          ),
        ),
        mode: InsertMode.insertOrRollback,
      )
      ..deleteWhere(
        db.removedWorks,
        (removed) => removed.workUrn.isIn(editions.map((edition) => edition.workUrn)),
      ),
  );
  await recordEditionIds(db);
}

/// Records the ids of the installed editions, each after the earlier ones of its work.
Future<void> recordEditionIds(AppDb db) => db.customStatement('''
    INSERT OR IGNORE INTO main.EditionIds( id, workUrn )
        SELECT workId, workUrn
            FROM main.InstalledEditions
  ''');

/// Records that the user removed the work with the id [workId].
Future<void> recordRemoval(AppDb db, String workId) => db.customStatement(
  '''
    INSERT INTO RemovedWorks( workUrn )
        SELECT workUrn
            FROM InstalledEditions
            WHERE workId = UNHEX( ?, '-' )
  ''',
  [workId],
);

/// Returns the tables with the texts of the works, each before the ones that point at it.
List<TableInfo<Table, Object?>> textTablesOf(AppDb db) => [
  db.works,
  db.workAbbreviations,
  db.workContents,
  db.workContentSubdivisions,
  db.workContentSupplementary,
  db.workContentRomanDays,
  db.authorsAndWorks,
];

/// Deletes the macronizations that `ResolveMacronizations` has read already.
Future<void> emptyStagingTables(AppDb db) async {
  await db.delete(db.unambiguousMacronizations).go();
  await db.delete(db.workMacronizations).go();
}

const List<DbOracle> oracles = [];
