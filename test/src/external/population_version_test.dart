import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/db_util.dart' show workIdsIn;
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/file_util.dart';
import 'package:latin_reader/src/external/population_operation.dart';
import 'package:latin_reader/src/external/population_version.dart';

import 'two_works_fixture.dart';

const _tertia = '00000000-0000-4000-8000-000000000030';
const _node = '00000000-0000-4000-8000-0000000003';
const _lns = 'c26efadb-83e9-4183-9327-01542e489e14';

/// The kinds of rows that the two works lack, most of them out of a third work.
const _otherKindsOfRows = {
  'works.csv': '$_tertia,Carmina Tertia,The third invented work.,u,V,ij,J',
  'work_abbreviations.csv': '$_tertia,0,C. T.',
  'authors_and_works.csv': '$fictorInCarminaPrimaAndTheAggregate,$_tertia',
  'work_contents.csv':
      '''
$_tertia,0,Armaque,1.1,0,1,0,0,que,,1,2,4,8,16,
$_tertia,1,tune,1.1,0,1,0,1,ne,,0,0,0,0,0,
$_tertia,2,terrave,1.1,0,1,0,2,ve,,0,0,0,0,0,
$_tertia,3,M,1.1,1,2,0,3,,Mārcō,0,0,0,0,0,
$_tertia,4,exercituru,1.1,0,1,0,4,,exercitūrus,0,0,0,0,0,
$_tertia,5,†,1.1,,5,0,,,,0,0,0,0,0,
$_tertia,6,,1.1,,6,0,,,,0,0,0,0,0,''',
  'unambiguous_macronizations.csv': '''
armaque,armaque
exercituru,exercitūru
terrave,terrāve
tune,tūne''',
  'work_content_subdivisions.csv':
      '''
$_tertia,${_node}01,BOOK,0,Liber,,0,6,1
$_tertia,${_node}02,PROL,1,Prologus,${_node}01,0,1,pr
$_tertia,${_node}03,EPIL,2,Epilogus,${_node}01,5,6,ep
$_tertia,${_node}04,CHAP,3,,${_node}01,0,6,1
$_tertia,${_node}05,SECT,4,,${_node}04,0,6,1
$_tertia,${_node}06,PARA,5,Armaque,${_node}05,0,6,
$_tertia,${_node}07,ACT,6,,,0,6,1
$_tertia,${_node}08,SCEN,7,,${_node}07,0,6,1
$_tertia,${_node}09,SPCH,8,Mercurius,${_node}08,0,6,
$_tertia,${_node}10,LGRP,9,,${_node}08,0,6,
$_tertia,${_node}11,LETT,10,,,0,6,1
$_tertia,${_node}12,ORAT,11,,,0,6,1''',
  'work_content_supplementary.csv':
      '''
$_tertia,NOTE,0,0,1,A note.
$_tertia,GAP,1,6,6,lost
$_tertia,ABBR,2,3,3,Marco
$_tertia,REND,3,0,0,italic
$_tertia,WORK,4,0,2,A work
$_tertia,BIBL,5,0,2,Fict. 1
$_tertia,EDIT,6,1,2,deletion
$_tertia,MLST,7,2,3,line 5''',
  'work_content_roman_days.csv': '$_tertia,0,2,0,nones,1,-4,12,28,True,False',
  'morphological_details.csv': 'arma,0,arma,simile,True',
  'dict_entry_senses.csv': '$_lns,ad,001.001.001,1.1.1,To or toward.',
  'dict_entry_sense_quotes.csv':
      '''
dictionary,lemma,level,seq,content,translation
$_lns,ad,001.001.001,0,ad amicum,to a friend
$_lns,ad,001.001.001,1,ad Romam,''',
};

/// The files of the two works, with [_otherKindsOfRows].
class const _FilesWithEveryKindOfRow() extends TwoWorksCsvFiles {
  //
  @override
  Future<String> loadString(String fileName) async => [
    await super.loadString(fileName),
    _otherKindsOfRows[fileName] ?? '',
  ].map((rows) => rows.trimRight()).where((rows) => rows.isNotEmpty).join('\n');
  //
}

/// The statements that fill the database, with their values, and without their comments and layout.
class _Population() extends QueryInterceptor {
  //
  final _statements = <String>[];

