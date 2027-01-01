import 'dart:io';

import 'package:drift/drift.dart' show ApplyInterceptor, QueryExecutor, QueryInterceptor;
import 'package:drift/native.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/logger.dart';
import 'package:latin_reader/src/component/library/reading_places_api.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/library/work_edition.dart';
import 'package:latin_reader/src/component/settings/concordance_settings_api.dart';
import 'package:latin_reader/src/component/settings/dictionary_settings_api.dart';
import 'package:latin_reader/src/component/settings/frequency_filter_settings_api.dart';
import 'package:latin_reader/src/component/settings/frequency_settings_api.dart';
import 'package:latin_reader/src/component/settings/general_settings_api.dart';
import 'package:latin_reader/src/component/settings/library_settings_api.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/core/semivowel_search.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;
import 'package:latin_reader/src/external/library_changes.dart';
import 'package:latin_reader/src/external/library_release.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:latin_reader/src/external/provider_failure_logger.dart';
import 'package:latin_reader/src/external/settings.dart';
import 'package:latin_reader/src/ui/app.dart';
import 'package:latin_reader/src/ui/page/concordance/concordance_page.dart';
import 'package:latin_reader/src/ui/page/dictionary/dictionaries_page.dart';
import 'package:latin_reader/src/ui/page/dictionary/dictionary_entries_page.dart';
import 'package:latin_reader/src/ui/page/dictionary/dictionary_entry_page.dart';
import 'package:latin_reader/src/ui/page/library/reading_place_buttons.dart';
import 'package:latin_reader/src/ui/page/library/text_page.dart';
import 'package:latin_reader/src/ui/page/library/work_details_page.dart';
import 'package:latin_reader/src/ui/page/library/work_index_sheet.dart';
import 'package:latin_reader/src/ui/page/library/works_page.dart';
import 'package:latin_reader/src/ui/page/morphology/common.dart';
import 'package:latin_reader/src/ui/page/morphology/morphological_data_page.dart';
import 'package:latin_reader/src/ui/page/morphology/morphological_search_page.dart';
import 'package:latin_reader/src/ui/page/settings/dictionary_settings_page.dart';
import 'package:latin_reader/src/ui/page/settings/general_settings_page.dart';
import 'package:latin_reader/src/ui/page/settings/library_settings_page.dart';
import 'package:latin_reader/src/ui/page/settings/settings_shell_page.dart';
import 'package:latin_reader/src/ui/page/word_frequency/word_frequency_page.dart';
import 'package:latin_reader/src/ui/router/config.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../external/two_works_fixture.dart';
import 'widget/adaptive_navigation_fixture.dart' show destinationFor;

/// The CSV files of the two-work fixture.
class const _TwoWorksCsvFiles() implements util.CsvSource {
  //
  @override
  Future<String> loadString(String fileName) =>
      File(p.join('test', 'fixtures', 'two_works_by_one_author', fileName)).readAsString();
  //
}

/// Makes [_change] between the two reads of a tap on a hit.
class _ChangeAfterTheReadingStart(final Future<void> Function() _change) extends QueryInterceptor {
  //
  @override
  Future<List<Map<String, Object?>>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) async {
    final rows = await super.runSelect(executor, statement, args);
    if (statement.contains('"library.ReadingStarts"')) {
      await _change();
    }
    return rows;
  }

  //
}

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

// Set explicitly so the tests don't depend on the defaults

const _lightBaseline = GeneralSettings(
  themeMode: .light,
  accentColor: null,
  semivowelSearchRules: SemivowelSearchRules(iFindsJ: true, uFindsV: true),
);

const _listingWorks = LibrarySettings(
  view: LibraryView.works,
  mainReadingPlace: ReadingPlace.lastVisit,
);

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

const _openingFirstSense = DictionarySettings(openFirstSense: true);

const _openingTheDictionary = FrequencySettings(
  showSummary: true,
  formTapAction: .openDictionary,
  narrowLemmaCoverage: .anyCandidate,
);

const _openingMorphology = FrequencySettings(
  showSummary: true,
  formTapAction: .openMorphology,
  narrowLemmaCoverage: .anyCandidate,
);

const _openingConcordance = FrequencySettings(
  showSummary: true,
  formTapAction: .openConcordance,
  narrowLemmaCoverage: .anyCandidate,
);

const _byForm = FrequencyFilterSettings(
  pageSize: 50,
  ascending: false,
  groupByLemma: false,
  showMacrons: false,
);

const _pagesOf25 = ConcordanceSettings(pageSize: 25);

/// A word in a verse of Carmina Altera, with one analysis and a Lewis & Short entry.
const _speculum = 'speculum';

/// A form of Carmina Altera with one analysis. Its lemma, speculum, is spelled otherwise, so a
/// frequency row by form shows it once.
const _speculo = 'speculo';

/// A word of Carmina Altera, vel, typed with a u for its v.
const _velWithoutV = 'uel';

const _tertiumDecimumWithALongIInNoReading = 'tertīum decimum';

/// The tokens of poem 10's two verses, in Carmina Altera.
const TokenRange _versesOfPoem10 = (first: 2, last: 9);

/// The token right behind poem 10, in Carmina Altera.
const _startOfPoem10a = 10;

const _roomForAWholeWork = Size(1280, 1600);

/// Search rules that take i and u for themselves alone.
const _asTyped = SemivowelSearchRules(iFindsJ: false, uFindsV: false);

/// The two works of the fixture, imported as the app imports its CSV files.
late final AppDb _twoWorks;

/// The severe log records of the running test.
final _severeLogs = <LogRecord>[];

