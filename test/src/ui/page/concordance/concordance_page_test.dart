import 'dart:async';
import 'dart:collection';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:latin_reader/src/component/concordance/concordance_api.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/concordance/lemma_choices_api.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/library/reading_start_api.dart';
import 'package:latin_reader/src/component/library/subdivision_type.dart';
import 'package:latin_reader/src/component/library/work_contents_api.dart';
import 'package:latin_reader/src/component/settings/concordance_settings_api.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/ui/page/concordance/concordance_page.dart';
import 'package:material_ui/material_ui.dart';

const _pagesOf25 = ConcordanceSettings(pageSize: 25);

Override get _endlesslyLoadingReaderSettings =>
    readerSettingsProvider.overrideWithBuild((_, _) => Completer<ReaderSettings>().future);

Override get _emptyLibrary => libraryCatalogProvider.overrideWith(
  (_) async => LibraryCatalog(
    authors: UnmodifiableListView([]),
    anonymousWorks: UnmodifiableListView([]),
  ),
);

LemmaChoice _lemma(String entryRef) =>
    LemmaChoice(entryRef: entryRef, dictionaryRefs: [entryRef], sublemma: '');

const _lemmasByPrefix = {
  'pu': ['puer', 'pugna', 'puella', 'pulcher', 'pulvis', 'purus'],
  'puel': ['puella'],
  'puer': ['puer'],
};

