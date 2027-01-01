import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/morph_analysis/numeral_readings_api.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;

class _EmptyDb() extends AppDb {
  this : super(executor: NativeDatabase.memory(setup: util.setupRegExp));

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (m) => m.createAll());
  //
}

/// The readings that Morpheus gives some words of numerals, ducentis under duco and decima under
/// the noun decima too, and octo without the text's long o.
Future<AppDb> _wordsOfNumerals() async {
  final db = _EmptyDb();
  addTearDown(db.close);
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetails
        VALUES ( 'trecenta', 0, 'trecenti', '', TRUE ),
               ( 'sexaginta', 0, 'sexaginta', '', TRUE ),
               ( 'octo', 0, 'octo', '', TRUE ),
               ( 'ducentis', 0, 'ducenti', '', TRUE ),
               ( 'ducentis', 1, 'duco', '', FALSE ),
               ( 'quinquaginta', 0, 'quinquaginta', '', TRUE ),
               ( 'decima', 0, 'decimus1', '', TRUE ),
               ( 'decima', 1, 'decima', '', FALSE )
    ''',
  );
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetailInflections( form, item, cnt, partOfSpeech, stem, suffix )
        VALUES ( 'trecenta', 0, 0, 'adjective', 'trecent', 'a' ),
               ( 'sexaginta', 0, 0, 'numeral', 'sexāgintā', NULL ),
               ( 'octo', 0, 0, 'numeral', 'octo', NULL ),
               ( 'ducentis', 0, 0, 'adjective', 'ducent', 'īs' ),
               ( 'ducentis', 1, 0, 'adjective', 'dūcent', 'is' ),
               ( 'quinquaginta', 0, 0, 'numeral', 'quīnquāgintā', NULL ),
               ( 'decima', 0, 0, 'adjective', 'decim', 'a' ),
               ( 'decima', 0, 1, 'adjective', 'decim', 'ā' ),
               ( 'decima', 1, 0, 'noun', 'decim', 'a' )
    ''',
  );
  await db.customStatement(
    '''
    INSERT INTO LnsRefResolutions
        VALUES ( 'trecenti', NULL ), ( 'sexaginta', NULL ), ( 'octo', NULL ), ( 'ducenti', NULL ),
               ( 'duco', NULL ), ( 'quinquaginta', NULL ), ( 'decimus1', NULL ), ( 'decima', NULL )
    ''',
  );
  return db;
}

void main() {
  group('numeralReadingsProvider', () {
    late ProviderContainer container;

    setUp(() async {
      final db = await _wordsOfNumerals();
      container = ProviderContainer.test(overrides: [dbProvider.overrideWith((_) => db)]);
    });

    Future<NumeralReadings> readingsOf(String expansion, {required bool matchMacrons}) => container
        .listen(numeralReadingsProvider(expansion, matchMacrons: matchMacrons).future, (_, _) {})
        .read();

    /// Returns each word and the spellings of its readings.
    List<(String, String)> spellingsIn(NumeralReadings readings) => readings
        .map((word) => (word.word, word.analyses.map((a) => a.macronizedForm).join(', ')))
        .toList();

    test('the words keep their order, one without a reading with its macrons too', () async {
      final readings = await readingsOf('trecenta sexāgintā octō', matchMacrons: true);

      expect(spellingsIn(readings), [
        ('trecenta', 'trecenta'),
        ('sexāgintā', 'sexāgintā'),
        ('octō', ''),
      ]);
      expect(readings.map((word) => word.hasOtherMacronsInMorpheus), [false, false, true]);
    });

    test('each word has all its readings without a comparison of the macrons', () async {
      final ccclxviii = await readingsOf('trecenta sexāgintā octō', matchMacrons: false);
      final x = await readingsOf('decima', matchMacrons: false);

      expect(spellingsIn(ccclxviii), [
        ('trecenta', 'trecenta'),
        ('sexāgintā', 'sexāgintā'),
        ('octō', 'octo'),
      ]);
      expect(ccclxviii.map((word) => word.hasOtherMacronsInMorpheus), [false, false, true]);
      expect(spellingsIn(x), [('decima', 'decima, decimā')]);
    });

    test('the macrons of a numeral of one word without any are compared too', () async {
      final readings = await readingsOf('decima', matchMacrons: true);

      expect(spellingsIn(readings), [('decima', 'decima')]);
      expect(readings.single.hasOtherMacronsInMorpheus, isTrue);
    });

    test('a word has no reading that is no number word, whatever the macrons', () async {
      Future<Iterable<String>> lemmasOf(String expansion, {required bool matchMacrons}) async =>
          (await readingsOf(
            expansion,
            matchMacrons: matchMacrons,
          )).expand((word) => word.analyses).map((analysis) => analysis.dictionaryRef);

      expect(
        await lemmasOf('ducentīs quīnquāgintā', matchMacrons: true),
        ['ducenti', 'quinquaginta'],
      );
      expect(
        await lemmasOf('ducentis quinquaginta', matchMacrons: false),
        ['ducenti', 'quinquaginta'],
      );
    });

    test('a word that Morpheus lacks has no reading, and none with other macrons', () async {
      final readings = await readingsOf('undēvīgintī', matchMacrons: true);

      expect(readings.single.analyses, isEmpty);
      expect(readings.single.hasOtherMacronsInMorpheus, isFalse);
    });
  });
}