/// Moves through the app's tabs and pages, on the two works of the fixture.
///
/// A test fails on any severe log record: one for each failed provider, and one for each
/// navigation that ends on the router's error page.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    _twoWorks = AppDb(
      executor: NativeDatabase.memory(setup: util.setupRegExp),
      populateFromCsv: true,
      csvSource: const _TwoWorksCsvFiles(),
    );
    // Opening the database imports the CSV files
    await _twoWorks.customSelect('SELECT 1').get();
  });
  tearDownAll(() async => await _twoWorks.close());
  setUp(() {
    _severeLogs.clear();
    addTearDown(
      log.onRecord.where((record) => record.level >= Level.SEVERE).listen(_severeLogs.add).cancel,
    );
  });

  group('a tab', () {
    testWidgets('keeps its pages while another tab is open', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.translate);
      await _openTheFirstEntry(tester);

      await _openTab(tester, Icons.auto_stories);
      await _openTab(tester, Icons.translate);

      expect(find.byType(DictionaryEntryPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(DictionaryEntriesPage), findsOneWidget);
    });

    testWidgets('goes back to its first page when it is opened again', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.translate);
      await _openTheFirstEntry(tester);

      await _openTab(tester, Icons.translate);

      expect(find.byType(DictionariesPage), findsOneWidget);
    });

    testWidgets('lets Android know of its open page on the return to it', (tester) async {
      final backIsHandled = _recordBackHandling(tester);
      await _launch(tester);
      await _openTab(tester, Icons.translate);
      await _openTheFirstEntry(tester);
      await _openTab(tester, Icons.auto_stories);
      expect(backIsHandled.last, isFalse);

      await _openTab(tester, Icons.translate);

      expect(backIsHandled.last, isTrue);
    });

    testWidgets('searches again once the search rules change in another tab', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.manage_search);
      await _searchTheConcordance(tester, _velWithoutV);
      expect(_hits, findsOneWidget);
      await _openTab(tester, Icons.auto_stories);

      await tester
          .container()
          .read(generalSettingsProvider.notifier)
          .updateSettings(_lightBaseline.copyWith(semivowelSearchRules: _asTyped));
      await _settle(tester);
      await _openTab(tester, Icons.manage_search);

      expect(find.byType(ConcordanceHitsPage), findsOneWidget);
      expect(_hits, findsNothing);
    });
  });

  group('resizing the window', () {
    testWidgets('slides the page aside for the rail over one second', (tester) async {
      await _launch(tester);
      await _resize(tester, 560);
      final page = find.byType(WorksPage);
      const aboveTheBar = Rect.fromLTRB(0, 0, 720, 560);
      const besideTheRail = Rect.fromLTRB(88, 0, 720, 640);

      tester.view.physicalSize = const Size(720, 640);
      await tester.pump();
      expect(tester.getRect(page), aboveTheBar);
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.getRect(page), Rect.lerp(aboveTheBar, besideTheRail, 0.5));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.getRect(page), besideTheRail);
      await _settle(tester);
    });

    testWidgets('keeps the dictionary entry, search and list position across layouts', (
      tester,
    ) async {
      await _launch(tester);
      await _resize(tester, 1280);
      await _openTab(tester, Icons.translate);
      await tester.tap(_firstTileIn(DictionariesPage));
      await _settle(tester);
      await tester.tap(find.byType(SearchBar));
      await _settle(tester);
      await tester.enterText(_entrySearchField, _speculum);
      await _settle(tester);
      await tester.tap(_browseEntryButton);
      await _settle(tester);
      final offset = _dictionaryOffset(tester);
      expect(offset, greaterThan(0));
      await tester.tap(_dictionaryRow(_speculum));
      await _settle(tester);

      await Future.forEach<double>([560, 720, 1280], (width) async {
        await _resize(tester, width);
        expect(
          tester.widget<DictionaryEntryPage>(find.byType(DictionaryEntryPage)).entryKey,
          _speculum,
        );
        expect(_selectedTab(dictionariesId), findsOneWidget);
      });

      await _goBack(tester);
      expect(tester.widget<EditableText>(find.byType(EditableText)).controller.text, _speculum);
      expect(_dictionaryOffset(tester), offset);
      expect(_dictionaryRow(_speculum), findsOneWidget);
    });

    testWidgets('keeps navigation hidden in the reader and restores it on the work page', (
      tester,
    ) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');

      await Future.forEach<double>([560, 720, 1100, 560], (width) async {
        await _resize(tester, width);
        expect(find.byType(TextPage), findsOneWidget);
        expect(find.byType(NavigationBar), findsNothing);
        expect(find.byType(NavigationRail), findsNothing);
      });

      await _goBack(tester);
      expect(find.byType(WorkDetailsPage), findsOneWidget);
      await tester.tap(_inTheBar(dictionariesId));
      await _settle(tester);
      expect(find.byType(DictionariesPage), findsOneWidget);
      await _resize(tester, 720);
      await _openTab(tester, Icons.auto_stories);
      expect(find.byType(WorkDetailsPage), findsOneWidget);
    });

    testWidgets("keeps the focus in the search field of the reader's contents", (tester) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      await _openTheReaderMenu(tester);
      await tester.tap(_contentsButtonInTheReaderMenu);
      await _settle(tester);
      await tester.tap(find.byType(TextField));
      await _settle(tester);
      expect(_textFieldHasFocus(tester), isTrue);

      await _resize(tester, 1100);

      expect(_textFieldHasFocus(tester), isTrue);
    });

    testWidgets('keeps the settings tab when General moves into or out of the rail', (
      tester,
    ) async {
      await _launch(tester);
      await tester.tap(_settingsButton);
      await _settle(tester);
      await _openTab(tester, Icons.auto_stories);
      expect(find.byType(LibrarySettingsPage), findsOneWidget);

      await _resize(tester, 560);
      await tester.tap(_generalSettingsTab);
      await _settle(tester);
      expect(find.byType(GeneralSettingsPage), findsOneWidget);
      final bar = find.byType(NavigationBar);
      expect(NavigationBarTheme.of(tester.element(bar)).indicatorColor, Colors.transparent);
      expect(
        tester.widget<NavigationBar>(bar).labelBehavior,
        NavigationDestinationLabelBehavior.alwaysHide,
      );

      await _resize(tester, 720);
      expect(find.byType(GeneralSettingsPage), findsOneWidget);
      await _openTab(tester, Icons.translate);
      expect(find.byType(DictionarySettingsPage), findsOneWidget);
      await tester.tap(_inTheRail(Icons.edit_note));
      await _settle(tester);
      expect(find.byType(DictionarySettingsPage), findsOneWidget);

      await _resize(tester, 560);
      expect(find.byType(DictionarySettingsPage), findsOneWidget);
      expect(_selectedTab(dictionariesId), findsOneWidget);
      expect(NavigationBarTheme.of(tester.element(bar)).indicatorColor, isNot(Colors.transparent));
      expect(
        tester.widget<NavigationBar>(bar).labelBehavior,
        NavigationDestinationLabelBehavior.onlyShowSelected,
      );
      await tester.tap(_inTheBar(libraryId));
      await _settle(tester);
      expect(find.byType(LibrarySettingsPage), findsOneWidget);
      await _resize(tester, 1280);
      expect(find.byType(LibrarySettingsPage), findsOneWidget);
    });
  });

  group('pages stay in the tab that opened them', () {
    testWidgets('the reader and the pages that it opens, in the library', (tester) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      await _lookUp(tester, _speculum);
      await _openTheEntry(tester);

      await _openTab(tester, Icons.translate);
      expect(find.byType(DictionariesPage), findsOneWidget);
      await _openTab(tester, Icons.edit_note);
      expect(find.byType(MorphologicalSearchPage), findsOneWidget);
      await _openTab(tester, Icons.auto_stories);
      expect(find.byType(DictionaryEntryPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(MorphologicalDataPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(TextPage), findsOneWidget);
    });

    testWidgets('an entry, in the frequency report', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.bar_chart);
      await tester.tap(find.text(_speculo));
      await _settle(tester);

      await _openTab(tester, Icons.translate);
      expect(find.byType(DictionariesPage), findsOneWidget);
      await _openTab(tester, Icons.bar_chart);
      expect(find.byType(DictionaryEntryPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(WordFrequencyPage), findsOneWidget);
    });

    testWidgets("a form's morphology and its entry, in the frequency report", (tester) async {
      await _launch(tester, frequencyView: _openingMorphology);
      await _openTab(tester, Icons.bar_chart);
      await tester.tap(find.text(_speculo));
      await _settle(tester);
      await _openTheEntry(tester);

      await _openTab(tester, Icons.edit_note);
      expect(find.byType(MorphologicalSearchPage), findsOneWidget);
      await _openTab(tester, Icons.translate);
      expect(find.byType(DictionariesPage), findsOneWidget);
      await _openTab(tester, Icons.bar_chart);
      expect(find.byType(DictionaryEntryPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(MorphologicalDataPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(WordFrequencyPage), findsOneWidget);
    });

    testWidgets('an entry, in morphology', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.edit_note);
      await _searchMorphology(tester, _speculo);
      await _openTheEntry(tester);

      await _openTab(tester, Icons.translate);
      expect(find.byType(DictionariesPage), findsOneWidget);
      await _openTab(tester, Icons.edit_note);
      expect(find.byType(DictionaryEntryPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(MorphologicalDataView), findsOneWidget);
    });

    testWidgets('the reader at a hit and the pages that it opens, in the concordance', (
      tester,
    ) async {
      await _launch(tester);
      await _openTab(tester, Icons.manage_search);
      await _readTheFirstHitOf(tester, _speculum);
      await _lookUp(tester, _speculum);
      await _openTheEntry(tester);

      await _openTab(tester, Icons.translate);
      expect(find.byType(DictionariesPage), findsOneWidget);
      await _openTab(tester, Icons.edit_note);
      expect(find.byType(MorphologicalSearchPage), findsOneWidget);
      await _openTab(tester, Icons.auto_stories);
      expect(find.byType(WorksPage), findsOneWidget);
      await _openTab(tester, Icons.manage_search);
      expect(find.byType(DictionaryEntryPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(MorphologicalDataPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(TextPage), findsOneWidget);
      await _goBack(tester);
      expect(find.byType(ConcordanceHitsPage), findsOneWidget);
    });
  });

  group("the reader's menu", () {
    testWidgets('swaps its rail for the bottom bar in a narrower window', (tester) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      await _resize(tester, 720);
      await _openTheReaderMenu(tester);
      final appBar = find.byType(AppBar);
      final rail = find.byType(NavigationRail);
      expect(tester.getRect(rail), const Rect.fromLTRB(0, 0, 72, 640));
      expect(tester.getTopLeft(appBar), tester.getTopRight(rail));
      expect(tester.getTopRight(appBar), const Offset(720, 0));

      await _resize(tester, 560);
      expect(rail, findsNothing);
      expect(tester.getRect(find.byType(NavigationBar)), const Rect.fromLTRB(0, 560, 560, 640));
      expect(tester.getTopLeft(appBar), Offset.zero);
      expect(tester.getTopRight(appBar), const Offset(560, 0));

      await tester.tap(_inTheBar(dictionariesId));
      await _settle(tester);
      expect(find.byType(DictionariesPage), findsOneWidget);
    });

    testWidgets('dims the page as much as the contents dialog', (tester) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      await _openTheReaderMenu(tester);
      final colorBehindTheMenu = _dialogBarrierColor(tester);

      await tester.tap(_contentsButtonInTheReaderMenu);
      await _settle(tester);

      expect(colorBehindTheMenu, _dialogBarrierColor(tester));
    });

    testWidgets('opens each tab, and the library brings the reader back', (tester) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');

      await _visitFromTheReaderMenu(tester, Icons.translate, DictionariesPage);
      await _visitFromTheReaderMenu(tester, Icons.bar_chart, WordFrequencyPage);
      await _visitFromTheReaderMenu(tester, Icons.edit_note, MorphologicalSearchPage);
      await _visitFromTheReaderMenu(tester, Icons.manage_search, ConcordancePage);
    });

    testWidgets('opens with Esc after a visit to a tab that was open before', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.translate);
      await _openTab(tester, Icons.auto_stories);
      await _read(tester, 'Carmina Altera');
      await _visitFromTheReaderMenu(tester, Icons.translate, DictionariesPage);
      expect(find.byType(NavigationRail), findsNothing);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);

      expect(find.byType(NavigationRail), findsOneWidget);
    });

    testWidgets('stays closed on Esc in a tab that was open before', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.translate);
      await _openTab(tester, Icons.auto_stories);
      await _read(tester, 'Carmina Altera');
      await _openTabFromTheReaderMenu(tester, Icons.translate);
      expect(find.byType(DictionariesPage), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);

      expect(_contentsButtonInTheReaderMenu, findsNothing);
    });

    testWidgets('opens with Esc after the first visit to a tab', (tester) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      await _visitFromTheReaderMenu(tester, Icons.translate, DictionariesPage);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);

      expect(_contentsButtonInTheReaderMenu, findsOneWidget);
    });

    testWidgets('stays closed on Esc under a page over the reader, after a visit to another tab', (
      tester,
    ) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      await _lookUp(tester, _speculum);
      await _openTheEntry(tester);
      await _openTab(tester, Icons.translate);
      await _openTab(tester, Icons.auto_stories);
      expect(find.byType(DictionaryEntryPage), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);

      expect(_contentsButtonInTheReaderMenu, findsNothing);
    });

    group('opens a tab where it was left', () {
      testWidgets('the library, from the reader at a concordance hit', (tester) async {
        await _launch(tester);
        await tester.tap(find.text('Carmina Altera'));
        await _settle(tester);
        await _openTab(tester, Icons.manage_search);
        await _readTheFirstHitOf(tester, _speculum);

        await _openTabFromTheReaderMenu(tester, Icons.auto_stories);

        expect(find.byType(WorkDetailsPage), findsOneWidget);
        await _goBack(tester);
        expect(find.byType(WorksPage), findsOneWidget);
      });

      testWidgets('the dictionaries', (tester) async {
        await _launch(tester);
        await _openTab(tester, Icons.translate);
        await _openTheFirstEntry(tester);
        await _openTab(tester, Icons.auto_stories);
        await _read(tester, 'Carmina Altera');

        await _openTabFromTheReaderMenu(tester, Icons.translate);

        expect(find.byType(DictionaryEntryPage), findsOneWidget);
        await _goBack(tester);
        expect(find.byType(DictionaryEntriesPage), findsOneWidget);
      });

      testWidgets('the frequency report', (tester) async {
        await _launch(tester);
        await _openTab(tester, Icons.bar_chart);
        await tester.tap(find.text(_speculo));
        await _settle(tester);
        await _openTab(tester, Icons.auto_stories);
        await _read(tester, 'Carmina Altera');

        await _openTabFromTheReaderMenu(tester, Icons.bar_chart);

        expect(find.byType(DictionaryEntryPage), findsOneWidget);
        await _goBack(tester);
        expect(find.byType(WordFrequencyPage), findsOneWidget);
      });

      testWidgets('morphology', (tester) async {
        await _launch(tester);
        await _openTab(tester, Icons.edit_note);
        await _searchMorphology(tester, _speculo);
        await _openTheEntry(tester);
        await _openTab(tester, Icons.auto_stories);
        await _read(tester, 'Carmina Altera');

        await _openTabFromTheReaderMenu(tester, Icons.edit_note);

        expect(find.byType(DictionaryEntryPage), findsOneWidget);
        await _goBack(tester);
        expect(find.byType(MorphologicalDataView), findsOneWidget);
      });

      testWidgets('the concordance', (tester) async {
        await _launch(tester);
        await _openTab(tester, Icons.manage_search);
        await _searchTheConcordance(tester, _speculum);
        await _openTab(tester, Icons.auto_stories);
        await _read(tester, 'Carmina Altera');

        await _openTabFromTheReaderMenu(tester, Icons.manage_search);

        expect(find.byType(ConcordanceHitsPage), findsOneWidget);
        await _goBack(tester);
        expect(find.byType(ConcordancePage), findsOneWidget);
      });
    });

    group('opens the first page of the tab that the reader is in', () {
      testWidgets('the library', (tester) async {
        await _launch(tester);
        await _read(tester, 'Carmina Altera');

        await _openTabFromTheReaderMenu(tester, Icons.auto_stories);

        expect(find.byType(WorksPage), findsOneWidget);
      });

      testWidgets('the frequency report, from the reader at a hit of a form', (tester) async {
        await _launch(tester, frequencyView: _openingConcordance);
        await _openTab(tester, Icons.bar_chart);
        await tester.tap(find.text(_speculo));
        await _settle(tester);
        await _readTheFirstHit(tester);

        await _openTabFromTheReaderMenu(tester, Icons.bar_chart);

        expect(find.byType(WordFrequencyPage), findsOneWidget);
      });

      testWidgets('the concordance', (tester) async {
        await _launch(tester);
        await _openTab(tester, Icons.manage_search);
        await _readTheFirstHitOf(tester, _speculum);

        await _openTabFromTheReaderMenu(tester, Icons.manage_search);

        expect(find.byType(ConcordancePage), findsOneWidget);
      });
    });
  });

  group('the reading places', () {
    testWidgets('open a work again at the page that the reader left', (tester) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      await _showTwoVerses(tester);
      await _turnThePage(tester);
      await _resize(tester, 1280);
      final lastPage = _pageText(tester);
      await _goBack(tester);

      await tester.tap(find.textContaining('1.10.2'));
      await _settle(tester);

      expect(_pageText(tester), lastPage);
    });

    testWidgets('lose the progress at a jump from the contents to the last poem, right behind it', (
      tester,
    ) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      final places = _placesOfTheOpenWork(tester);
      await tester
          .container()
          .read(places.notifier)
          .updatePlaces(
            const ReadingPlaces(lastVisitedPageStart: 0, progress: _versesOfPoem10),
          );

      await _jumpTo(tester, 'Poem 10a');

      expect(
        tester.container().read(places).value,
        const ReadingPlaces.firstVisit(_startOfPoem10a),
      );
    });

    testWidgets("keep the reader's last page while the navigation bar cuts it short", (
      tester,
    ) async {
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      final places = _placesOfTheOpenWork(tester);
      await _jumpTo(tester, 'Poem 10a');
      // Room for the whole poem 10, and not for the bar too
      tester.view.physicalSize = const Size(400, 160);
      await _settle(tester);
      await _turnThePageBack(tester);
      expect(tester.container().read(places).value, const ReadingPlaces.firstVisit(0));

      await _goBack(tester);

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(tester.container().read(places).value, const ReadingPlaces.firstVisit(0));
    });

    testWidgets('wait for the return of a reader from under another tab', (tester) async {
      const firstPageTurn = (first: 13, last: 19);
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      final places = _placesOfTheOpenWork(tester);
      await _showLargeLetters(tester);
      await _turnThePage(tester);
      final placesOnScreen = tester.container().read(places).value;
      expect(
        placesOnScreen,
        const ReadingPlaces(lastVisitedPageStart: 13, progress: firstPageTurn),
      );

      await _openTabFromTheReaderMenu(tester, Icons.translate);
      tester.view.physicalSize = _roomForAWholeWork;
      await _settle(tester);
      expect(tester.container().read(places).value, placesOnScreen);

      await _openTab(tester, Icons.auto_stories);
      expect(tester.container().read(places).value, const ReadingPlaces.firstVisit(13));
    });

    testWidgets("wait for the end of the reader's menu, and of the contents behind it", (
      tester,
    ) async {
      const firstPageTurn = (first: 13, last: 19);
      await _launch(tester);
      await _read(tester, 'Carmina Altera');
      final places = _placesOfTheOpenWork(tester);
      await _showLargeLetters(tester);
      await _turnThePage(tester);
      final placesOnScreen = tester.container().read(places).value;
      expect(
        placesOnScreen,
        const ReadingPlaces(lastVisitedPageStart: 13, progress: firstPageTurn),
      );

      await _openTheReaderMenu(tester);
      tester.view.physicalSize = _roomForAWholeWork;
      await _settle(tester);
      expect(tester.container().read(places).value, placesOnScreen);

      await tester.tap(_contentsButtonInTheReaderMenu);
      await _settle(tester);
      expect(tester.container().read(places).value, placesOnScreen);

      await _goBack(tester);
      expect(tester.container().read(places).value, const ReadingPlaces.firstVisit(13));
    });

    testWidgets("don't follow a visit from the concordance, page turns and jumps included", (
      tester,
    ) async {
      const savedPlaces = ReadingPlaces(lastVisitedPageStart: 0, progress: _versesOfPoem10);
      await _launch(tester);
      await _openTab(tester, Icons.manage_search);
      await _readTheFirstHitOf(tester, _speculum);
      final places = _placesOfTheOpenWork(tester);
      await tester.container().read(places.future);
      await tester.container().read(places.notifier).updatePlaces(savedPlaces);

      await _showTwoVerses(tester);
      final hitPage = _pageText(tester);
      await _turnThePage(tester);
      expect(_pageText(tester), isNot(hitPage));
      await _resize(tester, 1280);
      await _jumpTo(tester, 'Poem 10a');

      expect(tester.container().read(places).value, savedPlaces);
    });
  });

  group("Android's back gesture", () {
    testWidgets('leaves the page of a hidden tab open', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.translate);
      await _openTheFirstEntry(tester);
      await _openTab(tester, Icons.auto_stories);
      await tester.tap(find.text('Carmina Altera'));
      await _settle(tester);

      await _swipeBack(tester);

      expect(find.byType(WorksPage), findsOneWidget);
      await _openTab(tester, Icons.translate);
      expect(find.byType(DictionaryEntryPage), findsOneWidget);
      expect(find.byType(DictionaryEntriesPage), findsNothing);
    });

    testWidgets('closes a dialog, and leaves the page under it open', (tester) async {
      await _launch(tester);
      await _openTab(tester, Icons.manage_search);
      await _searchTheConcordance(tester, _speculum);
      await tester.tap(_editSearchButton);
      await _settle(tester);
      expect(find.byType(Dialog), findsOneWidget);

      await _swipeBack(tester);

      expect(find.byType(Dialog), findsNothing);
      expect(find.byType(ConcordanceHitsPage), findsOneWidget);
    });
  });

  testWidgets('a page opens with a transition from the page before it', (tester) async {
    await _launch(tester);

    await tester.tap(find.text('Carmina Altera'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(WorksPage), findsOneWidget);
    expect(find.byType(WorkDetailsPage), findsOneWidget);
    await _settle(tester);
  });

  testWidgets(
    'a swipe from the left edge of a page goes back on iOS and macOS',
    (tester) async {
      await _launch(tester);
      await tester.tap(find.text('Carmina Altera'));
      await _settle(tester);
      final page = tester.getRect(find.byType(WorkDetailsPage));

      await tester.dragFrom(page.centerLeft, Offset(page.width * 0.75, 0));
      await _settle(tester);

      expect(find.byType(WorksPage), findsOneWidget);
    },
    variant: const TargetPlatformVariant({TargetPlatform.iOS, TargetPlatform.macOS}),
  );

  testWidgets('a restored app shows the reader again, over the page that opened it', (
    tester,
  ) async {
    await _launch(tester);
    await _read(tester, 'Carmina Altera');

    await tester.restartAndRestore();
    await _settle(tester);

    expect(find.byType(TextPage), findsOneWidget);
    await _goBack(tester);
    expect(find.byType(WorkDetailsPage), findsOneWidget);
  });

  testWidgets('a restored app shows the last page on screen, with the same places', (tester) async {
    await _launch(tester);
    await _read(tester, 'Carmina Altera');
    final places = _placesOfTheOpenWork(tester);
    await _showTwoVerses(tester);
    await _turnThePage(tester);
    final lastPage = _pageText(tester);
    final placesOfTheVisit = tester.container().read(places).value;
    expect(placesOfTheVisit!.lastVisitedPageStart, isNot(0));

    await tester.restartAndRestore();
    await _settle(tester);

    expect(_pageText(tester), lastPage);
    expect(tester.container().read(places).value, placesOfTheVisit);
  });

  testWidgets("a restored app shows the last page before the contents' keyboard", (tester) async {
    await _launch(tester);
    await _read(tester, 'Carmina Altera');
    final places = _placesOfTheOpenWork(tester);
    await _showLargeLetters(tester);
    await _jumpTo(tester, 'Poem 10a');
    await _turnThePageBack(tester);
    final lastPage = _pageText(tester);

    await _openTheReaderMenu(tester);
    await tester.tap(_contentsButtonInTheReaderMenu);
    await _settle(tester);
    // A page back keeps its end, so it starts later over the keyboard
    tester.view.viewInsets = const FakeViewPadding(bottom: 270);
    await _settle(tester);
    expect(_pageText(tester), isNot(lastPage));

    tester.view.resetViewInsets();
    await tester.restartAndRestore();
    await _settle(tester);

    expect(_pageText(tester), startsWith(lastPage));
    expect(tester.container().read(places).value, const ReadingPlaces.firstVisit(0));
  });

  testWidgets('a restored visit from the concordance shows its last page, and saves none', (
    tester,
  ) async {
    await _launch(tester);
    await _read(tester, 'Carmina Altera');
    final places = _placesOfTheOpenWork(tester);
    final placesBefore = tester.container().read(places).value;
    await _openTabFromTheReaderMenu(tester, Icons.manage_search);
    await _readTheFirstHitOf(tester, _speculum);
    await _jumpTo(tester, 'Poem 10a');
    await _turnThePageBack(tester);
    final pageBack = _pageText(tester);
    // A page back keeps its end, so it starts later in a smaller window
    await _showTwoVerses(tester);
    final lastPage = _pageText(tester);
    expect(lastPage, isNot(pageBack));

    await tester.restartAndRestore();
    await _settle(tester);

    expect(_pageText(tester), lastPage);
    expect(await tester.container().read(places.future), placesBefore);
  });

  testWidgets('a release with another edition of the open work leaves its reader in place', (
    tester,
  ) async {
    final (:library, :release) = (await tester.runAsync(_libraryAndAReleaseWithAnotherEdition))!;
    await _launch(tester, library: library);
    await _read(tester, 'Carmina Altera');
    await _showTwoVerses(tester);
    await _turnThePage(tester);
    final openPage = _pageText(tester);

    await tester.runAsync(() => takeRelease(library, release));
    tester.container().read(libraryCommitsProvider.notifier).add();
    await _settle(tester);

    expect(_pageText(tester), openPage);

    await _turnThePage(tester);
    final nextPage = _pageText(tester);
    expect(nextPage, isNot(openPage));
    await tester.restartAndRestore();
    await _settle(tester);

    expect(_pageText(tester), nextPage);

    await _goBack(tester);
    await _goBack(tester);
    await tester.tap(find.text('Carmina Altera'));
    await _settle(tester);
    await tester.ensureVisible(_mainPlaceButton);
    await _settle(tester);
    await tester.tap(_mainPlaceButton);
    await _settle(tester);

    expect(_pageText(tester), nextPage);
  });

  testWidgets('the contents of an open work lead into the edition of a release', (tester) async {
    final (:library, :release) = (await tester.runAsync(_libraryAndAReleaseWithAnotherEdition))!;
    await _launch(tester, library: library);
    await _read(tester, 'Carmina Altera');
    await tester.runAsync(() => takeRelease(library, release));
    tester.container().read(libraryCommitsProvider.notifier).add();
    await _settle(tester);
    final firstPage = _pageText(tester);

    await _jumpTo(tester, 'Poem 10a');

    expect(firstPage.trim(), endsWith(_pageText(tester).trim()));
    expect(_pageText(tester).length, lessThan(firstPage.length));
  });

  testWidgets('a release without any hit on the open page shows the last page of hits', (
    tester,
  ) async {
    final (:library, :release) = (await tester.runAsync(
      () => _libraryAndARelease(filesOfCarminaAlteraWithoutApriles, editionOfCarminaAltera),
    ))!;
    await _launch(tester, library: library, hitsPerPage: const ConcordanceSettings(pageSize: 1));
    await _openTab(tester, Icons.manage_search);
    await _searchTheConcordance(tester, 'est');
    await _goToTheNextPage(tester);
    await _goToTheNextPage(tester);
    expect(_hits, findsOneWidget);
    expect(_canGoToTheNextPage(tester), isFalse);

    await tester.runAsync(() => takeRelease(library, release));
    tester.container().read(libraryCommitsProvider.notifier).add();
    await _settle(tester);

    expect(_hits, findsOneWidget);
    expect(_canGoToTheNextPage(tester), isFalse);

    await tester.restartAndRestore();
    await _settle(tester);

    expect(_hits, findsOneWidget);
    expect(_canGoToTheNextPage(tester), isFalse);
    await tester.tap(_previousPageButton);
    await _settle(tester);
    expect(_hits, findsOneWidget);
    expect(_canGoToTheNextPage(tester), isTrue);
  });

  for (final isSignalLate in [false, true]) {
    for (final (:change, :files, :edition, :hits) in [
      (
        change: 'other words in the same edition',
        files: filesOfCarminaAlteraWithoutApriles,
        edition: editionOfCarminaAltera,
        hits: findsNothing,
      ),
      (
        change: 'another edition',
        files: filesOfCarminaAlteraInAnotherEdition,
        edition: anotherEditionOfCarminaAltera,
        hits: findsOneWidget,
      ),
    ]) {
      testWidgets(
        'a release with $change, during a tap on a hit, opens no reader (late signal: $isSignalLate)',
        (tester) async {
          final (:library, :release) = (await tester.runAsync(
            () => _libraryAndARelease(files, edition),
          ))!;
          void tellOfTheCommit() => tester.container().read(libraryCommitsProvider.notifier).add();
          final reads = library.executor.interceptWith(
            _ChangeAfterTheReadingStart(() async {
              await takeRelease(library, release);
              if (!isSignalLate) {
                tellOfTheCommit();
              }
            }),
          );
          await _launch(tester, library: AppDb(executor: reads, populateFromCsv: false));
          await _openTab(tester, Icons.manage_search);
          await _searchTheConcordance(tester, 'Apriles');

          await _readTheFirstHit(tester);
          if (isSignalLate) {
            tellOfTheCommit();
            await _settle(tester);
          }

          expect(find.byType(TextPage), findsNothing);
          expect(_hits, hits);
        },
      );
    }
  }

  testWidgets("a restored app shows a numeral's value and card again, over the reader", (
    tester,
  ) async {
    await _launch(tester);
    await _read(tester, 'Carmina Prima');
    await _lookUpNumeral(tester, 'XXXX', expansion: 'quadragies');
    final title = find.widgetWithText(AppBar, 'XXXX = 4,000,000');
    final card = find.widgetWithText(Card, 'quadragies');
    expect(title, findsOneWidget);
    expect(card, findsOneWidget);

    await tester.restartAndRestore();
    await _settle(tester);

    expect(title, findsOneWidget);
    expect(card, findsOneWidget);
    await _goBack(tester);
    expect(find.byType(TextPage), findsOneWidget);
  });

  for (final matchMacrons in [true, false]) {
    testWidgets("the URL of a numeral opens its words' readings (macrons: $matchMacrons)", (
      tester,
    ) async {
      await _launch(tester);

      NumeralReadingsRoute(
        _tertiumDecimumWithALongIInNoReading,
        matchMacrons: matchMacrons,
      ).go(tester.element(find.byType(WorksPage)));
      await _settle(tester);

      expect(find.widgetWithText(AppBar, _tertiumDecimumWithALongIInNoReading), findsOneWidget);
      expect(_entryButton, matchMacrons ? findsNothing : findsOneWidget);
    });
  }

  testWidgets('Tab shows the tooltip of the next control', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme(null, Brightness.light),
        home: IconButton(
          tooltip: 'Order',
          icon: const Icon(Icons.sort),
          onPressed: () {},
        ),
      ),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();

    expect(find.text('Order'), findsOneWidget);
  });

  testWidgets('Tab reaches the settings after their page drops its focus', (tester) async {
    await _launch(tester);
    await tester.tap(_settingsButton);
    await _settle(tester);
    FocusScope.of(tester.element(find.byType(GeneralSettingsPage))).unfocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await _settle(tester);

    final focused = FocusManager.instance.primaryFocus?.context;
    expect(focused?.findAncestorWidgetOfExactType<SettingsShellPage>(), isNotNull);
  });

  testWidgets("the app's colors follow the system's high contrast, in light and in dark", (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      highContrast: true,
    );
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _launch(tester);
    expect(_colorsOfTheWorksPage(tester), _baselineInHighContrast(Brightness.light));

    await tester
        .container()
        .read(generalSettingsProvider.notifier)
        .updateSettings(_lightBaseline.copyWith(themeMode: .dark));
    await _settle(tester);

    expect(_colorsOfTheWorksPage(tester), _baselineInHighContrast(Brightness.dark));
  });
}

