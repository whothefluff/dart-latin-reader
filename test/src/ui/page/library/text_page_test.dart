import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/component/word_frequency/lookup_frequency_api.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/ui/page/library/text_page.dart';

import '../../../component/library/library_fixture.dart';

class _SavedReader extends ReaderSettingsNotifier {
  //
  @override
  Future<ReaderSettings> build() async => _withoutMacronsOrMarks;
  //
}

/// Shows each word as the fixture spells it.
const _withoutMacronsOrMarks = ReaderSettings(
  showMacrons: false,
  showIctus: false,
  fontFamily: null,
  fontSize: 20.0,
  lineHeight: 1.5,
  letterSpacing: 0.0,
  wordSpacing: 0.0,
  markCommonWords: false,
  commonWordsPercent: 25,
  markUncommonWords: false,
  uncommonWordsPercent: 5,
  frequencyScope: FrequencyScope.library,
  semivowelOrthographyChoice: SemivowelOrthographyChoice.manual,
  uvLowercase: SemivowelForm.vocalicConsonantal,
  uvCapitals: null,
  ijLowercase: SemivowelForm.vocalicConsonantal,
  ijCapitals: null,
);

const _twoEmSpaces = '\u2003\u2003';

/// [fables] as a section of three paragraphs: one that opens with a verse that it quotes, a
/// blockquote with a verse of its own and its words after that verse, and one at the margin.
Future<AppDb> _quotations() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                              macronizedWord, uncertaintyBitMask, isTitle )
        VALUES ( ?, 0, 'Arma', '1', 1, 0, 0, 'Arma', 0, FALSE ),
               ( ?, 1, 'cano', '1', 1, 0, 1, 'cano', 0, FALSE ),
               ( ?, 2, 'inquit', '1', 1, 0, 2, 'inquit', 0, FALSE ),
               ( ?, 3, 'Vergilius', '1', 1, 0, 3, 'Vergilius', 0, FALSE ),
               ( ?, 4, 'Tum', '1', 1, 1, 0, 'Tum', 0, FALSE ),
               ( ?, 5, 'ille', '1', 1, 1, 1, 'ille', 0, FALSE ),
               ( ?, 6, 'arma', '1', 1, 1, 2, 'arma', 0, FALSE ),
               ( ?, 7, 'cano', '1', 1, 1, 3, 'cano', 0, FALSE ),
               ( ?, 8, 'dixit', '1', 1, 1, 4, 'dixit', 0, FALSE ),
               ( ?, 9, 'Haec', '1', 1, 2, 0, 'Haec', 0, FALSE )
    ''',
    List.filled(10, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( ?, '00000000-0000-0000-0000-0000000000e1', 'SECT', 0, '', NULL, 0, 9, '1' ),
               ( ?, '00000000-0000-0000-0000-0000000000e2', 'PARA', 0,
                 'Arma cano inquit Vergilius', '00000000-0000-0000-0000-0000000000e1', 0, 3,
                 NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000e3', 'VERS', 0, 'Arma cano',
                 '00000000-0000-0000-0000-0000000000e2', 0, 1, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000e4', 'PARA', 0,
                 'Tum ille arma cano dixit', '00000000-0000-0000-0000-0000000000e1', 4, 8,
                 NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000e5', 'VERS', 0, 'arma cano',
                 '00000000-0000-0000-0000-0000000000e4', 6, 7, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000e6', 'PARA', 0, 'Haec',
                 '00000000-0000-0000-0000-0000000000e1', 9, 9, NULL )
    ''',
    List.filled(6, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSupplementary( workId, typ, cnt, fromIndex, toIndex, val )
        VALUES ( ?, 'REND', 0, 4, 8, 'blockquote' )
    ''',
    [fables],
  );
  return db;
}

/// [fables] as a section of a paragraph and two speeches of a prose dialogue, each a speaker's
/// label for its title and a paragraph.
Future<AppDb> _dialogue() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                              macronizedWord, uncertaintyBitMask, isTitle )
        VALUES ( ?, 0, 'Ait', '62', 1, 0, 0, 'Ait', 0, FALSE ),
               ( ?, 1, '.', '62', 4, 0, NULL, '.', 0, FALSE ),
               ( ?, 2, 'L.', '62', 2, 1, 0, 'L.', 0, TRUE ),
               ( ?, 3, 'Video', '62', 1, 2, 0, 'Video', 0, FALSE ),
               ( ?, 4, 'S.', '62', 2, 3, 0, 'S.', 0, TRUE ),
               ( ?, 5, 'Quid', '62', 1, 4, 0, 'Quid', 0, FALSE )
    ''',
    List.filled(6, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( ?, '00000000-0000-0000-0000-0000000000f1', 'SECT', 0, '', NULL, 0, 5, '62' ),
               ( ?, '00000000-0000-0000-0000-0000000000f2', 'PARA', 0, 'Ait.',
                 '00000000-0000-0000-0000-0000000000f1', 0, 1, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000f3', 'SPCH', 0, 'L.',
                 '00000000-0000-0000-0000-0000000000f1', 2, 3, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000f4', 'TITL', 0, 'L.',
                 '00000000-0000-0000-0000-0000000000f3', 2, 2, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000f5', 'PARA', 0, 'Video',
                 '00000000-0000-0000-0000-0000000000f3', 3, 3, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000f6', 'SPCH', 1, 'S.',
                 '00000000-0000-0000-0000-0000000000f1', 4, 5, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000f7', 'TITL', 0, 'S.',
                 '00000000-0000-0000-0000-0000000000f6', 4, 4, NULL ),
               ( ?, '00000000-0000-0000-0000-0000000000f8', 'PARA', 0, 'Quid',
                 '00000000-0000-0000-0000-0000000000f6', 5, 5, NULL )
    ''',
    List.filled(8, fables),
  );
  return db;
}

Future<String> _fablesPageText(WidgetTester tester, AppDb db, {required int startingPoint}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dbProvider.overrideWith((_) => db),
        readerSettingsNotifierProvider.overrideWith(_SavedReader.new),
      ],
      child: MaterialApp(home: TextPage(fables, startingPoint: startingPoint)),
    ),
  );
  await tester.pumpAndSettle();
  return tester.widget<SelectableText>(find.byType(SelectableText)).textSpan!.toPlainText();
}

void main() {
  late AppDb db;

  group('TextPage', () {
    setUp(() async {
      db = await _quotations();
    });

    testWidgets(
      'the page indents a quoted verse at its top and the rows of a blockquote, and nothing else',
      (tester) async {
        expect(
          await _fablesPageText(tester, db, startingPoint: 0),
          '\n${_twoEmSpaces}Arma cano '
          '\ninquit Vergilius '
          '\n${_twoEmSpaces}Tum ille '
          '\n${_twoEmSpaces}arma cano '
          '\ndixit '
          '\nHaec ',
        );
      },
    );

    testWidgets(
      'a paragraph under a blockquote that goes on at the top of a page has no indent',
      (tester) async {
        expect(
          await _fablesPageText(tester, db, startingPoint: 5),
          '\nille '
          '\n${_twoEmSpaces}arma cano '
          '\ndixit '
          '\nHaec ',
        );
      },
    );
  });

  group('TextPage of a dialogue', () {
    setUp(() async {
      db = await _dialogue();
    });

    testWidgets("the page starts each speech's paragraph on the line of its title", (tester) async {
      expect(
        await _fablesPageText(tester, db, startingPoint: 0),
        '\nAit. '
        '\nL. Video '
        '\nS. Quid ',
      );
    });
  });
}
