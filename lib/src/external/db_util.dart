import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:sqlite3/sqlite3.dart';

import '../../logger.dart';
import '../component/concordance/db_util.dart' as conc_util;
import '../component/dictionary/db_util.dart' as dict_util;
import '../component/library/db_util.dart' as libr_util;
import '../component/morph_analysis/db_util.dart' as morp_util;
import '../component/word_frequency/db_util.dart' as freq_util;
import 'data_version.drift.dart';
import 'database.dart';
import 'db_oracle.dart';
import 'population_operation.dart';

const path = 'assets/preprocessed_data/';

/// A source of the CSV files that populate the database.
abstract interface class CsvSource() {
  //
  Future<String> loadString(String fileName);
  //
}

/// The CSV files that come with the app.
class const BundledCsvSource() implements CsvSource {
  //
  @override
  Future<String> loadString(String fileName) => rootBundle.loadString('$path$fileName');
  //
}

void setupRegExp(Database db) {
  db.createFunction(
    functionName: 'regexp',
    argumentCount: const AllowedArgumentCount(2),
    function: (args) {
      final regexPattern = args[0]! as String;
      final input = args[1]! as String;
      return RegExp(regexPattern).hasMatch(input) ? 1 : 0;
    },
    deterministic: true,
    // Necessary for using it in table definition's checks
    directOnly: false,
  );
}

/// Sets up a connection to the library whose reads go on during a change by another one.
void setUpLibraryConnection(Database db) {
  setupRegExp(db);
  waitForOtherConnections(db);
  db
    ..execute('PRAGMA journal_mode = WAL;')
    ..execute('PRAGMA synchronous = FULL;'); // a commit survives a loss of power
}

/// Opens the library in [file] for reads alone.
Database openToRead(File file) {
  final db = sqlite3.open(file.path, mode: OpenMode.readOnly);
  waitForOtherConnections(db);
  return db;
}

/// Lets each later statement of [db] wait for the lock of another connection, up to five seconds.
void waitForOtherConnections(Database db) => db.execute('PRAGMA busy_timeout = 5000;');

Future<int> getDataVersion() async {
  final data = await rootBundle.loadString('${path}data_version.txt');
  return int.parse(data.trim());
}

Future<bool> shouldPopulate(AppDb db) async {
  final dataVersion = await getDataVersion();
  final dbVersion = await getDbDataVersion(db);
  return dataVersion > dbVersion;
}

Future<int> getDbDataVersion(AppDb db) async {
  final latest = await db.getLatestDataVersion();
  return latest?.idx ?? 0;
}

/// The steps that take the texts, the morphology and the dictionary out of the files.
final importOperations = <PopulationOperation>[
  ...libr_util.operations,
  ...morp_util.referenceOperations,
  ...dict_util.operations,
];

/// The steps that derive every other row from the imported ones.
final derivationOperations = <PopulationOperation>[
  ...morp_util.workOperations,
  ...freq_util.operations,
  ...conc_util.operations,
];

Future<void> populateDatabaseFromCsv(AppDb db) async {
  final workIds = await libr_util.workIdsIn(db.csvSource);
  await db.transaction(() async {
    await refill(db, [...importOperations, ...derivationOperations], workIds);
    // Better plans:
    await db.customStatement('ANALYZE;');
    // Rollback on invariant violation
    log.info(() => 'Running integrity checks');
    await checkIntegrity(db, workIds);
    log.info(() => 'Integrity checks passed');
  });
}

typedef _Result = ({DbOracle oracle, int violations, String sample});

/// Throws a [DbIntegrityError] when the rows of the works in [workIds] break an invariant.
Future<void> checkIntegrity(AppDb db, List<String> workIds) async {
  const oracles = <DbOracle>[
    ...libr_util.oracles,
    ...dict_util.oracles,
    ...morp_util.oracles,
    ...freq_util.oracles,
    ...conc_util.oracles,
  ];
  final checks = await oracles.fold(
    Future<List<_Result>>.syncValue(const []),
    (previous, oracle) async => [...await previous, await _check(db, oracle, workIds)],
  );
  final violated = checks.where((check) => check.violations > 0).toList()..forEach(_report);
  final errors = violated
      .where((check) => check.oracle.severity == DbOracleSeverity.error)
      .map(_message)
      .toList();
  if (errors.isNotEmpty) {
    throw DbIntegrityError(errors);
  }
}

Future<_Result> _check(AppDb db, DbOracle oracle, List<String> workIds) async {
  const sampleSize = 5;
  assert(
    !oracle.sql.trimRight().endsWith(';') && !oracle.sql.contains(oracleViolationsColumn),
    '${oracle.id}: trailing ; or reserved column name',
  );
  final rows = await db
      .customSelect(
        'SELECT COUNT( * ) OVER ( ) AS $oracleViolationsColumn, * '
        'FROM ( ${oracle.sql} ) '
        'LIMIT $sampleSize',
        variables: [Variable(jsonEncode(workIds))],
      )
      .get();
  final sample = rows.map((row) => Map.of(row.data)..remove(oracleViolationsColumn)).join('\n');
  final violations = rows.isEmpty ? 0 : rows.first.read<int>(oracleViolationsColumn);
  return (oracle: oracle, violations: violations, sample: sample);
}

String _message(_Result check) => '${check.oracle.id}: ${check.violations} rows\n${check.sample}';

void _report(_Result check) => log.log(
  check.oracle.severity.level,
  () => _message(check),
);

Future<void> updateDatabaseVersion(AppDb db) async {
  log.fine(() => 'updating data version');
  final assetVersion = await getDataVersion();
  await db
      .into(db.dataVersion)
      .insertOnConflictUpdate(DataVersionCompanion(idx: Value(assetVersion)));
}
