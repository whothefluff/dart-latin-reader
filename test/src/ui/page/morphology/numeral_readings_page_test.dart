import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/printed_numeral.dart';
import 'package:latin_reader/src/component/morph_analysis/enriched_morph_details_api.dart';
import 'package:latin_reader/src/component/morph_analysis/morphological_details_api.dart';
import 'package:latin_reader/src/component/morph_analysis/numeral_readings_api.dart';
import 'package:latin_reader/src/ui/page/morphology/numeral_readings_page.dart';
import 'package:material_ui/material_ui.dart';

/// Returns [word] with a reading for each of [spellings], whose stem tells the readings apart.
NumeralWordReadings _word(
  String word, {
  required List<String> spellings,
  required bool hasOtherMacronsInMorpheus,
}) => NumeralWordReadings(
  word: word,
  analyses: EnrichedAnalyses(
    spellings
        .map(
          (spelling) => EnrichedAnalysis(
            base: Analysis(
              form: word,
              item: 0,
              cnt: spellings.indexOf(spelling),
              macronizedForm: spelling,
              dictionaryRef: 'lemma',
              sublemma: '',
              partOfSpeech: 'numeral',
              stem: 'stem of $spelling',
            ),
            lns: null,
          ),
        )
        .toList(),
  ),
  hasOtherMacronsInMorpheus: hasOtherMacronsInMorpheus,
);

Future<void> _pumpPage(
  WidgetTester tester,
  List<NumeralWordReadings> words, {
  PrintedNumeral? printedNumeral,
}) async {
  final expansion = words.map((word) => word.word).join(' ');
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        numeralReadingsProvider(
          expansion,
          matchMacrons: true,
        ).overrideWith((_) => NumeralReadings(words)),
      ],
      child: MaterialApp(
        home: NumeralReadingsPage(
          expansion,
          matchMacrons: true,
          printedNumeral: printedNumeral,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _turnToTheNextCard(WidgetTester tester) async {
  await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
  await tester.pumpAndSettle();
}

int _numberOfCards(WidgetTester tester) =>
    tester.widget<TabPageSelector>(find.byType(TabPageSelector)).controller!.length;

Finder _inTheAppBar(String text) => find.widgetWithText(AppBar, text);

Finder _inTheCard(String text) => find.descendant(of: find.byType(Card), matching: find.text(text));

Finder get _dictionaryButton => find.byType(ActionChip);

Finder get _textOnMacrons => find.textContaining('macrons');

void main() {
  group('NumeralReadingsPage', () {
    testWidgets("has the numeral's value in its title, and the expansion under it", (tester) async {
      await _pumpPage(
        tester,
        [
          _word('mīlle', spellings: ['mīlle'], hasOtherMacronsInMorpheus: false),
          _word('sescentōrum', spellings: [], hasOtherMacronsInMorpheus: true),
        ],
        printedNumeral: const PrintedNumeral(letters: 'MDC', value: 1600),
      );

      final title = _inTheAppBar('MDC = 1,600');
      final expansion = find.text('mīlle sescentōrum');
      expect(title, findsOneWidget);
      expect(expansion, findsOneWidget);
      expect(
        tester.getTopLeft(expansion).dy,
        inInclusiveRange(tester.getBottomLeft(title).dy, tester.getTopLeft(find.byType(Card)).dy),
      );
    });

    testWidgets('has the expansion in its title alone without a printed numeral', (tester) async {
      await _pumpPage(tester, [
        _word('tertiae', spellings: ['tertiae'], hasOtherMacronsInMorpheus: false),
        _word('decimae', spellings: ['decimae'], hasOtherMacronsInMorpheus: false),
      ]);

      expect(_inTheAppBar('tertiae decimae'), findsOneWidget);
      expect(find.text('tertiae decimae'), findsOneWidget);
    });

    testWidgets('has a card for each word, in the order of the words', (tester) async {
      await _pumpPage(tester, [
        _word('ducenta', spellings: ['ducenta'], hasOtherMacronsInMorpheus: true),
        _word('quadrāgintā', spellings: ['quadrāgintā'], hasOtherMacronsInMorpheus: false),
      ]);

      expect(_numberOfCards(tester), 2);
      expect(_inTheCard('ducenta'), findsOneWidget);
      expect(_inTheCard('stem of ducenta'), findsOneWidget);

      await _turnToTheNextCard(tester);
      expect(_inTheCard('quadrāgintā'), findsOneWidget);
      expect(_inTheCard('stem of quadrāgintā'), findsOneWidget);
    });

    testWidgets('has one card for the readings of a word with several spellings', (tester) async {
      await _pumpPage(tester, [
        _word('ducenta', spellings: ['ducenta', 'ducentā'], hasOtherMacronsInMorpheus: true),
      ]);

      expect(_inTheCard('ducenta'), findsOneWidget);
      expect(_inTheCard('stem of ducenta'), findsOneWidget);
      expect(_inTheCard('stem of ducentā'), findsOneWidget);
    });

    testWidgets('has a card for a word whose readings all have other macrons', (tester) async {
      await _pumpPage(tester, [
        _word('trecenta', spellings: ['trecenta'], hasOtherMacronsInMorpheus: false),
        _word('octō', spellings: [], hasOtherMacronsInMorpheus: true),
      ]);

      await _turnToTheNextCard(tester);
      expect(_inTheCard('octō'), findsOneWidget);
      expect(_dictionaryButton, findsNothing);
      expect(_textOnMacrons, findsOneWidget);
    });

    testWidgets('has a card for a word without any reading', (tester) async {
      await _pumpPage(tester, [
        _word('trecenta', spellings: ['trecenta'], hasOtherMacronsInMorpheus: false),
        _word('undēvīgintī', spellings: [], hasOtherMacronsInMorpheus: false),
      ]);

      await _turnToTheNextCard(tester);
      expect(_inTheCard('undēvīgintī'), findsOneWidget);
      expect(_dictionaryButton, findsNothing);
      expect(_textOnMacrons, findsNothing);
    });
  });
}
