import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/uuid_converter.dart';
import 'package:path/path.dart' as p;

const _carminaPrima = 'Carmina Prima';
const _carminaAltera = 'Carmina Altera';
final Uint8List _fictorId = const UuidConverter().toSql('00000000-0000-4000-8000-000000000011');

/// The producer's aggregate of two works by one author, populated by the app's importer.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final fixtureDirectory = Directory('test/fixtures/two_works_by_one_author');
  final fixture = _FixtureCsvSource(fixtureDirectory);
  late AppDb db;

  setUpAll(() async {
    db = AppDb(
      executor: NativeDatabase.memory(setup: util.setupRegExp),
      populateFromCsv: true,
      csvSource: fixture,
    );
    // Opening the database runs every population step and integrity check
    await db.customSelect('SELECT 1').get();
  });

  tearDownAll(() async => await db.close());

  /// Returns the values of each row that [sql] selects, in the order of its columns.
  Future<List<List<Object?>>> rows(String sql) async =>
      (await db.customSelect(sql).get()).map((row) => row.data.values.toList()).toList();

  test('reads every CSV file in the fixture, and no other file', () {
    final csvFileNames = fixtureDirectory
        .listSync()
        .map((entry) => p.basename(entry.path))
        .where((name) => name.endsWith('.csv'));

    expect(fixture.servedFileNames, unorderedEquals(csvFileNames));
  });

  test('fills each table with the stated number of rows', () async {
    final tables = await rows('''
      SELECT name
          FROM sqlite_master AS Tables
          WHERE type = 'table'
                AND SUBSTR( name, 1, 7 ) <> 'sqlite_'
                AND NOT EXISTS ( SELECT 1 -- FTS5's shadow tables
                                     FROM sqlite_master AS Search
                                     WHERE Search.sql LIKE 'CREATE VIRTUAL TABLE%'
                                           AND SUBSTR( Tables.name, 1, LENGTH( Search.name ) + 1 )
                                               = Search.name || '_' )''');
    final rowCounts = Map.fromEntries(
      await Future.wait(
        tables.map((table) async {
          final count = await rows('SELECT COUNT( * ) FROM "${table.single}"');
          return MapEntry(table.single, count.single.single);
        }),
      ),
    );

    expect(
      rowCounts,
      {
        'Authors': 1,
        'AuthorAbbreviations': 1,
        'Works': 2,
        'WorkAbbreviations': 0,
        'WorkContents': 43,
        'WorkContentSubdivisions': 15,
        'WorkContentSupplementary': 2,
        'WorkContentRomanDays': 3,
        'UnambiguousMacronizations': 21,
        'WorkMacronizations': 6,
        'AuthorsAndWorks': 2,
        'InstalledEditions': 0,
        'RemovedWorks': 0,
        'EditionIds': 0,
        'MorphologicalDetails': 26,
        'MorphologicalDetailInflections': 88,
        'SearchableMorphDetInflections': 88,
        'CountableWordCandidateAnalyses': 35,
        'Dictionaries': 1,
        'DictionaryEntries': 28,
        'DictEntrySenses': 0,
        'DictEntrySenseQuotes': 0,
        'DictionaryAlphabets': 11,
        'SearchableDictionaryEntries': 28,
        'LnsRefResolutions': 23,
        'ScopedFormFreq': 24,
        'ResolvedFreqMorphForms': 27,
        'ScopedFormLemmaFreq': 27,
        'ScopedLemmaFreq': 24,
        'ScopedFreqTotals': 2,
        'ScopedLookupFreq': 24,
        'ScopedLookupLemmas': 27,
        'ConcordanceDetails': 21,
        'ConcordanceDetailInflections': 73,
        'ConcordanceResolvedLnsRefs': 19,
        'ConcordanceWorkContents': 43,
        'ConcordanceCountableWordCandidateAnalyses': 35,
        'ConcordanceSpellingsWithSemivowels': 3,
        'DataVersion': 1,
        'LibraryVersions': 0,
      },
    );
  });

  test('imports the author of both works once', () async {
    expect(
      await rows('SELECT id, name, about, image FROM Authors'),
      [
        [_fictorId, 'Fictor', 'An invented poet.', utf8.encode('fixture')],
      ],
    );
    expect(
      await rows('SELECT authorId, id, val FROM AuthorAbbreviations'),
      [
        [_fictorId, 0, 'Fict.'],
      ],
    );
    expect(
      await rows('''
        SELECT AuthorsAndWorks.authorId, Works.name
            FROM AuthorsAndWorks
            INNER JOIN Works
                ON Works.id = AuthorsAndWorks.workId
            ORDER BY Works.id'''),
      [
        [_fictorId, _carminaPrima],
        [_fictorId, _carminaAltera],
      ],
    );
  });

  test('imports both works and their subdivisions', () async {
    expect(
      await rows('''
        SELECT name, about, uvLowercase, uvCapitals, ijLowercase, ijCapitals
            FROM Works
            ORDER BY id'''),
      [
        [_carminaPrima, 'The first invented work.', 'uv', 'UV', 'i', 'I'],
        [_carminaAltera, 'The second invented work.', 'uv', 'UV', 'i', 'I'],
      ],
    );
    expect(
      await rows('''
        SELECT Works.name AS work, Division.typ, Division.cnt, Division.name,
               Parent.typ AS parentTyp, Division.fromIndex, Division.toIndex, Division.editionLabel
            FROM WorkContentSubdivisions AS Division
            INNER JOIN Works
                ON Works.id = Division.workId
            LEFT JOIN WorkContentSubdivisions AS Parent
                ON Parent.workId = Division.workId
                   AND Parent.node = Division.parent
            ORDER BY Division.workId, Division.node'''),
      [
        [_carminaPrima, 'POEM', 0, 'Ad amicum', null, 0, 15, '1'],
        [_carminaPrima, 'TITL', 0, 'Ad amicum', 'POEM', 0, 1, null],
        [_carminaPrima, 'VERS', 0, 'Levis et Roma est.', 'POEM', 2, 6, '1'],
        [_carminaPrima, 'VERS', 1, 'et levis aura.', 'POEM', 7, 10, '2'],
        [_carminaPrima, 'VERS', 2, 'Idibus illi est XXXX.', 'POEM', 11, 15, '3'],
        [_carminaAltera, 'BOOK', 0, '', null, 0, 26, '1'],
        [_carminaAltera, 'POEM', 0, 'De speculo', 'BOOK', 0, 9, '10'],
        [_carminaAltera, 'TITL', 0, 'De speculo', 'POEM', 0, 1, null],
        [_carminaAltera, 'VERS', 0, 'levis speculum et Roma.', 'POEM', 2, 6, '1'],
        [_carminaAltera, 'VERS', 1, 'est levis.', 'POEM', 7, 9, '2'],
        [_carminaAltera, 'POEM', 1, '', 'BOOK', 10, 26, '10a'],
        [_carminaAltera, 'VERS', 0, 'Roma est.', 'POEM', 10, 12, '1'],
        [_carminaAltera, 'VERS', 1, "levi's.", 'POEM', 13, 16, '2'],
        [_carminaAltera, 'VERS', 2, 'Auamma illi.', 'POEM', 17, 19, '3'],
        [
          _carminaAltera,
          'VERS',
          3,
          'Tertium vel pridie Kalendas Apriles est.',
          'POEM',
          20,
          26,
          '4',
        ],
      ],
    );
  });

  test('imports every token of both works', () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Token.idx, Token.word, Token.sourceReference,
               Token.properNounState, Token.tokenType, Token.sentenceIdx, Token.wordIdx,
               Token.enclitic, Token.expansion, Token.ictusBitMask, Token.italicBitMask,
               Token.boldBitMask, Token.overlineBitMask, Token.boxBitMask
            FROM WorkContents AS Token
            INNER JOIN Works
                ON Works.id = Token.workId
            ORDER BY Token.workId, Token.idx'''),
      [
        [_carminaPrima, 0, 'Ad', '1', 0, 1, 0, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 1, 'amicum', '1', 0, 1, 0, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 2, 'Levis', '1.1', 0, 1, 1, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 3, 'et', '1.1', 0, 1, 1, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 4, 'Roma', '1.1', 1, 1, 1, 2, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 5, 'est', '1.1', 0, 1, 1, 3, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 6, '.', '1.1', null, 4, 1, null, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 7, 'et', '1.2', 0, 1, 2, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 8, 'levis', '1.2', 0, 1, 2, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 9, 'aura', '1.2', 0, 1, 2, 2, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 10, '.', '1.2', null, 4, 2, null, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 11, 'Idibus', '1.3', 0, 1, 3, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 12, 'illi', '1.3', 0, 1, 3, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 13, 'est', '1.3', 0, 1, 3, 2, null, null, 0, 0, 0, 0, 0],
        [_carminaPrima, 14, 'XXXX', '1.3', 0, 3, 3, 3, null, 'quadrāgiēs', 0, 1, 3, 7, 15],
        [_carminaPrima, 15, '.', '1.3', null, 4, 3, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 0, 'De', '1.10', 0, 1, 0, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 1, 'speculo', '1.10', 0, 1, 0, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 2, 'levis', '1.10.1', 0, 1, 1, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 3, 'speculum', '1.10.1', 0, 1, 1, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 4, 'et', '1.10.1', 0, 1, 1, 2, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 5, 'Roma', '1.10.1', 1, 1, 1, 3, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 6, '.', '1.10.1', null, 4, 1, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 7, 'est', '1.10.2', 0, 1, 2, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 8, 'levis', '1.10.2', 0, 1, 2, 1, null, null, 2, 0, 0, 0, 0],
        [_carminaAltera, 9, '.', '1.10.2', null, 4, 2, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 10, 'Roma', '1.10a.1', 1, 1, 3, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 11, 'est', '1.10a.1', 0, 1, 3, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 12, '.', '1.10a.1', null, 4, 3, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 13, 'levi', '1.10a.2', 0, 1, 4, 0, null, 'lēvis', 0, 0, 0, 0, 0],
        [_carminaAltera, 14, "'", '1.10a.2', null, 4, 4, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 15, 's', '1.10a.2', 0, 1, 4, 1, null, 'es', 0, 0, 0, 0, 0],
        [_carminaAltera, 16, '.', '1.10a.2', null, 4, 4, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 17, 'Auamma', '1.10a.3', null, 6, 5, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 18, 'illi', '1.10a.3', null, 6, 5, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 19, '.', '1.10a.3', null, 4, 5, null, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 20, 'Tertium', '1.10a.4', 2, 1, 6, 0, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 21, 'vel', '1.10a.4', 0, 1, 6, 1, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 22, 'pridie', '1.10a.4', 0, 1, 6, 2, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 23, 'Kalendas', '1.10a.4', 1, 1, 6, 3, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 24, 'Apriles', '1.10a.4', 1, 1, 6, 4, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 25, 'est', '1.10a.4', 0, 1, 6, 5, null, null, 0, 0, 0, 0, 0],
        [_carminaAltera, 26, '.', '1.10a.4', null, 4, 6, null, null, null, 0, 0, 0, 0, 0],
      ],
    );
  });

  test('imports the value of the one numeral of both works', () async {
    expect(
      await rows('SELECT word, numeralValue FROM WorkContents WHERE numeralValue IS NOT NULL'),
      [
        ['XXXX', 4000000],
      ],
    );
  });

  test('imports the rows of a language and a date, the date character for character', () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Supplementary.typ, Supplementary.cnt, Supplementary.fromIndex,
               Supplementary.toIndex, Supplementary.val
            FROM WorkContentSupplementary AS Supplementary
            INNER JOIN Works
                ON Works.id = Supplementary.workId
            ORDER BY Supplementary.workId, Supplementary.typ, Supplementary.cnt'''),
      [
        [_carminaPrima, 'DATE', 0, 11, 11, '-0065'],
        [_carminaAltera, 'LANG', 0, 17, 18, 'xpu-Latn'],
      ],
    );
  });

  test('imports the rows of a day without its month and of two alternative days', () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Day.fromIndex, Day.toIndex, Day.position, Day.reference,
               Day.referenceMonth, Day.offsetDays, Day.month, Day.dayOfMonth, Day.isApproximate,
               Day.isAnAlternative
            FROM WorkContentRomanDays AS Day
            INNER JOIN Works
                ON Works.id = Day.workId
            ORDER BY Day.workId, Day.fromIndex, Day.position'''),
      [
        [_carminaPrima, 11, 11, 0, 'ides', null, 0, null, null, 0, 0],
        [_carminaAltera, 20, 24, 0, 'kalends', 4, -2, 3, 30, 0, 1],
        [_carminaAltera, 20, 24, 1, 'kalends', 4, -1, 3, 31, 0, 1],
      ],
    );
  });

  test('marks the tokens of each title', () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Token.idx
            FROM WorkContents AS Token
            INNER JOIN Works
                ON Works.id = Token.workId
            WHERE Token.isTitle
            ORDER BY Token.workId, Token.idx'''),
      [
        [_carminaPrima, 0],
        [_carminaPrima, 1],
        [_carminaAltera, 0],
        [_carminaAltera, 1],
      ],
    );
  });

  test('gives each token the macronization that the producer intends', () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Token.idx, Token.word, Token.macronizedWord,
               Token.uncertaintyBitMask
            FROM WorkContents AS Token
            INNER JOIN Works
                ON Works.id = Token.workId
            ORDER BY Token.workId, Token.idx'''),
      [
        [_carminaPrima, 0, 'Ad', 'Ad', 0],
        [_carminaPrima, 1, 'amicum', 'amīcum', 0],
        [_carminaPrima, 2, 'Levis', 'Levis', 0],
        [_carminaPrima, 3, 'et', 'et', 0],
        [_carminaPrima, 4, 'Roma', 'Rōma', 0],
        [_carminaPrima, 5, 'est', 'est', 0],
        [_carminaPrima, 6, '.', '.', 0],
        [_carminaPrima, 7, 'et', 'et', 0],
        [_carminaPrima, 8, 'levis', 'levis', 0],
        [_carminaPrima, 9, 'aura', 'aura', 0],
        [_carminaPrima, 10, '.', '.', 0],
        [_carminaPrima, 11, 'Idibus', 'Īdibus', 0],
        [_carminaPrima, 12, 'illi', 'illī', 0],
        [_carminaPrima, 13, 'est', 'est', 0],
        [_carminaPrima, 14, 'XXXX', 'XXXX', 0],
        [_carminaPrima, 15, '.', '.', 0],
        [_carminaAltera, 0, 'De', 'Dē', 0],
        [_carminaAltera, 1, 'speculo', 'speculō', 0],
        [_carminaAltera, 2, 'levis', 'lēvis', 0],
        [_carminaAltera, 3, 'speculum', 'speculum', 0],
        [_carminaAltera, 4, 'et', 'et', 0],
        [_carminaAltera, 5, 'Roma', 'Rōma', 0],
        [_carminaAltera, 6, '.', '.', 0],
        [_carminaAltera, 7, 'est', 'est', 0],
        [_carminaAltera, 8, 'levis', 'levis', 2],
        [_carminaAltera, 9, '.', '.', 0],
        [_carminaAltera, 10, 'Roma', 'Rōma', 0],
        [_carminaAltera, 11, 'est', 'est', 0],
        [_carminaAltera, 12, '.', '.', 0],
        [_carminaAltera, 13, 'levi', 'lēvi', 0],
        [_carminaAltera, 14, "'", "'", 0],
        [_carminaAltera, 15, 's', 's', 0],
        [_carminaAltera, 16, '.', '.', 0],
        [_carminaAltera, 17, 'Auamma', 'Auamma', 0],
        [_carminaAltera, 18, 'illi', 'illi', 0],
        [_carminaAltera, 19, '.', '.', 0],
        [_carminaAltera, 20, 'Tertium', 'Tertium', 0],
        [_carminaAltera, 21, 'vel', 'vel', 0],
        [_carminaAltera, 22, 'pridie', 'prīdiē', 0],
        [_carminaAltera, 23, 'Kalendas', 'Kalendās', 0],
        [_carminaAltera, 24, 'Apriles', 'Aprīlēs', 0],
        [_carminaAltera, 25, 'est', 'est', 0],
        [_carminaAltera, 26, '.', '.', 0],
      ],
    );
  });

  test('imports the analyses that have a lemma, with their inflections', () async {
    expect(
      await rows('''
        SELECT Details.form, Details.item, Details.dictionaryRef,
               COUNT( Inflections.cnt ) AS inflections
            FROM MorphologicalDetails AS Details
            LEFT JOIN MorphologicalDetailInflections AS Inflections
                ON Inflections.form = Details.form
                   AND Inflections.item = Details.item
            GROUP BY Details.form, Details.item
            ORDER BY Details.form, Details.item'''),
      [
        ['Apriles', 0, 'Aprilis', 9],
        ['Kalendas', 0, 'Kalendae', 1],
        ['Roma', 0, 'Roma', 3],
        ['Tertium', 1, 'Tertius', 2],
        ['ad', 0, 'ad', 1],
        ['amicum', 0, 'amicus1', 6],
        ['amicum', 1, 'amicus2', 2],
        ['aura', 0, 'aura', 3],
        ['aura', 1, 'auro', 1],
        ['aura', 2, 'aurum', 3],
        ['de', 0, 'de', 2],
        ['est', 0, 'edo1', 1],
        ['est', 1, 'sum1', 1],
        ['et', 0, 'et', 1],
        ['illi', 0, 'ille', 5],
        ['illi', 1, 'illic1', 2],
        ['levi', 0, 'levis1', 6],
        ['levi', 1, 'levis2', 6],
        ['levi', 2, 'lino', 1],
        ['levis', 0, 'levis1', 9],
        ['levis', 1, 'levis2', 9],
        ['pridie', 0, 'pridie', 1],
        ['speculo', 0, 'speculum', 2],
        ['speculum', 0, 'speculum', 4],
        ['tertium', 0, 'tertius', 6],
        ['vel', 0, 'vel', 1],
      ],
    );
  });

  test('marks the ordinal tertius as a number word, and not the name Tertius', () async {
    expect(
      await rows('''
        SELECT form, dictionaryRef, isNumberWord
            FROM MorphologicalDetails
            WHERE LOWER( form ) = 'tertium'
            ORDER BY form'''),
      [
        ['Tertium', 'Tertius', 0],
        ['tertium', 'tertius', 1],
      ],
    );
  });

  test('imports the Lewis & Short entries', () async {
    expect(
      await rows('SELECT id, name, language, publisher, publicationDate FROM Dictionaries'),
      [
        [
          const UuidConverter().toSql('c26efadb-83e9-4183-9327-01542e489e14'),
          'Lewis & Short',
          'EN',
          'Harper and Brothers',
          '1879-07-01 00:00:00.000Z',
        ],
      ],
    );
    expect(
      await rows(
        'SELECT key, partOfSpeech, inflection, idx FROM DictionaryEntries ORDER BY idx',
      ),
      [
        ['ad', 'preposition', null, 667],
        ['amicus1', 'adjective', 'a, um', 2248],
        ['amicus2', 'noun', 'i', 2249],
        ['Aprilis', 'adjective', 'is', 3230],
        ['aura', 'noun', 'ae', 4536],
        ['auro', 'verb', 'āre', 4584],
        ['aurum', 'noun', 'i', 4592],
        ['de1', 'adverb', 'indeclinable', 12376],
        ['de2', 'preposition', null, 12377],
        ['edo1', 'verb', 'ēdi, ēsum, 3', 15176],
        ['edo2', 'verb', 'dĭdi, dĭtum, 3', 15177],
        ['edo3', 'noun', 'ōnis', 15178],
        ['et', null, null, 16299],
        ['ille', 'adverb', 'a, ud', 21518],
        ['illic1', 'adverb', null, 21544],
        ['illic2', 'adverb', 'indeclinable', 21545],
        ['Kalendae', 'noun', 'ārum', 25476],
        ['levis1', 'adjective', 'e', 26442],
        ['levis2', 'adjective', 'e', 26443],
        ['lino', 'verb', 'lēvi', 26742],
        ['pridie', 'adverb', 'indeclinable', 38340],
        ['Roma', 'adjective', 'ae', 41885],
        ['speculum', 'noun', 'i', 45002],
        ['sum1', 'verb', 'fŭi, esse', 46579],
        ['sum2', null, null, 46580],
        ['sum3', null, null, 46581],
        ['tertius', 'adjective', 'a, um', 47995],
        ['vel', 'adverb', null, 50377],
      ],
    );
  });

  test("resolves each analysis's dictionaryRef to its Lewis & Short entry, if any", () async {
    expect(
      await rows('SELECT dictionaryRef, lnsEntryKey FROM LnsRefResolutions ORDER BY dictionaryRef'),
      [
        ['Aprilis', 'Aprilis'],
        ['Kalendae', 'Kalendae'],
        ['Roma', 'Roma'],
        ['Tertius', null],
        ['ad', 'ad'],
        ['amicus1', 'amicus1'],
        ['amicus2', 'amicus2'],
        ['aura', 'aura'],
        ['auro', 'auro'],
        ['aurum', 'aurum'],
        ['de', 'de1'],
        ['edo1', 'edo1'],
        ['et', 'et'],
        ['ille', 'ille'],
        ['illic1', 'illic1'],
        ['levis1', 'levis1'],
        ['levis2', 'levis2'],
        ['lino', 'lino'],
        ['pridie', 'pridie'],
        ['speculum', 'speculum'],
        ['sum1', 'sum1'],
        ['tertius', 'tertius'],
        ['vel', 'vel'],
      ],
    );
  });

  test('copies the Lewis & Short entry of each dictionaryRef in ConcordanceDetails', () async {
    expect(
      await rows('''
        SELECT dictionaryRef, lnsEntryKey, partOfSpeech, inflection
            FROM ConcordanceResolvedLnsRefs
            ORDER BY dictionaryRef'''),
      [
        ['Aprilis', 'Aprilis', 'adjective', 'is'],
        ['Kalendae', 'Kalendae', 'noun', 'ārum'],
        ['Roma', 'Roma', 'adjective', 'ae'],
        ['ad', 'ad', 'preposition', null],
        ['amicus1', 'amicus1', 'adjective', 'a, um'],
        ['amicus2', 'amicus2', 'noun', 'i'],
        ['aura', 'aura', 'noun', 'ae'],
        ['aurum', 'aurum', 'noun', 'i'],
        ['de', 'de1', 'adverb', 'indeclinable'],
        ['et', 'et', null, null],
        ['ille', 'ille', 'adverb', 'a, ud'],
        ['illic1', 'illic1', 'adverb', null],
        ['levis1', 'levis1', 'adjective', 'e'],
        ['levis2', 'levis2', 'adjective', 'e'],
        ['pridie', 'pridie', 'adverb', 'indeclinable'],
        ['speculum', 'speculum', 'noun', 'i'],
        ['sum1', 'sum1', 'verb', 'fŭi, esse'],
        ['tertius', 'tertius', 'adjective', 'a, um'],
        ['vel', 'vel', 'adverb', null],
      ],
    );
  });

  test('copies the spellings, title flag and printed-short flag of each token', () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Token.idx, Token.macronizedWord, Token.isTitle, Token.isPrintedShort,
               Token.lookupForm, Token.macronLookupForm, Token.encliticHostForm,
               Token.macronEncliticHostForm
            FROM ConcordanceWorkContents AS Token
            INNER JOIN Works
                ON Works.id = Token.workId
            ORDER BY Token.workId, Token.idx'''),
      [
        [_carminaPrima, 0, 'Ad', 1, 0, 'ad', 'ad', null, null],
        [_carminaPrima, 1, 'amīcum', 1, 0, 'amicum', 'amīcum', null, null],
        [_carminaPrima, 2, 'Levis', 0, 0, 'levis', 'levis', null, null],
        [_carminaPrima, 3, 'et', 0, 0, 'et', 'et', null, null],
        [_carminaPrima, 4, 'Rōma', 0, 0, 'Roma', 'Rōma', null, null],
        [_carminaPrima, 5, 'est', 0, 0, 'est', 'est', null, null],
        [_carminaPrima, 6, '.', 0, 0, null, null, null, null],
        [_carminaPrima, 7, 'et', 0, 0, 'et', 'et', null, null],
        [_carminaPrima, 8, 'levis', 0, 0, 'levis', 'levis', null, null],
        [_carminaPrima, 9, 'aura', 0, 0, 'aura', 'aura', null, null],
        [_carminaPrima, 10, '.', 0, 0, null, null, null, null],
        [_carminaPrima, 11, 'Īdibus', 0, 0, 'idibus', 'īdibus', null, null],
        [_carminaPrima, 12, 'illī', 0, 0, 'illi', 'illī', null, null],
        [_carminaPrima, 13, 'est', 0, 0, 'est', 'est', null, null],
        [_carminaPrima, 14, 'XXXX', 0, 0, 'quadragies', 'quadrāgiēs', null, null],
        [_carminaPrima, 15, '.', 0, 0, null, null, null, null],
        [_carminaAltera, 0, 'Dē', 1, 0, 'de', 'dē', null, null],
        [_carminaAltera, 1, 'speculō', 1, 0, 'speculo', 'speculō', null, null],
        [_carminaAltera, 2, 'lēvis', 0, 0, 'levis', 'lēvis', null, null],
        [_carminaAltera, 3, 'speculum', 0, 0, 'speculum', 'speculum', null, null],
        [_carminaAltera, 4, 'et', 0, 0, 'et', 'et', null, null],
        [_carminaAltera, 5, 'Rōma', 0, 0, 'Roma', 'Rōma', null, null],
        [_carminaAltera, 6, '.', 0, 0, null, null, null, null],
        [_carminaAltera, 7, 'est', 0, 0, 'est', 'est', null, null],
        [_carminaAltera, 8, 'levis', 0, 0, 'levis', 'levis', null, null],
        [_carminaAltera, 9, '.', 0, 0, null, null, null, null],
        [_carminaAltera, 10, 'Rōma', 0, 0, 'Roma', 'Rōma', null, null],
        [_carminaAltera, 11, 'est', 0, 0, 'est', 'est', null, null],
        [_carminaAltera, 12, '.', 0, 0, null, null, null, null],
        [_carminaAltera, 13, 'lēvi', 0, 1, 'levis', 'lēvis', null, null],
        [_carminaAltera, 14, "'", 0, 0, null, null, null, null],
        [_carminaAltera, 15, 's', 0, 1, 'es', 'es', null, null],
        [_carminaAltera, 16, '.', 0, 0, null, null, null, null],
        [_carminaAltera, 17, 'Auamma', 0, 0, null, null, null, null],
        [_carminaAltera, 18, 'illi', 0, 0, null, null, null, null],
        [_carminaAltera, 19, '.', 0, 0, null, null, null, null],
        [_carminaAltera, 20, 'Tertium', 0, 0, 'Tertium', 'Tertium', null, null],
        [_carminaAltera, 21, 'vel', 0, 0, 'vel', 'vel', null, null],
        [_carminaAltera, 22, 'prīdiē', 0, 0, 'pridie', 'prīdiē', null, null],
        [_carminaAltera, 23, 'Kalendās', 0, 0, 'Kalendas', 'Kalendās', null, null],
        [_carminaAltera, 24, 'Aprīlēs', 0, 0, 'Apriles', 'Aprīlēs', null, null],
        [_carminaAltera, 25, 'est', 0, 0, 'est', 'est', null, null],
        [_carminaAltera, 26, '.', 0, 0, null, null, null, null],
      ],
    );
  });

  test('gives each counted word the lemmas that its certain macrons leave', () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Candidate.idx, Token.macronizedWord, Token.uncertaintyBitMask,
               Details.dictionaryRef
            FROM CountableWordCandidateAnalyses AS Candidate
            INNER JOIN Works
                ON Works.id = Candidate.workId
            INNER JOIN WorkContents AS Token
                ON Token.workId = Candidate.workId
                   AND Token.idx = Candidate.idx
            INNER JOIN MorphologicalDetails AS Details
                ON Details.form = Candidate.form
                   AND Details.item = Candidate.item
            ORDER BY Candidate.workId, Candidate.idx, Details.dictionaryRef'''),
      [
        [_carminaPrima, 0, 'Ad', 0, 'ad'],
        [_carminaPrima, 1, 'amīcum', 0, 'amicus1'],
        [_carminaPrima, 1, 'amīcum', 0, 'amicus2'],
        [_carminaPrima, 2, 'Levis', 0, 'levis1'],
        [_carminaPrima, 3, 'et', 0, 'et'],
        [_carminaPrima, 4, 'Rōma', 0, 'Roma'],
        [_carminaPrima, 5, 'est', 0, 'sum1'],
        [_carminaPrima, 7, 'et', 0, 'et'],
        [_carminaPrima, 8, 'levis', 0, 'levis1'],
        [_carminaPrima, 9, 'aura', 0, 'aura'],
        [_carminaPrima, 9, 'aura', 0, 'aurum'],
        [_carminaPrima, 12, 'illī', 0, 'ille'],
        [_carminaPrima, 12, 'illī', 0, 'illic1'],
        [_carminaPrima, 13, 'est', 0, 'sum1'],
        [_carminaAltera, 0, 'Dē', 0, 'de'],
        [_carminaAltera, 1, 'speculō', 0, 'speculum'],
        [_carminaAltera, 2, 'lēvis', 0, 'levis1'],
        [_carminaAltera, 2, 'lēvis', 0, 'levis2'],
        [_carminaAltera, 3, 'speculum', 0, 'speculum'],
        [_carminaAltera, 4, 'et', 0, 'et'],
        [_carminaAltera, 5, 'Rōma', 0, 'Roma'],
        [_carminaAltera, 7, 'est', 0, 'sum1'],
        [_carminaAltera, 8, 'levis', 2, 'levis1'],
        [_carminaAltera, 8, 'levis', 2, 'levis2'],
        [_carminaAltera, 10, 'Rōma', 0, 'Roma'],
        [_carminaAltera, 11, 'est', 0, 'sum1'],
        [_carminaAltera, 13, 'lēvi', 0, 'levis1'],
        [_carminaAltera, 13, 'lēvi', 0, 'levis2'],
        [_carminaAltera, 20, 'Tertium', 0, 'Tertius'],
        [_carminaAltera, 20, 'Tertium', 0, 'tertius'],
        [_carminaAltera, 21, 'vel', 0, 'vel'],
        [_carminaAltera, 22, 'prīdiē', 0, 'pridie'],
        [_carminaAltera, 23, 'Kalendās', 0, 'Kalendae'],
        [_carminaAltera, 24, 'Aprīlēs', 0, 'Aprilis'],
        [_carminaAltera, 25, 'est', 0, 'sum1'],
      ],
    );
  });

  test("counts each work's tokens by how many candidate lemmas they have", () async {
    expect(
      await rows('''
        SELECT Works.name AS work, Totals.totalForms, Totals.totalMacronForms, Totals.totalLemmas,
               Totals.totalTokens, Totals.noCandidateTokens, Totals.singleCandidateTokens,
               Totals.multipleCandidateTokens
            FROM ScopedFreqTotals AS Totals
            INNER JOIN Works
                ON Works.id = Totals.workId
            ORDER BY Totals.workId'''),
      [
        [_carminaPrima, 10, 10, 11, 13, 2, 8, 3],
        [_carminaAltera, 13, 14, 13, 18, 1, 13, 4],
      ],
    );
  });
}

/// CSV files in a directory, and the names of the files that population asked for.
class _FixtureCsvSource(final Directory _directory) implements util.CsvSource {
  //
  final Set<String> servedFileNames = {};

  @override
  Future<String> loadString(String fileName) {
    servedFileNames.add(fileName);
    return File(p.join(_directory.path, fileName)).readAsString();
  }

  //
}