/// Returns a library of Carmina Altera, and a release that brings another edition of it.
Future<({AppDb library, File release})> _libraryAndAReleaseWithAnotherEdition() =>
    _libraryAndARelease(filesOfCarminaAlteraInAnotherEdition, anotherEditionOfCarminaAltera);

/// Returns a library of Carmina Altera, and a release that brings [edition] of it with [files].
Future<({AppDb library, File release})> _libraryAndARelease(
  util.CsvSource files,
  WorkEdition edition,
) async {
  final directory = Directory.systemTemp.createTempSync('latin_reader_app_');
  addTearDown(() => directory.deleteSync(recursive: true));
  final library = await openPopulated(ReferenceFilesAnd(filesOfCarminaAlteraByFictor));
  addTearDown(library.close);
  await recordRevisions(
    library,
    bundleRevision: 1,
    referenceDataRevision: 1,
    editions: [editionOfCarminaAltera],
  );
  final release = File(p.join(directory.path, 'release.db'));
  final releasedLibrary = await openPopulated(ReferenceFilesAnd(files), file: release);
  await recordRevisions(
    releasedLibrary,
    bundleRevision: 2,
    referenceDataRevision: 2,
    editions: [edition.inRevision(2)],
  );
  await releasedLibrary.close();
  return (library: library, release: release);
}