  /// Returns the digest of the statements of [part] alone, and of the views behind them.
  Future<String> digestOf(
    Future<void> Function() part, {
    required Map<String, String> definitionsByView,
  }) async {
    _statements.clear();
    await part();
    final views = _definitionsBehind(_statements.join('\n'), definitionsByView);
    return '${sha256.convert(utf8.encode([..._statements, ...views].join('\n')))}';
  }

  /// Returns the definitions of the views in [sql], each before those of the views behind it.
  static Iterable<String> _definitionsBehind(String sql, Map<String, String> definitionsByView) {
    final otherViews = Map.of(definitionsByView)..removeWhere((view, _) => sql.contains('"$view"'));
    return definitionsByView.entries
        .where((view) => !otherViews.containsKey(view.key))
        .expand((view) => [view.value, ..._definitionsBehind(view.value, otherViews)]);
  }

  @override
  Future<void> runBatched(QueryExecutor executor, BatchedStatements statements) {
    _add(
      statements.arguments.map(
        (row) => (statements.statements[row.statementIndex], row.arguments),
      ),
    );
    return super.runBatched(executor, statements);
  }

  @override
  Future<void> runCustom(QueryExecutor executor, String statement, List<Object?> args) {
    _add([(statement, args)]);
    return super.runCustom(executor, statement, args);
  }

  @override
  Future<int> runInsert(QueryExecutor executor, String statement, List<Object?> args) {
    _add([(statement, args)]);
    return super.runInsert(executor, statement, args);
  }

  @override
  Future<int> runUpdate(QueryExecutor executor, String statement, List<Object?> args) {
    _add([(statement, args)]);
    return super.runUpdate(executor, statement, args);
  }

  void _add(Iterable<(String, List<Object?>)> statements) => _statements.addAll(
    statements.map((statement) => '${_withoutCommentsAndLayout(statement.$1)} ${statement.$2}'),
  );

  static String _withoutCommentsAndLayout(String statement) =>
      statement.replaceAll(RegExp('--.*'), '').replaceAll(RegExp(r'\s+'), ' ').trim();

  //
}

void main() {
  test('each version stands for the statements and the views of its part', () async {
    final population = _Population();
    final db = AppDb(
      executor: NativeDatabase.memory(setup: util.setupRegExp).interceptWith(population),
      populateFromCsv: false,
      startsEmpty: true,
      csvSource: const _FilesWithEveryKindOfRow(),
    );
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    final workIds = await workIdsIn(db.csvSource);
    final views = await db
        .customSelect("SELECT name, sql FROM sqlite_schema WHERE type = 'view' ORDER BY name")
        .get();
    Future<String> digestOf(List<PopulationOperation> operations) => population.digestOf(
      () => db.transaction(() => fill(db, operations, workIds)),
      definitionsByView: Map.fromEntries(
        views.map((view) => MapEntry(view.read<String>('name'), view.read<String>('sql'))),
      ),
    );

    final import = await digestOf(util.importOperations);
    final derivation = await digestOf(util.derivationOperations);

    expect(
      {'importVersion $importVersion': import, 'derivationVersion $derivationVersion': derivation},
      {
        'importVersion 1': '21fee7e5dbffb05676b7e99dc2939a40714dff1e578b053885b2edce2d214da0',
        'derivationVersion 1': 'f44b8c119538b049413c445414f364ea20c922a1ce48dbe3defda641e1f69dfc',
      },
      reason:
          'The population changed. If the same files give other rows now, raise the version. '
          'In any case, put the new digest here.',
    );
  });

  test('the files behind the versions have a value in every column', () async {
    final emptyColumns = await csvFileNames.fold(
      Future<List<String>>.syncValue(const []),
      (previous, fileName) async {
        final csvData = await const _FilesWithEveryKindOfRow().loadString(fileName);
        final [header, ...rows] = const CsvParser.withEveryCellAsText().convert(csvData);
        return [
          ...await previous,
          ...header.indexed
              .where((column) => rows.every((row) => '${row[column.$1]}'.isEmpty))
              .map((column) => '$fileName: ${column.$2}'),
        ];
      },
    );

    expect(emptyColumns, isEmpty);
  });
}
