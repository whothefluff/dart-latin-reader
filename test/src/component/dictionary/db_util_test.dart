import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/dictionary/db_util.dart' as dictionary;
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;

const _lewisAndShort = '00000000-0000-0000-0000-00000000000a';

const _dictionaries =
    'id,name,language,publisher,publicationDate\n'
    '$_lewisAndShort,Lewis & Short,EN,Harper and Brothers,1879-07-01\n';

/// CSV files written by the test, by name
class _CsvFiles implements util.CsvSource {
  const _CsvFiles(
    this._files,
  );

  final Map<String, String> _files;

  @override
  Future<String> loadString(String fileName) async => _files[fileName]!;
  //
}

/// The app's schema, empty, to import `csvFiles` into
class _EmptyDb extends AppDb {
  _EmptyDb(
    util.CsvSource csvFiles,
  ) : super(
        executor: NativeDatabase.memory(setup: util.setupRegExp),
        csvSource: csvFiles,
      );

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (m) => m.createAll());
  //
}

Future<void> _import(AppDb db, List<String> operationIds) => operationIds.fold(
  Future<void>.value(),
  (imported, id) => imported.then(
    (_) => dictionary.operations.singleWhere((operation) => operation.id == id).insert(db),
  ),
);

void main() {
  test('the import keeps the key of the entry false', () async {
    final db = _EmptyDb(
      const _CsvFiles({
        'dictionaries.csv': _dictionaries,
        'dictionary_entries.csv':
            'dictionary,lemma,partOfSpeech,inflection,index\n'
            '$_lewisAndShort,false,adverb,indeclinable,0\n',
      }),
    );
    addTearDown(db.close);

    await _import(db, ['Dictionaries', 'DictionaryEntries']);

    final rows = await db.customSelect('SELECT key FROM DictionaryEntries').get();
    expect(rows.map((row) => row.data.values.toList()), [
      ['false'],
    ]);
  });

  test("the import keeps a sense's levels character for character", () async {
    final db = _EmptyDb(
      const _CsvFiles({
        'dictionaries.csv': _dictionaries,
        'dictionary_entries.csv':
            'dictionary,lemma,partOfSpeech,inflection,index\n'
            '$_lewisAndShort,ago,verb,"ēgi, actum, 3",0\n',
        'dict_entry_senses.csv':
            'dictionary,lemma,level,prettyLevel,content\n'
            '$_lewisAndShort,ago,002.010,2.10,To drive.\n',
      }),
    );
    addTearDown(db.close);

    await _import(db, ['Dictionaries', 'DictionaryEntries', 'DictEntrySenses']);

    final rows = await db.customSelect('SELECT lvl, prettyLevel FROM DictEntrySenses').get();
    expect(rows.map((row) => row.data.values.toList()), [
      ['002.010', '2.10'],
    ]);
  });

  test("the import keeps a quoted content's comma, quotation marks and line break", () async {
    final db = _EmptyDb(
      const _CsvFiles({
        'dictionaries.csv': _dictionaries,
        'dictionary_entries.csv':
            'dictionary,lemma,partOfSpeech,inflection,index\n'
            '$_lewisAndShort,dactylus,noun,i,0\n',
        'dict_entry_senses.csv':
            'dictionary,lemma,level,prettyLevel,content\n'
            '$_lewisAndShort,dactylus,002,2,"A sort of muscle: ""ab unguium similitudine, ""\n'
            'Plin. 9, 61."\n',
      }),
    );
    addTearDown(db.close);

    await _import(db, ['Dictionaries', 'DictionaryEntries', 'DictEntrySenses']);

    final rows = await db.customSelect('SELECT content FROM DictEntrySenses').get();
    expect(rows.map((row) => row.data.values.toList()), [
      ['A sort of muscle: "ab unguium similitudine, "\nPlin. 9, 61.'],
    ]);
  });
}