/// Launches the app like `main` on [library], or on the two works, with the settings above,
/// [hitsPerPage] and [frequencyView].
Future<void> _launch(
  WidgetTester tester, {
  AppDb? library,
  ConcordanceSettings hitsPerPage = _pagesOf25,
  FrequencySettings frequencyView = _openingTheDictionary,
}) async {
  tester.view
    ..physicalSize = _roomForAWholeWork
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // keep ProviderScope directly inside pumpWidget for riverpod_lint
  await tester.pumpWidget(
    ProviderScope(
      retry: neverRetry,
      overrides: [
        settingsRepositoryProvider.overrideWithValue(_InMemorySettings()),
        generalSettingsProvider.overrideWithBuild((_, _) async => _lightBaseline),
        librarySettingsProvider.overrideWithBuild((_, _) async => _listingWorks),
        readerSettingsProvider.overrideWithBuild((_, _) async => _withoutMacronsOrMarks),
        dictionarySettingsProvider.overrideWithBuild((_, _) async => _openingFirstSense),
        frequencyViewSettingsProvider.overrideWithBuild((_, _) async => frequencyView),
        frequencyFilterSettingsProvider.overrideWithBuild((_, _) async => _byForm),
        concordanceSettingsProvider.overrideWithBuild((_, _) async => hitsPerPage),
        dbConnectionProvider.overrideWith((_) => library ?? _twoWorks),
      ],
      observers: const [ProviderFailureLogger()],
      child: const App(),
    ),
  );
  await _settle(tester);
}

