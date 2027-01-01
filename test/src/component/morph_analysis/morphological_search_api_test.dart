import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/morph_analysis/db_util.dart' as morp_util;
import 'package:latin_reader/src/component/morph_analysis/morphological_search_api.dart';
import 'package:latin_reader/src/component/settings/general_settings_api.dart';
import 'package:latin_reader/src/core/semivowel_search.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;

/// Settings with explicit values, so the tests don't depend on the defaults
GeneralSettings _searching(SemivowelSearchRules rules) =>
    GeneralSettings(themeMode: .system, accentColor: null, semivowelSearchRules: rules);

const _neither = SemivowelSearchRules(iFindsJ: false, uFindsV: false);
const _uOnly = SemivowelSearchRules(iFindsJ: false, uFindsV: true);
const _both = SemivowelSearchRules(iFindsJ: true, uFindsV: true);

class _EmptyDb() extends AppDb {
  this : super(executor: NativeDatabase.memory(setup: util.setupRegExp));

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (m) => m.createAll());
  //
}

/// rosa (nominative rosa and ablative rosā), rosae and rosarum (rosārum), searchable through the
/// app's population step
Future<AppDb> _roses() async {
  final db = _EmptyDb();
  addTearDown(db.close);
  await db.customStatement(
    "INSERT INTO MorphologicalDetails VALUES ( 'rosa', 0, 'rosa', '', FALSE ), "
    "( 'rosae', 0, 'rosa', '', FALSE ), ( 'rosarum', 0, 'rosa', '', FALSE )",
  );
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetailInflections( form, item, cnt, partOfSpeech, stem, suffix )
        VALUES ( 'rosa', 0, 0, 'noun', 'ros', 'a' ),
               ( 'rosa', 0, 1, 'noun', 'ros', 'ā' ),
               ( 'rosae', 0, 0, 'noun', 'ros', 'ae' ),
               ( 'rosarum', 0, 0, 'noun', 'ros', 'ārum' )
    ''',
  );
  await morp_util.operations
      .singleWhere((operation) => operation.id == 'SearchableMorphDetInflections')
      .insert(db, const []);
  return db;
}

/// tres, a numeral, and nequam, which Morpheus tags as irregular
Future<AppDb> _numeralAndIrregular() async {
  final db = _EmptyDb();
  addTearDown(db.close);
  await db.customStatement(
    "INSERT INTO MorphologicalDetails VALUES ( 'tres', 0, 'tres', '', TRUE ), "
    "( 'nequam', 0, 'nequam', '', FALSE )",
  );
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetailInflections( form, item, cnt, partOfSpeech, stem )
        VALUES ( 'tres', 0, 0, 'numeral', 'trēs' ),
               ( 'nequam', 0, 0, 'irregular', 'nēquam' )
    ''',
  );
  await morp_util.operations
      .singleWhere((operation) => operation.id == 'SearchableMorphDetInflections')
      .insert(db, const []);
  return db;
}

/// servus and jūs, written with v and j, and iam, written with i, searchable through the app's
/// population step
Future<AppDb> _servusJusAndIam() async {
  final db = _EmptyDb();
  addTearDown(db.close);
  await db.customStatement(
    "INSERT INTO MorphologicalDetails VALUES ( 'servus', 0, 'servus', '', FALSE ), "
    "( 'jus', 0, 'jus1', '', FALSE ), ( 'iam', 0, 'jam', '', FALSE )",
  );
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetailInflections( form, item, cnt, partOfSpeech, stem, suffix )
        VALUES ( 'servus', 0, 0, 'noun', 'serv', 'us' ),
               ( 'jus', 0, 0, 'noun', 'jūs', NULL ),
               ( 'iam', 0, 0, 'adverb', 'iam', NULL )
    ''',
  );
  await morp_util.operations
      .singleWhere((operation) => operation.id == 'SearchableMorphDetInflections')
      .insert(db, const []);
  return db;
}

/// The analyses [text] finds, as form and count
Future<List<(String, int)>> _found(
  AppDb db,
  String text, {
  SemivowelSearchRules rules = _neither,
}) async {
  final container = ProviderContainer.test(
    overrides: [
      dbProvider.overrideWith((_) => db),
      generalSettingsProvider.overrideWithBuild((_, _) async => _searching(rules)),
    ],
  );
  final results = await container
      .listen(morphologicalSearchProvider(text).future, (_, _) {})
      .read();
  return results.map((result) => (result.form, result.cnt)).toList();
}

void main() {
  group('morphologicalSearchProvider', () {
    test('text with macrons is found anywhere in the macronized forms', () async {
      expect(
        await _found(await _roses(), 'rosā'),
        unorderedEquals([('rosa', 1), ('rosarum', 0)]),
      );
    });

    test('quoted text with macrons must match a macronized form exactly', () async {
      expect(await _found(await _roses(), '"rosā"'), [('rosa', 1)]);
    });

    test('text without macrons is found anywhere in the forms, with or without macrons', () async {
      expect(
        await _found(await _roses(), 'rosa'),
        unorderedEquals([('rosa', 0), ('rosa', 1), ('rosae', 0), ('rosarum', 0)]),
      );
    });

    test('quoted text without macrons must match a form exactly', () async {
      expect(await _found(await _roses(), '"rosa"'), unorderedEquals([('rosa', 0), ('rosa', 1)]));
    });

    test('empty text searches nothing', () async {
      expect(await _found(await _roses(), '  '), isEmpty);
    });

    test('numerals and irregular words are found like any other part of speech', () async {
      final db = await _numeralAndIrregular();
      expect(await _found(db, '"tres"'), [('tres', 0)]);
      expect(await _found(db, '"nequam"'), [('nequam', 0)]);
    });

    test('forms are found with their own j and v', () async {
      final db = await _servusJusAndIam();
      expect(await _found(db, 'servus'), [('servus', 0)]);
      expect(await _found(db, 'seruus'), isEmpty);
      expect(await _found(db, '"ius"'), isEmpty);
    });

    test('a typed u also finds v, and a typed i j, as the settings say', () async {
      final db = await _servusJusAndIam();
      expect(await _found(db, 'seruus', rules: _uOnly), [('servus', 0)]);
      expect(await _found(db, '"ius"', rules: _uOnly), isEmpty);
      expect(await _found(db, '"ius"', rules: _both), [('jus', 0)]);
    });

    test('text with macrons also finds the macronized forms with j or v', () async {
      expect(await _found(await _servusJusAndIam(), 'iūs', rules: _both), [('jus', 0)]);
    });

    test('a typed j only finds j, and what matches as typed is listed once, first', () async {
      final db = await _servusJusAndIam();
      expect(await _found(db, '"jam"', rules: _both), isEmpty);
      expect(await _found(db, 'serv', rules: _both), [('servus', 0)]);
    });
  });
}
