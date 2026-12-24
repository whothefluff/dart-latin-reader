import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/proper_noun_state.dart';
import 'package:latin_reader/src/component/library/subdivision_type.dart';
import 'package:latin_reader/src/component/library/work_contents_api.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:latin_reader/src/ui/page/library/selection_lookups.dart';

WorkContentsSegment _segment(
  int idx,
  String word, {
  String line = 'line 2',
  String? macronized,
  String? lookupForm,
  String? macronLookupForm,
  String? baseNormForm,
  ProperNounState? state,
  bool isPrintedShort = false,
}) => WorkContentsSegment(
  workId: 'fables',
  parent: null,
  node: line,
  idx: idx,
  word: word,
  macronizedWord: macronized ?? word,
  uncertaintyBitMask: 0,
  ictusBitMask: 0,
  typ: SubdivisionType.verse,
  depth: 1,
  piece: 'poem',
  editionLabel: '1',
  startsNodeRow: true,
  lookupForm: lookupForm ?? word,
  macronLookupForm: macronLookupForm ?? macronized ?? word,
  baseNormForm: baseNormForm ?? word.toLowerCase(),
  properNounState: state,
  language: 'la',
  isNumeral: false,
  isAbbreviation: false,
  isLatin: true,
  isPrintedShort: isPrintedShort,
  isUnderBlockquote: false,
  sourceReference: '1',
);

/// Displays an empty page and returns its [BuildContext].
Future<BuildContext> _pumpPage(WidgetTester tester) async {
  late BuildContext pageContext;
  await tester.pumpWidget(
    ProviderScope(
      retry: neverRetry,
      child: MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              pageContext = context;
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    ),
  );
  return pageContext;
}

Future<void> _showALookupErrorPastItsTimeout(WidgetTester tester) async {
  final pageContext = await _pumpPage(tester);
  await lookUpThenOpen<String>(
    pageContext,
    lookUp: () async => throw Exception('database is locked'),
    open: (_) async {},
  );
  await tester.pumpAndSettle();
  await tester.pump(tester.widget<SnackBar>(find.byType(SnackBar)).duration);
  await tester.pumpAndSettle();
}

Finder get _lookupMenuButtonLabel =>
    find.descendant(of: find.byType(AdaptiveTextSelectionToolbar), matching: find.byType(Text));

