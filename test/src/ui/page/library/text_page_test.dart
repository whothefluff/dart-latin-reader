import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:latin_reader/src/component/library/printed_numeral.dart';
import 'package:latin_reader/src/component/library/reading_places_api.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/library/work_details_api.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/settings.dart';
import 'package:latin_reader/src/ui/page/library/text_page.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/library_fixture.dart';
import '../../../component/word_frequency/frequency_corpus.dart' show populateFrequencyTables;
import '../../../external/two_works_fixture.dart';

/// Storage kept in memory, so the tests never change the device's settings.
class _InMemorySettings() implements SettingsRepository {
  //
  final Map<String, Pref> _values = {};

  @override
  Future<T?> get<T extends Pref>(String key, T typeHint) async => _values[key] as T?;

  @override
  Future<void> set(String key, Pref? value) async {
    if (value == null) {
      _values.remove(key);
    } else {
      _values[key] = value;
    }
  }

  @override
  Future<void> clearAll() async => _values.clear();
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
  frequencyScope: .library,
  semivowelOrthographyChoice: .manual,
  uvLowercase: SemivowelForm.vocalicConsonantal,
  uvCapitals: null,
  ijLowercase: SemivowelForm.vocalicConsonantal,
  ijCapitals: null,
);

const _twoEmSpaces = '\u2003\u2003';

const _ccxl = PrintedNumeral(letters: 'CCXL', value: 240);

/// [fables] as a section of three paragraphs: one that opens with a verse that it quotes, a
/// blockquote with a verse of its own and its words after that verse, and one at the margin.
Future<AppDb> _quotations() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                              macronizedWord, uncertaintyBitMask, isTitle )
        VALUES ( unhex( ?, '-' ), 0, 'Arma', '1', 1, 0, 0, 'Arma', 0, FALSE ),
               ( unhex( ?, '-' ), 1, 'cano', '1', 1, 0, 1, 'cano', 0, FALSE ),
               ( unhex( ?, '-' ), 2, 'inquit', '1', 1, 0, 2, 'inquit', 0, FALSE ),
               ( unhex( ?, '-' ), 3, 'Vergilius', '1', 1, 0, 3, 'Vergilius', 0, FALSE ),
               ( unhex( ?, '-' ), 4, 'Tum', '1', 1, 1, 0, 'Tum', 0, FALSE ),
               ( unhex( ?, '-' ), 5, 'ille', '1', 1, 1, 1, 'ille', 0, FALSE ),
               ( unhex( ?, '-' ), 6, 'arma', '1', 1, 1, 2, 'arma', 0, FALSE ),
               ( unhex( ?, '-' ), 7, 'cano', '1', 1, 1, 3, 'cano', 0, FALSE ),
               ( unhex( ?, '-' ), 8, 'dixit', '1', 1, 1, 4, 'dixit', 0, FALSE ),
               ( unhex( ?, '-' ), 9, 'Haec', '1', 1, 2, 0, 'Haec', 0, FALSE )
    ''',
    List.filled(10, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e1', '-' ), 'SECT', 0, '', NULL, 0, 9, '1' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e2', '-' ), 'PARA', 0,
                 'Arma cano inquit Vergilius', unhex( '00000000-0000-0000-0000-0000000000e1', '-' ), 0, 3,
                 NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e3', '-' ), 'VERS', 0, 'Arma cano',
                 unhex( '00000000-0000-0000-0000-0000000000e2', '-' ), 0, 1, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e4', '-' ), 'PARA', 0,
                 'Tum ille arma cano dixit', unhex( '00000000-0000-0000-0000-0000000000e1', '-' ), 4, 8,
                 NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e5', '-' ), 'VERS', 0, 'arma cano',
                 unhex( '00000000-0000-0000-0000-0000000000e4', '-' ), 6, 7, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000e6', '-' ), 'PARA', 0, 'Haec',
                 unhex( '00000000-0000-0000-0000-0000000000e1', '-' ), 9, 9, NULL )
    ''',
    List.filled(6, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSupplementary( workId, typ, cnt, fromIndex, toIndex, val )
        VALUES ( unhex( ?, '-' ), 'REND', 0, 4, 8, 'blockquote' )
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
        VALUES ( unhex( ?, '-' ), 0, 'Ait', '62', 1, 0, 0, 'Ait', 0, FALSE ),
               ( unhex( ?, '-' ), 1, '.', '62', 4, 0, NULL, '.', 0, FALSE ),
               ( unhex( ?, '-' ), 2, 'L.', '62', 2, 1, 0, 'L.', 0, TRUE ),
               ( unhex( ?, '-' ), 3, 'Video', '62', 1, 2, 0, 'Video', 0, FALSE ),
               ( unhex( ?, '-' ), 4, 'S.', '62', 2, 3, 0, 'S.', 0, TRUE ),
               ( unhex( ?, '-' ), 5, 'Quid', '62', 1, 4, 0, 'Quid', 0, FALSE )
    ''',
    List.filled(6, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f1', '-' ), 'SECT', 0, '', NULL, 0, 5, '62' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f2', '-' ), 'PARA', 0, 'Ait.',
                 unhex( '00000000-0000-0000-0000-0000000000f1', '-' ), 0, 1, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f3', '-' ), 'SPCH', 0, 'L.',
                 unhex( '00000000-0000-0000-0000-0000000000f1', '-' ), 2, 3, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f4', '-' ), 'TITL', 0, 'L.',
                 unhex( '00000000-0000-0000-0000-0000000000f3', '-' ), 2, 2, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f5', '-' ), 'PARA', 0, 'Video',
                 unhex( '00000000-0000-0000-0000-0000000000f3', '-' ), 3, 3, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f6', '-' ), 'SPCH', 1, 'S.',
                 unhex( '00000000-0000-0000-0000-0000000000f1', '-' ), 4, 5, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f7', '-' ), 'TITL', 0, 'S.',
                 unhex( '00000000-0000-0000-0000-0000000000f6', '-' ), 4, 4, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000f8', '-' ), 'PARA', 0, 'Quid',
                 unhex( '00000000-0000-0000-0000-0000000000f6', '-' ), 5, 5, NULL )
    ''',
    List.filled(8, fables),
  );
  return db;
}

