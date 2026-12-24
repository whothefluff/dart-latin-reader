import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/ui/app.dart';
import 'package:latin_reader/src/ui/router/config.dart';
import 'package:latin_reader/src/ui/widget/custom_adaptive_scaffold.dart';
import 'package:latin_reader/src/ui/widget/page_scaffold.dart';
import 'package:material_ui/material_ui.dart';

const pageContent = Key('page content');

NavigationDestination destinationFor(String branchId) =>
    mainBranches.singleWhere((branch) => branch.id == branchId).navDest;

Future<List<String>> openNavigation(
  WidgetTester tester,
  Size size, {
  double pixelRatio = 1,
  ThemeData? theme,
  FakeViewPadding padding = FakeViewPadding.zero,
}) async {
  tester.view
    ..devicePixelRatio = pixelRatio
    ..physicalSize = size * pixelRatio
    ..padding = padding
    ..viewPadding = padding;
  addTearDown(tester.view.reset);

  final selections = <String>[];
  var selectedIndex = 0;
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme ?? appTheme(null, Brightness.dark),
      home: StatefulBuilder(
        builder: (context, setState) => CustomAdaptiveScaffold(
          useDrawer: false,
          selectedIndex: selectedIndex,
          destinations: mainBranches.map((branch) => branch.navDest).toList(),
          onSelectedIndexChange: (index) {
            selections.add(mainBranches[index].id);
            setState(() => selectedIndex = index);
          },
          body: (context) => SafeBodyScaffold(
            body: ColoredBox(
              key: pageContent,
              color: ColorScheme.of(context).surfaceContainerHigh,
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return selections;
}