void main() {
  group('LookupMenuButton', () {
    testWidgets('the chosen entry runs once the selection toolbar is gone', (tester) async {
      final pageContext = await _pumpPage(tester);
      final opened = <String>[];
      final toolbar = ContextMenuController();
      addTearDown(toolbar.remove);
      toolbar.show(
        context: pageContext,
        contextMenuBuilder: (_) => AdaptiveTextSelectionToolbar.buttonItems(
          anchors: const TextSelectionToolbarAnchors(primaryAnchor: Offset(200, 200)),
          buttonItems: [
            LookupMenuButton(
              label: 'Wiktionary',
              anchor: const Offset(200, 200),
              pageContext: pageContext,
              choices: [
                (label: 'Venere', open: () async => opened.add('Venere')),
                (label: 'venere', open: () async => opened.add('venere')),
              ],
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(_lookupMenuButtonLabel);
      await tester.pumpAndSettle();
      await tester.tap(find.text('venere'));
      await tester.pumpAndSettle();

      expect(opened, ['venere']);
    }, variant: TargetPlatformVariant.all());
  });

  group('lookUpThenOpen', () {
    testWidgets('opens what the lookup found', (tester) async {
      final pageContext = await _pumpPage(tester);
      final opened = <String>[];

      await lookUpThenOpen(
        pageContext,
        lookUp: () async => 'amo',
        open: (found) async => opened.add(found),
      );
      await tester.pumpAndSettle();

      expect(opened, ['amo']);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('a retry runs again the cached provider that made the lookup fail', (tester) async {
      var dependencyRuns = 0;
      final dependency = FutureProvider.autoDispose<String>((ref) async {
        ref.keepAlive();
        dependencyRuns++;
        return dependencyRuns == 1 ? throw Exception('database is locked') : 'amo';
      });
      final lookup = FutureProvider.autoDispose<String>((ref) async {
        ref.keepAlive();
        return ref.watch(dependency.future);
      });
      final pageContext = await _pumpPage(tester);
      final container = ProviderScope.containerOf(pageContext, listen: false);
      final opened = <String>[];

      await lookUpThenOpen(
        pageContext,
        lookUp: () => container.readRetryingFailures(lookup),
        open: (found) async => opened.add(found),
      );
      await tester.pumpAndSettle();

      expect(opened, isEmpty);
      await tester.tap(find.byType(SnackBarAction));
      await tester.pumpAndSettle();

      expect(opened, ['amo']);
    });

    testWidgets('a lookup error goes away after its timeout', (tester) async {
      await _showALookupErrorPastItsTimeout(tester);

      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('a lookup error waits for a screen reader', (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
        accessibleNavigation: true,
      );
      addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

      await _showALookupErrorPastItsTimeout(tester);

      expect(find.byType(SnackBar), findsOneWidget);
    });
  });

  group('isMacronizedAs', () {
    test('every vowel must have the same quantity, marked in the text or not', () {
      expect(isMacronizedAs('venīre', form: 'venire', macronizedForm: 'venīre'), isTrue);
      expect(isMacronizedAs('venīre', form: 'venire', macronizedForm: 'vēnīre'), isFalse);
      expect(isMacronizedAs('vēnit', form: 'venit', macronizedForm: 'venit'), isFalse);
    });

    test('an enclitic Morpheus leaves out of its spelling is taken from the form', () {
      expect(isMacronizedAs('longēque', form: 'longeque', macronizedForm: 'longē'), isTrue);
    });

    test('case does not matter, macronized letters included', () {
      expect(isMacronizedAs('Ēsca', form: 'esca', macronizedForm: 'ēsca'), isTrue);
    });

    test('j and i are different letters, as are v and u', () {
      expect(isMacronizedAs('Jūnō', form: 'Juno', macronizedForm: 'Jūnō'), isTrue);
      expect(isMacronizedAs('Iūnō', form: 'Juno', macronizedForm: 'Jūnō'), isFalse);
      expect(isMacronizedAs('voluit', form: 'voluit', macronizedForm: 'volvit'), isFalse);
    });
  });

  group('macronizedFormToMatch', () {
    final locutu = _segment(
      1,
      'locutu',
      macronized: 'locūtu',
      lookupForm: 'locutus',
      macronLookupForm: 'locūtus',
      isPrintedShort: true,
    );

    test('a word printed short is matched with the macrons of its expansion', () {
      expect(macronizedFormToMatch(locutu, showMacrons: true), 'locūtus');
    });

    test('a word without an expansion is matched with its own macrons', () {
      expect(
        macronizedFormToMatch(_segment(1, 'venerunt', macronized: 'vēnērunt'), showMacrons: true),
        'vēnērunt',
      );
    });

    test('a word is matched without macrons when they are hidden or the form has none', () {
      final s = _segment(3, 's', lookupForm: 'es', macronLookupForm: 'es', isPrintedShort: true);

      expect(macronizedFormToMatch(locutu, showMacrons: false), isNull);
      expect(macronizedFormToMatch(s, showMacrons: true), isNull);
    });
  });

  group('wiktionaryPagesOf', () {
    test('a word with a proper-noun state is looked up as the state says', () {
      final lupus = _segment(1, 'Lupus', baseNormForm: 'lupus', state: ProperNounState.common);
      expect(wiktionaryPagesOf(lupus, [lupus]), {'lupus'});
    });

    test(
      'Wiktionary offers a proper word its capitalized page and an either word both pages, whatever their printed case',
      () {
        final (proper, either) = (ProperNounState.proper, ProperNounState.either);
        final tartareo = _segment(1, 'tartareo', baseNormForm: 'Tartareo', state: proper);
        final eutyche = _segment(2, 'Eutyche', baseNormForm: 'Eutyche', state: proper);
        final venantum = _segment(3, 'Venantum', baseNormForm: 'Venantum', state: either);
        final religio = _segment(4, 'Religio', baseNormForm: 'Religio', state: either);
        expect(wiktionaryPagesOf(tartareo, [tartareo]), {'Tartareo'});
        expect(wiktionaryPagesOf(eutyche, [eutyche]), {'Eutyche'});
        expect(wiktionaryPagesOf(venantum, [venantum]), {'Venantum', 'venantum'});
        expect(wiktionaryPagesOf(religio, [religio]), {'Religio', 'religio'});
      },
    );

    test('a capitalized word with no state is looked up capitalized', () {
      final line = [_segment(1, 'dixi'), _segment(2, ','), _segment(3, 'Eutyche')];
      expect(wiktionaryPagesOf(line.last, line), {'Eutyche'});
    });

    test('and in lowercase too where any word would be capitalized', () {
      final lineStart = [_segment(1, 'sunt', line: 'line 1'), _segment(2, 'Venantum')];
      final afterColon = [
        _segment(1, 'dixit'),
        _segment(2, ':'),
        _segment(3, '"'),
        _segment(4, 'Philete'),
      ];
      final afterDash = [_segment(1, 'ait'), _segment(2, '—'), _segment(3, 'Philete')];
      final afterCapital = [_segment(1, 'Marce'), _segment(2, 'Philete')];
      expect(wiktionaryPagesOf(lineStart.last, lineStart), {'Venantum', 'venantum'});
      expect(wiktionaryPagesOf(afterColon.last, afterColon), {'Philete', 'philete'});
      expect(wiktionaryPagesOf(afterDash.last, afterDash), {'Philete', 'philete'});
      expect(wiktionaryPagesOf(afterCapital.last, afterCapital), {'Philete', 'philete'});
    });

    test('a capitalized word only counts right before it', () {
      final line = [_segment(1, 'Marce'), _segment(2, ','), _segment(3, 'Philete')];
      expect(wiktionaryPagesOf(line.last, line), {'Philete'});
    });

    test('a lowercase word with no state is looked up in lowercase', () {
      final line = [_segment(1, 'Et'), _segment(2, 'buvile')];
      expect(wiktionaryPagesOf(line.last, line), {'buvile'});
    });

    test('j is looked up as i, as Wiktionary writes its Latin entries', () {
      final jam = _segment(1, 'Jam', baseNormForm: 'jam', state: ProperNounState.common);
      final juno = _segment(2, 'Juno', baseNormForm: 'Juno', state: ProperNounState.proper);
      expect(wiktionaryPagesOf(jam, [jam]), {'iam'});
      expect(wiktionaryPagesOf(juno, [juno]), {'Iuno'});
    });
  });
}