/// [fables] as a paragraph with an abbreviation, a word printed in full, three numerals and the
/// first half of a word that its poet divides between two verses.
Future<AppDb> _expansions() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    INSERT INTO WorkContents( workId, idx, word, sourceReference, properNounState, tokenType, sentenceIdx,
                              wordIdx, expansion, macronizedWord, uncertaintyBitMask, isTitle,
                              numeralValue )
        VALUES ( unhex( ?, '-' ), 0, 'L', '1', 1, 2, 0, 0, 'Lūciō', 'L', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 1, '.', '1', NULL, 4, 0, NULL, NULL, '.', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 2, 'Pisone', '1', 1, 1, 0, 1, NULL, 'Pīsōne', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 3, 'XXV', '1', 0, 3, 0, 2, 'vīgintī quīnque', 'XXV', 0, FALSE, 25 ),
               ( unhex( ?, '-' ), 4, 'ulti', '1', 0, 1, 0, 3, 'ultimōsque', 'ulti', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 5, '-', '1', NULL, 4, 0, NULL, NULL, '-', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 6, 'CCLXIII', '1', 0, 3, 0, 4, 'ducentōrum sexāgintā trium', 'CCLXIII', 0,
                 FALSE, 263 ),
               ( unhex( ?, '-' ), 7, 'VII', '1', 0, 3, 0, 5, 'septima', 'VII', 0, FALSE, 7 )
    ''',
    List.filled(8, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000a1', '-' ), 'SECT', 0, '', NULL, 0, 7, '1' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000a2', '-' ), 'PARA', 0,
                 'L. Pisone XXV ulti- CCLXIII VII', unhex( '00000000-0000-0000-0000-0000000000a1', '-' ), 0, 7, NULL )
    ''',
    List.filled(2, fables),
  );
  return db;
}

/// [_expansions] with the numerals CCXL, XIII and MDC after them, and with the readings of the words
/// of XXV, CCXL, MDC and VII.
Future<AppDb> _numeralsWithReadings() async {
  final db = await _expansions();
  await db.customStatement(
    '''
    INSERT INTO WorkContents( workId, idx, word, sourceReference, properNounState, tokenType, sentenceIdx,
                              wordIdx, expansion, macronizedWord, uncertaintyBitMask, isTitle,
                              numeralValue )
        VALUES ( unhex( ?, '-' ), 8, 'CCXL', '1', 0, 3, 0, 6, 'ducenta quadrāgintā', 'CCXL', 0, FALSE, 240 ),
               ( unhex( ?, '-' ), 9, 'XIII', '1', 0, 3, 0, 7, 'tertiae decimae', 'XIII', 0, FALSE, 13 ),
               ( unhex( ?, '-' ), 10, 'MDC', '1', 0, 3, 0, 8, 'mīlle sescentōrum', 'MDC', 0, FALSE, 1600 )
    ''',
    List.filled(3, fables),
  );
  await db.customStatement('UPDATE WorkContentSubdivisions SET toIndex = 10');
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetails
        VALUES ( 'viginti', 0, 'viginti', '', TRUE ),
               ( 'quinque', 0, 'quinque1', '', TRUE ),
               ( 'ducenta', 0, 'ducenti', '', TRUE ),
               ( 'quadraginta', 0, 'quadraginta', '', TRUE ),
               ( 'mille', 0, 'mille', '', TRUE ),
               ( 'sescentorum', 0, 'sescenti', '', TRUE ),
               ( 'septima', 0, 'septimus', '', TRUE )
    ''',
  );
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetailInflections( form, item, cnt, partOfSpeech, stem, suffix )
        VALUES ( 'viginti', 0, 0, 'numeral', 'vīgintī', NULL ),
               ( 'quinque', 0, 0, 'numeral', 'quīnque', NULL ),
               ( 'ducenta', 0, 0, 'adjective', 'ducent', 'a' ),
               ( 'quadraginta', 0, 0, 'numeral', 'quadrāgintā', NULL ),
               ( 'mille', 0, 0, 'numeral', 'mīlle', NULL ),
               ( 'sescentorum', 0, 0, 'adjective', 'sēscent', 'ōrum' ),
               ( 'septima', 0, 0, 'adjective', 'septim', 'a' ),
               ( 'septima', 0, 1, 'adjective', 'septim', 'ā' )
    ''',
  );
  return db;
}

