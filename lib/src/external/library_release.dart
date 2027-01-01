import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';

import '../component/concordance/db_util.dart' as conc_util;
import '../component/dictionary/db_util.dart' as dict_util;
import '../component/library/db_util.dart' as libr_util;
import '../component/morph_analysis/db_util.dart' as morp_util;
import '../component/word_frequency/db_util.dart' as freq_util;
import 'database.dart';
import 'db_oracle.dart';
import 'db_util.dart';
import 'library_changes.dart';
import 'populated_works.dart';
import 'population_operation.dart';
import 'uuid_converter.dart';

typedef _TableInfo = TableInfo<Table, Object?>;

/// Takes what is new in the database file [release] into the library, in one transaction.
///
/// A work that the user removed stays away.
Future<void> takeRelease(AppDb db, File release) =>
    // One revision of the catalogue can have a text for this format and another for an earlier one
    _take(db, release, otherTextsFrom: '>=');

/// Takes what [earlierLibrary] alone has, or has in a later revision, like [takeRelease].
Future<void> takeTheRestOf(AppDb db, File earlierLibrary) =>
    _take(db, earlierLibrary, otherTextsFrom: '>');

/// Takes what is later in [file], and other texts of a revision [otherTextsFrom] the library's.
Future<void> _take(AppDb db, File file, {required String otherTextsFrom}) async {
  // With them on, each replaced analysis would go through the tokens of the whole library
  await db.customStatement('PRAGMA foreign_keys = OFF;');
  await db.customStatement('ATTACH ? AS incoming;', [file.path]);
  try {
    await db.transaction(() async {
      final laterWorkIds = await _incomingWorkIds(db, revision: '>');
      final workIdsWithAnotherText = await _workIdsWithAnotherText(
        db,
        await _incomingWorkIds(db, revision: otherTextsFrom),
      );
      final takenWorkIds = {...laterWorkIds, ...workIdsWithAnotherText}.toList();
      await _replaceTexts(db, workIdsWithAnotherText);
      await _replaceAuthors(db, takenWorkIds);
      final (:hasOtherRows, :workIdsWithOtherAnalyses) = await _hasLaterReferenceData(db)
          ? await _replaceReferenceData(db)
          : (hasOtherRows: false, workIdsWithOtherAnalyses: const <String>[]);
      final workIds = {...workIdsWithAnotherText, ...workIdsWithOtherAnalyses}.toList();
      if (hasOtherRows || workIds.isNotEmpty) {
        await _deriveAgain(db, workIds);
        await db.customStatement('ANALYZE main;');
      }
      await _takeRevisions(db, takenWorkIds);
      await checkIntegrity(db, workIds);
      await _checkForeignKeys(db);
    });
  } finally {
    await db.customStatement('DETACH incoming;');
    await db.customStatement('PRAGMA foreign_keys = ON;');
  }
}

/// Returns the incoming works whose revision is [revision] the library's, and those new to it.
Future<List<String>> _incomingWorkIds(AppDb db, {required String revision}) =>
    _selectWorkIds(db, '''
  SELECT Incoming.workId
      FROM incoming.InstalledEditions AS Incoming
      LEFT JOIN main.InstalledEditions AS Present
          ON Present.workUrn = Incoming.workUrn
      WHERE Incoming.revision $revision COALESCE( Present.revision, 0 )
            AND Incoming.workUrn NOT IN ( SELECT workUrn FROM main.RemovedWorks )
''');

/// Returns the works in [workIds] with another row in the file than in the library.
Future<List<String>> _workIdsWithAnotherText(AppDb db, List<String> workIds) => _selectWorkIds(
  db,
  libr_util
      .textTablesOf(db)
      .expand(
        (table) =>
            [
              _rowsOnlyIn('incoming', table, than: 'main'),
              _rowsOnlyIn('main', table, than: 'incoming'),
            ].map(
              (rows) =>
                  'SELECT Here.${_workIdColumnOf(table)} AS workId '
                  '$rows AND Here.${_workIdColumnOf(table)} IN ( $populatedWorkIds )',
            ),
      )
      .join(' UNION '),
  workIds,
);

/// Replaces the texts of [workIds], and any other edition of the same works.
Future<void> _replaceTexts(AppDb db, List<String> workIds) async {
  final outdatedWorkIds = await _selectWorkIds(db, '''
    SELECT Present.workId
        FROM main.InstalledEditions AS Present
        INNER JOIN incoming.InstalledEditions AS Incoming
            ON Incoming.workUrn = Present.workUrn
        WHERE Incoming.workId IN ( $populatedWorkIds )
  ''', workIds);
  await deleteRowsOfWorks(db, tablesByWork(db), outdatedWorkIds);
  await (db.delete(db.works)..where((work) => work.id.isInValues(outdatedWorkIds))).go();
  await libr_util
      .textTablesOf(db)
      .fold(
        Future<void>.value(),
        (previous, table) => previous.then(
          (_) => _copyRows(db, table, where: _workIdColumnOf(table), isIn: workIds),
        ),
      );
}

