import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/ui/router/config.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_navigation_fixture.dart';

enum _Layout(
  final double width, {
  required final double left,
  required final double bottomInset,
}) {
  bottom(500, left: 0, bottomInset: 80),
  compact(720, left: 88, bottomInset: 0),
  extended(960, left: 208, bottomInset: 0),
  ;

  Size get window => Size(width, 500);

  Rect bodyIn(Size size) => Rect.fromLTRB(left, 0, size.width, size.height - bottomInset);
}

/// Records the area of each clipped ink effect, such as a hover highlight.
class _InkAreaRecorder() extends TestRecordingCanvas {
  //
  final List<Rect> areas = [];
  Offset _inkOrigin = Offset.zero;

  @override
  void translate(double dx, double dy) => _inkOrigin = Offset(dx, dy);

  @override
  void clipPath(Path path, {bool doAntiAlias = true}) =>
      areas.add(path.getBounds().shift(_inkOrigin));
  //
}

Finder get _rail => find.byType(NavigationRail);

Finder get _bar => find.byType(NavigationBar);

Finder get _railLabels => find.descendant(of: _rail, matching: find.byType(Text)).hitTestable();

Finder get _tooltipMessage => find.descendant(
  of: find.byType(CustomSingleChildLayout),
  matching: find.byType(Text),
);

Finder get _selectedDestination => find.byWidgetPredicate(
  (widget) => widget is Semantics && (widget.properties.selected ?? false),
  description: 'the selected destination',
);

Finder get _activeIndicator => find.byWidgetPredicate(
  (widget) => widget is NavigationIndicator && widget.animation.value > 0,
  description: 'the active navigation indicator',
);

Finder _destinationIcon(String branchId) => find.byWidget(destinationFor(branchId).icon);

void _expectSelection(String branchId) {
  expect(_selectedDestination, findsOneWidget);
  expect(
    find.descendant(of: _selectedDestination, matching: _destinationIcon(branchId)),
    findsOneWidget,
  );
}

Rect _indicatorArea(WidgetTester tester, _Layout layout, String branchId) => Rect.fromCenter(
  center: tester.getCenter(_destinationIcon(branchId)),
  width: layout == _Layout.bottom ? 64 : 56,
  height: 32,
);

List<Rect> _inkAreas(WidgetTester tester, Finder navigation) {
  final recorder = _InkAreaRecorder();
  final context = TestRecordingPaintingContext(recorder);
  tester.renderObject(navigation).paint(context, tester.getTopLeft(navigation));
  context.dispose();
  return recorder.areas;
}

void _expectIndicator(WidgetTester tester, _Layout layout, String branchId) {
  expect(_activeIndicator, findsOneWidget);
  final indicator = tester.widget<NavigationIndicator>(_activeIndicator);
  expect(indicator.animation.value, 1);
  expect(indicator.color?.a, isNot(0));
  expect(tester.getRect(_activeIndicator), _indicatorArea(tester, layout, branchId));
}

void _expectNavigation(_Layout layout) {
  expect(_bar, layout == _Layout.bottom ? findsOneWidget : findsNothing);
  expect(_rail, layout == _Layout.bottom ? findsNothing : findsOneWidget);
}

void _expectLayout(WidgetTester tester, _Layout layout, Size size) {
  _expectNavigation(layout);
  expect(tester.getRect(find.byKey(pageContent)), layout.bodyIn(size));
  if (layout == _Layout.bottom) {
    expect(tester.getRect(_bar), Rect.fromLTWH(0, size.height - 80, size.width, 80));
    expect(
      tester.widget<NavigationBar>(_bar).labelBehavior,
      NavigationDestinationLabelBehavior.onlyShowSelected,
    );
  } else {
    expect(tester.getRect(_rail), Rect.fromLTRB(8, 8, layout.left - 8, size.height - 8));
    expect(_railLabels, layout == _Layout.extended ? findsNWidgets(5) : findsNothing);
  }
}

void _breakpoint(_Layout layout, List<double> widths) {
  testWidgets('uses the ${layout.name} layout at $widths logical pixels', (tester) async {
    const pixelRatio = 2.0;
    await openNavigation(tester, layout.window, pixelRatio: pixelRatio);

    await Future.forEach(widths, (width) async {
      final window = Size(width, 500);
      tester.view.physicalSize = window * pixelRatio;
      await tester.pumpAndSettle();
      _expectLayout(tester, layout, window);
    });
  });
}

void _firstFrame(_Layout layout) {
  testWidgets('the first frame has the final ${layout.name} layout', (tester) async {
    await openNavigation(tester, layout.window);
    _expectLayout(tester, layout, layout.window);
  });
}

