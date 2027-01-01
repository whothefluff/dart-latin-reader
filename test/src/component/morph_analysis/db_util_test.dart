import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/morph_analysis/db_util.dart' as morphology;
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;

import '../word_frequency/frequency_corpus.dart';

/// CSV files written by the test, by name
class const _CsvFiles(final Map<String, String> _files) implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async => _files[fileName]!;
  //
}

/// The app's schema, empty, to import `csvFiles` into
class _EmptyDb(
  util.CsvSource csvFiles,
) extends AppDb {
  this
    : super(
        executor: NativeDatabase.memory(setup: util.setupRegExp),
        csvSource: csvFiles,
      );

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (m) => m.createAll());
  //
}

/// Returns each word of the fables with each of its candidate lemmas, in the order of the text.
Future<List<(String, String)>> _candidateLemmas(FrequencyCorpus corpus) async {
  final rows = await corpus.db.customSelect('''
    SELECT WorkContents.word, Details.dictionaryRef
        FROM WorkContents
        INNER JOIN CountableWordCandidateAnalyses AS Candidates
            ON Candidates.workId = WorkContents.workId
               AND Candidates.idx = WorkContents.idx
        INNER JOIN MorphologicalDetails AS Details
            ON Details.form = Candidates.form
               AND Details.item = Candidates.item
        ORDER BY WorkContents.idx, Details.dictionaryRef''').get();
  return rows.map((row) => (row.read<String>('word'), row.read<String>('dictionaryRef'))).toList();
}

void main() {
  test("the import keeps each analysis's sublemma, '' for the entry's own lemma", () async {
    final db = _EmptyDb(
      const _CsvFiles({
        'morphological_details.csv':
            'form,item,dictionaryRef,sublemma,isNumberWord\n'
            'Dardaniae,0,Dardanus1,Dardania,False\n'
            'Dardaniae,1,Dardani,Dardania,False\n'
            'Dardanum,0,Dardanus1,,False\n',
      }),
    );
    addTearDown(db.close);

    await morphology.operations
        .singleWhere((operation) => operation.id == 'MorphologicalDetails')
        .insert(db, const []);

    final rows = await db.customSelect('''
      SELECT form, item, dictionaryRef, sublemma
          FROM MorphologicalDetails
          ORDER BY form, item''').get();
    expect(rows.map((row) => row.data.values.toList()), [
      ['Dardaniae', 0, 'Dardanus1', 'Dardania'],
      ['Dardaniae', 1, 'Dardani', 'Dardania'],
      ['Dardanum', 0, 'Dardanus1', ''],
    ]);
  });

  group('the candidate lemmas of a numeral', () {
    late FrequencyCorpus corpus;

    setUp(() async {
      corpus = FrequencyCorpus();
      await corpus.addWork(fables);
    });

    tearDown(() => corpus.close());

    test('are number words alone, unlike those of a word with the same spelling', () async {
      await corpus.addWord(fables, 'X', expansion: 'decimae', numeralValue: 10);
      await corpus.addWord(fables, 'decimae');
      await corpus.addAnalysis('decimae', 'decima');
      await corpus.addAnalysis('decimae', 'decimus', isNumberWord: true);
      await corpus.populate();

      expect(await _candidateLemmas(corpus), [
        ('X', 'decimus'),
        ('decimae', 'decima'),
        ('decimae', 'decimus'),
      ]);
    });

    test('are its number word alone, even where only another lemma has its macrons', () async {
      await corpus.addWord(fables, 'IX', expansion: 'novem', numeralValue: 9);
      await corpus.addAnalysis('novem', 'novem', macronizedForm: 'nōvem', isNumberWord: true);
      await corpus.addAnalysis('novem', 'novo', macronizedForm: 'novem');
      await corpus.populate();

      expect(await _candidateLemmas(corpus), [('IX', 'novem')]);
    });
  });
}
