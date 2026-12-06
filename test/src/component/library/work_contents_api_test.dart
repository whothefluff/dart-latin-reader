import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/subdivision_type.dart';
import 'package:latin_reader/src/component/library/work_contents_api.dart';
import 'package:latin_reader/src/external/database.dart';

import 'library_fixture.dart';

const _firstPoem = '00000000-0000-0000-0000-0000000000c1';
const _secondPoem = '00000000-0000-0000-0000-0000000000c7';
const _firstChapter = '00000000-0000-0000-0000-0000000000d1';
const _secondChapter = '00000000-0000-0000-0000-0000000000d4';
const _prologueScene = '00000000-0000-0000-0000-0000000000e2';
const _firstScene = '00000000-0000-0000-0000-0000000000e6';
const _firstBook = '00000000-0000-0000-0000-0000000000f1';
const _secondBook = '00000000-0000-0000-0000-0000000000f6';
const _firstLetter = '00000000-0000-0000-0000-000000000012';
const _secondLetter = '00000000-0000-0000-0000-000000000015';
const _firstOration = '00000000-0000-0000-0000-000000000021';
const _secondOration = '00000000-0000-0000-0000-000000000024';

Future<WorkContentsSegments> _contents(AppDb db, String work, int fromIndex, int toIndex) {
  final container = ProviderContainer(overrides: [dbProvider.overrideWith((_) => db)]);
  addTearDown(container.dispose);
  return container.listen(workContentsProvider(work, fromIndex, toIndex).future, (_, _) {}).read();
}

