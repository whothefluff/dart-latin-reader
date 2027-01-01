import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:latin_reader/src/component/library/proper_noun_state.dart';
import 'package:latin_reader/src/component/morph_analysis/db_util.dart' as morphology;
import 'package:latin_reader/src/component/word_frequency/db_util.dart' as frequency;
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;

const fables = '00000000-0000-0000-0000-00000000000f';
const letters = '00000000-0000-0000-0000-00000000000e';
const lewisAndShort = '00000000-0000-0000-0000-00000000000d';

class _EmptyDb() extends AppDb {
  this : super(executor: NativeDatabase.memory(setup: util.setupRegExp));

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (m) => m.createAll());
  //
}

/// An in-memory corpus populated by the production statements.
class FrequencyCorpus() {
  this : db = _EmptyDb();

  final AppDb db;
  final Set<String> _works = {};
  final Map<String, int> _nextIdx = {};

  Future<void> addWork(String id, {String name = 'A work'}) {
    _works.add(id);
    return db.customStatement(
      '''
      INSERT INTO Works( id, name, about, uvLowercase, uvCapitals, ijLowercase, ijCapitals )
          VALUES ( unhex( ?, '-' ), ?, '', 'uv', 'UV', 'i', 'I' )
      ''',
      [id, name],
    );
  }

  Future<void> addWord(
    String workId,
    String word, {
    int times = 1,
    String? macronizedWord,
    int uncertaintyBitMask = 0,
    ProperNounState properNounState = ProperNounState.common,
    String? enclitic,
    String? expansion,
    int? numeralValue,
  }) => Future.wait(
    List.generate(times, (_) => _nextIdx.update(workId, (i) => i + 1, ifAbsent: () => 0)).map(
      (idx) => db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, properNounState, tokenType,
                                  sentenceIdx, wordIdx, enclitic, expansion, macronizedWord,
                                  uncertaintyBitMask, numeralValue )
            VALUES ( unhex( ?, '-' ), ?, ?, '1', ?, ?, 0, ?, ?, ?, ?, ?, ? )
        ''',
        [
          workId,
          idx,
          word,
          properNounState.code,
          // tokenType: a numeral, a word, or an abbreviation when it has an expansion
          if (numeralValue != null) 3 else if (expansion == null) 1 else 2,
          idx,
          enclitic,
          expansion,
          macronizedWord ?? word,
          uncertaintyBitMask,
          numeralValue,
        ],
      ),
    ),
  );

  /// Adds an analysis of [form] under [dictionaryRef] and [sublemma] ('' for the entry's own
  /// lemma), spelled [macronizedForm] when given.
  Future<void> addAnalysis(
    String form,
    String dictionaryRef, {
    String sublemma = '',
    String? macronizedForm,
    bool isNumberWord = false,
  }) async {
    await db.customStatement(
      '''
      INSERT INTO MorphologicalDetails( form, item, dictionaryRef, sublemma, isNumberWord )
          SELECT ?, COUNT( * ), ?, ?, ? FROM MorphologicalDetails WHERE form = ?
      ''',
      [form, dictionaryRef, sublemma, isNumberWord, form],
    );
    if (macronizedForm != null) {
      await db.customStatement(
        '''
        INSERT INTO MorphologicalDetailInflections( form, item, cnt, partOfSpeech, stem )
            SELECT ?, MAX( item ), 0, 'noun', ? FROM MorphologicalDetails WHERE form = ?
        ''',
        [form, macronizedForm, form],
      );
    }
  }

  /// Adds the Lewis & Short entry [entryKey], and resolves [dictionaryRef] to it.
  Future<void> addLnsEntry(String dictionaryRef, String entryKey) async {
    await db.customStatement(
      '''
      INSERT OR IGNORE INTO Dictionaries( id, name, language, publisher, publicationDate )
          VALUES ( unhex( ?, '-' ), 'Lewis & Short', 'Latin', '', '1879-01-01' )
      ''',
      [lewisAndShort],
    );
    await db.customStatement(
      '''
      INSERT OR IGNORE INTO DictionaryEntries( dictionary, key, idx )
          SELECT unhex( ?, '-' ), ?, COUNT( * ) FROM DictionaryEntries
      ''',
      [lewisAndShort, entryKey],
    );
    await db.customStatement(
      'INSERT INTO LnsRefResolutions( dictionaryRef, lnsEntryKey ) VALUES ( ?, ? )',
      [dictionaryRef, entryKey],
    );
  }

  Future<void> populate() => populateFrequencyTables(db, _works.toList());

  Future<void> close() => db.close();
  //
}

/// Fills the tables of the candidate analyses and of frequency for the works in [workIds], with the
/// production statements.
Future<void> populateFrequencyTables(AppDb db, List<String> workIds) => db.transaction(
  () =>
      [
        morphology.operations.singleWhere(
          (operation) => operation.id == 'CountableWordCandidateAnalyses',
        ),
        ...frequency.operations,
      ].fold(
        Future<void>.value(),
        (previous, operation) => previous.then((_) => operation.insert(db, workIds)),
      ),
);
