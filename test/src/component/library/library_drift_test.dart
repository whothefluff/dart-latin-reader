import 'dart:typed_data';

import 'package:drift/drift.dart' show QueryExecutor, QueryInterceptor, Variable;
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/uuid_converter.dart';
import 'package:sqlite3/sqlite3.dart' show SqliteException;

import '../../external/two_works_fixture.dart';
import 'library_fixture.dart';

const _book = '00000000-0000-0000-0000-0000000000c1';
const _poem = '00000000-0000-0000-0000-0000000000c2';
const _lineGroup = '00000000-0000-0000-0000-0000000000c3';
const _speech = '00000000-0000-0000-0000-0000000000c4';
const _verse = '00000000-0000-0000-0000-0000000000c5';
const _title = '00000000-0000-0000-0000-0000000000c6';
const _chapter = '00000000-0000-0000-0000-0000000000c7';
const _section = '00000000-0000-0000-0000-0000000000c8';
const _act = '00000000-0000-0000-0000-0000000000c9';
const _scene = '00000000-0000-0000-0000-0000000000ca';
const _paragraph = '00000000-0000-0000-0000-0000000000cb';
const _letter = '00000000-0000-0000-0000-0000000000cc';
const _oration = '00000000-0000-0000-0000-0000000000cd';

final Matcher _checkFailure = throwsA(
  isA<SqliteException>().having(
    (error) => error.message,
    'message',
    contains('CHECK constraint failed'),
  ),
);

typedef _Row = Map<String, Object?>;

/// Keeps the rows of the last query as SQLite gives them, with every column.
class _LastRows() extends QueryInterceptor {
  //
  var rows = <_Row>[];

  @override
  Future<List<_Row>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) async => rows = await executor.runSelect(statement, args);

  //
}

/// Adds a subdivision of the two tokens of [fables].
Future<void> _addSubdivision(
  AppDb db, {
  required String node,
  required String typ,
  String? parent,
  String name = '',
  String? editionLabel,
}) => db.customStatement(
  '''
  INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                       editionLabel )
      VALUES ( unhex( ?, '-' ), unhex( ?, '-' ), ?, 0, ?, unhex( ?, '-' ), 0, 1, ? )
  ''',
  [fables, node, typ, name, parent, editionLabel],
);