Future<void> _pumpPage(WidgetTester tester, List<ConcordanceCriterion> slots) async {
  tester.view
    ..physicalSize = const Size(800, 1200)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // keep ProviderScope directly inside pumpWidget for riverpod_lint
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        _emptyLibrary,
        concordanceSettingsProvider.overrideWithBuild((_, _) async => _pagesOf25),
        ..._lemmasByPrefix.entries.map(
          (entry) => lemmaChoicesProvider(
            entry.key,
          ).overrideWith((_) => LemmaChoices(entry.value.map(_lemma))),
        ),
      ],
      child: MaterialApp(
        home: ConcordancePage(query: ConcordanceQuery(slots: slots)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

ConcordanceToken _token(
  int idx,
  String word, {
  String line = '1',
  bool isPrintedShort = false,
}) => ConcordanceToken(
  idx: idx,
  word: word,
  macronizedWord: word,
  isPrintedShort: isPrintedShort,
  reference: line,
);

/// Shows the hits page with a hit for each list of tokens, on the first of them.
Future<void> _pumpHits(
  WidgetTester tester,
  List<List<ConcordanceToken>> tokensByHit, {
  List<Override> readerOverrides = const [],
}) => _pumpHitsPage(
  tester,
  ConcordanceHits(
    hits: tokensByHit.map(
      (tokens) => ConcordanceHit(
        workId: 'fables',
        reference: tokens.first.reference,
        slotIndices: [tokens.first.idx],
        context: tokens,
      ),
    ),
    total: tokensByHit.length,
    offset: 0,
  ),
  readerOverrides: readerOverrides,
);

Future<void> _pumpHitsPage(
  WidgetTester tester,
  ConcordanceHits? hits, {
  List<Override> readerOverrides = const [],
}) async {
  tester.view
    ..physicalSize = const Size(1200, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/concordance/hits',
    routes: [
      GoRoute(
        path: '/concordance/hits',
        builder: (_, _) => ConcordanceHitsPage(query: _query, offset: 0, locked: false),
      ),
      GoRoute(
        path: '/library/reader/:workId',
        builder: (_, state) =>
            _OpenedReader(int.parse(state.uri.queryParameters['starting-point']!)),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        _emptyLibrary,
        concordanceSettingsProvider.overrideWithBuild((_, _) async => _pagesOf25),
        _endlesslyLoadingReaderSettings,
        concordanceHitsProvider(_query, 0, 25).overrideWith(
          (_) async => hits == null
              ? null
              : ConcordanceHits(hits: hits.hits, total: hits.total, offset: hits.offset),
        ),
        ...readerOverrides,
      ],
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}

final _query = ConcordanceQuery(slots: const [FormCriterion('a')]);

Finder get _nextPageButton => find.byIcon(Icons.chevron_right);

/// Stands in for the reader that a hit opens
class const _OpenedReader(
  final int startingPoint,
) extends StatelessWidget {
  //
  @override
  Widget build(context) => const Scaffold();
  //
}

WorkContentsSegment _segment(
  int idx,
  String word, {
  String node = 'paragraph',
  SubdivisionType typ = SubdivisionType.paragraph,
}) => WorkContentsSegment(
  workId: 'fables',
  parent: null,
  node: node,
  idx: idx,
  word: word,
  macronizedWord: word,
  uncertaintyBitMask: 0,
  ictusBitMask: 0,
  typ: typ,
  depth: 1,
  piece: 'chapter',
  editionLabel: null,
  startsNodeRow: false,
  lookupForm: word,
  macronLookupForm: word,
  baseNormForm: word,
  properNounState: null,
  language: 'la',
  isNumeral: false,
  numeralValue: null,
  isAbbreviation: false,
  isLatin: true,
  isPrintedShort: false,
  isUnderBlockquote: false,
  sourceReference: '1',
);

/// Opens the reader at a hit on the last of [segments], after a search for its page's start that
/// finds [readingStart], and returns the token that the page starts at.
Future<int> _openedPageStart(
  WidgetTester tester,
  List<WorkContentsSegment> segments, {
  required int readingStart,
}) async {
  final hit = segments.last;
  await _pumpHits(
    tester,
    [
      [_token(hit.idx, hit.word)],
    ],
    readerOverrides: [
      readingStartProvider('fables', hit.idx).overrideWith((_) async => readingStart),
      workContentsProvider(
        'fables',
        readingStart - 2,
        hit.idx,
      ).overrideWith((_) async => WorkContentsSegments(segments)),
    ],
  );
  await tester.tap(find.text(hit.word));
  await tester.pumpAndSettle();
  return tester.widget<_OpenedReader>(find.byType(_OpenedReader)).startingPoint;
}

Finder _fieldOfSlot(int id) =>
    find.descendant(of: find.byKey(ValueKey(id)), matching: find.byType(TextField));

Finder get _suggestionList => find.byType(ListView);

Future<void> _endTheWindowRightBelow(WidgetTester tester, Finder field) async {
  tester.view.physicalSize = Size(800, tester.getBottomLeft(field).dy);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a short list of suggestions opens right above a field with no room below', (
    tester,
  ) async {
    await _pumpPage(tester, [const FormCriterion('bona'), LemmaCriterion(_lemma('puer'))]);
    final field = _fieldOfSlot(1);
    await _endTheWindowRightBelow(tester, field);

    await tester.enterText(field, 'puel');
    await tester.pumpAndSettle();

    expect(
      tester.getBottomLeft(_suggestionList),
      offsetMoreOrLessEquals(tester.getTopLeft(field)),
    );
  });

  testWidgets('a long list of suggestions stays below the app bar', (tester) async {
    await _pumpPage(tester, [LemmaCriterion(_lemma('puer'))]);
    final field = _fieldOfSlot(0);
    await _endTheWindowRightBelow(tester, field);

    await tester.enterText(field, 'pu');
    await tester.pumpAndSettle();

    expect(
      tester.getTopLeft(_suggestionList).dy,
      moreOrLessEquals(tester.getBottomLeft(find.byType(AppBar)).dy),
    );
  });

  testWidgets('a hyphen goes right after the start of a divided word, and not after a numeral', (
    tester,
  ) async {
    await _pumpHits(tester, [
      [
        _token(0, 'ulti', isPrintedShort: true),
        _token(1, '-'),
        _token(2, 'mosque', line: '2'),
        _token(3, 'Britannos', line: '2'),
      ],
      [_token(10, 'V'), _token(11, '-'), _token(12, 'murrae')],
    ]);

    expect(find.text('ulti- / mosque Britannos'), findsOneWidget);
    expect(find.text('V - murrae'), findsOneWidget);
  });

  testWidgets('a raised point goes right after a Greek word, and not after a Latin one', (
    tester,
  ) async {
    await _pumpHits(tester, [
      [_token(0, 'ὀνομάζουσιν'), _token(1, '·')],
      [_token(10, 'IMP'), _token(11, '·')],
    ]);

    expect(find.text('ὀνομάζουσιν·'), findsOneWidget);
    expect(find.text('IMP ·'), findsOneWidget);
  });

  testWidgets('a hit whose page would open with a comma opens it at the next word', (
    tester,
  ) async {
    final sentence = [
      _segment(1, 'sunt'),
      _segment(2, 'Belgae'),
      _segment(3, ','),
      _segment(4, 'propterea'),
      _segment(5, 'quod'),
    ];

    expect(await _openedPageStart(tester, sentence, readingStart: 3), 4);
  });

  testWidgets('a tap opens no reader after a reload of its hits', (tester) async {
    final readingStart = Completer<int>();
    await _pumpHits(
      tester,
      [
        [_token(0, 'Gallia')],
      ],
      readerOverrides: [
        readingStartProvider('fables', 0).overrideWith((_) => readingStart.future),
        workContentsProvider(
          'fables',
          -2,
          0,
        ).overrideWith((_) async => WorkContentsSegments([_segment(0, 'Gallia')])),
      ],
    );
    await tester.tap(find.text('Gallia'));
    tester.container().invalidate(concordanceHitsProvider(_query, 0, 25));
    await tester.pumpAndSettle();

    readingStart.complete(0);
    await tester.pumpAndSettle();

    expect(find.text('Gallia'), findsOneWidget);
    expect(find.byType(_OpenedReader), findsNothing);
  });

  for (final (secondWord, reader) in [('est', findsOneWidget), ('sunt', findsNothing)]) {
    testWidgets('a tap on "Gallia est" in a text with "Gallia $secondWord"', (tester) async {
      final hit = ConcordanceHit(
        workId: 'fables',
        reference: '1',
        slotIndices: const [0, 1],
        context: [_token(0, 'Gallia'), _token(1, 'est')],
      );
      final text = [_segment(0, 'Gallia'), _segment(1, secondWord)];
      await _pumpHitsPage(
        tester,
        ConcordanceHits(hits: [hit], total: 1, offset: 0),
        readerOverrides: [
          readingStartProvider('fables', 0).overrideWith((_) async => 0),
          workContentsProvider(
            'fables',
            -2,
            1,
          ).overrideWith((_) async => WorkContentsSegments(text)),
        ],
      );

      await tester.tap(find.text('Gallia est'));
      await tester.pumpAndSettle();

      expect(find.byType(_OpenedReader), reader);
    });
  }

  testWidgets('a search with a part to pick again is no search without hits', (tester) async {
    await _pumpHitsPage(tester, ConcordanceHits(hits: const [], total: 0, offset: 0));
    expect(_nextPageButton, findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());

    await _pumpHitsPage(tester, null);

    expect(_nextPageButton, findsNothing);
  });

  testWidgets('a hit right after a heading opens its page at the first word of the text', (
    tester,
  ) async {
    final firstBook = [
      _segment(0, 'Primus', node: 'book', typ: SubdivisionType.book),
      _segment(1, 'Gallia'),
      _segment(2, 'est'),
    ];

    expect(await _openedPageStart(tester, firstBook, readingStart: 1), 1);
  });
}
