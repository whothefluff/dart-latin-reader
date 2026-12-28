import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/ui/widget/search_results.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the results of a search end above the on-screen keyboard', (tester) async {
    const windowHeight = 600.0;
    const keyboardHeight = 300.0;
    tester.view
      ..physicalSize = const Size(800, windowHeight)
      ..devicePixelRatio = 1
      ..viewInsets = const FakeViewPadding(bottom: keyboardHeight);
    addTearDown(tester.view.reset);
    final controller = SearchController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: SearchAnchor(
          searchController: controller,
          builder: (_, _) => const SizedBox.shrink(),
          viewBuilder: searchResultsView,
          suggestionsBuilder: (_, _) => const [],
        ),
      ),
    );

    controller.openView();
    await tester.pumpAndSettle();

    expect(
      tester.getBottomLeft(find.byType(CustomScrollView)).dy,
      windowHeight - keyboardHeight,
    );
  });
}