/// Replaces the authors of [workIds], and deletes the ones without a work.
///
/// An author with a work of a later revision keeps his rows.
Future<void> _replaceAuthors(AppDb db, List<String> workIds) async {
  final authorIds = await _selectIds(db, '''
    SELECT DISTINCT Incoming.authorId AS id
        FROM incoming.AuthorsAndWorks AS Incoming
        INNER JOIN incoming.InstalledEditions AS Edition
            ON Edition.workId = Incoming.workId
        WHERE Incoming.workId IN ( $populatedWorkIds )
              AND NOT EXISTS ( SELECT 1
                                   FROM main.AuthorsAndWorks AS Present
                                   INNER JOIN main.InstalledEditions AS PresentEdition
                                       ON PresentEdition.workId = Present.workId
                                   WHERE Present.authorId = Incoming.authorId
                                         AND PresentEdition.revision > Edition.revision )
  ''', workIds);
  await libr_util.deleteAuthors(db, authorIds);
  await _copyRows(db, db.authors, where: 'id', isIn: authorIds);
  await _copyRows(db, db.authorAbbreviations, where: 'authorId', isIn: authorIds);
  await libr_util.deleteAuthorsWithoutAWork(db);
}

Future<bool> _hasLaterReferenceData(AppDb db) async {
  final row = await db.customSelect('''
    SELECT Incoming.referenceDataRevision > Present.referenceDataRevision AS isLater
        FROM incoming.LibraryVersions AS Incoming
        CROSS JOIN main.LibraryVersions AS Present
  ''').getSingle();
  return row.read<bool>('isLater');
}

/// Replaces the morphology and the dictionary, and returns the works with a changed analysis.
Future<({bool hasOtherRows, List<String> workIdsWithOtherAnalyses})> _replaceReferenceData(
  AppDb db,
) async {
  await db.customStatement(
    'CREATE TEMP TABLE ChangedForms( form TEXT NOT NULL PRIMARY KEY ) WITHOUT ROWID;',
  );
  await <_TableInfo>[db.morphologicalDetails, db.morphologicalDetailInflections]
      .expand<String>(
        (table) => [
          _rowsOnlyIn('incoming', table, than: 'main'),
          _rowsOnlyIn('main', table, than: 'incoming'),
        ],
      )
      .fold(
        Future<void>.value(),
        (previous, rows) => previous.then(
          (_) => db.customStatement('INSERT OR IGNORE INTO ChangedForms SELECT Here.form $rows'),
        ),
      );
  final workIds = await _selectWorkIds(db, morp_util.worksWithAChangedForm);
  await db.customStatement('DROP TABLE temp.ChangedForms;');
  final otherRows = await _referenceTablesOf(db).fold(
    Future.syncValue(0),
    (previous, table) async => await previous + await _replaceDifferentRows(db, table),
  );
  final hasOtherRows = otherRows > 0;
  if (hasOtherRows) {
    await _refillSearchTables(db);
  }
  return (hasOtherRows: hasOtherRows, workIdsWithOtherAnalyses: workIds);
}

/// Returns the tables whose rows a library can take from another one with the same import.
List<TableInfo<Table, Object?>> importedTablesOf(AppDb db) => [
  db.authors,
  db.authorAbbreviations,
  ...libr_util.textTablesOf(db),
  ..._referenceTablesOf(db),
];

/// Returns the tables of the morphology and the dictionary, each before the ones that point at it.
List<_TableInfo> _referenceTablesOf(AppDb db) => [
  db.dictionaries,
  db.dictionaryEntries,
  db.dictEntrySenses,
  db.dictEntrySenseQuotes,
  db.dictionaryAlphabets,
  db.lnsRefResolutions,
  db.morphologicalDetails,
  db.morphologicalDetailInflections,
];

Future<void> _refillSearchTables(AppDb db) {
  const searchTables = {'SearchableDictionaryEntries', 'SearchableMorphDetInflections'};
  return refill(
    db,
    [
      ...dict_util.operations,
      ...morp_util.referenceOperations,
    ].where((operation) => searchTables.contains(operation.id)).toList(),
    const [],
  );
}

