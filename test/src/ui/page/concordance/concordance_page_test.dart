import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/concordance/lemma_choices_api.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/settings/concordance_settings_api.dart';
import 'package:latin_reader/src/ui/page/concordance/concordance_page.dart';

/// Saved settings, without the platform storage behind them.
class _SavedSettings extends ConcordanceSettingsNotifier {
  //
  @override
  Future<ConcordanceSettings> build() async => const ConcordanceSettings(pageSize: 25);
  //
}

LemmaChoice _lemma(String entryRef) =>
    LemmaChoice(entryRef: entryRef, dictionaryRefs: [entryRef], sublemma: '');

const Map<String, List<String>> _lemmasByPrefix = {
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
        libraryCatalogProvider.overrideWith(
          (_) async => LibraryCatalog(
            authors: UnmodifiableListView([]),
            anonymousWorks: UnmodifiableListView([]),
          ),
        ),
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
}
