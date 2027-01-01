import 'dart:async';
import 'dart:collection';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/concordance/grammar_values_api.dart';
import 'package:latin_reader/src/component/concordance/lemma_choices_api.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/library/subdivision_type.dart';
import 'package:latin_reader/src/component/library/work_index_api.dart';
import 'package:latin_reader/src/component/settings/concordance_settings_api.dart';
import 'package:latin_reader/src/component/word_frequency/library_selection_api.dart';
import 'package:latin_reader/src/core/value_list.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:latin_reader/src/ui/page/concordance/common.dart' show partLabel;
import 'package:latin_reader/src/ui/page/concordance/query_editor.dart';
import 'package:latin_reader/src/ui/page/library/work_index_sheet.dart' show workIndexIcon;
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

const _carmina = CatalogWork(id: 'carmina', name: 'Carmina');

/// A work of poems without books.
final _indexOfCarmina = WorkIndex([
  _poem(editionLabel: '9', title: 'Ad Veranium'),
  _poem(editionLabel: '10', title: 'Ad Varum'),
]);

WorkIndexEntry _poem({required String editionLabel, required String title}) =>
    WorkIndexEntry.fromSql(
      workId: _carmina.id,
      node: editionLabel,
      parent: null,
      depth: 0,
      typ: SubdivisionType.poem,
      cnt: 0,
      fromIndex: 0,
      toIndex: 9,
      editionLabel: editionLabel,
      title: title,
      numeralWordIndexes: null,
      startReference: '$editionLabel.1',
      endReference: '$editionLabel.9',
    );

Future<WorkIndex> _readIndexOfCarmina() async => _indexOfCarmina;

/// Returns a search in the part of [_carmina] at [citation].
ConcordanceQuery _searchIn(SubdivisionCitation citation) => ConcordanceQuery(
  slots: const [FormCriterion('bona')],
  part: WorkPart(
    workId: _carmina.id,
    citation: citation,
    labelWhenPicked: 'the label of the pick',
  ),
);