/// Pumps frames until nothing is left to draw, then expects no severe log records.
Future<void> _settle(WidgetTester tester) async {
  await tester.pumpAndSettle();
  expect(_severeLogs.map(_describe), isEmpty, reason: 'Severe log records');
}

/// Returns [record]'s message, error and stack trace.
String _describe(LogRecord record) => '${record.message}\n${record.error}\n${record.stackTrace}';

Future<void> _resize(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 640);
  await _settle(tester);
}

ColorScheme _colorsOfTheWorksPage(WidgetTester tester) =>
    ColorScheme.of(tester.element(find.byType(WorksPage)));

ColorScheme _baselineInHighContrast(Brightness brightness) =>
    ThemeData(brightness: brightness, contrastLevel: ContrastLevel.high).colorScheme;

Finder get _settingsButton => find.byIcon(Icons.settings);

Finder get _generalSettingsTab => find.descendant(
  of: find.ancestor(of: find.byType(NavigationBar), matching: find.byType(Row)).first,
  matching: find.byType(InkWell),
);

Finder get _browseEntryButton => find.byIcon(Icons.list);

Finder get _entryButton => find.byType(ActionChip);

Finder get _mainPlaceButton => find.descendant(
  of: find.byType(ReadingPlaceButtons),
  matching: find.byType(Text),
);

