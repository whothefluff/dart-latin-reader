import 'dart:io';

import 'package:drift/drift.dart' show ApplyInterceptor, QueryInterceptor;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/work_edition.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:path/path.dart' as p;

const carminaPrima = '00000000-0000-4000-8000-000000000010';
const carminaAltera = '00000000-0000-4000-8000-000000000020';

const fictorInCarminaPrimaAndTheAggregate = '00000000-0000-4000-8000-000000000011';
const fictorInCarminaAltera = '00000000-0000-4000-8000-000000000021';

const editionOfCarminaPrima = WorkEdition(
  workId: carminaPrima,
  urn: 'urn:cts:latinLit:fict0001.fict001.invented-lat1',
  zipSha256: null,
  revision: 1,
);
const editionOfCarminaAltera = WorkEdition(
  workId: carminaAltera,
  urn: 'urn:cts:latinLit:fict0001.fict002.invented-lat1',
  zipSha256: null,
  revision: 1,
);

const anotherEditionOfCarminaAltera = WorkEdition(
  workId: '00000000-0000-4000-8000-000000000030',
  urn: 'urn:cts:latinLit:fict0001.fict002.invented-lat2',
  zipSha256: null,
  revision: 1,
);

const filesOfCarminaPrima = _WorkCsvFiles('carmina_prima');
const filesOfCarminaAltera = _WorkCsvFiles('carmina_altera');

final String _fixture = p.join('test', 'fixtures', 'two_works_by_one_author');

/// The names of the population's files
final Iterable<String> csvFileNames = Directory(
  _fixture,
).listSync().whereType<File>().map((file) => p.basename(file.path));

/// The producer's aggregate of two works by one author.
class const TwoWorksCsvFiles() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) => File(p.join(_fixture, fileName)).readAsString();
  //
}

/// A work's own files from the producer.
class const _WorkCsvFiles(final String _directory) implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) =>
      File(p.join(_fixture, _directory, fileName)).readAsString();
  //
}

/// Carmina altera's own files, under the author's id of the aggregate.
class const _FilesOfCarminaAlteraByFictor() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await filesOfCarminaAltera.loadString(fileName);
    return csvData.replaceAll(fictorInCarminaAltera, fictorInCarminaPrimaAndTheAggregate);
  }

  //
}

const filesOfCarminaAlteraByFictor = _FilesOfCarminaAlteraByFictor();

/// Carmina altera under the id of another edition.
class const _FilesOfCarminaAlteraInAnotherEdition() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await filesOfCarminaAlteraByFictor.loadString(fileName);
    return csvData.replaceAll(carminaAltera, anotherEditionOfCarminaAltera.workId);
  }

  //
}

const filesOfCarminaAlteraInAnotherEdition = _FilesOfCarminaAlteraInAnotherEdition();

/// The morphology and the dictionary of the two works, and the text of [work], if any.
class ReferenceFilesAnd(var util.CsvSource? work) extends TwoWorksCsvFiles {
  //
  static const _referenceFileNames = {
    'morphological_details.csv',
    'morphological_detail_inflections.csv',
    'dictionaries.csv',
    'dictionary_entries.csv',
    'dict_entry_senses.csv',
    'dict_entry_sense_quotes.csv',
  };

  @override
  Future<String> loadString(String fileName) async => _referenceFileNames.contains(fileName)
      ? await super.loadString(fileName)
      : await work?.loadString(fileName) ?? '';
  //
}

/// The app's database over [csvSource], with every population step behind it.
Future<AppDb> openPopulated(
  util.CsvSource csvSource, {
  File? file,
  QueryInterceptor? interceptor,
}) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final executor = file == null
      ? NativeDatabase.memory(setup: util.setupRegExp)
      : NativeDatabase(file, setup: util.setUpLibraryConnection);
  final db = AppDb(
    executor: interceptor == null ? executor : executor.interceptWith(interceptor),
    populateFromCsv: true,
    csvSource: csvSource,
  );
  // The first query opens the database
  await db.customSelect('SELECT 1').get();
  return db;
}
