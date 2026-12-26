import 'dart:async';
import 'dart:collection';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/concordance/grammar_values_api.dart';
import 'package:latin_reader/src/component/concordance/lemma_choices_api.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/settings/concordance_settings_api.dart';
import 'package:latin_reader/src/ui/page/concordance/query_editor.dart';
import 'package:latin_reader/src/ui/widget/compact_dropdown.dart';
import 'package:material_ui/material_ui.dart';

final _puer = LemmaChoice(entryRef: 'puer', dictionaryRefs: const ['puer'], sublemma: '');

final _puella = LemmaChoice(entryRef: 'puella', dictionaryRefs: const ['puella'], sublemma: '');

final Map<String, List<LemmaChoice>> _lemmaChoicesByPrefix = {
  'pue': [_puer, _puella],
  'puer': [_puer],
  'puella': [_puella],
  'pu': 'puer pugna puella pulcher pullus pulsus pulvis pumex puppis purpura purus puteus'
      .split(' ')
      .map((entryRef) => LemmaChoice(entryRef: entryRef, dictionaryRefs: [entryRef], sublemma: ''))
      .toList(),
};

Future<void> _pumpEditor(
  WidgetTester tester,
  ConcordanceQuery? initial,
  ValueChanged<ConcordanceQuery> onSearch,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        libraryCatalogProvider.overrideWith(
          (_) async => LibraryCatalog(
            authors: UnmodifiableListView([]),
            anonymousWorks: UnmodifiableListView([]),
          ),
        ),
        concordanceSettingsProvider.overrideWithBuild(
          (_, _) async => const ConcordanceSettings(pageSize: 25),
        ),
        grammarValuesProvider.overrideWith(
          (_) async => GrammarValues(const [
            GrammarValueRow.fromSql(partOfSpeech: 'noun', feature: 'number', value: 'singular'),
          ]),
        ),
        ..._lemmaChoicesByPrefix.entries.map(
          (entry) => lemmaChoicesProvider(entry.key).overrideWith((_) => LemmaChoices(entry.value)),
        ),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: QueryEditor(initial: initial, onSearch: onSearch),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder get _formField => find.byType(TextField);

Finder get _lemmaField => find.byType(TextField);

Finder get _lemmaFieldOfTheDialog =>
    find.descendant(of: find.byType(Dialog), matching: _lemmaField);

Finder get _suggestions => find.byType(ListTile);

Finder get _suggestionList => find.byType(ListView);

Iterable<bool> _highlights(WidgetTester tester) =>
    tester.widgetList<ListTile>(_suggestions).map((tile) => tile.tileColor != null);

Finder get _distanceDropdown => find.byType(CompactDropdown<int?>);

Finder get _numberDropdown => find.byKey(const ValueKey(GrammarFeature.number));

Finder get _choiceOfAny => find.byKey(const ValueKey<String?>(null));

Finder get _choiceOfAnyDistance => find.byKey(const ValueKey<int?>(null));

Finder get _searchButton => find.bySubtype<FilledButton>();

Future<void> _tapSearch(WidgetTester tester) async {
  await tester.ensureVisible(_searchButton);
  await tester.pumpAndSettle();
  await tester.tap(_searchButton);
}

void main() {
  testWidgets('a form keeps its exact letters until its text changes', (tester) async {
    ConcordanceQuery? searched;
    const frequencyRow = FormCriterion('voluit', exactCase: true, exactLetters: true);
    await _pumpEditor(
      tester,
      ConcordanceQuery(slots: const [frequencyRow]),
      (query) => searched = query,
    );

    await _tapSearch(tester);
    expect(searched?.slots, [frequencyRow]);

    await tester.enterText(_formField, 'uoluit');
    await tester.pump();
    await _tapSearch(tester);
    expect(searched?.slots, [const FormCriterion('uoluit', exactCase: true)]);
  });

  testWidgets('a form field takes one word or several, and Search waits for the first', (
    tester,
  ) async {
    ConcordanceQuery? searched;
    await _pumpEditor(tester, null, (query) => searched = query);
    bool canSearch() => tester.widget<ButtonStyleButton>(_searchButton).enabled;

    await tester.enterText(_formField, ' ');
    await tester.pump();
    expect(canSearch(), isFalse);

    for (final form in ['puellam', 'centum octoginta']) {
      await tester.enterText(_formField, form);
      await tester.pump();
      expect(canSearch(), isTrue, reason: form);
      await _tapSearch(tester);
      expect(searched?.slots, [FormCriterion(form)]);
    }
  });

  testWidgets('a picked lemma shows no suggestions when its field gets the focus again', (
    tester,
  ) async {
    await _pumpEditor(tester, ConcordanceQuery(slots: [LemmaCriterion(_puer)]), (_) {});
    await tester.enterText(_lemmaField, 'pue');
    await tester.pumpAndSettle();
    expect(_suggestions, findsNWidgets(2));
    await tester.tap(find.widgetWithText(ListTile, 'puella'));
    await tester.pumpAndSettle();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    await tester.tap(_lemmaField);
    await tester.pumpAndSettle();

    expect(_suggestions, findsNothing);
  });

  testWidgets('a lemma of an earlier search shows no suggestions', (tester) async {
    await _pumpEditor(tester, ConcordanceQuery(slots: [LemmaCriterion(_puer)]), (_) {});

    await tester.tap(_lemmaField);
    await tester.pumpAndSettle();

    expect(_suggestions, findsNothing);
  });

  testWidgets('Enter picks the highlighted lemma suggestion', (tester) async {
    ConcordanceQuery? searched;
    await _pumpEditor(
      tester,
      ConcordanceQuery(slots: [LemmaCriterion(_puer)]),
      (query) => searched = query,
    );
    await tester.enterText(_lemmaField, 'pue');
    await tester.pumpAndSettle();
    expect(_highlights(tester), [true, false]);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(_highlights(tester), [false, true]);

    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await _tapSearch(tester);
    expect(searched?.slots, [LemmaCriterion(_puella)]);
  });

  testWidgets('a highlighted lemma suggestion scrolls into view', (tester) async {
    await _pumpEditor(tester, ConcordanceQuery(slots: [LemmaCriterion(_puer)]), (_) {});
    await tester.enterText(_lemmaField, 'pu');
    await tester.pumpAndSettle();
    final lastSuggestion = find.widgetWithText(ListTile, 'puteus');
    expect(lastSuggestion, findsNothing);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();

    expect(
      tester.getBottomLeft(lastSuggestion).dy,
      moreOrLessEquals(tester.getBottomLeft(_suggestionList).dy),
    );
  });

  testWidgets('Tab leaves the lemma field with its suggestions open', (tester) async {
    await _pumpEditor(tester, ConcordanceQuery(slots: [LemmaCriterion(_puer)]), (_) {});
    await tester.enterText(_lemmaField, 'pue');
    await tester.pumpAndSettle();
    expect(_suggestions, findsNWidgets(2));

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();

    expect(_suggestions, findsNothing);
  });

  testWidgets("the dialog's lemma suggestions stay above the on-screen keyboard", (tester) async {
    const windowHeight = 600.0;
    const keyboardHeight = 300.0;
    tester.view
      ..physicalSize = const Size(800, windowHeight)
      ..devicePixelRatio = 1
      ..viewInsets = const FakeViewPadding(bottom: keyboardHeight);
    addTearDown(tester.view.reset);
    final query = ConcordanceQuery(slots: [LemmaCriterion(_puer)]);
    await _pumpEditor(tester, query, (_) {});
    unawaited(showQueryEditorDialog(tester.element(find.byType(QueryEditor)), query));
    await tester.pumpAndSettle();

    await tester.enterText(_lemmaFieldOfTheDialog, 'pue');
    await tester.pumpAndSettle();

    expect(
      tester.getBottomLeft(_suggestionList).dy,
      lessThanOrEqualTo(windowHeight - keyboardHeight),
    );
  });

  testWidgets('a grammatical feature can go back to any value', (tester) async {
    ConcordanceQuery? searched;
    final singularNoun = GrammarFilter(
      const {GrammarFeature.partOfSpeech: 'noun', GrammarFeature.number: 'singular'},
    );
    await _pumpEditor(
      tester,
      ConcordanceQuery(slots: [GrammarCriterion(singularNoun)]),
      (query) => searched = query,
    );

    await tester.tap(_numberDropdown);
    await tester.pumpAndSettle();
    await tester.tap(_choiceOfAny);
    await tester.pumpAndSettle();
    await _tapSearch(tester);

    expect(searched?.slots, [
      GrammarCriterion(GrammarFilter(const {GrammarFeature.partOfSpeech: 'noun'})),
    ]);
  });

  testWidgets('the distance between two words can go back to any', (tester) async {
    ConcordanceQuery? searched;
    await _pumpEditor(
      tester,
      ConcordanceQuery(
        slots: const [FormCriterion('bona'), FormCriterion('puella')],
        distances: const [3],
      ),
      (query) => searched = query,
    );

    await tester.tap(_distanceDropdown);
    await tester.pumpAndSettle();
    await tester.tap(_choiceOfAnyDistance);
    await tester.pumpAndSettle();
    await _tapSearch(tester);

    expect(searched?.distances, [null]);
  });
}
