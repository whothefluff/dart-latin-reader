import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../component/library/db_util.dart' as libr_util;
import '../component/library/work_edition.dart';
import 'database.dart';
import 'db_oracle.dart';
import 'db_util.dart';
import 'downloaded_files.dart';
import 'library_changes.dart';
import 'library_release.dart';
import 'release_file.dart';
import 'uuid_converter.dart';

/// Puts [replacement] in the place of [library], with the works and the removals of both.
///
/// After any failure, such as missing files of a work, [library] is still in its place.
Future<void> replaceLibrary(
  File library, {
  required File replacement,
  required File downloadedRelease,
  required DownloadedFiles downloads,
}) async {
  final db = AppDb(
    executor: NativeDatabase(replacement, setup: setUpLibraryConnection),
    populateFromCsv: false,
  );
  try {
    await _besideThePresent(library, db, _bringEditionIds);
    await _besideThePresent(library, db, _bringRemovals);
    if (await _besideThePresent(library, db, _hasTheSameImport)) {
      await takeTheRestOf(db, library);
    } else {
      await _besideThePresent(
        library,
        db,
        (db) => _takeFromFiles(db, downloadedRelease, downloads),
      );
    }
    await _besideThePresent(library, db, _validate);
  } finally {
    await db.close();
  }
  _endJournal(replacement);
  // SQLite reads a journal left behind into whichever file has the library's name next
  _endJournal(library);
  await replacement.rename(library.path);
}

/// Attaches the present [library] to [db] for [step] alone.
Future<T> _besideThePresent<T>(
  File library,
  AppDb db,
  Future<T> Function(AppDb db) step,
) async {
  await db.customStatement('ATTACH ? AS present;', [library.path]);
  try {
    return await step(db);
  } finally {
    await db.customStatement('DETACH present;');
  }
}

/// Puts the ids of the present library's editions before those of the new ones.
Future<void> _bringEditionIds(AppDb db) async {
  await db.customStatement('DELETE FROM main.EditionIds;');
  await db.customStatement('''
    INSERT INTO main.EditionIds( ordinal, id, workUrn )
        SELECT ordinal, id, workUrn
            FROM present.EditionIds
  ''');
  await libr_util.recordEditionIds(db);
}

/// Removes the works that the user removed from the present library.
Future<void> _bringRemovals(AppDb db) async {
  final removed = await db.customSelect('''
    SELECT workId
        FROM main.InstalledEditions
        WHERE workUrn IN ( SELECT workUrn FROM present.RemovedWorks )
  ''').get();
  await removed.fold(
    Future<void>.value(),
    (previous, row) => previous.then((_) => removeWork(db, _workIdIn(row))),
  );
  await db.customStatement(
    'INSERT OR IGNORE INTO main.RemovedWorks SELECT workUrn FROM present.RemovedWorks;',
  );
}

/// Whether the present library's imported rows are the ones of this version's import.
Future<bool> _hasTheSameImport(AppDb db) async {
  final row = await db
      .customSelect(
        '''
    WITH Tables AS ( SELECT value AS name FROM JSON_EACH( ?1 ) )
        SELECT Present.importVersion = New.importVersion
               AND NOT EXISTS ( SELECT Tables.name, Columns.name
                                    FROM Tables
                                    INNER JOIN pragma_table_info( Tables.name, 'main' ) AS Columns
                                EXCEPT
                                SELECT Tables.name, Columns.name
                                    FROM Tables
                                    INNER JOIN pragma_table_info( Tables.name, 'present' ) AS Columns ) AS isTheSame
            FROM present.LibraryVersions AS Present
            CROSS JOIN main.LibraryVersions AS New
    ''',
        variables: [
          Variable(jsonEncode(importedTablesOf(db).map((table) => table.actualTableName).toList())),
        ],
      )
      .getSingle();
  return row.read<bool>('isTheSame');
}

/// Takes what the new library lacks from the present one's files on the device.
Future<void> _takeFromFiles(AppDb db, File downloadedRelease, DownloadedFiles downloads) async {
  final editions = await _lackingEditions(db);
  final referenceDataRevision = await _laterReferenceDataRevision(db);
  if (editions.isNotEmpty || referenceDataRevision != null) {
    await writeRelease(
      downloadedRelease,
      await downloads.filesOf(editions, referenceDataRevision: referenceDataRevision),
    );
    await takeRelease(db, downloadedRelease);
  }
}

/// Returns the present library's editions with a text missing from the new one.
///
/// Another one keeps the new library's revision, so that the later one can still bring its author.
Future<List<WorkEdition>> _lackingEditions(AppDb db) async {
  final rows = await db.customSelect('''
    SELECT Present.*
        FROM present.InstalledEditions AS Present
        LEFT JOIN main.InstalledEditions AS New
            ON New.workUrn = Present.workUrn
        WHERE Present.revision > COALESCE( New.revision, 0 )
              AND ( Present.zipSha256 = New.zipSha256 ) IS NOT TRUE
  ''').get();
  return rows
      .map(
        (row) => WorkEdition(
          workId: _workIdIn(row),
          urn: row.read<String>('editionUrn'),
          zipSha256: row.readNullable<String>('zipSha256'),
          revision: row.read<int>('revision'),
        ),
      )
      .toList();
}

/// Returns the revision of the present library's reference data, or `null` if it isn't the later.
Future<int?> _laterReferenceDataRevision(AppDb db) async {
  final row = await db.customSelect('''
    SELECT Present.referenceDataRevision
        FROM present.LibraryVersions AS Present
        INNER JOIN main.LibraryVersions AS New
            ON New.referenceDataRevision < Present.referenceDataRevision
  ''').getSingleOrNull();
  return row?.read<int>('referenceDataRevision');
}

String _workIdIn(QueryRow row) => const UuidConverter().fromSql(row.read<Uint8List>('workId'));

/// Checks the new library's file, and that it has every work of the present one.
Future<void> _validate(AppDb db) async {
  final lostWorks = await db.customSelect('''
    SELECT workUrn FROM present.InstalledEditions
    EXCEPT
    SELECT workUrn FROM main.InstalledEditions
  ''').get();
  final integrity = await db.customSelect('PRAGMA main.integrity_check;').get();
  final violations = [
    ...lostWorks.map((row) => 'lost work: ${row.read<String>('workUrn')}'),
    ...integrity.map((row) => '${row.data.values.single}').where((result) => result != 'ok'),
  ];
  if (violations.isNotEmpty) {
    throw DbIntegrityError(violations);
  }
}

/// Moves the journal of [database] into its file, and deletes it.
///
/// With another open connection it ends in an error.
void _endJournal(File database) {
  final connection = sqlite3.open(database.path);
  try {
    waitForOtherConnections(connection);
    connection.execute('PRAGMA journal_mode = DELETE;');
    final mode = connection.select('PRAGMA journal_mode;').single.values.single;
    if (mode != 'delete') {
      throw StateError('Another connection keeps the journal of ${database.path}');
    }
  } finally {
    connection.close();
  }
}
