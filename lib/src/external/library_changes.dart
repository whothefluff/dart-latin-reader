import 'package:flutter/foundation.dart' show setEquals;

import '../component/concordance/db_util.dart' as conc_util;
import '../component/library/db_util.dart' as libr_util;
import '../component/library/work_edition.dart';
import '../component/morph_analysis/db_util.dart' as morp_util;
import '../component/word_frequency/db_util.dart' as freq_util;
import 'database.dart';
import 'db_util.dart';

/// Installs [editions], the works in the files of [db]'s CSV source, in one transaction.
///
/// An author who is there already takes the rows of these files.
Future<void> installWorks(AppDb db, List<WorkEdition> editions) async {
  final workIds = await libr_util.workIdsIn(db.csvSource);
  if (setEquals(workIds.toSet(), editions.map((edition) => edition.workId).toSet())) {
    final authorIds = await libr_util.authorIdsIn(db.csvSource);
    await db.transaction(() async {
      await _checkForeignKeysAtTheCommit(db);
      await libr_util.deleteAuthors(db, authorIds);
      // One work's macronizations are wrong in another, so an earlier import can leave none
      await libr_util.emptyStagingTables(db);
      await [
        ...libr_util.operations,
        ...morp_util.workOperations,
        ...freq_util.operations,
        ...conc_util.operations,
      ].fold(
        Future<void>.value(),
        (previous, operation) => previous.then((_) => operation.insert(db, workIds)),
      );
      await libr_util.recordEditions(db, editions);
      await _analyzeASample(db);
      await checkIntegrity(db, workIds);
    });
  } else {
    throw StateError('The files have the works $workIds, and not $editions');
  }
}

/// Removes the work with the id [workId], in one transaction, and leaves its lemma counts.
Future<void> removeWork(AppDb db, String workId) => db.transaction(() async {
  await _checkForeignKeysAtTheCommit(db);
  await libr_util.recordRemoval(db, workId);
  // Dependent tables first, because SQLite looks for the dependents of each deleted row,
  // and no index leads from a token to its subdivisions
  await db.allTables
      .where((table) => table.columnsByName.containsKey('workId'))
      // The colors of a page come from every processed work, present or not
      .where((table) => table != db.scopedLemmaFreq)
      .toList()
      .reversed
      .fold(
        Future<void>.value(),
        (previous, table) => previous.then(
          (_) => db.customStatement(
            "DELETE FROM ${table.actualTableName} WHERE workId = UNHEX( ?, '-' )",
            [workId],
          ),
        ),
      );
  await (db.delete(db.works)..where((work) => work.id.equalsValue(workId))).go();
  await libr_util.deleteAuthorsWithoutAWork(db);
  final installedWorks = await db.select(db.works).get();
  await conc_util.deleteRowsOfAbsentWords(
    db,
    installedWorkIds: installedWorks.map((work) => work.id).toList(),
  );
  await _analyzeASample(db);
});

/// Lets a table be emptied before the ones that point at it, until the end of the transaction.
Future<void> _checkForeignKeysAtTheCommit(AppDb db) =>
    db.customStatement('PRAGMA defer_foreign_keys = ON;');

/// Updates the planner's statistics, at a cost that doesn't grow with the library.
Future<void> _analyzeASample(AppDb db) async {
  await db.customStatement('PRAGMA analysis_limit = 1000;');
  await db.customStatement('ANALYZE main;');
}
