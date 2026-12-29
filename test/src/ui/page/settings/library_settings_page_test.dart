import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:latin_reader/src/component/library/reading_places_api.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/settings/library_settings_api.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/component/word_frequency/lookup_frequency_api.dart';
import 'package:latin_reader/src/core/bundled_fonts.dart';
import 'package:latin_reader/src/core/font_previews.dart';
import 'package:latin_reader/src/core/fonts_for_macronized_latin.dart';
import 'package:latin_reader/src/ui/page/settings/library_settings_page.dart';
import 'package:material_ui/material_ui.dart';

class _InMemoryLibrary(
  final LibrarySettings _initial,
) extends LibrarySettingsNotifier {
  //
  @override
  Future<LibrarySettings> build() async => _initial;

  @override
  Future<void> updateSettings(LibrarySettings newSettings) async {
    state = AsyncData(newSettings);
  }

  //
}

class _InMemoryReader(
  final ReaderSettings _initial,
) extends ReaderSettingsNotifier {
  //
  @override
  Future<ReaderSettings> build() async => _initial;

  @override
  Future<void> updateSettings(ReaderSettings newSettings) async {
    state = AsyncData(newSettings);
  }

  //
}

/// A network without answers, so google_fonts asks for a font once in all the tests of this file.
class _SilentNetwork() extends HttpOverrides {
  //
  final _requestedUrls = <String>{};

  Set<String> get requestedUrls => {..._requestedUrls};

  @override
  HttpClient createHttpClient(SecurityContext? context) => _SilentHttpClient(_requestedUrls);

  //
}

class _SilentHttpClient(
  final Set<String> _requestedUrls,
) extends Fake implements HttpClient {
  //
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) {
    _requestedUrls.add('$url');
    return Completer<HttpClientRequest>().future;
  }

  //
}

// Set explicitly so the tests don't depend on the defaults

const _lastVisitAsTheMainPlace = LibrarySettings(
  view: LibraryView.works,
  mainReadingPlace: ReadingPlace.lastVisit,
);

const _marking = ReaderSettings(
  showMacrons: true,
  showIctus: true,
  fontFamily: null,
  fontSize: 20.0,
  lineHeight: 1.5,
  letterSpacing: 0.0,
  wordSpacing: 0.0,
  markCommonWords: false,
  commonWordsPercent: 25,
  markUncommonWords: true,
  uncommonWordsPercent: 5,
  frequencyScope: .work,
  semivowelOrthographyChoice: .manual,
  uvLowercase: SemivowelForm.vocalicConsonantal,
  uvCapitals: null,
  ijLowercase: SemivowelForm.vocalicConsonantal,
  ijCapitals: null,
);

// keep ProviderScope directly inside pumpWidget for riverpod_lint
Future<ProviderContainer> _pumpPage(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        librarySettingsProvider.overrideWith(() => _InMemoryLibrary(_lastVisitAsTheMainPlace)),
        readerSettingsProvider.overrideWith(() => _InMemoryReader(_marking)),
      ],
      child: const MaterialApp(home: LibrarySettingsPage()),
    ),
  );
  await tester.pumpAndSettle();
  return tester.container();
}

const List<FontWeight> _weightsOnTheReadersPage = [FontWeight.w400, FontWeight.w500];

/// Loads the bundled fonts and previews ahead of the tests, because one that loads after a test's
/// last frame fails it.
Future<void> _loadBundledFontsAndPreviews() async {
  await GoogleFontsLite.pendingFonts(
    bundledFonts
        .expand(
          (font) => _weightsOnTheReadersPage.map(
            (weight) => GoogleFontsLite.getFont(font.family, fontWeight: weight),
          ),
        )
        .toList(),
  );
  await Future.wait(fontsForMacronizedLatin.map(loadFontPreview));
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  // tap() hits the laid-out position, and the scroll is only laid out on the next frame
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _drag(WidgetTester tester, Finder finder, Offset offset) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.drag(finder, offset);
  await tester.pumpAndSettle();
}

