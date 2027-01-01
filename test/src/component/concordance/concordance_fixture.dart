import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:latin_reader/src/component/concordance/db_util.dart' as concordance;
import 'package:latin_reader/src/component/library/proper_noun_state.dart';
import 'package:latin_reader/src/component/morph_analysis/db_util.dart' as morphology;
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;

const work = '00000000-0000-0000-0000-000000000001';
const otherWork = '00000000-0000-0000-0000-000000000002';
const dictionary = '00000000-0000-0000-0000-000000000003';

/// The app's schema, empty: each test inserts the rows it needs
class FixtureDb() extends AppDb {
  this : super(executor: NativeDatabase.memory(setup: util.setupRegExp));

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (m) => m.createAll());
  //
}

Future<void> seedCatalog(AppDb db) async {
  await db.customStatement(
    "INSERT INTO Works VALUES (unhex( ?, '-' ), ?, ?, 'uv', 'UV', 'i', 'I'), (unhex( ?, '-' ), ?, ?, 'uv', 'UV', 'i', 'I')",
    [work, 'Fables', '', otherWork, 'Other work', ''],
  );
  await db.customStatement("INSERT INTO Dictionaries VALUES (unhex( ?, '-' ), ?, ?, ?, ?)", [
    dictionary,
    'Lewis & Short',
    'Latin',
    '',
    '1879-01-01',
  ]);
}

/// A token of [workId]. Its word position is [idx] unless [position] says
/// otherwise, and punctuation (type 4 and up) has none
Future<void> token(
  AppDb db,
  int idx,
  String word, {
  String workId = work,
  String? macron,
  int uncertaintyBitMask = 0,
  int sentence = 0,
  int? position,
  int type = 1,
  ProperNounState proper = ProperNounState.common,
  String? enclitic,
  String? expansion,
  int? numeralValue,
}) => db.customStatement(
  '''
  INSERT INTO WorkContents(workId, idx, word, sourceReference, properNounState,
    tokenType, sentenceIdx, wordIdx, enclitic, expansion, macronizedWord, uncertaintyBitMask,
    numeralValue)
  VALUES (unhex( ?, '-' ), ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
''',
  [
    workId,
    idx,
    word,
    '1.${sentence + 1}',
    if (type >= 4) null else proper.code,
    type,
    sentence,
    if (type >= 4) null else position ?? idx,
    enclitic,
    expansion,
    macron ?? word,
    uncertaintyBitMask,
    numeralValue,
  ],
);

/// Adds analysis [item] of [form] under [reference] and [sublemma] ('' for the entry's own lemma),
/// with inflection [count], spelled [macronizedForm] (as [form] when absent).
Future<void> analysis(
  AppDb db,
  String form,
  String reference, {
  String sublemma = '',
  int item = 0,
  int count = 0,
  String? macronizedForm,
  bool isNumberWord = false,
  String pos = 'noun',
  String? gender,
  String? number,
  String? declension,
  String? gramCase,
  String? verbForm,
  String? person,
}) async {
  await db.customStatement(
    'INSERT OR IGNORE INTO MorphologicalDetails VALUES (?, ?, ?, ?, ?)',
    [
      form,
      item,
      reference,
      sublemma,
      isNumberWord,
    ],
  );
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetailInflections(form, item, cnt, partOfSpeech, stem,
      gender, number, declension, gramCase, verbForm, person)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
  ''',
    [
      form,
      item,
      count,
      pos,
      macronizedForm ?? form,
      gender,
      number,
      declension,
      gramCase,
      verbForm,
      person,
    ],
  );
}

/// [reference] resolves to the L&S entry [entryKey]
Future<void> resolution(AppDb db, String reference, String entryKey) async {
  await db.customStatement('INSERT INTO LnsRefResolutions VALUES (?, ?)', [reference, entryKey]);
  await db.customStatement(
    '''
    INSERT OR IGNORE INTO DictionaryEntries(dictionary, key, idx)
    SELECT unhex( ?, '-' ), ?, COUNT(*) FROM DictionaryEntries
  ''',
    [dictionary, entryKey],
  );
}

/// Fills the tables the concordance reads. Rerun after inserting rows
Future<void> populateConcordanceTables(AppDb db) async {
  final steps = [
    morphology.operations.singleWhere(
      (operation) => operation.id == 'CountableWordCandidateAnalyses',
    ),
    ...concordance.operations,
  ];
  await steps.reversed.fold(
    Future<void>.value(),
    (previous, step) => previous.then((_) => step.delete(db)),
  );
  await steps.fold(
    Future<void>.value(),
    (previous, step) => previous.then((_) => step.insert(db, const [work, otherWork])),
  );
}
