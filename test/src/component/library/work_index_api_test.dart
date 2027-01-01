import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/library/subdivision_type.dart';
import 'package:latin_reader/src/component/library/work_index_api.dart';
import 'package:latin_reader/src/external/database.dart';

import 'library_fixture.dart';

WorkIndexEntry _entry(
  SubdivisionType typ, {
  int cnt = 0,
  String editionLabel = '1',
  String? title,
  String? numeralWordIndexes,
  String node = 'book',
  String? parent,
}) => WorkIndexEntry.fromSql(
  workId: 'fables',
  node: node,
  parent: parent,
  depth: 0,
  typ: typ,
  cnt: cnt,
  fromIndex: 0,
  toIndex: 3,
  editionLabel: editionLabel,
  title: title,
  numeralWordIndexes: numeralWordIndexes,
  startReference: '1',
  endReference: '1.1',
);

Future<WorkIndex> _index(AppDb db, String work) {
  final container = ProviderContainer.test(overrides: [dbProvider.overrideWith((_) => db)]);
  return container.listen(workIndexProvider(work).future, (_, _) {}).read();
}

const _uAndIOnly = SemivowelOrthography(
  uvLowercase: SemivowelForm.vocalic,
  uvCapitals: SemivowelForm.vocalic,
  ijLowercase: SemivowelForm.vocalic,
  ijCapitals: SemivowelForm.vocalic,
);

const _vAndJOnly = SemivowelOrthography(
  uvLowercase: SemivowelForm.consonantal,
  uvCapitals: SemivowelForm.consonantal,
  ijLowercase: SemivowelForm.consonantal,
  ijCapitals: SemivowelForm.consonantal,
);

