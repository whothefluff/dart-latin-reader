import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:latin_reader/app_config.dart';
import 'package:latin_reader/logger.dart';
import 'package:latin_reader/src/component/library/reading_places_api.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/settings/concordance_settings_api.dart';
import 'package:latin_reader/src/component/settings/dictionary_settings_api.dart';
import 'package:latin_reader/src/component/settings/frequency_filter_settings_api.dart';
import 'package:latin_reader/src/component/settings/frequency_settings_api.dart';
import 'package:latin_reader/src/component/settings/general_settings_api.dart';
import 'package:latin_reader/src/component/settings/library_settings_api.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/core/semivowel_search.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:latin_reader/src/external/provider_failure_logger.dart';
import 'package:latin_reader/src/external/settings.dart';
import 'package:latin_reader/src/ui/app.dart';
import 'package:latin_reader/src/ui/page/concordance/concordance_page.dart';
import 'package:latin_reader/src/ui/page/dictionary/dictionaries_page.dart';
import 'package:latin_reader/src/ui/page/dictionary/dictionary_entries_page.dart';
import 'package:latin_reader/src/ui/page/dictionary/dictionary_entry_page.dart';
import 'package:latin_reader/src/ui/page/library/text_page.dart';
import 'package:latin_reader/src/ui/page/library/work_details_page.dart';
import 'package:latin_reader/src/ui/page/library/works_page.dart';
import 'package:latin_reader/src/ui/page/morphology/morphological_search_page.dart';
import 'package:latin_reader/src/ui/page/word_frequency/word_frequency_page.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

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

const _markingCommonAndUncommon = ReaderSettings(
  showMacrons: true,
  showIctus: true,
  fontFamily: null,
  fontSize: 20.0,
  lineHeight: 1.5,
  letterSpacing: 0.0,
  wordSpacing: 0.0,
  markCommonWords: true,
  commonWordsPercent: 25,
  markUncommonWords: true,
  uncommonWordsPercent: 5,
  frequencyScope: .library,
  semivowelOrthographyChoice: .manual,
  uvLowercase: SemivowelForm.vocalicConsonantal,
  uvCapitals: null,
  ijLowercase: SemivowelForm.vocalicConsonantal,
  ijCapitals: null,
);

const _openingFirstSense = DictionarySettings(openFirstSense: true);

const _anyCandidateView = FrequencySettings(
  showSummary: true,
  formTapAction: .ask,
  narrowLemmaCoverage: .anyCandidate,
);

const _byLemma = FrequencyFilterSettings(
  pageSize: 50,
  ascending: false,
  groupByLemma: true,
  showMacrons: true,
);

const _pagesOf25 = ConcordanceSettings(pageSize: 25);

// Only the builds from main have one
// ignore: do_not_use_environment
const _libraryRevision = int.fromEnvironment('LIBRARY_REVISION');

// 0 for a new library
// ignore: do_not_use_environment
const _revisionOfTheEarlierRun = int.fromEnvironment('EARLIER_LIBRARY_REVISION');

// A run without an earlier revision takes a library with any mark
// ignore: do_not_use_environment
const _looksForTheEarlierRun = bool.hasEnvironment('EARLIER_LIBRARY_REVISION');

/// The longest a page may take to load, long enough for a first launch that fills the database
/// from the CSVs.
const _loadTimeout = Duration(minutes: 10);

/// The time between two frames while a page loads.
const _frameInterval = Duration(milliseconds: 100);

/// The severe log records of the running test.
final _severeLogs = <LogRecord>[];

/// Opens each tab of the app on the database that the build uses.
///
/// A test fails on any severe log record, which [ProviderFailureLogger] writes for every failed
/// provider, and on any framework or uncaught error, as every widget test does.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(AppConfig.instance.load);
  setUp(() {
    _severeLogs.clear();
    addTearDown(
      log.onRecord.where((record) => record.level >= Level.SEVERE).listen(_severeLogs.add).cancel,
    );
  });

  // In the first place, since a second launch before its end would start the same update again
  testWidgets('a build from main brings the library of the earlier one up to its own revision', (
    tester,
  ) async {
    await _launch(tester);

    final deadline = DateTime.now().add(_loadTimeout);
    while (await _revisionOfTheLibrary(tester) < _libraryRevision &&
        _severeLogs.isEmpty &&
        DateTime.now().isBefore(deadline)) {
      await tester.pump(_frameInterval);
    }

    expect(_severeLogs.map(_describe), isEmpty, reason: 'Severe log records during the update');
    expect(await _revisionOfTheLibrary(tester), _libraryRevision);
    if (_looksForTheEarlierRun) {
      expect(await _markOfTheLibrary(tester), _revisionOfTheEarlierRun);
    }
    await _markTheLibrary(tester, _libraryRevision);
  }, skip: _libraryRevision == 0);

  testWidgets('the first work opens at its first page', (tester) async {
    await _launch(tester);

    await tester.tap(_firstTileIn(WorksPage));
    await _load(tester, WorkDetailsPage);
    await tester.tap(_readButton);
    await _load(tester, TextPage);
  });

  testWidgets('the first dictionary entry survives a tab switch across layouts', (tester) async {
    await _launch(tester);

    await _openTab(tester, Icons.translate);
    await _load(tester, DictionariesPage);
    await tester.tap(_firstTileIn(DictionariesPage));
    await _load(tester, DictionaryEntriesPage);
    await tester.tap(_firstTileIn(ScrollableEntries));
    await _load(tester, DictionaryEntryPage);
    final entry = tester.widget<DictionaryEntryPage>(find.byType(DictionaryEntryPage));

    addTearDown(tester.view.resetPhysicalSize);
    await _resize(tester, 540, NavigationBar);
    await _openTab(tester, Icons.auto_stories);
    await _load(tester, WorksPage);
    await _resize(tester, 720, NavigationRail);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).extended, isFalse);
    await _openTab(tester, Icons.translate);
    await _load(tester, DictionaryEntryPage);
    final reopened = tester.widget<DictionaryEntryPage>(find.byType(DictionaryEntryPage));
    expect(reopened.dictionary, entry.dictionary);
    expect(reopened.entryKey, entry.entryKey);

    await _resize(tester, 960, NavigationRail);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).extended, isTrue);
    expect(find.byType(DictionaryEntryPage), findsOneWidget);
    await _openTab(tester, Icons.translate);
    await _load(tester, DictionariesPage);
  });

  testWidgets('the word frequency tab opens', (tester) async {
    await _launch(tester);

    await _openTab(tester, Icons.bar_chart);
    await _load(tester, WordFrequencyPage);
  });

  testWidgets('the morphology tab opens', (tester) async {
    await _launch(tester);

    await _openTab(tester, Icons.edit_note);
    await _load(tester, MorphologicalSearchPage);
  });

  testWidgets('the concordance tab opens', (tester) async {
    await _launch(tester);

    await _openTab(tester, Icons.manage_search);
    await _load(tester, ConcordancePage);
  });
}