void _transition(_Layout from, _Layout to) {
  testWidgets('${from.name} to ${to.name}', (tester) async {
    final selections = await openNavigation(tester, from.window);
    await tester.tap(_destinationIcon(dictionariesId));
    await tester.pumpAndSettle();
    _expectSelection(dictionariesId);
    _expectIndicator(tester, from, dictionariesId);

    tester.view.physicalSize = to.window;
    await tester.pump();
    _expectNavigation(to);
    expect(_railLabels, findsNothing);
    final start = from.bodyIn(to.window);
    final end = to.bodyIn(to.window);
    expect(tester.getRect(find.byKey(pageContent)), start);
    if (to == _Layout.bottom) {
      expect(tester.getTopLeft(_bar).dy, to.window.height);
    }

    await Future.forEach<double>([0.25, 0.5, 0.75], (progress) async {
      await tester.pump(const Duration(milliseconds: 250));
      final body = tester.getRect(find.byKey(pageContent));
      expect(body, Rect.lerp(start, end, progress), reason: 'at ${progress * 100}%');
      _expectSelection(dictionariesId);
      if (to == _Layout.extended && progress == 0.75) {
        expect(_railLabels, findsNWidgets(5));
      }
      if (to == _Layout.bottom) {
        expect(tester.getTopLeft(_bar).dy, body.bottom);
      }
    });

    await tester.pump(const Duration(milliseconds: 250));
    _expectLayout(tester, to, to.window);
    _expectSelection(dictionariesId);
    _expectIndicator(tester, to, dictionariesId);
    expect(selections, [dictionariesId]);
  });
}

void _hover(_Layout layout) {
  testWidgets(
    'the ${layout.name} hover highlight has the area of an indicator',
    (tester) async {
      await openNavigation(tester, layout.window);
      final navigation = layout == _Layout.bottom ? _bar : _rail;
      final areasBeforeTheHover = _inkAreas(tester, navigation);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: tester.getCenter(find.byKey(pageContent)));
      await mouse.moveTo(tester.getCenter(_destinationIcon(morphAnalysisId)));
      await tester.pumpAndSettle();
      expect(
        _inkAreas(tester, navigation).where((area) => !areasBeforeTheHover.contains(area)),
        [rectMoreOrLessEquals(_indicatorArea(tester, layout, morphAnalysisId))],
      );

      await mouse.removePointer();
      await tester.pumpAndSettle();
    },
    variant: TargetPlatformVariant.desktop(),
  );
}

