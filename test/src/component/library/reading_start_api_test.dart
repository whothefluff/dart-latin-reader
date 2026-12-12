import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/reading_start_api.dart';
import 'package:latin_reader/src/external/database.dart';

import 'library_fixture.dart';

Future<int> _start(AppDb db, String work, int tokenIndex) {
  final container = ProviderContainer(overrides: [dbProvider.overrideWith((_) => db)]);
  addTearDown(container.dispose);
  return container.listen(readingStartProvider(work, tokenIndex).future, (_, _) {}).read();
}

/// [duties] as a paragraph at 0, then a title at 1 and 2 and a paragraph quoting a verse at 4 to 6,
/// with one sentence up to the title's first token and one from its second to the end.
Future<AppDb> _paragraphQuotingAVerse() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    WITH RECURSIVE Tokens( idx ) AS ( SELECT 0 UNION ALL SELECT idx + 1 FROM Tokens WHERE idx < 40 )
    INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                              macronizedWord, uncertaintyBitMask, isTitle )
        SELECT unhex( ?, '-' ), idx, 'verbum', '1', 1, idx >= 2, idx, 'verbum', 0, idx BETWEEN 1 AND 2
            FROM Tokens
    ''',
    [duties],
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e1', '-' ), 'SECT', 0, '', NULL, 0, 0, '1' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e2', '-' ), 'PARA', 0, 'verbum',
                 unhex( '00000000-0000-0000-0000-0000000000e1', '-' ), 0, 0, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e3', '-' ), 'SECT', 0, '', NULL, 1, 40, '2' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e4', '-' ), 'TITL', 0, 'verbum verbum',
                 unhex( '00000000-0000-0000-0000-0000000000e3', '-' ), 1, 2, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e5', '-' ), 'PARA', 0, 'verbum',
                 unhex( '00000000-0000-0000-0000-0000000000e3', '-' ), 3, 40, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e6', '-' ), 'VERS', 0, 'verbum verbum verbum',
                 unhex( '00000000-0000-0000-0000-0000000000e5', '-' ), 4, 6, NULL )
    ''',
    List.filled(6, duties),
  );
  return db;
}

void main() {
  group('readingStartProvider', () {
    test('a token of a verse or a title starts its page at the verse or the title', () async {
      final db = await _paragraphQuotingAVerse();

      expect((await _start(db, duties, 5), await _start(db, duties, 1)), (4, 1));
    });

    test('a token of prose starts its page at its sentence, 30 tokens back at most', () async {
      final db = await _paragraphQuotingAVerse();

      expect(await _start(db, duties, 40), 10);
    });

    test(
      'a page that would start inside a verse or a title starts at the verse or the title',
      () async {
        final db = await _paragraphQuotingAVerse();

        expect((await _start(db, duties, 36), await _start(db, duties, 11)), (4, 1));
      },
    );
  });
}