Future<int> _revisionOfTheLibrary(WidgetTester tester) async {
  final db = await tester.container().read(dbProvider.future);
  final versions = await db.select(db.libraryVersions).getSingle();
  return versions.bundleRevision;
}

/// Returns the number in the header of the library's file, 0 in a new one.
Future<int> _markOfTheLibrary(WidgetTester tester) async {
  final db = await tester.container().read(dbProvider.future);
  final header = await db.customSelect('PRAGMA application_id').getSingle();
  return header.read<int>('application_id');
}

Future<void> _markTheLibrary(WidgetTester tester, int mark) async {
  final db = await tester.container().read(dbProvider.future);
  await db.customStatement('PRAGMA application_id = $mark');
}

/// Launches the app as `main` does, with the settings above.
Future<void> _launch(WidgetTester tester) async {
  // keep ProviderScope directly inside pumpWidget for riverpod_lint
  await tester.pumpWidget(
    ProviderScope(
      retry: neverRetry,
      overrides: [
        settingsRepositoryProvider.overrideWithValue(_InMemorySettings()),
        generalSettingsProvider.overrideWithBuild((_, _) async => _lightBaseline),
        librarySettingsProvider.overrideWithBuild((_, _) async => _listingWorks),
        readerSettingsProvider.overrideWithBuild((_, _) async => _markingCommonAndUncommon),
        dictionarySettingsProvider.overrideWithBuild((_, _) async => _openingFirstSense),
        frequencyViewSettingsProvider.overrideWithBuild((_, _) async => _anyCandidateView),
        frequencyFilterSettingsProvider.overrideWithBuild((_, _) async => _byLemma),
        concordanceSettingsProvider.overrideWithBuild((_, _) async => _pagesOf25),
      ],
      observers: const [ProviderFailureLogger()],
      child: const App(),
    ),
  );
  await _load(tester, WorksPage);
}

Future<void> _resize(WidgetTester tester, double width, Type navigation) async {
  tester.view.physicalSize = Size(width, 640) * tester.view.devicePixelRatio;
  await tester.pump();
  await _load(tester, navigation);
}

/// Taps the navigation destination with [icon].
Future<void> _openTab(WidgetTester tester, IconData icon) =>
    tester.tap(find.byIcon(icon).hitTestable());

Finder get _readButton => find.byType(FilledButton);

/// Finds the first list tile inside [list] that a tap reaches.
Finder _firstTileIn(Type list) =>
    find.descendant(of: find.byType(list), matching: find.byType(ListTile)).hitTestable().first;

/// Pumps frames until [page] has loaded or a severe record arrives, then expects no severe records.
Future<void> _load(WidgetTester tester, Type page) async {
  final deadline = DateTime.now().add(_loadTimeout);
  while (!_isLoaded(tester, page) && _severeLogs.isEmpty && DateTime.now().isBefore(deadline)) {
    await tester.pump(_frameInterval);
  }
  expect(_severeLogs.map(_describe), isEmpty, reason: 'Severe log records while loading the page');
  expect(_isLoaded(tester, page), isTrue, reason: 'The page is still loading after $_loadTimeout');
}

/// Whether [page] is shown, with no loading indicator and no frame waiting to be drawn.
bool _isLoaded(WidgetTester tester, Type page) =>
    tester.any(find.byType(page)) &&
    !tester.any(find.byType(LoadingIndicator)) &&
    !tester.binding.hasScheduledFrame;

/// Returns [record]'s message, error and stack trace.
String _describe(LogRecord record) => '${record.message}\n${record.error}\n${record.stackTrace}';
