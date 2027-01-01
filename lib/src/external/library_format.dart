import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show listEquals;

import 'database.dart';
import 'db_util.dart';
import 'population_version.dart';

/// Selects the definitions of the tables, views and indexes, which have no comments or layout.
///
/// The tables behind a search table belong to SQLite, whose next version can define them otherwise.
const _definitions = r'''
  SELECT sql
      FROM sqlite_schema
      WHERE sql IS NOT NULL
            AND name NOT LIKE 'sqlite\_%' ESCAPE '\'
            AND name NOT IN ( SELECT name FROM pragma_table_list WHERE type = 'shadow' )
      ORDER BY name
''';

/// Whether the library in [file] has the schema and the population of this version of the app.
Future<bool> fitsTheApp(File file) async {
  final library = openToRead(file);
  try {
    final definitions = library.select(_definitions).map((row) => row['sql'] as String).toList();
    final versions = library
        .select('SELECT importVersion, derivationVersion FROM LibraryVersions')
        .single;
    return listEquals(definitions, await _definitionsInTheApp()) &&
        listEquals(versions.values, const [importVersion, derivationVersion]);
  } finally {
    library.close();
  }
}

Future<List<String>> _definitionsInTheApp() async {
  final emptyLibrary = AppDb(
    executor: NativeDatabase.memory(setup: setupRegExp),
    populateFromCsv: false,
    startsEmpty: true,
  );
  try {
    final rows = await emptyLibrary.customSelect(_definitions).get();
    return rows.map((row) => row.read<String>('sql')).toList();
  } finally {
    await emptyLibrary.close();
  }
}