Future<void> _pumpEditor(
  WidgetTester tester,
  ConcordanceQuery? initial,
  ValueChanged<ConcordanceQuery> onSearch, {
  List<CatalogWork> works = const [],
  Map<String, String> installedIdsByEarlierId = const {},
  Future<WorkIndex> Function() readIndexOfCarmina = _readIndexOfCarmina,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      retry: neverRetry,
      overrides: [
        libraryCatalogProvider.overrideWith(
          (_) async => LibraryCatalog(
            authors: UnmodifiableListView([]),
            anonymousWorks: UnmodifiableListView(works),
            installedIdsByEarlierId: installedIdsByEarlierId,
          ),
        ),
        workIndexProvider(_carmina.id).overrideWith((_) => readIndexOfCarmina()),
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

Finder get _worksButton => find.byIcon(Icons.filter_alt_outlined);

Finder get _doneButtonOfTheDialog =>
    find.descendant(of: find.byType(Dialog), matching: find.byType(FilledButton));

Finder get _partButton => find.byIcon(workIndexIcon);

Finder get _clearPartButton => find.byIcon(Icons.clear);

Finder get _searchButton => find.bySubtype<FilledButton>();

Future<void> _tapSearch(WidgetTester tester) async {
  await tester.ensureVisible(_searchButton);
  await tester.pumpAndSettle();
  await tester.tap(_searchButton);
}

bool _canSearch(WidgetTester tester) => tester.widget<ButtonStyleButton>(_searchButton).enabled;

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

    await tester.enterText(_formField, ' ');
    await tester.pump();
    expect(_canSearch(tester), isFalse);

    for (final form in ['puellam', 'centum octoginta']) {
      await tester.enterText(_formField, form);
      await tester.pump();
      expect(_canSearch(tester), isTrue, reason: form);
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

  testWidgets('a picked part is searched by its citation and title', (tester) async {
    ConcordanceQuery? searched;
    await _pumpEditor(
      tester,
      ConcordanceQuery(slots: const [FormCriterion('bona')]),
      (query) => searched = query,
      works: const [_carmina],
    );

    await tester.tap(_partButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ad Varum'));
    await tester.pumpAndSettle();
    await _tapSearch(tester);

    expect(
      searched?.part,
      _searchIn(
        ValueList(const [(typ: SubdivisionType.poem, editionLabel: '10', title: 'Ad Varum')]),
      ).part,
    );
  });

  testWidgets('a part of the current text has its current label', (tester) async {
    final poem = _indexOfCarmina.entries.last;
    await _pumpEditor(
      tester,
      _searchIn(_indexOfCarmina.citationOf(poem)),
      (_) {},
      works: const [_carmina],
    );

    expect(find.text(partLabel(poem)), findsOneWidget);
    expect(_canSearch(tester), isTrue);
  });

  testWidgets('a picked work and its part are still picked in another edition', (tester) async {
    ConcordanceQuery? searched;
    const earlierId = 'an earlier edition of Carmina';
    final poem = _indexOfCarmina.entries.last;
    final query = ConcordanceQuery(
      slots: const [FormCriterion('bona')],
      selection: LibrarySelection(const {
        null: {earlierId},
      }),
      part: WorkPart(
        workId: earlierId,
        citation: _indexOfCarmina.citationOf(poem),
        labelWhenPicked: 'the label of the pick',
      ),
    );
    await _pumpEditor(
      tester,
      query,
      (edited) => searched = edited,
      works: const [
        _carmina,
        CatalogWork(id: 'fabulae', name: 'Fabulae'),
      ],
      installedIdsByEarlierId: {earlierId: _carmina.id},
    );
    expect(find.text(partLabel(poem)), findsOneWidget);

    await tester.tap(_worksButton);
    await tester.pumpAndSettle();
    await tester.tap(_doneButtonOfTheDialog);
    await tester.pumpAndSettle();
    await _tapSearch(tester);

    expect(searched?.selection.allWorkIds, {_carmina.id});
    expect(searched?.part, query.part);
  });

  testWidgets('a search waits for the lookup of its part, by Enter too', (tester) async {
    ConcordanceQuery? searched;
    final lookup = Completer<WorkIndex>();
    final search = _searchIn(_indexOfCarmina.citationOf(_indexOfCarmina.entries.last));
    await _pumpEditor(
      tester,
      search,
      (query) => searched = query,
      works: const [_carmina],
      readIndexOfCarmina: () => lookup.future,
    );
    expect(_canSearch(tester), isFalse);
    await tester.showKeyboard(_formField);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    expect(searched, isNull);

    lookup.complete(_indexOfCarmina);
    await tester.pumpAndSettle();

    expect(_canSearch(tester), isTrue);
    await tester.showKeyboard(_formField);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    expect(searched, search);
  });

  testWidgets('a failed lookup of its part stops a search', (tester) async {
    await _pumpEditor(
      tester,
      _searchIn(_indexOfCarmina.citationOf(_indexOfCarmina.entries.last)),
      (_) {},
      works: const [_carmina],
      readIndexOfCarmina: () async => throw const FormatException(),
    );

    expect(_canSearch(tester), isFalse);
  });

  testWidgets('a part gone from the text stops the search until another pick', (tester) async {
    ConcordanceQuery? searched;
    await _pumpEditor(
      tester,
      _searchIn(
        ValueList(const [(typ: SubdivisionType.poem, editionLabel: '11', title: 'Ad Furium')]),
      ),
      (query) => searched = query,
      works: const [_carmina],
    );
    expect(_canSearch(tester), isFalse);

    await tester.tap(_partButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ad Varum'));
    await tester.pumpAndSettle();
    await _tapSearch(tester);

    expect(searched?.part?.citation.single.title, 'Ad Varum');
  });

  testWidgets('a part gone from the text stops the search until its removal', (tester) async {
    ConcordanceQuery? searched;
    await _pumpEditor(
      tester,
      _searchIn(
        ValueList(const [(typ: SubdivisionType.poem, editionLabel: '11', title: 'Ad Furium')]),
      ),
      (query) => searched = query,
      works: const [_carmina],
    );
    expect(_canSearch(tester), isFalse);

    await tester.tap(_clearPartButton);
    await tester.pumpAndSettle();
    await _tapSearch(tester);

    expect(searched, ConcordanceQuery(slots: const [FormCriterion('bona')]));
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