Finder get _editSearchButton => find.byIcon(Icons.edit);

Finder get _contentsButtonInTheReaderMenu => find.byIcon(workIndexIcon);

Color _dialogBarrierColor(WidgetTester tester) => tester
    .widgetList<ModalBarrier>(find.byType(ModalBarrier))
    .map((barrier) => barrier.color)
    // A page has a barrier too, but a colorless one
    .nonNulls
    .single;

bool _textFieldHasFocus(WidgetTester tester) => tester
    .widget<EditableText>(
      find.descendant(of: find.byType(TextField), matching: find.byType(EditableText)),
    )
    .focusNode
    .hasFocus;

Finder get _entrySearchField => find.byType(TextField).hitTestable();

Finder _dictionaryRow(String entryKey) => find
    .descendant(
      of: find.byType(ScrollableEntries),
      matching: find.textContaining(entryKey),
    )
    .hitTestable();

double _dictionaryOffset(WidgetTester tester) =>
    tester.widget<ScrollableEntries>(find.byType(ScrollableEntries)).scrollController.offset;

Finder _selectedTab(String branchId) => find.ancestor(
  of: find.byWidget(destinationFor(branchId).icon).hitTestable(),
  matching: find.byWidgetPredicate(
    (widget) => widget is Semantics && (widget.properties.selected ?? false),
  ),
);