void main() {
  late AppDb db;

  setUp(() async {
    db = await smallLibrary();
    await db.customStatement(
      '''
      INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                                macronizedWord, uncertaintyBitMask )
          VALUES ( unhex( ?, '-' ), 0, 'Damon', '8', 1, 0, 0, 'Damon', 0 ),
                 ( unhex( ?, '-' ), 1, 'Nascere', '8.17', 1, 1, 0, 'Nascere', 0 )
      ''',
      [fables, fables],
    );
  });

  group('WorkContents', () {
    test(
      'a word printed short has its whole word as its expansion, but punctuation has none',
      () async {
        await db.customStatement(
          '''
          INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                    wordIdx, expansion, macronizedWord, uncertaintyBitMask )
              VALUES ( unhex( ?, '-' ), 2, 'locutu', '8.18', 1, 2, 0, 'locūtus', 'locūtu', 0 )
          ''',
          [fables],
        );

        await expectLater(
          db.customStatement(
            '''
            INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                      wordIdx, expansion, macronizedWord, uncertaintyBitMask )
                VALUES ( unhex( ?, '-' ), 3, ?, '8.18', 4, 2, NULL, 'es', ?, 0 )
            ''',
            [fables, "'", "'"],
          ),
          _checkFailure,
        );
      },
    );

    test('a numeral has a value, and no other token has one', () async {
      Future<void> addX({required int tokenType, required int? numeralValue}) => db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, numeralValue )
            VALUES ( unhex( ?, '-' ), 2, 'X', '8.18', ?, 2, 0, 'X', 0, ? )
        ''',
        [fables, tokenType, numeralValue],
      );

      await expectLater(addX(tokenType: 3, numeralValue: null), _checkFailure);
      await expectLater(addX(tokenType: 2, numeralValue: 10), _checkFailure);
      await expectLater(addX(tokenType: 3, numeralValue: 10), completes);
    });
  });

  group('library.staging.ResolvedMacronizations', () {
    test('the rest of a divided word has the macrons of its own row', () async {
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  macronizedWord, uncertaintyBitMask )
            VALUES ( unhex( ?, '-' ), 2, 'mosque', '8.18', 6, 1, '', -1 )
        ''',
        [fables],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkMacronizations( workId, idx, macronizedWord, uncertaintyBitMask )
            VALUES ( unhex( ?, '-' ), 2, 'mōsque', 0 )
        ''',
        [fables],
      );
      final rows = await db.customSelect('''
        SELECT finalMacronizedWord, uncertaintyBitMask
            FROM "library.staging.ResolvedMacronizations"
            WHERE idx = 2''').get();

      expect(rows.single.data.values.toList(), ['mōsque', 0]);
    });
  });

  group('WorkContentSupplementary', () {
    test('a row can give a language, indent, work, date, source, mark or milestone', () async {
      await db.customStatement(
        '''
        INSERT INTO WorkContentSupplementary( workId, typ, cnt, fromIndex, toIndex, val )
            VALUES ( unhex( ?, '-' ), 'LANG', 0, 0, 0, 'grc' ),
                   ( unhex( ?, '-' ), 'REND', 0, 0, 1, 'blockquote' ),
                   ( unhex( ?, '-' ), 'WORK', 0, 1, 1, 'urn:cts:latinLit:phi0474.phi040.perseus-lat2' ),
                   ( unhex( ?, '-' ), 'DATE', 0, 0, 1, '-0065' ),
                   ( unhex( ?, '-' ), 'BIBL', 0, 1, 1, 'Eph. IV, 30.' ),
                   ( unhex( ?, '-' ), 'EDIT', 0, 0, 1, 'misprint Exempium' ),
                   ( unhex( ?, '-' ), 'MLST', 0, 1, 1, 'section 2' )
        ''',
        List.filled(7, fables),
      );

      final rows = await db
          .customSelect('SELECT typ, val FROM WorkContentSupplementary ORDER BY typ')
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['BIBL', 'Eph. IV, 30.'],
        ['DATE', '-0065'],
        ['EDIT', 'misprint Exempium'],
        ['LANG', 'grc'],
        ['MLST', 'section 2'],
        ['REND', 'blockquote'],
        ['WORK', 'urn:cts:latinLit:phi0474.phi040.perseus-lat2'],
      ]);
    });
  });

  group('WorkContentRomanDays', () {
    test('two phrases of a work and the same place in two works each have a first day', () async {
      await db.customStatement(
        '''
        INSERT INTO WorkContentRomanDays( workId, fromIndex, toIndex, position, reference,
                                          referenceMonth, offsetDays, month, dayOfMonth,
                                          isApproximate, isAnAlternative )
            VALUES ( unhex( ?, '-' ), 0, 0, 0, 'ides', 3, 0, 3, 15, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 1, 1, 0, 'nones', 4, 0, 4, 5, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 0, 0, 0, 'kalends', 5, 0, 5, 1, FALSE, FALSE )
        ''',
        [fables, fables, duties],
      );

      final rows = await db
          .customSelect('SELECT reference FROM WorkContentRomanDays ORDER BY month')
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['ides'],
        ['nones'],
        ['kalends'],
      ]);
    });

    test('a day can count from an intercalary Kalends, the Nones, Ides or a festival', () async {
      await db.customStatement(
        '''
        INSERT INTO WorkContentRomanDays( workId, fromIndex, toIndex, position, reference,
                                          referenceMonth, offsetDays, month, dayOfMonth,
                                          isApproximate, isAnAlternative )
            VALUES ( unhex( ?, '-' ), 0, 0, 0, 'kalends', 13, 0, 13, 1, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 1, 1, 0, 'nones', 4, 0, 4, 5, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 2, 2, 0, 'ides', NULL, 0, NULL, NULL, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 3, 3, 0, 'terminalia', 2, -4, 2, 19, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 4, 4, 0, 'quinquatrus', 3, -1, 3, 18, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 5, 5, 0, 'parilia', 4, -1, 4, 20, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 6, 6, 0, 'compitalia', NULL, -1, NULL, NULL, FALSE, FALSE ),
                   ( unhex( ?, '-' ), 7, 7, 0, 'ludi apollinares', NULL, 1, NULL, NULL, FALSE, FALSE )
        ''',
        List.filled(8, fables),
      );

      final rows = await db
          .customSelect(
            'SELECT reference, referenceMonth, month FROM WorkContentRomanDays ORDER BY fromIndex',
          )
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['kalends', 13, 13],
        ['nones', 4, 4],
        ['ides', null, null],
        ['terminalia', 2, 2],
        ['quinquatrus', 3, 3],
        ['parilia', 4, 4],
        ['compitalia', null, null],
        ['ludi apollinares', null, null],
      ]);
    });
  });

  group('WorkContentSubdivisions', () {
    test('a work without books has its poems as roots, with line groups and speeches', () async {
      await _addSubdivision(db, node: _poem, typ: 'POEM', editionLabel: '8');
      await _addSubdivision(db, node: _lineGroup, typ: 'LGRP', parent: _poem);
      await _addSubdivision(db, node: _speech, typ: 'SPCH', parent: _poem, name: 'Damon');

      final rows = await db
          .customSelect('SELECT typ, parent FROM WorkContentSubdivisions ORDER BY node')
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['POEM', null],
        ['LGRP', const UuidConverter().toSql(_poem)],
        ['SPCH', const UuidConverter().toSql(_poem)],
      ]);
    });

    test('a chapter, a section, a verse or a speech with no division above it is a root', () async {
      await _addSubdivision(db, node: _chapter, typ: 'CHAP', editionLabel: '1');
      await _addSubdivision(db, node: _section, typ: 'SECT', editionLabel: '1');
      await _addSubdivision(db, node: _verse, typ: 'VERS', editionLabel: '17');
      await _addSubdivision(db, node: _speech, typ: 'SPCH');

      final rows = await db
          .customSelect('SELECT typ, parent FROM WorkContentSubdivisions ORDER BY node')
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['SPCH', null],
        ['VERS', null],
        ['CHAP', null],
        ['SECT', null],
      ]);
    });

    test('a book is always a root', () async {
      await _addSubdivision(db, node: _book, typ: 'BOOK', editionLabel: '1');

      await expectLater(
        _addSubdivision(db, node: _poem, typ: 'BOOK', parent: _book, editionLabel: '2'),
        _checkFailure,
      );
    });

    test('a book holds chapters, which hold sections', () async {
      await _addSubdivision(db, node: _book, typ: 'BOOK', editionLabel: '1');
      await _addSubdivision(db, node: _chapter, typ: 'CHAP', parent: _book, editionLabel: '1');
      await _addSubdivision(db, node: _section, typ: 'SECT', parent: _chapter, editionLabel: '1');

      final rows = await db
          .customSelect('SELECT typ, parent FROM WorkContentSubdivisions ORDER BY node')
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['BOOK', null],
        ['CHAP', const UuidConverter().toSql(_book)],
        ['SECT', const UuidConverter().toSql(_chapter)],
      ]);
    });

    test('a scene, a line group, a paragraph or a title is never a root', () async {
      await expectLater(
        _addSubdivision(db, node: _scene, typ: 'SCEN', editionLabel: '1'),
        _checkFailure,
      );
      await expectLater(_addSubdivision(db, node: _lineGroup, typ: 'LGRP'), _checkFailure);
      await expectLater(_addSubdivision(db, node: _paragraph, typ: 'PARA'), _checkFailure);
      await expectLater(
        _addSubdivision(db, node: _title, typ: 'TITL', name: 'Damon'),
        _checkFailure,
      );
    });

    test('an act is always a root, and holds scenes', () async {
      await _addSubdivision(db, node: _act, typ: 'ACT', editionLabel: '1');
      await _addSubdivision(db, node: _scene, typ: 'SCEN', parent: _act, editionLabel: '1');

      await expectLater(
        _addSubdivision(db, node: _poem, typ: 'ACT', parent: _act, editionLabel: '2'),
        _checkFailure,
      );
    });

    test("a letter is a root or a book's part, and holds sections", () async {
      await _addSubdivision(db, node: _letter, typ: 'LETT', editionLabel: '9');
      await _addSubdivision(db, node: _section, typ: 'SECT', parent: _letter, editionLabel: '1');
      await _addSubdivision(db, node: _book, typ: 'BOOK', editionLabel: '1');
      await _addSubdivision(db, node: _poem, typ: 'LETT', parent: _book, editionLabel: '10');

      final rows = await db
          .customSelect('SELECT typ, parent FROM WorkContentSubdivisions ORDER BY node')
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['BOOK', null],
        ['LETT', const UuidConverter().toSql(_book)],
        ['SECT', const UuidConverter().toSql(_letter)],
        ['LETT', null],
      ]);
    });

    test('an oration is always a root, and holds sections', () async {
      await _addSubdivision(db, node: _oration, typ: 'ORAT', editionLabel: '1');
      await _addSubdivision(db, node: _section, typ: 'SECT', parent: _oration, editionLabel: '1');
      await _addSubdivision(db, node: _book, typ: 'BOOK', editionLabel: '1');

      await expectLater(
        _addSubdivision(db, node: _poem, typ: 'ORAT', parent: _book, editionLabel: '2'),
        _checkFailure,
      );
    });

    test('a letter or an oration has its TEI n as its edition label', () async {
      await expectLater(_addSubdivision(db, node: _letter, typ: 'LETT'), _checkFailure);
      await expectLater(_addSubdivision(db, node: _oration, typ: 'ORAT'), _checkFailure);
    });

    test('a poem has its TEI n as its edition label', () async {
      await expectLater(_addSubdivision(db, node: _poem, typ: 'POEM'), _checkFailure);
    });

    test('a chapter, section, act or scene has its TEI n as its edition label', () async {
      await _addSubdivision(db, node: _book, typ: 'BOOK', editionLabel: '1');

      await expectLater(
        _addSubdivision(db, node: _chapter, typ: 'CHAP', parent: _book),
        _checkFailure,
      );
      await expectLater(
        _addSubdivision(db, node: _section, typ: 'SECT', parent: _book),
        _checkFailure,
      );
      await expectLater(_addSubdivision(db, node: _act, typ: 'ACT'), _checkFailure);
      await expectLater(
        _addSubdivision(db, node: _scene, typ: 'SCEN', parent: _book),
        _checkFailure,
      );
    });

    test('a title has no edition label', () async {
      await _addSubdivision(db, node: _poem, typ: 'POEM', editionLabel: '8');

      await expectLater(
        _addSubdivision(
          db,
          node: _title,
          typ: 'TITL',
          parent: _poem,
          name: 'Damon',
          editionLabel: '1',
        ),
        _checkFailure,
      );
    });

    test('a verse that prose quotes has no edition label', () async {
      await _addSubdivision(db, node: _section, typ: 'SECT', editionLabel: '1');
      await _addSubdivision(db, node: _paragraph, typ: 'PARA', parent: _section);
      await _addSubdivision(db, node: _verse, typ: 'VERS', parent: _paragraph);

      final rows = await db
          .customSelect('SELECT typ, editionLabel FROM WorkContentSubdivisions ORDER BY node')
          .get();
      expect(rows.map((row) => row.data.values.toList()), [
        ['VERS', null],
        ['SECT', '1'],
        ['PARA', null],
      ]);
    });
  });

  group('getLibraryWorkContentsPartial', () {
    test('has the rows of "library.WorkContents" for every page of two works', () async {
      final last = _LastRows();
      final twoWorks = await openPopulated(const TwoWorksCsvFiles(), interceptor: last);
      addTearDown(twoWorks.close);
      final works = await twoWorks
          .customSelect('SELECT workId, MAX( idx ) AS lastIndex FROM WorkContents GROUP BY workId')
          .get();
      final pages = works.expand((work) {
        final lastIndex = work.read<int>('lastIndex');
        return List.generate(lastIndex + 1, (from) => from).expand(
          (from) => List.generate(
            lastIndex + 1 - from,
            (length) => (
              workId: const UuidConverter().fromSql(work.data['workId'] as Uint8List),
              from: from,
              to: from + length,
            ),
          ),
        );
      }).toList();

      await pages.fold(
        Future<void>.value(),
        (previous, page) => previous.then((_) async {
          await twoWorks.libraryDrift
              .getLibraryWorkContentsPartial(
                workId: page.workId,
                fromIndex: page.from,
                toIndex: page.to,
              )
              .get();
          final ofTheQuery = last.rows;
          await twoWorks
              .customSelect(
                '''
                SELECT *
                    FROM "library.WorkContents"
                    WHERE workId = unhex( ?, '-' )
                          AND idx BETWEEN ? AND ?
                ''',
                variables: [Variable(page.workId), Variable(page.from), Variable(page.to)],
              )
              .get();
          expect(ofTheQuery, last.rows, reason: '$page');
        }),
      );
    });
  });
}
