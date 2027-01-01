import 'dart:convert';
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

extension InRevision on WorkEdition {
  //
  WorkEdition inRevision(int revision) =>
      WorkEdition(workId: workId, urn: urn, zipSha256: zipSha256, revision: revision);
  //
}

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

/// The files of [_work] with a later biography, portrait and abbreviations of Fictor.
class const FilesWithALaterFictor(final util.CsvSource _work) implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await _work.loadString(fileName);
    return switch (fileName) {
      'authors.csv' => csvData.replaceAll(
        ',An invented poet.,Zml4dHVyZQ==',
        ',A poet with a later text.,$_laterPortrait',
      ),
      'author_abbreviations.csv' =>
        'authorId,id,val\n'
            '$fictorInCarminaPrimaAndTheAggregate,0,F.\n'
            '$fictorInCarminaPrimaAndTheAggregate,1,Fic.',
      _ => csvData,
    };
  }

  //
}

const _laterPortrait = 'bGF0ZXI=';

/// Expects a library where Fictor has the rows of [FilesWithALaterFictor], and no other.
Future<void> expectALaterFictor(AppDb db) async {
  final author = await db.select(db.authors).getSingle();
  expect((author.about, base64Encode(author.image)), ('A poet with a later text.', _laterPortrait));
  final abbreviations = await db.select(db.authorAbbreviations).get();
  expect(abbreviations.map((abbreviation) => abbreviation.val), ['F.', 'Fic.']);
}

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

/// Carmina altera with et in the place of its last est, and Kalendas in that of its one Apriles.
class const _FilesOfCarminaAlteraWithoutApriles() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await filesOfCarminaAlteraByFictor.loadString(fileName);
    return csvData
        .replaceAll(',est,1.10a.4,', ',et,1.10a.4,')
        .replaceAll(',Apriles,1.10a.4,', ',Kalendas,1.10a.4,');
  }

  //
}

const filesOfCarminaAlteraWithoutApriles = _FilesOfCarminaAlteraWithoutApriles();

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

/// The morphology and the dictionary before their corrections, and the text of [work], if any.
///
/// `et` is an adverb under its later key, `pridie` has no analysis, and `ad` has one too many.
class EarlierReferenceFilesAnd(super.work) extends ReferenceFilesAnd {
  //
  @override
  Future<String> loadString(String fileName) async {
    final csvData = await super.loadString(fileName);
    return switch (fileName) {
      'morphological_details.csv' => '${csvData.withoutLinesWith('pridie,')}\nad,1,aurum,,False',
      'morphological_detail_inflections.csv' =>
        csvData.withoutLinesWith('pridie,').replaceAll('et,0,0,conjunction', 'et,0,0,adverb'),
      // Without `sum1` the two entries after it have the index of the one before
      'dictionary_entries.csv' =>
        csvData
            .withoutLinesWith(',sum1,')
            .replaceAll('sum2,,,46580', 'sum2,,,46579')
            .replaceAll('sum3,,,46581', 'sum3,,,46580'),
      _ => csvData,
    };
  }

  //
}

extension on String {
  //
  String withoutLinesWith(String text) =>
      const LineSplitter().convert(this).where((line) => !line.contains(text)).join('\n');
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

/// Returns the sorted rows of each table that is the same in two equal libraries.
Future<Map<String, List<String>>> rowsByTable(AppDb db) async {
  final tables = db.allTables.map((table) => table.actualTableName).toSet().difference({
    'UnambiguousMacronizations', // of no use after an import
    'WorkMacronizations', // of no use after an import
    'DataVersion', // has a date
    'InstalledEditions', // empty in a full build
    'RemovedWorks', // empty in a full build
    'EditionIds', // empty in a full build
    'LibraryVersions', // empty in a full build
  });
  return Map.fromEntries(
    await Future.wait(
      tables.map((table) async {
        final rows = await db.customSelect('SELECT * FROM "$table"').get();
        return MapEntry(table, rows.map((row) => '${row.data}').toList()..sort());
      }),
    ),
  );
}