void main() {
  group('WorkIndexEntry.labelSpelledWith', () {
    test('a title is written with the spelling, and its numerals keep their letters', () {
      expect(
        _entry(
          SubdivisionType.book,
          title: 'Liber VI: Vir et juvenis',
          numeralWordIndexes: '1',
        ).labelSpelledWith(_uAndIOnly),
        'Liber VI: Uir et iuuenis',
      );
    });

    test('without numerals, every word is written with the spelling', () {
      expect(
        _entry(SubdivisionType.book, title: 'VI victus Juno').labelSpelledWith(_uAndIOnly),
        'UI uictus Iuno',
      );
    });

    test('without a title, the type is the label, and it is not written with the spelling', () {
      expect(_entry(SubdivisionType.prologue).labelSpelledWith(_vAndJOnly), 'Prologue');
    });
  });

  group('WorkIndexEntry.typeLabel', () {
    test('a poem is labelled with its TEI n', () {
      expect(_entry(SubdivisionType.poem, editionLabel: '14a').typeLabel, 'Poem 14a');
    });

    test('a book is labelled with its TEI n when that is a number, and counted when it is not', () {
      expect(_entry(SubdivisionType.book, editionLabel: '4').typeLabel, 'Book 4');
      expect(_entry(SubdivisionType.book, cnt: 5, editionLabel: 'appendix').typeLabel, 'Book 6');
    });

    test('a chapter is labelled with its TEI n', () {
      expect(_entry(SubdivisionType.chapter, editionLabel: '55').typeLabel, 'Chapter 55');
    });

    test('an act or a scene is labelled with its TEI n, or counted when that is no number', () {
      expect(_entry(SubdivisionType.act, editionLabel: '2').typeLabel, 'Act 2');
      expect(_entry(SubdivisionType.scene, editionLabel: '3').typeLabel, 'Scene 3');
      expect(_entry(SubdivisionType.scene, editionLabel: 'pr').typeLabel, 'Scene 1');
    });

    test('a letter or an oration is labelled with its TEI n', () {
      expect(_entry(SubdivisionType.letter, editionLabel: '11A').typeLabel, 'Letter 11A');
      expect(_entry(SubdivisionType.oration, editionLabel: '14').typeLabel, 'Oration 14');
    });
  });

  group('WorkIndex.entryAt', () {
    final firstPoem = _entry(SubdivisionType.poem, node: 'book 1, poem 1', parent: 'book 1');
    final firstPoemOfBook2 = _entry(SubdivisionType.poem, node: 'book 2, poem 1', parent: 'book 2');
    final firstLetter = _entry(SubdivisionType.letter, node: 'book 2, letter 1', parent: 'book 2');
    final titledPoem = _entry(
      SubdivisionType.poem,
      node: 'book 2, poem 2',
      parent: 'book 2',
      editionLabel: '2',
      title: 'Lupus et agnus.',
    );
    final index = WorkIndex([
      _entry(SubdivisionType.book, node: 'book 1'),
      firstPoem,
      _entry(SubdivisionType.book, node: 'book 2', editionLabel: '2'),
      firstPoemOfBook2,
      firstLetter,
      titledPoem,
    ]);

    test('a subdivision is found by the types, labels and titles from the root down', () {
      final entries = [firstPoem, firstPoemOfBook2, firstLetter, titledPoem];

      expect(entries.map((entry) => index.entryAt(index.citationOf(entry))), entries);
    });

    test('a subdivision with another title is another one', () {
      final withAnotherPoem = WorkIndex([
        _entry(SubdivisionType.book, node: 'book 2', editionLabel: '2'),
        _entry(
          SubdivisionType.poem,
          node: 'book 2, poem 2',
          parent: 'book 2',
          editionLabel: '2',
          title: 'Vulpes et uva.',
        ),
      ]);

      expect(withAnotherPoem.entryAt(index.citationOf(titledPoem)), isNull);
    });

    test('a subdivision under another title is another one', () {
      final withAnotherBook = WorkIndex([
        _entry(SubdivisionType.book, node: 'book 2', editionLabel: '2', title: 'Fabulae novae'),
        firstPoemOfBook2,
      ]);

      expect(withAnotherBook.entryAt(index.citationOf(firstPoemOfBook2)), isNull);
    });

    test('of two subdivisions with one citation, neither is the certain one', () {
      final withTwoAlike = WorkIndex([
        ...index.entries,
        _entry(SubdivisionType.poem, node: 'another poem 1', parent: 'book 1'),
      ]);

      expect(withTwoAlike.entryAt(index.citationOf(firstPoem)), isNull);
    });
  });

  group('workIndexProvider', () {
    test('a numeral keeps its letters, unlike a word spelled the same', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle, numeralValue )
            VALUES ( unhex( ?, '-' ), 0, 'DE', '1', 1, 0, 0, 'DĒ', 0, TRUE, NULL ),
                   ( unhex( ?, '-' ), 1, 'VI', '1', 1, 0, 1, 'VĪ', 0, TRUE, NULL ),
                   ( unhex( ?, '-' ), 2, ':', '1', 4, 0, NULL, ':', 0, TRUE, NULL ),
                   ( unhex( ?, '-' ), 3, 'LIBER', '1', 1, 0, 2, 'LIBER', 0, TRUE, NULL ),
                   ( unhex( ?, '-' ), 4, 'VI', '1', 3, 0, 3, 'VI', 0, TRUE, 6 ),
                   ( unhex( ?, '-' ), 5, 'Vis', '1.1', 1, 1, 0, 'Vīs', 0, FALSE, NULL )
        ''',
        List.filled(6, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'BOOK', 0, '', NULL, 0, 5, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'TITL', 0, 'DE VI: LIBER VI',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 4, NULL )
        ''',
        [duties, duties],
      );

      expect(
        (await _index(db, duties)).roots.single.labelSpelledWith(_uAndIOnly),
        'DE UI: LIBER VI',
      );
    });

    test('a work without books lists its poems, untitled ones too', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'ECLOGA', '8', 1, 0, 0, 'ECLOGA', 0, TRUE ),
                   ( unhex( ?, '-' ), 1, 'Damon', '8', 1, 1, 0, 'Damon', 0, TRUE ),
                   ( unhex( ?, '-' ), 2, 'Nascere', '8.17', 1, 2, 0, 'Nascere', 0, FALSE ),
                   ( unhex( ?, '-' ), 3, 'Incipe', '8.21', 1, 3, 0, 'Incipe', 0, FALSE ),
                   ( unhex( ?, '-' ), 4, 'Pastorum', '9.1', 1, 4, 0, 'Pastorum', 0, FALSE )
        ''',
        List.filled(5, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'POEM', 0, 'ECLOGA', NULL, 0, 3, '8' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'TITL', 0, 'ECLOGA',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 0, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'SPCH', 0, 'Damon',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 1, 3, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'TITL', 0, 'Damon',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 1, 1, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c5', '-' ), 'VERS', 0, 'Nascere',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 2, 2, '17' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 'LGRP', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 3, 3, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c7', '-' ), 'VERS', 0, 'Incipe',
                     unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 3, 3, '21' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c8', '-' ), 'POEM', 1, '', NULL, 4, 4, '9' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c9', '-' ), 'VERS', 0, 'Pastorum',
                     unhex( '00000000-0000-0000-0000-0000000000c8', '-' ), 4, 4, '1' )
        ''',
        List.filled(9, duties),
      );
      final index = await _index(db, duties);

      expect(
        index.entries.map(
          (entry) =>
              (entry.typ, entry.parent, entry.labelSpelledWith(_uAndIOnly), entry.referenceLabel),
        ),
        [
          (SubdivisionType.poem, null, 'ECLOGA', '8 – 8.21'),
          (SubdivisionType.poem, null, 'Poem 9', '9.1'),
        ],
      );
    });

    test('a work of books of chapters lists its books and chapters, not their sections', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'COMMENTARIUS', '1', 1, 0, 0, 'COMMENTARIUS', 0, TRUE ),
                   ( unhex( ?, '-' ), 1, 'Gallia', '1.1.1', 1, 1, 0, 'Gallia', 0, FALSE ),
                   ( unhex( ?, '-' ), 2, 'Hi', '1.1.2', 1, 2, 0, 'Hi', 0, FALSE ),
                   ( unhex( ?, '-' ), 3, 'Apud', '1.2.1', 1, 3, 0, 'Apud', 0, FALSE )
        ''',
        List.filled(4, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'BOOK', 0, 'COMMENTARIUS', NULL, 0,
                     3, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'TITL', 0, 'COMMENTARIUS',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 0, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'CHAP', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 1, 2, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 1, 1, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c5', '-' ), 'SECT', 1, '',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 2, 2, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 'CHAP', 1, '',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 3, 3, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c7', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 3, 3, '1' )
        ''',
        List.filled(7, duties),
      );
      final index = await _index(db, duties);

      expect(
        index.entries.map(
          (entry) => (entry.typ, entry.labelSpelledWith(_uAndIOnly), entry.referenceLabel),
        ),
        [
          (SubdivisionType.book, 'COMMENTARIUS', '1 – 1.2.1'),
          (SubdivisionType.chapter, 'Chapter 1', '1.1.1 – 1.1.2'),
          (SubdivisionType.chapter, 'Chapter 2', '1.2.1'),
        ],
      );
    });

    test('a work of chapters with no division above them lists them', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'Caesar', '1', 1, 0, 0, 'Caesar', 0, FALSE ),
                   ( unhex( ?, '-' ), 1, 'Legionibus', '2', 1, 1, 0, 'Legionibus', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'CHAP', 0, '', NULL, 0, 0, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'PARA', 0, 'Caesar',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 0, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'CHAP', 1, '', NULL, 1, 1, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'PARA', 0, 'Legionibus',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 1, 1, NULL )
        ''',
        List.filled(4, duties),
      );
      final index = await _index(db, duties);

      expect(
        index.entries.map(
          (entry) =>
              (entry.typ, entry.parent, entry.labelSpelledWith(_uAndIOnly), entry.referenceLabel),
        ),
        [
          (SubdivisionType.chapter, null, 'Chapter 1', '1'),
          (SubdivisionType.chapter, null, 'Chapter 2', '2'),
        ],
      );
    });

    test('a work of sections with no division above them lists them', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'Credo', '1', 1, 0, 0, 'Credo', 0, FALSE ),
                   ( unhex( ?, '-' ), 1, 'Quae', '2', 1, 1, 0, 'Quae', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'SECT', 0, '', NULL, 0, 0, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'PARA', 0, 'Credo',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 0, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'SECT', 1, '', NULL, 1, 1, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'PARA', 0, 'Quae',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 1, 1, NULL )
        ''',
        List.filled(4, duties),
      );
      final index = await _index(db, duties);

      expect(
        index.entries.map(
          (entry) =>
              (entry.typ, entry.parent, entry.labelSpelledWith(_uAndIOnly), entry.referenceLabel),
        ),
        [
          (SubdivisionType.section, null, 'Section 1', '1'),
          (SubdivisionType.section, null, 'Section 2', '2'),
        ],
      );
    });

    test('a work of books of sections lists its books and their sections', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'Saepe', '1.1', 1, 0, 0, 'Saepe', 0, FALSE ),
                   ( unhex( ?, '-' ), 1, 'Ac', '1.2', 1, 1, 0, 'Ac', 0, FALSE ),
                   ( unhex( ?, '-' ), 2, 'Crotoniatae', '2.1', 1, 2, 0, 'Crotoniatae', 0, FALSE )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'BOOK', 0, '', NULL, 0, 1, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 0, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'SECT', 1, '',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 1, 1, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'BOOK', 1, '', NULL, 2, 2, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c5', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 2, 2, '1' )
        ''',
        List.filled(5, duties),
      );
      final index = await _index(db, duties);

      expect(index.entries.map((entry) => (entry.typ, entry.parent, entry.referenceLabel)), [
        (SubdivisionType.book, null, '1.1 – 1.2'),
        (SubdivisionType.section, '00000000-0000-0000-0000-0000000000c1', '1.1'),
        (SubdivisionType.section, '00000000-0000-0000-0000-0000000000c1', '1.2'),
        (SubdivisionType.book, null, '2.1'),
        (SubdivisionType.section, '00000000-0000-0000-0000-0000000000c4', '2.1'),
      ]);
    });

    test('a work of verses with no division above them lists nothing', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'Legerat', '1', 1, 0, 0, 'Legerat', 0, FALSE ),
                   ( unhex( ?, '-' ), 1, 'Ille', '2', 1, 1, 0, 'Ille', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'VERS', 0, 'Legerat', NULL, 0, 0,
                     '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'VERS', 1, 'Ille', NULL, 1, 1, '2' )
        ''',
        [duties, duties],
      );
      final index = await _index(db, duties);

      expect(index.entries, isEmpty);
    });

    test('a play lists its acts and scenes, and a prologue', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'Mercurius', '1', 1, 0, 0, 'Mercurius', 0, TRUE ),
                   ( unhex( ?, '-' ), 1, 'Ut', '1', 1, 1, 0, 'Ut', 0, FALSE ),
                   ( unhex( ?, '-' ), 2, 'Sosia', '153', 1, 2, 0, 'Sosia', 0, TRUE ),
                   ( unhex( ?, '-' ), 3, 'Qui', '153', 1, 3, 0, 'Qui', 0, FALSE )
        ''',
        List.filled(4, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'PROL', 0, '', NULL, 0, 1,
                     'prologue' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'SCEN', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 1, 'pr' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'SPCH', 0, 'Mercurius',
                     unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 0, 1, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'TITL', 0, 'Mercurius',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 0, 0, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c5', '-' ), 'VERS', 0, 'Ut',
                     unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 1, 1, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 'ACT', 0, '', NULL, 2, 3, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c7', '-' ), 'SCEN', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 2, 3, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c8', '-' ), 'SPCH', 0, 'Sosia',
                     unhex( '00000000-0000-0000-0000-0000000000c7', '-' ), 2, 3, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c9', '-' ), 'TITL', 0, 'Sosia',
                     unhex( '00000000-0000-0000-0000-0000000000c8', '-' ), 2, 2, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000ca', '-' ), 'VERS', 0, 'Qui',
                     unhex( '00000000-0000-0000-0000-0000000000c8', '-' ), 3, 3, '153' )
        ''',
        List.filled(10, duties),
      );
      final index = await _index(db, duties);

      expect(
        index.entries.map(
          (entry) => (entry.typ, entry.labelSpelledWith(_uAndIOnly), entry.referenceLabel),
        ),
        [
          (SubdivisionType.prologue, 'Prologue', '1'),
          (SubdivisionType.scene, 'Scene 1', '1'),
          (SubdivisionType.act, 'Act 1', '153'),
          (SubdivisionType.scene, 'Scene 1', '153'),
        ],
      );
    });

    test('a book of letters lists its letters, greeted or not, and not their sections', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'Cicero', '1.9', 1, 0, 0, 'Cicero', 0, TRUE ),
                   ( unhex( ?, '-' ), 1, 'Bruto', '1.9', 1, 0, 1, 'Bruto', 0, TRUE ),
                   ( unhex( ?, '-' ), 2, 'fungerer', '1.9.1', 1, 1, 0, 'fungerer', 0, FALSE ),
                   ( unhex( ?, '-' ), 3, 'itaque', '1.9.2', 1, 2, 0, 'itaque', 0, FALSE ),
                   ( unhex( ?, '-' ), 4, 'Quod', '1.10.1', 1, 3, 0, 'Quod', 0, FALSE )
        ''',
        List.filled(5, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'BOOK', 0, '', NULL, 0, 4, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'LETT', 0, 'Cicero Bruto',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 3, '9' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'TITL', 0, 'Cicero Bruto',
                     unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 0, 1, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 2, 2, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c5', '-' ), 'SECT', 1, '',
                     unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 3, 3, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 'LETT', 1, '',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 4, 4, '10' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c7', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c6', '-' ), 4, 4, '1' )
        ''',
        List.filled(7, duties),
      );
      final index = await _index(db, duties);

      expect(
        index.entries.map(
          (entry) => (entry.typ, entry.labelSpelledWith(_uAndIOnly), entry.referenceLabel),
        ),
        [
          (SubdivisionType.book, 'Book 1', '1.9 – 1.10.1'),
          (SubdivisionType.letter, 'Cicero Bruto', '1.9 – 1.9.2'),
          (SubdivisionType.letter, 'Letter 10', '1.10.1'),
        ],
      );
    });

    test('a work of orations lists its orations, titled or not, and their sections', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'PHILIPPICA', '1', 1, 0, 0, 'PHILIPPICA', 0, TRUE ),
                   ( unhex( ?, '-' ), 1, 'Antequam', '1.1', 1, 1, 0, 'Antequam', 0, FALSE ),
                   ( unhex( ?, '-' ), 2, 'Quonam', '2.1', 1, 2, 0, 'Quonam', 0, FALSE )
        ''',
        List.filled(3, duties),
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'ORAT', 0, 'PHILIPPICA', NULL, 0,
                     1, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'TITL', 0, 'PHILIPPICA',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 0, NULL ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 1, 1, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'ORAT', 1, '', NULL, 2, 2, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c5', '-' ), 'SECT', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 2, 2, '1' )
        ''',
        List.filled(5, duties),
      );
      final index = await _index(db, duties);

      expect(
        index.entries.map(
          (entry) => (entry.typ, entry.labelSpelledWith(_uAndIOnly), entry.referenceLabel),
        ),
        [
          (SubdivisionType.oration, 'PHILIPPICA', '1 – 1.1'),
          (SubdivisionType.section, 'Section 1', '1.1'),
          (SubdivisionType.oration, 'Oration 2', '2.1'),
          (SubdivisionType.section, 'Section 1', '2.1'),
        ],
      );
    });

    test('a book comes before the poem it holds, even when they have the same tokens', () async {
      final db = await smallLibrary();
      await db.customStatement(
        '''
        INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx,
                                  wordIdx, macronizedWord, uncertaintyBitMask, isTitle )
            VALUES ( unhex( ?, '-' ), 0, 'Arma', '1.1.1', 1, 0, 0, 'Arma', 0, FALSE ),
                   ( unhex( ?, '-' ), 1, 'Musa', '2.1.1', 1, 1, 0, 'Musa', 0, FALSE )
        ''',
        [duties, duties],
      );
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex,
                                             toIndex, editionLabel )
            VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 'BOOK', 0, '', NULL, 0, 0, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'POEM', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c4', '-' ), 0, 0, '1' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'BOOK', 1, '', NULL, 1, 1, '2' ),
                   ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'POEM', 0, '',
                     unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 1, 1, '1' )
        ''',
        List.filled(4, duties),
      );
      final index = await _index(db, duties);

      expect(index.entries.map((entry) => (entry.typ, entry.parent, entry.referenceLabel)), [
        (SubdivisionType.book, null, '1.1.1'),
        (SubdivisionType.poem, '00000000-0000-0000-0000-0000000000c4', '1.1.1'),
        (SubdivisionType.book, null, '2.1.1'),
        (SubdivisionType.poem, '00000000-0000-0000-0000-0000000000c2', '2.1.1'),
      ]);
    });
  });
}