void main() {
  group('workContentsProvider', () {
    test('each token belongs to the poem that holds it, whatever line group holds it', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'ECLOGA', '8', 1, 0, 0, 'ECLOGA', 0, TRUE ),
                   ( ?, 1, 'Pastorum', '8.1', 1, 1, 0, 'Pastorum', 0, FALSE ),
                   ( ?, 2, 'Tu', '8.6', 1, 2, 0, 'Tu', 0, FALSE ),
                   ( ?, 3, 'Formosum', '9.1', 1, 3, 0, 'Formosum', 0, FALSE )
        ''',
        List.filled(4, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstPoem', 'POEM', 0, 'ECLOGA', NULL, 0, 2, '8' ),
                   ( ?, '00000000-0000-0000-0000-0000000000c2', 'TITL', 0, 'ECLOGA', '$_firstPoem',
                     0, 0, NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000c3', 'LGRP', 0, '', '$_firstPoem', 1, 1,
                     NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000c4', 'VERS', 0, 'Pastorum',
                     '00000000-0000-0000-0000-0000000000c3', 1, 1, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000c5', 'LGRP', 1, '', '$_firstPoem', 2, 2,
                     NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000c6', 'VERS', 0, 'Tu',
                     '00000000-0000-0000-0000-0000000000c5', 2, 2, '6' ),
                   ( ?, '$_secondPoem', 'POEM', 1, '', NULL, 3, 3, '9' ),
                   ( ?, '00000000-0000-0000-0000-0000000000c8', 'VERS', 0, 'Formosum', '$_secondPoem',
                     3, 3, '1' )
        ''',
        List.filled(8, duties),
      );
      final contents = await _contents(db, duties, 0, 3);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.poem, _firstPoem),
          (1, SubdivisionType.verse, _firstPoem),
          (2, SubdivisionType.verse, _firstPoem),
          (3, SubdivisionType.verse, _secondPoem),
        ],
      );
    });

    test('each token keeps the ictus that its edition prints', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, ictusBitMask,
                                  isTitle )
            VALUES ( ?, 0, 'Levis', '1', 1, 0, 0, 'Levis', 0, 2, FALSE ),
                   ( ?, 1, 'est', '1', 1, 0, 1, 'est', 0, 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstPoem', 'POEM', 0, '', NULL, 0, 1, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000c2', 'VERS', 0, 'Lévis est',
                     '$_firstPoem', 0, 1, '1' )
        ''',
        [duties, duties],
      );
      final contents = await _contents(db, duties, 0, 1);

      expect(
        contents.map((segment) => (segment.idx, segment.word, segment.ictusBitMask)),
        [
          (0, 'Levis', 2),
          (1, 'est', 0),
        ],
      );
    });

    test('each token has the language of the code-switch that holds it, or else Latin', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Dicet', '1', 1, 0, 0, 'Dicet', 0, FALSE ),
                   ( ?, 1, 'illi', '1', 1, 0, 1, 'illī', 0, FALSE ),
                   ( ?, 2, '.', '1', 4, 0, NULL, '.', 0, FALSE ),
                   ( ?, 3, 'Auamma', '2', 6, 1, NULL, 'Auamma', 0, FALSE ),
                   ( ?, 4, 'illi', '2', 6, 1, NULL, 'illi', 0, FALSE ),
                   ( ?, 5, '.', '2', 4, 1, NULL, '.', 0, FALSE )
        ''',
        List.filled(6, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstPoem', 'POEM', 0, '', NULL, 0, 5, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000c2', 'VERS', 0, 'Dicet illi.',
                     '$_firstPoem', 0, 2, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000c3', 'VERS', 1, 'Auamma illi.',
                     '$_firstPoem', 3, 5, '2' )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSupplementary( workId, typ, cnt, fromIndex, toIndex, val )
            VALUES ( ?, 'LANG', 0, 3, 4, 'xpu-Latn' ),
                   ( ?, 'NOTE', 0, 0, 1, 'Dicit' ),
                   ( ?, 'LANG', 0, 0, 1, 'grc' )
        ''',
        [duties, duties, fables],
      );
      final contents = await _contents(db, duties, 0, 5);

      expect(
        contents.map((segment) => (segment.word, segment.language, segment.isLatin)),
        [
          ('Dicet', 'la', true),
          ('illi', 'la', true),
          ('.', 'la', true),
          ('Auamma', 'xpu-Latn', false),
          ('illi', 'xpu-Latn', false),
          ('.', 'la', true),
        ],
      );
    });

    test('each word of a contraction is looked up by its expansion', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, properNounState, tokenType,
                                  sentenceIdx, wordIdx, expansion, macronizedWord,
                                  uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'locutu', '1', 0, 1, 0, 0, 'locūtus', 'locūtu', 0, FALSE ),
                   ( ?, 1, ?, '1', NULL, 4, 0, NULL, NULL, ?, 0, FALSE ),
                   ( ?, 2, 's', '1', 0, 1, 0, 1, 'es', 's', 0, FALSE )
        ''',
        [duties, duties, "'", "'", duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstPoem', 'POEM', 0, '', NULL, 0, 2, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000c2', 'VERS', 0, ?, '$_firstPoem',
                     0, 2, '1' )
        ''',
        [duties, duties, "locutu's"],
      );
      final contents = await _contents(db, duties, 0, 2);

      expect(
        contents.map(
          (segment) => (
            segment.word,
            segment.hasExpansion,
            segment.lookupForm,
            segment.macronLookupForm,
          ),
        ),
        [
          ('locutu', true, 'locutus', 'locūtus'),
          ("'", false, null, null),
          ('s', true, 'es', 'es'),
        ],
      );
    });

    test("a book's title belongs to no poem", () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'LIBER', '1', 1, 0, 0, 'LIBER', 0, TRUE ),
                   ( ?, 1, 'Ranae', '1.1.1', 1, 1, 0, 'Ranae', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '00000000-0000-0000-0000-0000000000c9', 'BOOK', 0, 'LIBER', NULL, 0, 1,
                     '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000ca', 'TITL', 0, 'LIBER',
                     '00000000-0000-0000-0000-0000000000c9', 0, 0, NULL ),
                   ( ?, '$_firstPoem', 'POEM', 0, '', '00000000-0000-0000-0000-0000000000c9', 1, 1,
                     '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000cb', 'VERS', 0, 'Ranae',
                     '$_firstPoem', 1, 1, '1' )
        ''',
        List.filled(4, duties),
      );
      final contents = await _contents(db, duties, 0, 1);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.book, null),
          (1, SubdivisionType.verse, _firstPoem),
        ],
      );
    });

    test('each token belongs to the chapter that holds it, whatever section holds it', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Gallia', '1.1.1', 1, 0, 0, 'Gallia', 0, FALSE ),
                   ( ?, 1, 'Hi', '1.1.2', 1, 1, 0, 'Hi', 0, FALSE ),
                   ( ?, 2, 'Apud', '1.2.1', 1, 2, 0, 'Apud', 0, FALSE )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '00000000-0000-0000-0000-0000000000d0', 'BOOK', 0, '', NULL, 0, 2, '1' ),
                   ( ?, '$_firstChapter', 'CHAP', 0, '', '00000000-0000-0000-0000-0000000000d0',
                     0, 1, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000d2', 'SECT', 0, '', '$_firstChapter',
                     0, 0, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000d3', 'SECT', 1, '', '$_firstChapter',
                     1, 1, '2' ),
                   ( ?, '$_secondChapter', 'CHAP', 1, '', '00000000-0000-0000-0000-0000000000d0',
                     2, 2, '2' ),
                   ( ?, '00000000-0000-0000-0000-0000000000d5', 'SECT', 0, '', '$_secondChapter',
                     2, 2, '1' )
        ''',
        List.filled(6, duties),
      );
      final contents = await _contents(db, duties, 0, 2);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.section, _firstChapter),
          (1, SubdivisionType.section, _firstChapter),
          (2, SubdivisionType.section, _secondChapter),
        ],
      );
    });

    test('a verse outside any poem belongs to the book that holds it, unlike its title', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'LIBER', '1', 1, 0, 0, 'LIBER', 0, TRUE ),
                   ( ?, 1, 'In', '1.1', 1, 1, 0, 'In', 0, FALSE ),
                   ( ?, 2, 'Ante', '2.1', 1, 2, 0, 'Ante', 0, FALSE )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstBook', 'BOOK', 0, 'LIBER', NULL, 0, 1, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f2', 'TITL', 0, 'LIBER', '$_firstBook',
                     0, 0, NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000f3', 'VERS', 0, 'In', '$_firstBook',
                     1, 1, '1' ),
                   ( ?, '$_secondBook', 'BOOK', 1, '', NULL, 2, 2, '2' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f7', 'VERS', 0, 'Ante', '$_secondBook',
                     2, 2, '1' )
        ''',
        List.filled(5, duties),
      );
      final contents = await _contents(db, duties, 0, 2);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.book, null),
          (1, SubdivisionType.verse, _firstBook),
          (2, SubdivisionType.verse, _secondBook),
        ],
      );
    });

    test('a paragraph of a section outside a chapter belongs to the book that holds it', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Saepe', '1.1', 1, 0, 0, 'Saepe', 0, FALSE ),
                   ( ?, 1, 'Ac', '1.2', 1, 1, 0, 'Ac', 0, FALSE ),
                   ( ?, 2, 'Crotoniatae', '2.1', 1, 2, 0, 'Crotoniatae', 0, FALSE )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstBook', 'BOOK', 0, '', NULL, 0, 1, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f2', 'SECT', 0, '', '$_firstBook',
                     0, 0, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f3', 'PARA', 0, 'Saepe',
                     '00000000-0000-0000-0000-0000000000f2', 0, 0, NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000f4', 'SECT', 1, '', '$_firstBook',
                     1, 1, '2' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f5', 'PARA', 0, 'Ac',
                     '00000000-0000-0000-0000-0000000000f4', 1, 1, NULL ),
                   ( ?, '$_secondBook', 'BOOK', 1, '', NULL, 2, 2, '2' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f7', 'SECT', 0, '', '$_secondBook',
                     2, 2, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f8', 'PARA', 0, 'Crotoniatae',
                     '00000000-0000-0000-0000-0000000000f7', 2, 2, NULL )
        ''',
        List.filled(8, duties),
      );
      final contents = await _contents(db, duties, 0, 2);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.paragraph, _firstBook),
          (1, SubdivisionType.paragraph, _firstBook),
          (2, SubdivisionType.paragraph, _secondBook),
        ],
      );
    });

    test("each token of a book's letter belongs to the letter, its greeting too", () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Cicero', '1.9', 1, 0, 0, 'Cicero', 0, TRUE ),
                   ( ?, 1, 'fungerer', '1.9.1', 1, 1, 0, 'fungerer', 0, FALSE ),
                   ( ?, 2, 'Quod', '1.10.1', 1, 2, 0, 'Quod', 0, FALSE )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '00000000-0000-0000-0000-000000000011', 'BOOK', 0, '', NULL, 0, 2, '1' ),
                   ( ?, '$_firstLetter', 'LETT', 0, 'Cicero',
                     '00000000-0000-0000-0000-000000000011', 0, 1, '9' ),
                   ( ?, '00000000-0000-0000-0000-000000000013', 'TITL', 0, 'Cicero',
                     '$_firstLetter', 0, 0, NULL ),
                   ( ?, '00000000-0000-0000-0000-000000000014', 'SECT', 0, '', '$_firstLetter',
                     1, 1, '1' ),
                   ( ?, '$_secondLetter', 'LETT', 1, '', '00000000-0000-0000-0000-000000000011', 2,
                     2, '10' ),
                   ( ?, '00000000-0000-0000-0000-000000000016', 'SECT', 0, '', '$_secondLetter', 2,
                     2, '1' )
        ''',
        List.filled(6, duties),
      );
      final contents = await _contents(db, duties, 0, 2);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.letter, _firstLetter),
          (1, SubdivisionType.section, _firstLetter),
          (2, SubdivisionType.section, _secondLetter),
        ],
      );
    });

    test('each token of a letter with no division above it belongs to the letter', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Ver', '19.1', 1, 0, 0, 'Ver', 0, FALSE ),
                   ( ?, 1, 'Proxima', '20.1', 1, 1, 0, 'Proxima', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstLetter', 'LETT', 0, '', NULL, 0, 0, '19' ),
                   ( ?, '00000000-0000-0000-0000-000000000017', 'VERS', 0, 'Ver', '$_firstLetter',
                     0, 0, '1' ),
                   ( ?, '$_secondLetter', 'LETT', 1, '', NULL, 1, 1, '20' ),
                   ( ?, '00000000-0000-0000-0000-000000000018', 'VERS', 0, 'Proxima',
                     '$_secondLetter', 1, 1, '1' )
        ''',
        List.filled(4, duties),
      );
      final contents = await _contents(db, duties, 0, 1);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.verse, _firstLetter),
          (1, SubdivisionType.verse, _secondLetter),
        ],
      );
    });

    test("an oration's section belongs to the oration, and its title to none", () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'PHILIPPICA', '1', 1, 0, 0, 'PHILIPPICA', 0, TRUE ),
                   ( ?, 1, 'Antequam', '1.1', 1, 1, 0, 'Antequam', 0, FALSE ),
                   ( ?, 2, 'Quonam', '2.1', 1, 2, 0, 'Quonam', 0, FALSE )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstOration', 'ORAT', 0, 'PHILIPPICA', NULL, 0, 1, '1' ),
                   ( ?, '00000000-0000-0000-0000-000000000022', 'TITL', 0, 'PHILIPPICA',
                     '$_firstOration', 0, 0, NULL ),
                   ( ?, '00000000-0000-0000-0000-000000000023', 'SECT', 0, '', '$_firstOration', 1,
                     1, '1' ),
                   ( ?, '$_secondOration', 'ORAT', 1, '', NULL, 2, 2, '2' ),
                   ( ?, '00000000-0000-0000-0000-000000000025', 'SECT', 0, '', '$_secondOration', 2,
                     2, '1' )
        ''',
        List.filled(5, duties),
      );
      final contents = await _contents(db, duties, 0, 2);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.oration, null),
          (1, SubdivisionType.section, _firstOration),
          (2, SubdivisionType.section, _secondOration),
        ],
      );
    });

    test('a paragraph of a chapter with no division above it belongs to its chapter', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Caesar', '1', 1, 0, 0, 'Caesar', 0, FALSE ),
                   ( ?, 1, 'Legionibus', '2', 1, 1, 0, 'Legionibus', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '$_firstChapter', 'CHAP', 0, '', NULL, 0, 0, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000d2', 'PARA', 0, 'Caesar',
                     '$_firstChapter', 0, 0, NULL ),
                   ( ?, '$_secondChapter', 'CHAP', 1, '', NULL, 1, 1, '2' ),
                   ( ?, '00000000-0000-0000-0000-0000000000d5', 'PARA', 0, 'Legionibus',
                     '$_secondChapter', 1, 1, NULL )
        ''',
        List.filled(4, duties),
      );
      final contents = await _contents(db, duties, 0, 1);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.paragraph, _firstChapter),
          (1, SubdivisionType.paragraph, _secondChapter),
        ],
      );
    });

    test('a paragraph of a section with no division above it belongs to none', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Credo', '1', 1, 0, 0, 'Credo', 0, FALSE ),
                   ( ?, 1, 'Quae', '2', 1, 1, 0, 'Quae', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '00000000-0000-0000-0000-0000000000f2', 'SECT', 0, '', NULL, 0, 0, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f3', 'PARA', 0, 'Credo',
                     '00000000-0000-0000-0000-0000000000f2', 0, 0, NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000f4', 'SECT', 1, '', NULL, 1, 1, '2' ),
                   ( ?, '00000000-0000-0000-0000-0000000000f5', 'PARA', 0, 'Quae',
                     '00000000-0000-0000-0000-0000000000f4', 1, 1, NULL )
        ''',
        List.filled(4, duties),
      );
      final contents = await _contents(db, duties, 0, 1);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.paragraph, null),
          (1, SubdivisionType.paragraph, null),
        ],
      );
    });

    test('each token belongs to the scene that holds it, also in a prologue', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( ?, 0, 'Mercurius', '1', 1, 0, 0, 'Mercurius', 0, TRUE ),
                   ( ?, 1, 'Ut', '1', 1, 1, 0, 'Ut', 0, FALSE ),
                   ( ?, 2, 'Sosia', '153', 1, 2, 0, 'Sosia', 0, TRUE ),
                   ( ?, 3, 'Qui', '153', 1, 3, 0, 'Qui', 0, FALSE )
        ''',
        List.filled(4, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( ?, '00000000-0000-0000-0000-0000000000e1', 'PROL', 0, '', NULL, 0, 1,
                     'prologue' ),
                   ( ?, '$_prologueScene', 'SCEN', 0, '', '00000000-0000-0000-0000-0000000000e1',
                     0, 1, 'pr' ),
                   ( ?, '00000000-0000-0000-0000-0000000000e3', 'SPCH', 0, 'Mercurius',
                     '$_prologueScene', 0, 1, NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000e4', 'VERS', 0, 'Ut',
                     '00000000-0000-0000-0000-0000000000e3', 1, 1, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000e5', 'ACT', 0, '', NULL, 2, 3, '1' ),
                   ( ?, '$_firstScene', 'SCEN', 0, '', '00000000-0000-0000-0000-0000000000e5', 2,
                     3, '1' ),
                   ( ?, '00000000-0000-0000-0000-0000000000e7', 'SPCH', 0, 'Sosia', '$_firstScene',
                     2, 3, NULL ),
                   ( ?, '00000000-0000-0000-0000-0000000000e8', 'VERS', 0, 'Qui',
                     '00000000-0000-0000-0000-0000000000e7', 3, 3, '153' )
        ''',
        List.filled(8, duties),
      );
      final contents = await _contents(db, duties, 0, 3);

      expect(
        contents.map((segment) => (segment.idx, segment.typ, segment.piece)),
        [
          (0, SubdivisionType.speech, _prologueScene),
          (1, SubdivisionType.verse, _prologueScene),
          (2, SubdivisionType.speech, _firstScene),
          (3, SubdivisionType.verse, _firstScene),
        ],
      );
    });

    test(
      'a verse that prose quotes has no edition label, a blockquote row marks its tokens, and the '
      'first token of each row starts it',
      () async {
        final db = await smallLibrary();
        await db.customStatement(
          '''
          INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                    wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
              VALUES ( ?, 0, 'Ennius', '49', 1, 0, 0, 'Ennius', 0, TRUE ),
                     ( ?, 1, 'Ennius', '49', 1, 1, 0, 'Ennius', 0, FALSE ),
                     ( ?, 2, ':', '49', 4, 1, NULL, ':', 0, FALSE ),
                     ( ?, 3, 'Adspice', '49', 1, 1, 1, 'Adspice', 0, FALSE ),
                     ( ?, 4, 'populi', '49', 1, 1, 2, 'populi', 0, FALSE ),
                     ( ?, 5, 'Magno', '49', 1, 2, 0, 'Magno', 0, FALSE )
          ''',
          List.filled(6, duties),
        );
        await db.customStatement(
          '''
          INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                               toIndex, editionLabel )
              VALUES ( ?, '00000000-0000-0000-0000-0000000000d6', 'SECT', 0, '', NULL, 0, 5,
                       '49' ),
                     ( ?, '00000000-0000-0000-0000-0000000000d7', 'TITL', 0, 'Ennius',
                       '00000000-0000-0000-0000-0000000000d6', 0, 0, NULL ),
                     ( ?, '00000000-0000-0000-0000-0000000000d8', 'PARA', 0,
                       'Ennius: Adspice populi Magno', '00000000-0000-0000-0000-0000000000d6',
                       1, 5, NULL ),
                     ( ?, '00000000-0000-0000-0000-0000000000d9', 'VERS', 0, 'Adspice populi',
                       '00000000-0000-0000-0000-0000000000d8', 3, 4, NULL )
          ''',
          List.filled(4, duties),
        );
        await db.customStatement(
          '''
          INSERT INTO WorkContentSupplementary( workId, typ, cnt, fromIndex, toIndex, val )
              VALUES ( ?, 'REND', 0, 3, 4, 'blockquote' ),
                     ( ?, 'REND', 1, 1, 2, 'center' ),
                     ( ?, 'NOTE', 0, 1, 2, 'blockquote' ),
                     ( ?, 'REND', 0, 5, 5, 'blockquote' )
          ''',
          [duties, duties, duties, fables],
        );
        final contents = await _contents(db, duties, 0, 5);

        expect(
          contents.map(
            (segment) => (
              segment.idx,
              segment.typ,
              segment.editionLabel,
              segment.isUnderBlockquote,
              segment.startsNodeRow,
            ),
          ),
          [
            (0, SubdivisionType.section, '49', false, true),
            (1, SubdivisionType.paragraph, null, false, true),
            (2, SubdivisionType.paragraph, null, false, false),
            (3, SubdivisionType.verse, null, true, true),
            (4, SubdivisionType.verse, null, true, false),
            (5, SubdivisionType.paragraph, null, false, false),
          ],
        );
      },
    );
  });
}