void main() {
  group('Reading Places', () {
    testWidgets('choosing the reading progress selects it and saves only that', (tester) async {
      final container = await _pumpPage(tester);
      final progressChip = find.byKey(const ValueKey(ReadingPlace.progress));

      await _tap(tester, progressChip);

      expect(tester.widget<ChoiceChip>(progressChip).selected, isTrue);
      expect(
        container.read(librarySettingsProvider).value,
        _lastVisitAsTheMainPlace.copyWith(mainReadingPlace: ReadingPlace.progress),
      );
    });
  });

  group('Diacritics', () {
    testWidgets('hiding the ictus saves only that', (tester) async {
      final container = await _pumpPage(tester);

      await _tap(tester, find.byKey(LibrarySettingsPage.ictusToggleKey));

      expect(
        container.read(readerSettingsProvider).value,
        _marking.copyWith(showIctus: false),
      );
    });
  });

  group('Typography', () {
    testWidgets('dragging word spacing to its maximum saves only that', (tester) async {
      final container = await _pumpPage(tester);
      final slider = find.descendant(
        of: find.byKey(LibrarySettingsPage.wordSpaceSliderRowKey),
        matching: find.byType(Slider),
      );

      await _drag(tester, slider, const Offset(1000, 0));

      expect(
        container.read(readerSettingsProvider).value,
        _marking.copyWith(wordSpacing: 10.0),
      );
    });

    group('Font Family', () {
      final network = _SilentNetwork();
      final results = find.descendant(
        of: find.byType(CustomScrollView),
        matching: find.byType(Scrollable),
      );

      setUpAll(() async {
        await _loadBundledFontsAndPreviews();
        HttpOverrides.global = network;
        // google_fonts looks for a font in the app's folder before it asks the network
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => null,
        );
      });

      Future<ProviderContainer> openPicker(WidgetTester tester) async {
        final container = await _pumpPage(tester);
        await _tap(tester, find.byType(SearchAnchor));
        return container;
      }

      Future<void> search(WidgetTester tester, String text) async {
        await tester.enterText(find.byType(SearchBar), text);
        await tester.pumpAndSettle();
      }

      testWidgets('a search downloads no font', (tester) async {
        await openPicker(tester);
        final requestedBefore = network.requestedUrls;

        await search(tester, 'mono');
        await tester.scrollUntilVisible(find.text('Xanh Mono'), 1000, scrollable: results);
        await tester.pumpAndSettle();

        expect(network.requestedUrls, requestedBefore);
      });

      testWidgets('a longer search starts at its first result', (tester) async {
        final firstMatch = find.text('AR One Sans');
        await openPicker(tester);
        await search(tester, 'san');
        await tester.drag(results, const Offset(0, -4000));
        await tester.pumpAndSettle();
        expect(firstMatch, findsNothing);

        await search(tester, 'sans');

        expect(firstMatch, findsOneWidget);
      });

      testWidgets('the pick of a recommended font saves only that, with no download', (
        tester,
      ) async {
        final container = await openPicker(tester);
        final requestedBefore = network.requestedUrls;

        await _tap(tester, find.text('Lora'));

        expect(
          container.read(readerSettingsProvider).value,
          _marking.copyWith(fontFamily: 'Lora'),
        );
        expect(network.requestedUrls, requestedBefore);
      });

      testWidgets("the pick of a font outside the bundle downloads the page's two weights alone", (
        tester,
      ) async {
        const fontOutsideTheBundle = 'Cormorant Garamond';
        final container = await openPicker(tester);
        final requestedBefore = network.requestedUrls;
        await search(tester, 'garamond');

        await _tap(tester, find.text(fontOutsideTheBundle));

        expect(
          container.read(readerSettingsProvider).value,
          _marking.copyWith(fontFamily: fontOutsideTheBundle),
        );
        expect(
          network.requestedUrls.difference(requestedBefore),
          GoogleFontsLite.fontsMap[fontOutsideTheBundle]!.entries
              .where(
                (file) =>
                    file.key.fontStyle == FontStyle.normal &&
                    _weightsOnTheReadersPage.contains(file.key.fontWeight),
              )
              .map((file) => file.value.url)
              .toSet(),
        );
      });
    });
  });

  group('Word Frequency', () {
    testWidgets('marking common words saves only that', (tester) async {
      final container = await _pumpPage(tester);

      await _tap(tester, find.byKey(LibrarySettingsPage.commonWordsToggleKey));

      expect(
        container.read(readerSettingsProvider).value,
        _marking.copyWith(markCommonWords: true),
      );
    });

    testWidgets('choosing the author saves only the scope', (tester) async {
      final container = await _pumpPage(tester);

      await _tap(tester, find.byKey(const ValueKey(FrequencyScope.author)));

      expect(
        container.read(readerSettingsProvider).value,
        _marking.copyWith(frequencyScope: .author),
      );
    });
  });
}
