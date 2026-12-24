import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/ui/app.dart';
import 'package:latin_reader/src/ui/router/config.dart';
import 'package:latin_reader/src/ui/widget/custom_adaptive_scaffold.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_navigation_fixture.dart';

const _bottom = Size(500, 500);
const _compact = Size(720, 500);
const _extended = Size(960, 500);
final _windows = TargetPlatformVariant.only(TargetPlatform.windows);

/// The app's theme with every letter on whole pixels,
/// because Windows and Linux blend a partly covered pixel into different colors.
ThemeData _themeWithoutLetterSpacing() {
  final theme = appTheme(null, Brightness.dark);
  final textTheme = theme.textTheme;
  return theme.copyWith(
    textTheme: textTheme.copyWith(
      bodyMedium: textTheme.bodyMedium!.copyWith(letterSpacing: 0),
      labelMedium: textTheme.labelMedium!.copyWith(letterSpacing: 0),
    ),
  );
}

Future<void> _selectWithoutPointerInput(WidgetTester tester, String branchId) async {
  final scaffold = tester.widget<CustomAdaptiveScaffold>(find.byType(CustomAdaptiveScaffold));
  scaffold.onSelectedIndexChange!(mainBranches.indexWhere((branch) => branch.id == branchId));
  await tester.pumpAndSettle();
}

void _capture(String name, Size window, {required String hovered}) {
  testWidgets('the $name layout with a hovered and a selected destination', (tester) async {
    await openNavigation(tester, window, theme: _themeWithoutLetterSpacing());
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: tester.getCenter(find.byKey(pageContent)));
    await mouse.moveTo(tester.getCenter(find.byWidget(destinationFor(hovered).icon)));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    // After the hover, because the hover's own repaint would hide an outdated indicator
    await _selectWithoutPointerInput(tester, wordFrequencyId);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/adaptive_navigation/$name.png'),
    );
    await mouse.removePointer();
    await tester.pumpAndSettle();
  }, variant: _windows);
}

void main() {
  group('adaptive navigation', () {
    _capture('bottom', _bottom, hovered: dictionariesId);
    _capture('compact', _compact, hovered: morphAnalysisId);
    _capture('extended', _extended, hovered: morphAnalysisId);
  });
}
