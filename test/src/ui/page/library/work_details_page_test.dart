import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:latin_reader/src/component/library/reading_places_api.dart';
import 'package:latin_reader/src/component/settings/library_settings_api.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/settings.dart';
import 'package:latin_reader/src/ui/page/library/work_details_page.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/library_fixture.dart';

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

/// Stands in for the reader behind a button.
class const _OpenedReader(
  final Map<String, String> parameters,
) extends StatelessWidget {
  //
  @override
  Widget build(context) => Scaffold(appBar: AppBar());
  //
}

// Set explicitly so the tests don't depend on the defaults

const _lastVisitAsTheMainPlace = LibrarySettings(
  view: LibraryView.works,
  mainReadingPlace: ReadingPlace.lastVisit,
);

const _progressAsTheMainPlace = LibrarySettings(
  view: LibraryView.works,
  mainReadingPlace: ReadingPlace.progress,
);

final int _lastIndex = lastTokenOf('88.8') + 1;

/// Shows the page of [fables], a work with [savedPlaces], opened by the id [idOfAnyEdition].
Future<void> _pumpPage(
  WidgetTester tester,
  AppDb db, {
  required ReadingPlaces? savedPlaces,
  LibrarySettings settings = _lastVisitAsTheMainPlace,
  String idOfAnyEdition = fables,
  String permanentId = fables,
}) async {
  final router = GoRouter(
    initialLocation: '/library/works/$idOfAnyEdition',
    routes: [
      GoRoute(
        path: '/library/works/:workId',
        builder: (_, state) => WorkDetailsPage(state.pathParameters['workId']!),
      ),
      GoRoute(
        path: '/library/reader/:workId',
        builder: (_, state) => _OpenedReader(state.uri.queryParameters),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dbProvider.overrideWith((_) => db),
        settingsRepositoryProvider.overrideWithValue(_InMemorySettings()),
        librarySettingsProvider.overrideWithBuild((_, _) async => settings),
        readingPlacesProvider(permanentId).overrideWithBuild((_, _) async => savedPlaces),
      ],
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}

Finder get _toAuthorButton => find.byType(TextButton);

Finder get _readButton => find.byType(FilledButton).hitTestable();

Finder get _forgetButtons => find.byIcon(Icons.close);

Finder _placeButton(String reference) => find.textContaining(reference);

Finder _forgetButtonAt(String reference) => find.descendant(
  of: find.ancestor(of: _placeButton(reference), matching: find.byType(Row)).first,
  matching: _forgetButtons,
);

Finder _shapeOf(String reference) => find.descendant(
  of: find.ancestor(of: _placeButton(reference), matching: find.byType(Stack)).first,
  matching: find.byWidgetPredicate(
    (widget) => widget is DecoratedBox && widget.decoration is ShapeDecoration,
  ),
);

Finder get _shapeOfTheReadButton =>
    find.descendant(of: _readButton, matching: find.byType(Material));

/// Whether the button at [reference] has a fill of its own.
bool _isSolid(WidgetTester tester, String reference) =>
    (tester.widget<DecoratedBox>(_shapeOf(reference)).decoration as ShapeDecoration).color != null;

double _topOfButton(WidgetTester tester, String reference) =>
    tester.getTopLeft(_placeButton(reference)).dy;

Finder _inTheDialog(Type button) =>
    find.descendant(of: find.byType(AlertDialog), matching: find.byType(button));

/// Returns the token that starts the reader's page behind [button], and comes back.
Future<int> _tokenOpenedBy(WidgetTester tester, Finder button) async {
  await _tap(tester, button);
  final parameters = tester.widget<_OpenedReader>(find.byType(_OpenedReader)).parameters;
  await tester.pageBack();
  await tester.pumpAndSettle();
  expect(parameters['saves-reading-places'], 'true');
  return int.parse(parameters['starting-point'] ?? '0');
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

const _phone = Size(360, 800);

const _wideWindow = Size(1200, 800);

Future<void> _resizeTo(WidgetTester tester, Size size) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpAndSettle();
}

/// Gives the labels about their width in Roboto, half of theirs in the font of the tests.
void _narrowTheText(WidgetTester tester) {
  tester.platformDispatcher.textScaleFactorTestValue = 0.5;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

Finder get _cover => find.byType(PseudoCover);

Future<void> _changePlaces(WidgetTester tester, ReadingPlaces? places) async {
  await tester.container().read(readingPlacesProvider(fables).notifier).updatePlaces(places);
  await tester.pumpAndSettle();
}

ReadingPlaces? _places(WidgetTester tester) =>
    tester.container().read(readingPlacesProvider(fables)).requireValue;

void main() {
  final from84v1 = (first: firstTokenOf('84.1'), last: lastTokenOf('84.7'));
  final readTo84v1 = ReadingPlaces(lastVisitedPageStart: from84v1.first, progress: from84v1);
  final thenAt85v1 = ReadingPlaces(
    lastVisitedPageStart: firstTokenOf('85.1'),
    progress: from84v1,
  );
  late AppDb db;

  setUp(() async {
    db = await poems84To88();
  });

  group("a work's page", () {
    testWidgets('has one button before any visit, to the start of the text', (tester) async {
      await _pumpPage(tester, db, savedPlaces: null);

      expect(_forgetButtons, findsNothing);
      expect(await _tokenOpenedBy(tester, _readButton), 0);
    });

    testWidgets('has one button for two places at the same word', (tester) async {
      await _pumpPage(tester, db, savedPlaces: readTo84v1);

      expect(_readButton, findsNothing);
      expect(_forgetButtons, findsOneWidget);
      expect(await _tokenOpenedBy(tester, _placeButton('84.1')), from84v1.first);
    });

    testWidgets('has two buttons for two places, each to its own word inside a verse', (
      tester,
    ) async {
      final in84v1 = lastTokenOf('84.1');
      final in85v1 = lastTokenOf('85.1');
      await _pumpPage(
        tester,
        db,
        savedPlaces: ReadingPlaces(
          lastVisitedPageStart: in85v1,
          progress: (first: in84v1, last: from84v1.last),
        ),
      );

      expect(_forgetButtons, findsNWidgets(2));
      expect(await _tokenOpenedBy(tester, _placeButton('85.1')), in85v1);
      expect(await _tokenOpenedBy(tester, _placeButton('84.1')), in84v1);
    });

    testWidgets('has the places of an earlier edition', (tester) async {
      await recordTheEditionsOfFables(db);

      await _pumpPage(tester, db, savedPlaces: thenAt85v1, permanentId: earlierFables);

      expect(await _tokenOpenedBy(tester, _placeButton('85.1')), firstTokenOf('85.1'));
      await _tap(tester, _forgetButtonAt('85.1'));
      await _tap(tester, _inTheDialog(FilledButton));
      expect(
        tester.container().read(readingPlacesProvider(earlierFables)).requireValue,
        readTo84v1,
      );
    });

    testWidgets('has the installed edition after an opening by the id of an earlier one', (
      tester,
    ) async {
      await recordTheEditionsOfFables(db);

      await _pumpPage(
        tester,
        db,
        savedPlaces: thenAt85v1,
        idOfAnyEdition: earlierFables,
        permanentId: earlierFables,
      );

      expect(await _tokenOpenedBy(tester, _placeButton('85.1')), firstTokenOf('85.1'));
    });

    testWidgets('has the last visit first, in a solid button', (tester) async {
      await _pumpPage(tester, db, savedPlaces: thenAt85v1);

      expect(_isSolid(tester, '85.1'), isTrue);
      expect(_isSolid(tester, '84.1'), isFalse);
      expect(_topOfButton(tester, '85.1'), lessThan(_topOfButton(tester, '84.1')));
    });

    testWidgets('has the progress first, in a solid button, with it as the main place', (
      tester,
    ) async {
      await _pumpPage(tester, db, savedPlaces: thenAt85v1, settings: _progressAsTheMainPlace);

      expect(_isSolid(tester, '84.1'), isTrue);
      expect(_isSolid(tester, '85.1'), isFalse);
      expect(_topOfButton(tester, '84.1'), lessThan(_topOfButton(tester, '85.1')));
    });

    testWidgets("has two buttons for a last visit inside the progress's page", (tester) async {
      await _pumpPage(
        tester,
        db,
        savedPlaces: ReadingPlaces(
          lastVisitedPageStart: firstTokenOf('84.6'),
          progress: from84v1,
        ),
      );

      expect(_forgetButtonAt('84.6'), findsOneWidget);
      expect(_forgetButtonAt('84.1'), findsOneWidget);
    });

    testWidgets('has one button for a progress at the last verse and a last visit past it', (
      tester,
    ) async {
      await _pumpPage(
        tester,
        db,
        savedPlaces: ReadingPlaces(
          lastVisitedPageStart: _lastIndex,
          progress: (first: firstTokenOf('88.8'), last: lastTokenOf('88.8')),
        ),
      );

      expect(_forgetButtons, findsOneWidget);
    });

    testWidgets('has no button for a progress past the end of the text', (tester) async {
      await _pumpPage(
        tester,
        db,
        savedPlaces: ReadingPlaces(
          lastVisitedPageStart: firstTokenOf('84.6'),
          progress: (first: firstTokenOf('88.1'), last: _lastIndex + 5),
        ),
      );

      expect(_forgetButtons, findsOneWidget);
      expect(_placeButton('84.6'), findsOneWidget);
    });

    testWidgets('opens a last visit past the end of the text at its last verse', (tester) async {
      await _pumpPage(tester, db, savedPlaces: ReadingPlaces.firstVisit(_lastIndex + 5));

      expect(await _tokenOpenedBy(tester, _placeButton('88.8')), firstTokenOf('88.8'));
    });

    testWidgets('opens a last visit at the last token of the text at its last verse', (
      tester,
    ) async {
      await _pumpPage(tester, db, savedPlaces: ReadingPlaces.firstVisit(_lastIndex));

      expect(await _tokenOpenedBy(tester, _placeButton('88.8')), firstTokenOf('88.8'));
    });
  });

  group("beside the cover of a work's page,", () {
    testWidgets("the button to the author stands level with the author's name, in every state", (
      tester,
    ) async {
      _narrowTheText(tester);
      await _pumpPage(tester, db, savedPlaces: null);

      await Future.forEach([_phone, _wideWindow], (size) async {
        await _resizeTo(tester, size);
        final author = find.descendant(of: _cover, matching: find.text('Phaedrus'));
        await Future.forEach([null, readTo84v1, thenAt85v1], (places) async {
          await _changePlaces(tester, places);

          expect(tester.getCenter(_toAuthorButton).dy, tester.getCenter(author).dy);
        });
      });
    });

    testWidgets('the number of words is a footnote, under it', (tester) async {
      await _pumpPage(tester, db, savedPlaces: null);
      final words = tester.widget<BookThingy>(find.byType(BookThingy)).numberOfWords;

      final footnote = tester.getRect(find.textContaining('$words'));
      expect(footnote.top, greaterThan(tester.getRect(_cover).bottom));
    });

    testWidgets('the last button to the reader ends level with it', (tester) async {
      _narrowTheText(tester);
      await _pumpPage(tester, db, savedPlaces: null);
      void expectBesideTheCover(Finder lastButton) {
        final cover = tester.getRect(_cover);
        final shape = tester.getRect(lastButton);
        expect(shape.left, greaterThan(cover.right));
        expect(shape.bottom, cover.bottom);
      }

      await Future.forEach([_phone, _wideWindow], (size) async {
        await _resizeTo(tester, size);
        await _changePlaces(tester, null);
        expectBesideTheCover(_shapeOfTheReadButton);
        await _changePlaces(tester, readTo84v1);
        expectBesideTheCover(_shapeOf('84.1'));
        await _changePlaces(tester, thenAt85v1);
        expectBesideTheCover(_shapeOf('84.1'));
      });
    });
  });

  testWidgets('a label too long for a phone shrinks, and stays in one line', (tester) async {
    _narrowTheText(tester);
    await _pumpPage(tester, db, savedPlaces: thenAt85v1);
    await _resizeTo(tester, _wideWindow);
    final heightOfOneLine = tester.getSize(_placeButton('84.1')).height;

    await _resizeTo(tester, _phone);

    expect(tester.getSize(_placeButton('84.1')).height, lessThan(heightOfOneLine));
  });

  testWidgets("a work's page has room for a finger on each button, on a phone too", (tester) async {
    _narrowTheText(tester);
    final semantics = tester.ensureSemantics();
    await _pumpPage(tester, db, savedPlaces: null);

    await Future.forEach([null, readTo84v1, thenAt85v1], (places) async {
      await _changePlaces(tester, places);
      await Future.forEach(const [Size(320, 800), _phone, _wideWindow], (size) async {
        await _resizeTo(tester, size);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      });
    });
    semantics.dispose();
  });

  group('the ✕ of', () {
    testWidgets('the last visit leaves the progress as the only place', (tester) async {
      await _pumpPage(tester, db, savedPlaces: thenAt85v1);

      await _tap(tester, _forgetButtonAt('85.1'));
      await _tap(tester, _inTheDialog(FilledButton));

      expect(_forgetButtons, findsOneWidget);
      expect(_placeButton('84.1'), findsOneWidget);
      expect(_places(tester), readTo84v1);
    });

    testWidgets('the progress leaves the last visit as the only place', (tester) async {
      await _pumpPage(tester, db, savedPlaces: thenAt85v1);

      await _tap(tester, _forgetButtonAt('84.1'));
      await _tap(tester, _inTheDialog(FilledButton));

      expect(_forgetButtons, findsOneWidget);
      expect(_placeButton('85.1'), findsOneWidget);
      expect(_places(tester), ReadingPlaces.firstVisit(firstTokenOf('85.1')));
    });

    testWidgets('the only place leaves the button to the start of the text', (tester) async {
      await _pumpPage(tester, db, savedPlaces: readTo84v1);

      await _tap(tester, _forgetButtonAt('84.1'));
      await _tap(tester, _inTheDialog(FilledButton));

      expect(_forgetButtons, findsNothing);
      expect(_readButton, findsOneWidget);
      expect(_places(tester), isNull);
    });

    testWidgets('one of two places changes nothing after a cancel', (tester) async {
      await _pumpPage(tester, db, savedPlaces: thenAt85v1);

      await Future.forEach(['85.1', '84.1'], (reference) async {
        await _tap(tester, _forgetButtonAt(reference));
        await _tap(tester, _inTheDialog(TextButton));

        expect(find.byType(AlertDialog), findsNothing);
        expect(_forgetButtons, findsNWidgets(2));
        expect(_places(tester), thenAt85v1);
      });
    });

    testWidgets('the only place changes nothing after a cancel', (tester) async {
      await _pumpPage(tester, db, savedPlaces: readTo84v1);

      await _tap(tester, _forgetButtonAt('84.1'));
      await _tap(tester, _inTheDialog(TextButton));

      expect(find.byType(AlertDialog), findsNothing);
      expect(_forgetButtons, findsOneWidget);
      expect(_places(tester), readTo84v1);
    });
  });
}
