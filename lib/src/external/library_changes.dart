import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show setEquals;

import '../component/concordance/db_util.dart' as conc_util;
import '../component/library/db_util.dart' as libr_util;
import '../component/library/work_edition.dart';
import 'database.dart';
import 'db_util.dart';
import 'library_versions.drift.dart';
import 'populated_works.dart';
import 'population_operation.dart';
import 'population_version.dart';
import 'uuid_converter.dart';

/// Installs [editions], the works in the files of [db]'s CSV source, in one transaction.
///
/// An author who is there already takes the rows of these files, unless he has a later work.
Future<void> installWorks(AppDb db, List<WorkEdition> editions) => db.transaction(() async {
  await addTexts(db, editions);
  final workIds = editions.map((edition) => edition.workId).toList();
  await fill(db, derivationOperations, workIds);
  await _analyzeASample(db);
  await checkIntegrity(db, workIds);
});

/// Adds the texts of [editions], the works in the files of [db]'s CSV source, with their authors.
Future<void> addTexts(AppDb db, List<WorkEdition> editions) async {
  final workIds = await libr_util.workIdsIn(db.csvSource);
  if (setEquals(workIds.toSet(), editions.map((edition) => edition.workId).toSet())) {
    await _checkForeignKeysAtTheCommit(db);
    final authorIds = await libr_util.authorIdsIn(db.csvSource);
    final presentAuthors = await libr_util.readAuthors(db, authorIds);
    await libr_util.deleteAuthors(db, authorIds);
    // One work's macronizations are wrong in another, so an earlier import can leave none
    await libr_util.emptyStagingTables(db);
    await fill(db, libr_util.operations, workIds);
    await libr_util.recordEditions(db, editions);
    await libr_util.replaceAuthors(db, await _authorsWithALaterWork(db, workIds), presentAuthors);
  } else {
    throw StateError('The files have the works $workIds, and not $editions');
  }
}

/// Returns the authors of [workIds] with another work of a later revision than each of these.
Future<List<String>> _authorsWithALaterWork(AppDb db, List<String> workIds) async {
  final rows = await db
      .customSelect(
        '''
    SELECT AuthorsAndWorks.authorId
        FROM AuthorsAndWorks
        INNER JOIN InstalledEditions
            ON InstalledEditions.workId = AuthorsAndWorks.workId
        GROUP BY AuthorsAndWorks.authorId
        HAVING MAX( InstalledEditions.revision ) FILTER ( WHERE InstalledEditions.workId IN ( $populatedWorkIds ) )
               < MAX( InstalledEditions.revision )
    ''',
        variables: [Variable(jsonEncode(workIds))],
      )
      .get();
  return rows.map((row) => const UuidConverter().fromSql(row.read<Uint8List>('authorId'))).toList();
}

/// Removes the work with the id [workId], in one transaction, and leaves its lemma counts.
Future<void> removeWork(AppDb db, String workId) => db.transaction(() async {
  await _checkForeignKeysAtTheCommit(db);
  await libr_util.recordRemoval(db, workId);
  // The colors of a page come from every processed work, present or not
  final tables = tablesByWork(db).where((table) => table != db.scopedLemmaFreq);
  await deleteRowsOfWorks(db, tables, [workId]);
  await (db.delete(db.works)..where((work) => work.id.equalsValue(workId))).go();
  await libr_util.deleteAuthorsWithoutAWork(db);
  final installedWorks = await db.select(db.works).get();
  await conc_util.deleteRowsOfAbsentWords(
    db,
    installedWorkIds: installedWorks.map((work) => work.id).toList(),
  );
  await _analyzeASample(db);
});

/// Returns the tables whose rows each belong to a work, by its id.
Iterable<TableInfo<Table, Object?>> tablesByWork(AppDb db) =>
    db.allTables.where((table) => table.columnsByName.containsKey('workId'));

/// Deletes the rows of the works in [workIds] from [tables].
Future<void> deleteRowsOfWorks(
  AppDb db,
  Iterable<TableInfo<Table, Object?>> tables,
  List<String> workIds,
) =>
    // Dependent tables first, because SQLite looks for the dependents of each deleted row,
    // and no index leads from a token to its subdivisions
    tables.toList().reversed.fold(
      Future<void>.value(),
      (previous, table) => previous.then(
        (_) => db.customStatement(
          'DELETE FROM ${table.actualTableName} WHERE workId IN ( $populatedWorkIds )',
          [jsonEncode(workIds)],
        ),
      ),
    );

/// Records the revisions of [db]'s works and reference data, and of the newest bundle in it.
Future<void> recordRevisions(
  AppDb db, {
  required int bundleRevision,
  required int referenceDataRevision,
  required List<WorkEdition> editions,
}) async {
  await db
      .into(db.libraryVersions)
      .insert(
        LibraryVersionsCompanion.insert(
          id: 1,
          bundleRevision: bundleRevision,
          referenceDataRevision: referenceDataRevision,
          importVersion: importVersion,
          derivationVersion: derivationVersion,
        ),
      );
  await libr_util.recordEditions(db, editions);
}

/// Lets a table be emptied before the ones that point at it, until the end of the transaction.
Future<void> _checkForeignKeysAtTheCommit(AppDb db) =>
    db.customStatement('PRAGMA defer_foreign_keys = ON;');

/// Updates the planner's statistics, at a cost that doesn't grow with the library.
Future<void> _analyzeASample(AppDb db) async {
  await db.customStatement('PRAGMA analysis_limit = 1000;');
  await db.customStatement('ANALYZE main;');
}
