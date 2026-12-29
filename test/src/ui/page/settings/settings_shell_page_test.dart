import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/settings/general_settings_api.dart';
import 'package:latin_reader/src/core/semivowel_search.dart';
import 'package:latin_reader/src/ui/page/settings/general_settings_page.dart';
import 'package:latin_reader/src/ui/page/settings/settings_shell_page.dart';
import 'package:material_ui/material_ui.dart';

/// Set explicitly so the test doesn't depend on the defaults
const _lightBaseline = GeneralSettings(
  themeMode: .light,
  accentColor: null,
  semivowelSearchRules: SemivowelSearchRules(iFindsJ: true, uFindsV: true),
);

void main() {
  testWidgets('the bottom bar leaves the room of the status bar to the page', (tester) async {
    const window = Size(412, 915);
    const systemBars = FakeViewPadding(top: 64, bottom: 24);
    const navigationBarHeight = 80;
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = window
      ..padding = systemBars
      ..viewPadding = systemBars;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          generalSettingsProvider.overrideWithBuild((_, _) async => _lightBaseline),
        ],
        child: const MaterialApp(home: SettingsShellPage(tab: SettingsTab.general)),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      tester.getRect(find.byType(GeneralSettingsPage)).bottom,
      window.height - systemBars.bottom - navigationBarHeight,
    );
  });
}
