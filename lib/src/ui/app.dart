import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../component/settings/general_settings_api.dart';
import '../external/route_failure_logger.dart';
import 'router/config.dart';
import 'widget/custom_adaptive_scaffold.dart';
import 'widget/page_scaffold.dart';
import 'widget/show_loading.dart';

final customAdaptiveScaffoldKey = GlobalKey<CustomAdaptiveScaffoldState>();

/// The app's theme, with its color scheme generated from [accentColor], or Material's baseline
/// scheme when that is `null`
ThemeData appTheme(
  Color? accentColor,
  Brightness brightness, {
  bool highContrast = false,
}) => ThemeData(
  colorSchemeSeed: accentColor,
  brightness: brightness,
  contrastLevel: highContrast ? ContrastLevel.high : ContrastLevel.standard,
  pageTransitionsTheme: _pageTransitions,
  tooltipTheme: const TooltipThemeData(showOnFocus: true),
);

final _pageTransitions = PageTransitionsTheme(
  builders: {
    ...const PageTransitionsTheme().builders,
    // The default looks the same, but its back gesture also pops pages of the hidden tabs, and the
    // page under an open dialog (flutter/flutter#152323)
    TargetPlatform.android: const FadeForwardsPageTransitionsBuilder(),
  },
);

class App extends ConsumerStatefulWidget {
  const App({
    super.key,
  });

  @override
  AppState createState() => AppState();
  //
}

class AppState extends ConsumerState<App> {
  //
  late final GoRouter _router;
  final StatefulShellRoute _generatedRoute = $mainRoute is StatefulShellRoute
      ? $mainRoute as StatefulShellRoute
      : throw AssertionError('Not a StatefulShellRoute');

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      initialLocation: const LibraryRoute().location,
      routes: [
        mainRoute(),
        $settingsRoute,
      ],
      errorBuilder: backToHome,
    );
    logRouteFailures(_router, Level.SEVERE);
  }

  @override
  Widget build(context) => ref
      .watch(generalSettingsProvider)
      .when(
        loading: () => MaterialApp(home: SafeBodyScaffold(body: showLoading())),
        data: (settings) => MaterialApp.router(
          key: ValueKey(settings.themeMode),
          routerConfig: _router,
          restorationScopeId: 'app',
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('es'),
          ],
          onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
          theme: appTheme(settings.accentColor, Brightness.light),
          darkTheme: appTheme(settings.accentColor, Brightness.dark),
          highContrastTheme: appTheme(settings.accentColor, Brightness.light, highContrast: true),
          highContrastDarkTheme: appTheme(
            settings.accentColor,
            Brightness.dark,
            highContrast: true,
          ),
          themeMode: settings.themeMode,
          // TODO(whothefluff): remove after upgrading to Flutter 3.50: it brings this scope itself.
          //  Without it, Tab and Esc do nothing once a page has dropped its focus
          builder: (_, router) => FocusScope(autofocus: true, child: router!),
        ),
        error: (error, stack) => MaterialApp(
          home: SafeBodyScaffold(
            body: Center(child: Text('Error: $error')),
          ),
        ),
      );

  StatefulShellRoute mainRoute() => StatefulShellRoute.indexedStack(
    builder: (_, state, navShell) => ScaffoldWithNavBar(
      navigationShell: navShell,
      createBottomNavBar: !pagesWithoutNavBar.contains(state.fullPath),
      createNavRail: !pagesWithoutNavRail.contains(state.fullPath),
    ),
    branches: _generatedRoute.branches,
  );

  Widget backToHome(BuildContext context, GoRouterState state) => SafeBodyScaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SelectableText(state.error!.message),
          TextButton(
            onPressed: () => const LibraryRoute().go(context),
            child: const Text('Home'),
          ),
        ],
      ),
    ),
  );
  //
}

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({
    super.key,
    required this.navigationShell,
    this.createBottomNavBar = true,
    this.createNavRail = true,
  });

  final StatefulNavigationShell navigationShell;
  final bool createBottomNavBar;
  final bool createNavRail;

  @override
  Widget build(context) => MediaQuery(
    key: ValueKey('${MediaQuery.sizeOf(context).width}_${MediaQuery.sizeOf(context).height}'),
    data: MediaQuery.of(context),
    child: CustomAdaptiveScaffold(
      key: customAdaptiveScaffoldKey,
      selectedIndex: navigationShell.currentIndex,
      destinations: mainBranches.map((b) => b.navDest).toList(),
      body: (_) => navigationShell,
      onSelectedIndexChange: _goToBranch,
      useDrawer: false,
      createBottomNavigationBar: createBottomNavBar,
      createNavigationRail: createNavRail,
    ),
  );

  void _goToBranch(int index) {
    navigationShell.goBranch(
      index,
      //navigate to the initial location when tapping the item that is already active
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  //
}