/// Makes [table] equal to the incoming one, and returns the number of deleted and added rows.
Future<int> _replaceDifferentRows(AppDb db, _TableInfo table) async {
  final columns = _columnsOf(table).join(', ');
  final deleted = await db.customUpdate(
    'DELETE ${_rowsOnlyIn('main', table, than: 'incoming')}',
  );
  final added = await db.customUpdate(
    'INSERT INTO main."${table.actualTableName}"( $columns ) '
    'SELECT $columns ${_rowsOnlyIn('incoming', table, than: 'main')}',
  );
  return deleted + added;
}

/// Derives the rows of [workIds] again from their texts and the reference data.
Future<void> _deriveAgain(AppDb db, List<String> workIds) async {
  // One work at a time, because the memory of a statement grows with its tokens
  await workIds.fold(
    Future<void>.value(),
    (previous, workId) => previous.then((_) => _replaceDerivedRows(db, workId)),
  );
  // The same key can have another analysis in the release
  await conc_util.refillSharedTables(
    db,
    installedWorkIds: await _selectWorkIds(db, 'SELECT id AS workId FROM main.Works'),
  );
}

/// Deletes the rows derived from the text of the work [workId], and fills them again.
Future<void> _replaceDerivedRows(AppDb db, String workId) async {
  final otherTables = {
    ...libr_util.textTablesOf(db),
    db.workMacronizations,
    db.installedEditions,
  };
  await deleteRowsOfWorks(
    db,
    tablesByWork(db).where((table) => !otherTables.contains(table)),
    [workId],
  );
  await fill(
    db,
    [
      ...morp_util.workOperations,
      ...freq_util.operations,
      ...conc_util.workOperations,
    ],
    [workId],
  );
}

Future<void> _takeRevisions(AppDb db, List<String> workIds) async {
  await db.customStatement(
    '''
    DELETE FROM main.InstalledEditions
        WHERE workUrn IN ( SELECT workUrn
                               FROM incoming.InstalledEditions
                               WHERE workId IN ( $populatedWorkIds ) )
  ''',
    [jsonEncode(workIds)],
  );
  await _copyRows(db, db.installedEditions, where: 'workId', isIn: workIds);
  await libr_util.recordEditionIds(db);
  await db.customStatement('''
    UPDATE main.LibraryVersions
        SET bundleRevision = MAX( LibraryVersions.bundleRevision, Incoming.bundleRevision ),
            referenceDataRevision = MAX( LibraryVersions.referenceDataRevision, Incoming.referenceDataRevision )
        FROM incoming.LibraryVersions AS Incoming
  ''');
}

Future<void> _checkForeignKeys(AppDb db) async {
  final violations = await db.customSelect('PRAGMA main.foreign_key_check;').get();
  if (violations.isNotEmpty) {
    throw DbIntegrityError([
      'foreign keys: ${violations.length} rows\n${violations.first.data}',
    ]);
  }
}

Future<void> _copyRows(
  AppDb db,
  _TableInfo table, {
  required String where,
  required List<String> isIn,
}) {
  final columns = _columnsOf(table).join(', ');
  return db.customStatement(
    'INSERT INTO main."${table.actualTableName}"( $columns ) '
    'SELECT $columns FROM incoming."${table.actualTableName}" '
    'WHERE $where IN ( $populatedWorkIds )',
    [jsonEncode(isIn)],
  );
}

/// Returns the `FROM` and the `WHERE` of the rows in [schema] without an equal one in [than].
String _rowsOnlyIn(String schema, _TableInfo table, {required String than}) {
  final isEqual = _columnsOf(table).map((column) => 'There.$column IS Here.$column').join(' AND ');
  return 'FROM $schema."${table.actualTableName}" AS Here '
      'WHERE NOT EXISTS ( SELECT 1 FROM $than."${table.actualTableName}" AS There WHERE $isEqual )';
}

/// Returns the columns with values of their own, without the generated ones.
Iterable<String> _columnsOf(_TableInfo table) => table.$columns
    .where((column) => column.generatedAs == null)
    .map((column) => '"${column.$name}"');

String _workIdColumnOf(_TableInfo table) =>
    table.columnsByName.containsKey('workId') ? 'workId' : 'id';

/// Returns the `workId` of each row of [query], whose `populatedWorkIds` are [workIds].
Future<List<String>> _selectWorkIds(AppDb db, String query, [List<String>? workIds]) =>
    _selectIds(db, 'SELECT workId AS id FROM ( $query )', workIds);

Future<List<String>> _selectIds(AppDb db, String query, List<String>? workIds) async {
  final rows = await db
      .customSelect(query, variables: [if (workIds != null) Variable(jsonEncode(workIds))])
      .get();
  return rows.map((row) => const UuidConverter().fromSql(row.read<Uint8List>('id'))).toList();
}