/// [fables] as a paragraph with the numeral IX and the word novem, which is the number (2 times,
/// with IX) or a form of novo (4 times, with novat).
Future<AppDb> _numeralAndItsWord() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    INSERT INTO WorkContents( workId, idx, word, sourceReference, properNounState, tokenType, sentenceIdx,
                              wordIdx, expansion, macronizedWord, uncertaintyBitMask, isTitle,
                              numeralValue )
        VALUES ( unhex( ?, '-' ), 0, 'IX', '1', 0, 3, 0, 0, 'novem', 'IX', 0, FALSE, 9 ),
               ( unhex( ?, '-' ), 1, 'novem', '1', 0, 1, 0, 1, NULL, 'novem', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 2, 'novat', '1', 0, 1, 0, 2, NULL, 'novat', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 3, 'novat', '1', 0, 1, 0, 3, NULL, 'novat', 0, FALSE, NULL ),
               ( unhex( ?, '-' ), 4, 'novat', '1', 0, 1, 0, 4, NULL, 'novat', 0, FALSE, NULL )
    ''',
    List.filled(5, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000b1', '-' ), 'SECT', 0, '', NULL, 0, 4, '1' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000b2', '-' ), 'PARA', 0,
                 'IX novem novat novat novat', unhex( '00000000-0000-0000-0000-0000000000b1', '-' ), 0, 4, NULL )
    ''',
    List.filled(2, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO MorphologicalDetails
        VALUES ( 'novem', 0, 'novem', '', TRUE ),
               ( 'novem', 1, 'novo', '', FALSE ),
               ( 'novat', 0, 'novo', '', FALSE )
    ''',
  );
  await populateFrequencyTables(db, [fables]);
  return db;
}

/// [fables] as a section of one paragraph, longer than a page.
Future<AppDb> _longParagraph() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    WITH RECURSIVE Tokens( idx ) AS ( SELECT 0 UNION ALL SELECT idx + 1 FROM Tokens WHERE idx < 999 )
    INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                              macronizedWord, uncertaintyBitMask, isTitle )
        SELECT unhex( ?, '-' ), idx, 'Gallia', '1', 1, 0, idx, 'Gallia', 0, FALSE
        FROM Tokens
    ''',
    [fables],
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000d1', '-' ), 'SECT', 0, '', NULL, 0, 999, '1' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000d2', '-' ), 'PARA', 0, 'Gallia',
                 unhex( '00000000-0000-0000-0000-0000000000d1', '-' ), 0, 999, NULL )
    ''',
    List.filled(2, fables),
  );
  return db;
}

/// [fables] as a poem with the same word for its title and for its verse.
Future<AppDb> _titledPoem() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                              macronizedWord, uncertaintyBitMask, isTitle )
        VALUES ( unhex( ?, '-' ), 0, 'Vulpes', '1.1', 1, 0, 0, 'Vulpes', 0, TRUE ),
               ( unhex( ?, '-' ), 1, 'Vulpes', '1.1', 1, 1, 0, 'Vulpes', 0, FALSE )
    ''',
    List.filled(2, fables),
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        VALUES ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 'POEM', 0, 'Vulpes', NULL, 0, 1, '1' ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c2', '-' ), 'TITL', 0, 'Vulpes',
                 unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 0, 0, NULL ),
               ( unhex( ?, '-' ), unhex( '00000000-0000-0000-0000-0000000000c3', '-' ), 'VERS', 0, 'Vulpes',
                 unhex( '00000000-0000-0000-0000-0000000000c1', '-' ), 1, 1, '1' )
    ''',
    List.filled(3, fables),
  );
  return db;
}

Future<void> _openFables(
  WidgetTester tester,
  AppDb db, {
  String idOfAnyEdition = fables,
  required int startingPoint,
  ReaderSettings settings = _withoutMacronsOrMarks,
  ThemeData? theme,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dbProvider.overrideWith((_) => db),
        readerSettingsProvider.overrideWithBuild((_, _) async => settings),
      ],
      child: MaterialApp(
        theme: theme,
        home: TextPage(idOfAnyEdition, startingPoint: startingPoint),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// Stands in for the page of a numeral's readings
class const _OpenedNumeral(
  final String expansion, {
  required final String? matchMacrons,
  required final String? printedNumeral,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) => const Scaffold();
  //
}

/// Opens [fables] in a router, to check where the Morph button of a numeral goes.
Future<void> _openNumerals(WidgetTester tester, AppDb db, {required bool showMacrons}) async {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => const TextPage(fables, startingPoint: 0)),
      GoRoute(
        path: '/morph-numeral/:expansion',
        builder: (_, state) => _OpenedNumeral(
          state.pathParameters['expansion']!,
          matchMacrons: state.uri.queryParameters['match-macrons'],
          printedNumeral: state.uri.queryParameters['printed-numeral'],
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dbProvider.overrideWith((_) => db),
        readerSettingsProvider.overrideWithBuild(
          (_, _) async => _withoutMacronsOrMarks.copyWith(showMacrons: showMacrons),
        ),
      ],
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}

/// Returns the expansion in the opened URL, with its flag for the macrons and the printed numeral.
Future<(String, String?, PrintedNumeral)> _numeralOpenedBy(
  WidgetTester tester,
  Finder button,
) async {
  await tester.tap(button);
  await tester.pumpAndSettle();
  final opened = tester.widget<_OpenedNumeral>(find.byType(_OpenedNumeral));
  return (
    opened.expansion,
    opened.matchMacrons,
    PrintedNumeral.fromJson(opened.printedNumeral!),
  );
}

/// Opens [fables] at [startingPoint] in a visit that saves its reading places, over [savedPlaces].
Future<void> _visitFables(
  WidgetTester tester,
  AppDb db, {
  String idOfAnyEdition = fables,
  String permanentId = fables,
  required int startingPoint,
  required FutureOr<ReadingPlaces?> savedPlaces,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dbProvider.overrideWith((_) => db),
        readerSettingsProvider.overrideWithBuild((_, _) async => _withoutMacronsOrMarks),
        settingsRepositoryProvider.overrideWithValue(_InMemorySettings()),
        readingPlacesProvider(permanentId).overrideWithBuild((_, _) => savedPlaces),
      ],
      child: MaterialApp(
        home: TextPage(idOfAnyEdition, startingPoint: startingPoint, savesReadingPlaces: true),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// Ends the text of [fables] with [lastVerse], and reads it again.
Future<void> _cutAfter(WidgetTester tester, AppDb db, String lastVerse) async {
  final lastIndex = lastTokenOf(lastVerse);
  await db.customStatement(
    'DELETE FROM WorkContentSubdivisions WHERE toIndex > ?',
    [lastIndex],
  );
  await db.customStatement('DELETE FROM WorkContents WHERE idx > ?', [lastIndex]);
  tester.container().invalidate(dbProvider);
  await tester.pumpAndSettle();
}

ReadingPlaces _placesInFables(WidgetTester tester) =>
    tester.container().read(readingPlacesProvider(fables)).requireValue!;

/// Resizes the window to one with room for [verses] verses of [poems84To88].
Future<void> _showVerses(WidgetTester tester, int verses) => _resize(
  tester,
  // An empty line opens the page
  Size(400, (verses + 1) * _withoutMacronsOrMarks.fontSize * _withoutMacronsOrMarks.lineHeight),
);

Future<void> _resize(WidgetTester tester, Size window) async {
  tester.view.physicalSize = window * tester.view.devicePixelRatio;
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpAndSettle();
}

Future<void> _turnForward(WidgetTester tester) => _press(tester, LogicalKeyboardKey.arrowRight);

Future<void> _turnBack(WidgetTester tester) => _press(tester, LogicalKeyboardKey.arrowLeft);

Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

Future<String> _fablesPageText(WidgetTester tester, AppDb db, {required int startingPoint}) async {
  await _openFables(tester, db, startingPoint: startingPoint);
  return _shownText(tester);
}

String _shownText(WidgetTester tester) =>
    tester.widget<SelectableText>(find.byType(SelectableText)).textSpan!.toPlainText();

/// Selects the first [text] on the page and opens the menu of the selection.
Future<void> _select(WidgetTester tester, String text) async {
  final page = tester.state<EditableTextState>(find.byType(EditableText));
  final start = page.textEditingValue.text.indexOf(text);
  page
    ..userUpdateTextEditingValue(
      page.textEditingValue.copyWith(
        selection: TextSelection(baseOffset: start, extentOffset: start + text.length),
      ),
      SelectionChangedCause.toolbar,
    )
    ..showToolbar();
  await tester.pumpAndSettle();
}

/// The text of the selection on the page.
String _selected(WidgetTester tester) {
  final page = tester.state<EditableTextState>(find.byType(EditableText)).textEditingValue;
  return page.selection.textInside(page.text);
}

/// The database of the next reads, for a test that holds them open.
class _DatabaseOfNextReads(final AppDb _db) extends Notifier<Future<AppDb>> {
  //
  @override
  Future<AppDb> build() => Future.syncValue(_db);

  // ignore: use_setters_to_change_properties because a notifier's state changes by a method
  void change(Future<AppDb> db) => state = db;
  //
}

Finder _menuButtonNaming(Pattern text) => find.descendant(
  of: find.byType(AdaptiveTextSelectionToolbar),
  matching: find.textContaining(text),
);

// The toolbar's buttons share a widget type, and ContextMenuButtonItem takes no key.
Finder get _buttonIgnoringMacrons => find.text('Morph (plain)');

RenderParagraph _visibleLabelNaming(WidgetTester tester, String word) =>
    tester.renderObject(_menuButtonNaming(word).hitTestable());

/// Scales the text by [scale], where 0.5 gives the test font about the width of Roboto.
void _scaleText(WidgetTester tester, double scale) {
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

void main() {
  late AppDb db;

  group('TextPage during a reload of its data', () {
    late AppDb twoWorks;

    setUpAll(() async => twoWorks = await openPopulated(const TwoWorksCsvFiles()));
    tearDownAll(() async => await twoWorks.close());

    testWidgets('keeps the page, its selection and the marks of the frequencies', (tester) async {
      final databaseOfNextReads = NotifierProvider<_DatabaseOfNextReads, Future<AppDb>>(
        () => _DatabaseOfNextReads(twoWorks),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dbProvider.overrideWith((ref) => ref.watch(databaseOfNextReads)),
            readerSettingsProvider.overrideWithBuild(
              (_, _) async => _withoutMacronsOrMarks.copyWith(
                markCommonWords: true,
                markUncommonWords: true,
              ),
            ),
          ],
          child: const MaterialApp(home: TextPage(carminaPrima)),
        ),
      );
      await tester.pumpAndSettle();
      await _select(tester, 'Roma');
      final heldOpen = Completer<AppDb>();

      tester.container().read(databaseOfNextReads.notifier).change(heldOpen.future);
      await tester.pump(const Duration(seconds: 1));

      expect(tester.container().read(workDetailsProvider(carminaPrima)).isReloading, isTrue);
      expect(_selected(tester), 'Roma');

      heldOpen.complete(twoWorks);
      await tester.pumpAndSettle();

      expect(tester.container().read(workDetailsProvider(carminaPrima)).isLoading, isFalse);
      expect(_selected(tester), 'Roma');
    });
  });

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

  group('TextPage with expansions', () {
    setUp(() async {
      db = await _expansions();
    });

    testWidgets("an abbreviation's menu names its expansion, with its period selected or not", (
      tester,
    ) async {
      await _openFables(tester, db, startingPoint: 0);

      await _select(tester, 'L');
      expect(_menuButtonNaming('Lucio'), findsOneWidget);

      await _select(tester, 'L.');
      expect(_menuButtonNaming('Lucio'), findsOneWidget);
    }, variant: TargetPlatformVariant.all());

    testWidgets("a numeral's menu names its expansion with the page's macrons and letters", (
      tester,
    ) async {
      await _openFables(
        tester,
        db,
        startingPoint: 0,
        settings: _withoutMacronsOrMarks.copyWith(
          showMacrons: true,
          uvLowercase: SemivowelForm.vocalic,
        ),
      );

      await _select(tester, 'XXV');
      expect(_menuButtonNaming('uīgintī quīnque'), findsOneWidget);
    }, variant: TargetPlatformVariant.all());

    testWidgets("a divided word's menu names the whole word", (tester) async {
      await _openFables(tester, db, startingPoint: 0);

      await _select(tester, 'ulti');
      expect(_menuButtonNaming('ultimosque'), findsOneWidget);
    }, variant: TargetPlatformVariant.all());

    testWidgets("a computer's menu shows the whole of a long expansion", (tester) async {
      _scaleText(tester, 0.53);
      await _openFables(tester, db, startingPoint: 0);

      await _select(tester, 'CCLXIII');
      final label = _visibleLabelNaming(tester, 'ducentorum sexaginta trium');
      expect(label.didExceedMaxLines, isFalse);
    }, variant: TargetPlatformVariant.desktop());

    testWidgets("a phone's menu shows the whole of a long expansion", (tester) async {
      tester.view.physicalSize = const Size(360, 640) * tester.view.devicePixelRatio;
      addTearDown(tester.view.resetPhysicalSize);
      // The label's 39 characters are 262 pixels wide, against 259 in Roboto
      _scaleText(tester, 0.48);
      await _openFables(tester, db, startingPoint: 0);

      await _select(tester, 'CCLXIII');
      final label = _visibleLabelNaming(tester, 'ducentorum sexaginta trium');
      expect(label.didExceedMaxLines, isFalse);
    }, variant: TargetPlatformVariant.mobile());

    testWidgets("an expansion in large text fits the height of a phone's menu", (tester) async {
      _scaleText(tester, 2);
      await _openFables(tester, db, startingPoint: 0);

      await _select(tester, 'VII');
      final label = _visibleLabelNaming(tester, 'septima');
      expect(label.textSize.height, lessThanOrEqualTo(label.size.height));
    }, variant: TargetPlatformVariant.mobile());

    testWidgets("a phone's menu doesn't repeat a word printed in full", (tester) async {
      await _openFables(tester, db, startingPoint: 0);

      await _select(tester, 'Pisone');
      expect(find.byType(AdaptiveTextSelectionToolbar), findsOneWidget);
      expect(_menuButtonNaming('Pisone'), findsNothing);
    }, variant: TargetPlatformVariant.mobile());
  });

  group('TextPage with numerals and their readings', () {
    setUp(() async {
      db = await _numeralsWithReadings();
    });

    testWidgets("the menu opens the readings with the numeral's macrons", (tester) async {
      await _openNumerals(tester, db, showMacrons: true);

      await _select(tester, 'CCXL');
      expect(
        await _numeralOpenedBy(tester, _menuButtonNaming('ducenta quadrāgintā')),
        ('ducenta quadrāgintā', 'true', _ccxl),
      );
    });

    testWidgets('the menu compares the macrons of a numeral without any too', (tester) async {
      await _openNumerals(tester, db, showMacrons: true);

      await _select(tester, ' XIII');
      expect(
        await _numeralOpenedBy(tester, _menuButtonNaming('tertiae decimae')),
        ('tertiae decimae', 'true', const PrintedNumeral(letters: 'XIII', value: 13)),
      );
    });

    testWidgets('the menu opens the readings of a numeral of one word too', (tester) async {
      await _openNumerals(tester, db, showMacrons: true);

      await _select(tester, 'VII');
      expect(_buttonIgnoringMacrons, findsOneWidget);
      expect(
        await _numeralOpenedBy(tester, _menuButtonNaming('septima')),
        ('septima', 'true', const PrintedNumeral(letters: 'VII', value: 7)),
      );
    });

    testWidgets("one button has the numeral's formatted value, before the expansion", (
      tester,
    ) async {
      await _openFables(
        tester,
        db,
        startingPoint: 0,
        settings: _withoutMacronsOrMarks.copyWith(showMacrons: true),
      );

      await _select(tester, 'MDC');
      expect(
        _menuButtonNaming(RegExp('1,600.*mīlle sescentōrum', dotAll: true)),
        findsOneWidget,
      );
      await _select(tester, 'CCXL');
      expect(_menuButtonNaming('240'), findsOneWidget);
    }, variant: TargetPlatformVariant.all());

    testWidgets('the menu can ignore the macrons where a word has a reading with others', (
      tester,
    ) async {
      await _openNumerals(tester, db, showMacrons: true);

      await _select(tester, 'MDC');
      expect(
        await _numeralOpenedBy(tester, _buttonIgnoringMacrons),
        ('mīlle sescentōrum', 'false', const PrintedNumeral(letters: 'MDC', value: 1600)),
      );
    });

    testWidgets('the menu has no second button where every reading has the macrons', (
      tester,
    ) async {
      await _openNumerals(tester, db, showMacrons: true);

      await _select(tester, 'XXV');
      expect(_menuButtonNaming('vīgintī quīnque'), findsOneWidget);
      expect(_buttonIgnoringMacrons, findsNothing);
    });

    testWidgets('the menu opens every reading while the page hides its macrons', (tester) async {
      await _openNumerals(tester, db, showMacrons: false);

      await _select(tester, 'CCXL');
      expect(_buttonIgnoringMacrons, findsNothing);
      expect(
        await _numeralOpenedBy(tester, _menuButtonNaming('ducenta quadraginta')),
        ('ducenta quadraginta', 'false', _ccxl),
      );
    });
  });

  group('TextPage of a numeral and its word', () {
    setUp(() async {
      db = await _numeralAndItsWord();
    });

    testWidgets('each has the color of its own frequency, by the id of an earlier edition too', (
      tester,
    ) async {
      await recordTheEditionsOfFables(db);
      await _openFables(
        tester,
        db,
        idOfAnyEdition: earlierFables,
        startingPoint: 0,
        settings: _withoutMacronsOrMarks.copyWith(
          markCommonWords: true,
          commonWordsPercent: 50,
          markUncommonWords: true,
          uncommonWordsPercent: 20,
          frequencyScope: .work,
        ),
      );

      final page = tester.widget<SelectableText>(find.byType(SelectableText)).textSpan!;
      final [numeral, word, ...] = page.children!
          .cast<TextSpan>()
          .map((segment) => segment.children!.first.style?.color)
          .toList();
      final theme = Theme.of(tester.element(find.byType(TextPage)));
      expect(numeral, theme.textTheme.bodyMedium!.color!.withValues(alpha: 0.65));
      expect(word, theme.colorScheme.primary);
    });
  });

  group('TextPage of a titled poem', () {
    setUp(() async {
      db = await _titledPoem();
    });

    testWidgets("a title falls back to its verse's font, and then to that one's own fallbacks", (
      tester,
    ) async {
      const fontOutsideTheBundle = 'Cormorant Garamond';
      await _openFables(
        tester,
        db,
        startingPoint: 0,
        settings: _withoutMacronsOrMarks.copyWith(fontFamily: fontOutsideTheBundle),
      );

      final page = tester.widget<SelectableText>(find.byType(SelectableText)).textSpan!;
      final [title, verse] = page.children!.map((word) => word.style!).toList();
      expect(title.fontFamily, isNot(verse.fontFamily));
      // By its style, because the test engine draws every missing font in one of its own
      expect(title.fontFamilyFallback, [verse.fontFamily, ...verse.fontFamilyFallback!]);
    });
  });

  group('TextPage of a long paragraph', () {
    setUp(() async {
      db = await _longParagraph();
    });

    testWidgets('a page holds the same words in a font that loads after it', (tester) async {
      const family = 'Late font';
      final inLateFont = ThemeData(fontFamily: family);
      final font = FontLoader(family)
        ..addFont(rootBundle.load('assets/google_fonts/Cardo-Regular.ttf'));
      await _openFables(tester, db, startingPoint: 0, theme: inLateFont);
      final beforeTheFont = _shownText(tester);

      await tester.runAsync(font.load);
      await tester.pumpAndSettle();

      final afterTheFont = _shownText(tester);
      expect(afterTheFont, isNot(beforeTheFont));
      await tester.pumpWidget(const SizedBox.shrink());
      await _openFables(tester, db, startingPoint: 0, theme: inLateFont);
      expect(_shownText(tester), afterTheFont);
    });

    testWidgets('a work opened again and again in other windows starts at the same word', (
      tester,
    ) async {
      const lastVisit = ReadingPlaces.firstVisit(137);

      await Future.forEach(const [Size(400, 250), Size(900, 700), Size(500, 300)], (window) async {
        await _resize(tester, window);
        await tester.pumpWidget(const SizedBox.shrink());
        await _visitFables(
          tester,
          db,
          startingPoint: lastVisit.lastVisitedPageStart,
          savedPlaces: lastVisit,
        );
        expect(_placesInFables(tester), lastVisit);
      });
    });
  });

  group('TextPage over the reading places', () {
    TokenRange page(String firstVerse, String lastVerse) =>
        (first: firstTokenOf(firstVerse), last: lastTokenOf(lastVerse));

    setUp(() async {
      db = await poems84To88();
    });

    testWidgets('a page turn forward moves both places to the next page', (tester) async {
      await _showVerses(tester, 7);
      await _visitFables(tester, db, startingPoint: 0, savedPlaces: null);
      expect(_placesInFables(tester), const ReadingPlaces.firstVisit(0));

      await _turnForward(tester);

      final nextPage = page('84.8', '85.2');
      expect(
        _placesInFables(tester),
        ReadingPlaces(lastVisitedPageStart: nextPage.first, progress: nextPage),
      );
    });

    testWidgets('a page turn forward counts again after a change of the window', (tester) async {
      final savedPlaces = ReadingPlaces(lastVisitedPageStart: 0, progress: page('84.10', '84.11'));
      await _showVerses(tester, 4);
      await _visitFables(tester, db, startingPoint: 0, savedPlaces: savedPlaces);
      await _turnForward(tester);
      expect(_placesInFables(tester).progress, savedPlaces.progress);

      await _showVerses(tester, 10);

      final largerPage = page('84.5', '85.2');
      expect(
        _placesInFables(tester),
        ReadingPlaces(lastVisitedPageStart: largerPage.first, progress: largerPage),
      );
    });

    testWidgets('a page past the end of a shortened text moves to its last verse', (tester) async {
      await _showVerses(tester, 7);
      await _visitFables(
        tester,
        db,
        startingPoint: firstTokenOf('88.1'),
        savedPlaces: ReadingPlaces(lastVisitedPageStart: 0, progress: page('84.1', '84.7')),
      );

      await _cutAfter(tester, db, '86.6');

      expect(_shownText(tester).trim(), 'verbum verbum');
      expect(
        _placesInFables(tester),
        ReadingPlaces(
          lastVisitedPageStart: firstTokenOf('86.6'),
          progress: page('84.1', '84.7'),
        ),
      );
      await _turnBack(tester);
      expect(_placesInFables(tester).lastVisitedPageStart, firstTokenOf('85.1'));
    });

    testWidgets('a page before the end of a shortened text stays in its place', (tester) async {
      await _showVerses(tester, 7);
      await _visitFables(
        tester,
        db,
        startingPoint: firstTokenOf('86.6'),
        savedPlaces: null,
      );

      await _cutAfter(tester, db, '87.4');

      expect(_placesInFables(tester).lastVisitedPageStart, firstTokenOf('86.6'));
    });

    testWidgets('a work opened past its end shows its last verse', (tester) async {
      await _showVerses(tester, 7);

      await _visitFables(
        tester,
        db,
        startingPoint: lastTokenOf('88.8') + 100,
        savedPlaces: null,
      );

      expect(_placesInFables(tester).lastVisitedPageStart, firstTokenOf('88.8'));
    });

    testWidgets('a page turn in a later edition moves the places of the earlier one', (
      tester,
    ) async {
      await recordTheEditionsOfFables(db);
      await _showVerses(tester, 7);
      await _visitFables(
        tester,
        db,
        permanentId: earlierFables,
        startingPoint: 0,
        savedPlaces: null,
      );

      await _turnForward(tester);

      final nextPage = page('84.8', '85.2');
      expect(
        tester.container().read(readingPlacesProvider(earlierFables)).requireValue,
        ReadingPlaces(lastVisitedPageStart: nextPage.first, progress: nextPage),
      );
    });

    testWidgets('a work opened past its end by the id of an earlier edition shows its last verse', (
      tester,
    ) async {
      await recordTheEditionsOfFables(db);
      await _showVerses(tester, 7);

      await _visitFables(
        tester,
        db,
        idOfAnyEdition: earlierFables,
        permanentId: earlierFables,
        startingPoint: lastTokenOf('88.8') + 100,
        savedPlaces: null,
      );

      expect(
        tester.container().read(readingPlacesProvider(earlierFables)).requireValue,
        ReadingPlaces.firstVisit(firstTokenOf('88.8')),
      );
    });

    testWidgets('a page back moves the last visit alone', (tester) async {
      final progress = page('84.1', '84.7');
      await _showVerses(tester, 7);
      await _visitFables(
        tester,
        db,
        startingPoint: firstTokenOf('85.1'),
        savedPlaces: ReadingPlaces(lastVisitedPageStart: 0, progress: progress),
      );
      await _turnForward(tester);
      await _turnBack(tester);

      await _turnBack(tester);

      expect(
        _placesInFables(tester),
        ReadingPlaces(lastVisitedPageStart: firstTokenOf('84.6'), progress: progress),
      );
    });

    testWidgets('a reopened page back leaves the progress alone until a page turn forward', (
      tester,
    ) async {
      final lastVisitAt84v6 = ReadingPlaces(
        lastVisitedPageStart: firstTokenOf('84.6'),
        progress: page('84.1', '84.7'),
      );
      await _showVerses(tester, 7);
      await _visitFables(
        tester,
        db,
        startingPoint: lastVisitAt84v6.lastVisitedPageStart,
        savedPlaces: lastVisitAt84v6,
      );
      expect(_placesInFables(tester), lastVisitAt84v6);

      await _showVerses(tester, 10);
      expect(_placesInFables(tester), lastVisitAt84v6);

      await _turnForward(tester);
      final nextPage = page('86.2', '88.1');
      expect(
        _placesInFables(tester),
        ReadingPlaces(lastVisitedPageStart: nextPage.first, progress: nextPage),
      );
    });

    testWidgets('a new starting point after a page turn is an opening too', (tester) async {
      final places = ReadingPlaces(lastVisitedPageStart: 0, progress: page('84.1', '84.7'));
      final at84v6 = firstTokenOf('84.6');
      await _showVerses(tester, 7);
      await _visitFables(
        tester,
        db,
        startingPoint: firstTokenOf('85.1'),
        savedPlaces: places,
      );
      await _turnForward(tester);

      await _visitFables(tester, db, startingPoint: at84v6, savedPlaces: places);

      expect(
        _placesInFables(tester),
        ReadingPlaces(lastVisitedPageStart: at84v6, progress: places.progress),
      );
    });

    testWidgets('a page turn before the saved places are there counts all the same', (
      tester,
    ) async {
      final savedPlaces = Completer<ReadingPlaces?>();
      await _showVerses(tester, 7);
      await _visitFables(tester, db, startingPoint: 0, savedPlaces: savedPlaces.future);
      await _turnForward(tester);

      savedPlaces.complete(null);
      await tester.pumpAndSettle();

      final nextPage = page('84.8', '85.2');
      expect(
        _placesInFables(tester),
        ReadingPlaces(lastVisitedPageStart: nextPage.first, progress: nextPage),
      );
    });

    testWidgets('a page closed before the saved places are there is the last visit all the same', (
      tester,
    ) async {
      final savedPlaces = Completer<ReadingPlaces?>();
      final start = firstTokenOf('85.1');
      await _visitFables(tester, db, startingPoint: start, savedPlaces: savedPlaces.future);
      final container = tester.container();
      final anotherPage = MaterialPageRoute<void>(builder: (_) => const SizedBox.shrink());
      tester.state<NavigatorState>(find.byType(Navigator)).pushReplacement(anotherPage);
      await tester.pumpAndSettle();
      expect(find.byType(TextPage, skipOffstage: false), findsNothing);

      savedPlaces.complete(null);
      await tester.pumpAndSettle();

      expect(
        container.read(readingPlacesProvider(fables)).requireValue,
        ReadingPlaces.firstVisit(start),
      );
    });

    testWidgets('a page on screen before the saved places keeps the saved progress', (
      tester,
    ) async {
      final progress = page('86.1', '87.1');
      final savedPlaces = Completer<ReadingPlaces?>();
      await _visitFables(tester, db, startingPoint: 0, savedPlaces: savedPlaces.future);
      expect(find.byType(SelectableText), findsOneWidget);

      savedPlaces.complete(
        ReadingPlaces(lastVisitedPageStart: progress.first, progress: progress),
      );
      await tester.pumpAndSettle();

      expect(
        _placesInFables(tester),
        ReadingPlaces(lastVisitedPageStart: 0, progress: progress),
      );
    });
  });
}