Finder _inTheBar(String branchId) => find
    .descendant(
      of: find.byType(NavigationBar),
      matching: find.byWidgetPredicate(
        (widget) => widget is NavigationDestination && widget.icon == destinationFor(branchId).icon,
      ),
    )
    .hitTestable();

/// Opens the tab with [icon] from the navigation rail.
Future<void> _openTab(WidgetTester tester, IconData icon) async {
  await tester.tap(_inTheRail(icon));
  await _settle(tester);
}

/// Finds the destination with [icon] in the navigation rail, the app's or the reader menu's.
Finder _inTheRail(IconData icon) =>
    find.descendant(of: find.byType(NavigationRail), matching: find.byIcon(icon)).hitTestable();

/// Records each message to Android on whether the app handles Back.
List<bool> _recordBackHandling(WidgetTester tester) {
  final handled = <bool>[];
  // Without a lifecycle state the app sends no such message
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  final messenger = tester.binding.defaultBinaryMessenger
    ..setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
        handled.add(call.arguments as bool);
      }
      return null;
    });
  addTearDown(() => messenger.setMockMethodCallHandler(SystemChannels.platform, null));
  return handled;
}

/// Presses the system back button.
Future<void> _goBack(WidgetTester tester) async {
  await _sendFromPlatform(tester, SystemChannels.navigation, const MethodCall('popRoute'));
  await _settle(tester);
}

/// Makes Android's back gesture, from the left edge of the screen.
Future<void> _swipeBack(WidgetTester tester) async {
  const channel = SystemChannels.backGesture;
  const start = {
    'touchOffset': [0.0, 800.0],
    'progress': 0.0,
    'swipeEdge': 0,
  };
  const halfway = {
    'touchOffset': [100.0, 800.0],
    'progress': 0.5,
    'swipeEdge': 0,
  };
  await _sendFromPlatform(tester, channel, const MethodCall('startBackGesture', start));
  await tester.pump();
  await _sendFromPlatform(tester, channel, const MethodCall('updateBackGestureProgress', halfway));
  await tester.pump();
  await _sendFromPlatform(tester, channel, const MethodCall('commitBackGesture'));
  await _settle(tester);
}

