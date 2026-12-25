import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/ui/widget/show_loading.dart';
import 'package:material_ui/material_ui.dart';

double _indicatorOpacity(WidgetTester tester) => tester
    .widget<FadeTransition>(
      find.descendant(of: find.byType(AnimatedOpacity), matching: find.byType(FadeTransition)),
    )
    .opacity
    .value;

void main() {
  group('showLoading', () {
    testWidgets('fades the indicator in after the delay, and not before', (tester) async {
      await tester.pumpWidget(MaterialApp(home: showLoading()));
      await tester.pump(loadingIndicatorEntrance.delay - const Duration(milliseconds: 1));
      expect(_indicatorOpacity(tester), 0);

      await tester.pump(const Duration(milliseconds: 1)); // end the delay and start the fade
      await tester.pump(loadingIndicatorEntrance.fade ~/ 2);
      expect(_indicatorOpacity(tester), allOf(greaterThan(0), lessThan(1)));

      await tester.pump(loadingIndicatorEntrance.fade ~/ 2);
      expect(_indicatorOpacity(tester), 1);
    });

    testWidgets('the end of the delay moves nothing below it in a list', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: ListView(children: [showLoading(), const Divider()])),
      );
      final belowDuringTheDelay = tester.getTopLeft(find.byType(Divider));

      await tester.pump(loadingIndicatorEntrance.delay);
      await tester.pump(loadingIndicatorEntrance.fade);

      expect(tester.getTopLeft(find.byType(Divider)), belowDuringTheDelay);
    });
  });
}