void main() {
  group('breakpoints', () {
    _breakpoint(_Layout.bottom, [390, 599.5]);
    _breakpoint(_Layout.compact, [600, 839.5]);
    _breakpoint(_Layout.extended, [840, 1199.5, 1200, 1599.5, 1600]);
  });

  group('opening', () => _Layout.values.forEach(_firstFrame));

  group('hovering', () => _Layout.values.forEach(_hover));

  group('resizing', () {
    _transition(_Layout.bottom, _Layout.compact);
    _transition(_Layout.bottom, _Layout.extended);
    _transition(_Layout.compact, _Layout.bottom);
    _transition(_Layout.compact, _Layout.extended);
    _transition(_Layout.extended, _Layout.bottom);
    _transition(_Layout.extended, _Layout.compact);

    testWidgets("starts a second transition from the bar's real height after a passing inset", (
      tester,
    ) async {
      await openNavigation(tester, _Layout.compact.window);
      tester.view.physicalSize = _Layout.bottom.window;
      await tester.pumpAndSettle();
      tester.view.padding = const FakeViewPadding(bottom: 20);
      await tester.pump();
      tester.view.padding = FakeViewPadding.zero;
      await tester.pump();

      tester.view.physicalSize = _Layout.compact.window;
      await tester.pump();

      expect(
        tester.getRect(find.byKey(pageContent)),
        _Layout.bottom.bodyIn(_Layout.compact.window),
      );
    });

    testWidgets('switches once per tap after interrupted transitions in both directions', (
      tester,
    ) async {
      final selections = await openNavigation(tester, _Layout.bottom.window);
      await tester.tap(_destinationIcon(wordFrequencyId));
      await tester.pump();

      await Future.forEach<double>([600, 599, 600, 840, 839, 840, 500, 960], (width) async {
        tester.view.physicalSize = Size(width, 500);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 150));
        _expectSelection(wordFrequencyId);
        expect(_destinationIcon(wordFrequencyId), findsOneWidget);
      });

      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(tester.binding.hasScheduledFrame, isFalse);
      _expectLayout(tester, _Layout.extended, _Layout.extended.window);
      await tester.tap(_destinationIcon(morphAnalysisId));
      await tester.pumpAndSettle();
      expect(selections, [wordFrequencyId, morphAnalysisId]);
      _expectSelection(morphAnalysisId);
    });
  });

  testWidgets('the bottom bar makes room for a label only under the new selection', (tester) async {
    final selections = await openNavigation(tester, _Layout.bottom.window);
    final library = _destinationIcon(libraryId);
    final dictionaries = _destinationIcon(dictionariesId);
    final selectedY = tester.getCenter(library).dy;
    final unselectedY = tester.getCenter(dictionaries).dy;
    expect(selectedY, lessThan(unselectedY));

    await tester.tap(dictionaries);
    await tester.pumpAndSettle();
    expect(selections, [dictionariesId]);
    _expectSelection(dictionariesId);
    expect(tester.getCenter(library).dy, unselectedY);
    expect(tester.getCenter(dictionaries).dy, lessThan(unselectedY));
  });

  testWidgets('leaves the rail labels their full width and counts each inset once', (tester) async {
    await openNavigation(
      tester,
      const Size(960, 500),
      padding: const FakeViewPadding(left: 30, top: 10, right: 12, bottom: 20),
    );
    expect(tester.getRect(find.byKey(pageContent)), const Rect.fromLTRB(238, 10, 948, 480));
    expect(tester.getSize(_rail).width, 222);
    expect(_railLabels, findsNWidgets(5));

    tester.view.physicalSize = const Size(560, 500);
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byKey(pageContent)), const Rect.fromLTRB(30, 10, 548, 400));
    expect(tester.getRect(_bar), const Rect.fromLTWH(0, 400, 560, 100));
  });

  testWidgets('the last destination is reachable by scrolling a short rail', (tester) async {
    final selections = await openNavigation(tester, const Size(720, 155));
    final concordance = _destinationIcon(concordanceId);
    expect(concordance.hitTestable(), findsNothing);

    await tester.drag(_rail, const Offset(0, -180));
    await tester.pumpAndSettle();
    await tester.tap(concordance.hitTestable());
    await tester.pumpAndSettle();
    expect(selections, [concordanceId]);
    _expectSelection(concordanceId);
  });

  testWidgets(
    'hover leaves the selection alone and resizing dismisses the tooltip',
    (tester) async {
      final selections = await openNavigation(tester, _Layout.bottom.window);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      final body = tester.getCenter(find.byKey(pageContent));
      await mouse.addPointer(location: body);
      await mouse.moveTo(tester.getCenter(_destinationIcon(libraryId)));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(_tooltipMessage, findsOneWidget);
      await mouse.moveTo(body);
      await tester.pumpAndSettle();
      expect(_tooltipMessage, findsNothing);

      await mouse.moveTo(tester.getCenter(_destinationIcon(dictionariesId)));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(_tooltipMessage, findsOneWidget);
      expect(tester.getBottomLeft(_tooltipMessage).dy, lessThan(tester.getTopLeft(_bar).dy));
      _expectSelection(libraryId);

      tester.view.physicalSize = _Layout.compact.window;
      await tester.pumpAndSettle();
      expect(_tooltipMessage, findsNothing);
      await mouse.moveTo(tester.getCenter(_destinationIcon(morphAnalysisId)));
      await tester.pumpAndSettle();
      _expectSelection(libraryId);

      tester.view.physicalSize = _Layout.extended.window;
      await tester.pumpAndSettle();
      await mouse.moveTo(tester.getCenter(_destinationIcon(morphAnalysisId)));
      await tester.pumpAndSettle();
      _expectSelection(libraryId);
      expect(selections, isEmpty);

      await mouse.down(tester.getCenter(_destinationIcon(morphAnalysisId)));
      await mouse.up();
      await mouse.removePointer();
      await tester.pumpAndSettle();
      expect(selections, [morphAnalysisId]);
      _expectSelection(morphAnalysisId);
    },
    variant: TargetPlatformVariant.desktop(),
  );

  testWidgets('the extended destination accepts a tap beside the icon with larger text', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final selections = await openNavigation(tester, _Layout.extended.window);
    final frequency = tester.getCenter(_destinationIcon(wordFrequencyId));

    await tester.tapAt(Offset(tester.getCenter(_rail).dx + 24, frequency.dy));
    await tester.pumpAndSettle();
    expect(selections, [wordFrequencyId]);
    _expectSelection(wordFrequencyId);
  });

  testWidgets('Tab and Enter open the next destination in the rail', (tester) async {
    final selections = await openNavigation(tester, _Layout.compact.window);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(selections, isEmpty);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(selections, [dictionariesId]);
    _expectSelection(dictionariesId);
  }, variant: TargetPlatformVariant.desktop());
}
