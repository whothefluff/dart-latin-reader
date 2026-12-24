import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_api.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/concordance/lemma_choices_api.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/settings/concordance_settings_api.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/ui/page/concordance/concordance_page.dart';

/// Saved settings, without the platform storage behind them.
class _SavedSettings extends ConcordanceSettingsNotifier {
  //
  @override
  Future<ConcordanceSettings> build() async => const ConcordanceSettings(pageSize: 25);
  //
}

/// Reader settings that never finish loading, without the platform storage behind them.
class _LoadingReaderSettings extends ReaderSettingsNotifier {
  //
  @override
  Future<ReaderSettings> build() => Completer<ReaderSettings>().future;
  //
}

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
        concordanceSettingsNotifierProvider.overrideWith(_SavedSettings.new),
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
Future<void> _pumpHits(WidgetTester tester, List<List<ConcordanceToken>> tokensByHit) async {
  tester.view
    ..physicalSize = const Size(1200, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final query = ConcordanceQuery(slots: const [FormCriterion('a')]);
  final hits = ConcordanceHits(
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
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        _emptyLibrary,
        concordanceSettingsNotifierProvider.overrideWith(_SavedSettings.new),
        readerSettingsNotifierProvider.overrideWith(_LoadingReaderSettings.new),
        concordanceHitsProvider(query, 0, 25).overrideWith((_) async => hits),
      ],
      child: MaterialApp(
        home: ConcordanceHitsPage(query: query, offset: 0, locked: false),
      ),
    ),
  );
  await tester.pumpAndSettle();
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
}