/// Sends [call] to the app through the platform's end of [channel].
Future<void> _sendFromPlatform(WidgetTester tester, MethodChannel channel, MethodCall call) =>
    tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      channel.name,
      channel.codec.encodeMethodCall(call),
      null,
    );

/// Opens [work] in the reader, from the works list.
Future<void> _read(WidgetTester tester, String work) async {
  await tester.tap(find.text(work));
  await _settle(tester);
  await tester.tap(find.byType(FilledButton));
  await _settle(tester);
}

/// Opens the morphology of [word] from the reader's text menu.
Future<void> _lookUp(WidgetTester tester, String word) async {
  await _openTheTextMenu(tester, word);
  // The toolbar buttons share a widget type, and ContextMenuButtonItem takes no key.
  await tester.tap(find.text('Morph'));
  await _settle(tester);
}

/// Opens the morphology of [numeral] from the reader's text menu.
Future<void> _lookUpNumeral(
  WidgetTester tester,
  String numeral, {
  required String expansion,
}) async {
  await _openTheTextMenu(tester, numeral);
  await tester.tap(find.textContaining(expansion));
  await _settle(tester);
}

/// Selects [word] on the reader's page with a long press, for its text menu.
Future<void> _openTheTextMenu(WidgetTester tester, String word) async {
  await tester.longPressAt(_centerOf(tester, word));
  await tester.pumpAndSettle(kDoubleTapTimeout);
}

/// Returns the center of the first [word] on the reader's page.
Offset _centerOf(WidgetTester tester, String word) {
  final text = tester.state<EditableTextState>(find.byType(EditableText));
  final start = text.textEditingValue.text.indexOf(word);
  final boxes = text.renderEditable.getBoxesForSelection(
    TextSelection(baseOffset: start, extentOffset: start + word.length),
  );
  return text.renderEditable.localToGlobal(boxes.first.toRect().center);
}

/// Opens the reader's menu, as a long press on a margin does.
Future<void> _openTheReaderMenu(WidgetTester tester) async {
  final text = tester.getRect(find.byType(SelectableText));
  await tester.longPressAt(Offset(text.left / 2, text.center.dy));
  await _settle(tester);
}

/// Jumps to [section] of the open work, from the contents in the reader's menu.
Future<void> _jumpTo(WidgetTester tester, String section) async {
  await _openTheReaderMenu(tester);
  await tester.tap(_contentsButtonInTheReaderMenu);
  await _settle(tester);
  await tester.tap(find.text(section));
  await _settle(tester);
}

ReadingPlacesNotifierProvider _placesOfTheOpenWork(WidgetTester tester) =>
    readingPlacesProvider(tester.widget<TextPage>(find.byType(TextPage)).workId);

Future<void> _turnThePage(WidgetTester tester) async {
  await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
  await _settle(tester);
}

Future<void> _turnThePageBack(WidgetTester tester) async {
  await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
  await _settle(tester);
}

/// Leaves room for two verses on the reader's page.
Future<void> _showTwoVerses(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1280, 130);
  await _settle(tester);
}

String _pageText(WidgetTester tester) =>
    tester.widget<SelectableText>(find.byType(SelectableText)).textSpan!.toPlainText();

/// Leaves too little room for a whole work on the reader's page.
Future<void> _showLargeLetters(WidgetTester tester) async {
  await tester
      .container()
      .read(readerSettingsProvider.notifier)
      .updateSettings(_withoutMacronsOrMarks.copyWith(fontSize: 50));
  await _resize(tester, 1280);
}

/// Opens the tab with [icon] from the reader's menu.
Future<void> _openTabFromTheReaderMenu(WidgetTester tester, IconData icon) async {
  await _openTheReaderMenu(tester);
  await tester.tap(_inTheRail(icon));
  await _settle(tester);
}

/// Opens the tab with [icon] from the reader's menu and expects its [page], then goes back to the
/// reader through the library tab.
Future<void> _visitFromTheReaderMenu(WidgetTester tester, IconData icon, Type page) async {
  await _openTabFromTheReaderMenu(tester, icon);
  expect(find.byType(page), findsOneWidget);
  await _openTab(tester, Icons.auto_stories);
  expect(find.byType(TextPage), findsOneWidget);
}

/// Opens the Lewis & Short entry of the morphology on screen.
Future<void> _openTheEntry(WidgetTester tester) async {
  await tester.tap(_entryButton);
  await _settle(tester);
}

/// Opens the first entry of the first dictionary.
Future<void> _openTheFirstEntry(WidgetTester tester) async {
  await tester.tap(_firstTileIn(DictionariesPage));
  await _settle(tester);
  await tester.tap(_firstTileIn(ScrollableEntries));
  await _settle(tester);
}

/// Finds the first list tile inside [list] that a tap reaches.
Finder _firstTileIn(Type list) =>
    find.descendant(of: find.byType(list), matching: find.byType(ListTile)).hitTestable().first;

/// Searches morphology for [form], and opens the analyses that it finds.
Future<void> _searchMorphology(WidgetTester tester, String form) async {
  await tester.tap(find.byType(SearchBar));
  await _settle(tester);
  await tester.enterText(find.byType(TextField).last, form);
  await _settle(tester);
  await tester.tap(find.byType(ListTile).hitTestable());
  await _settle(tester);
}

/// Searches the concordance for [form], and opens the reader at the first hit.
Future<void> _readTheFirstHitOf(WidgetTester tester, String form) async {
  await _searchTheConcordance(tester, form);
  await _readTheFirstHit(tester);
}

/// Searches the concordance for [form].
Future<void> _searchTheConcordance(WidgetTester tester, String form) async {
  await tester.enterText(find.byType(TextField), form);
  await _settle(tester);
  await tester.tap(find.bySubtype<FilledButton>());
  await _settle(tester);
}

Finder get _nextPageButton => find.widgetWithIcon(IconButton, Icons.chevron_right);

Finder get _previousPageButton => find.widgetWithIcon(IconButton, Icons.chevron_left);

bool _canGoToTheNextPage(WidgetTester tester) =>
    tester.widget<IconButton>(_nextPageButton).onPressed != null;

Future<void> _goToTheNextPage(WidgetTester tester) async {
  await tester.tap(_nextPageButton);
  await _settle(tester);
}

Finder get _hits => find.descendant(of: find.byType(ListView), matching: find.byType(InkWell));

/// Opens the reader at the first hit on screen.
Future<void> _readTheFirstHit(WidgetTester tester) async {
  await tester.tap(_hits.first);
  await _settle(tester);
}
