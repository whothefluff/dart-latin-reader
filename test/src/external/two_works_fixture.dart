import 'dart:io';

import 'package:drift/drift.dart' show ApplyInterceptor, QueryInterceptor;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:path/path.dart' as p;

const carminaPrima = '00000000-0000-4000-8000-000000000010';
const carminaAltera = '00000000-0000-4000-8000-000000000020';

/// The producer's aggregate of two works by one author.
class const TwoWorksCsvFiles() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) =>
      File(p.join('test', 'fixtures', 'two_works_by_one_author', fileName)).readAsString();
  //
}

/// The app's database over [TwoWorksCsvFiles], with every population step behind it.
Future<AppDb> openTwoWorks({QueryInterceptor? interceptor}) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final memory = NativeDatabase.memory(setup: util.setupRegExp);
  final db = AppDb(
    executor: interceptor == null ? memory : memory.interceptWith(interceptor),
    populateFromCsv: true,
    csvSource: const TwoWorksCsvFiles(),
  );
  // The first query opens the database
  await db.customSelect('SELECT 1').get();
  return db;
}
