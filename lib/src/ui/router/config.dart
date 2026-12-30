import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../component/concordance/concordance_query.dart';
import '../../component/library/printed_numeral.dart';
import '../../component/morph_analysis/morphological_details_api.dart';
import '../../component/settings/library_settings_api.dart';
import '../page/concordance/concordance_page.dart';
import '../page/dictionary/dictionaries_page.dart';
import '../page/dictionary/dictionary_entries_page.dart';
import '../page/dictionary/dictionary_entry_page.dart';
import '../page/library/author_details_page.dart';
import '../page/library/authors_page.dart';
import '../page/library/text_page.dart';
import '../page/library/work_details_page.dart';
import '../page/library/works_page.dart';
import '../page/morphology/morphological_data_page.dart';
import '../page/morphology/morphological_search_page.dart';
import '../page/morphology/numeral_readings_page.dart';
import '../page/settings/settings_shell_page.dart';
import '../page/word_frequency/word_frequency_page.dart';

part 'config.g.dart';

const libraryId = 'library';

const dictionariesId = 'dictionaries';

const wordFrequencyId = 'word-frequency';

const morphAnalysisId = 'morph-analysis';

const concordanceId = 'concordance';

const List<({String id, NavigationDestination navDest})> mainBranches = [
  (
    id: libraryId,
    navDest: NavigationDestination(
      icon: Icon(Icons.auto_stories),
      label: 'Library',
    ),
  ),
  (
    id: dictionariesId,
    navDest: NavigationDestination(
      icon: Icon(Icons.translate),
      label: 'Dictionaries',
    ),
  ),
  (
    id: wordFrequencyId,
    navDest: NavigationDestination(
      icon: Icon(Icons.bar_chart),
      label: 'Frequency',
      tooltip: 'Word Frequency',
    ),
  ),
  (
    id: morphAnalysisId,
    navDest: NavigationDestination(
      icon: Icon(Icons.edit_note),
      label: 'Morphology',
      tooltip: 'Morphological Analysis',
    ),
  ),
  (
    id: concordanceId,
    navDest: NavigationDestination(
      icon: Icon(Icons.manage_search),
      label: 'Concordance',
      tooltip: 'Search the library',
    ),
  ),
];

const pagesWithoutNavBar = ['/library/reader/:workId'];

const List<String> pagesWithoutNavRail = [...pagesWithoutNavBar];

@TypedGoRoute<SettingsRoute>(path: '/settings/:tab')
class const SettingsRoute({
  final String tab = 'general',
}) extends GoRouteData with $SettingsRoute {
  //
  @override
  Widget build(context, state) => SettingsShellPage(tab: tab);
  //
}

@TypedStatefulShellRoute<MainRoute>(
  branches: <TypedStatefulShellBranch>[
    TypedStatefulShellBranch<LibraryBranch>(
      routes: <TypedRoute<RouteData>>[
        //not nested under /library: go_router puts a nested route's parent page under it
        TypedGoRoute<LibraryRoute>(path: '/library'),
        TypedGoRoute<AuthorsRoute>(
          path: '/library/authors',
          routes: [
            TypedGoRoute<AuthorDetailsRoute>(
              path: ':authorId',
              routes: [TypedGoRoute<AuthorWorkDetailsRoute>(path: 'works/:workId')],
            ),
          ],
        ),
        TypedGoRoute<WorksRoute>(
          path: '/library/works',
          routes: [TypedGoRoute<WorkDetailsRoute>(path: ':workId')],
        ),
        TypedGoRoute<ReaderRoute>(path: '/library/reader/:workId'),
      ],
    ),
    TypedStatefulShellBranch<DictionariesBranch>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<DictionariesRoute>(
          path: '/dictionaries',
          routes: [
            TypedGoRoute<DictionaryEntriesRoute>(
              path: ':dictionaryId',
              routes: [TypedGoRoute<DictionaryEntryRoute>(path: 'entries/:entryKey')],
            ),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<WordFrequencyBranch>(
      routes: <TypedRoute<RouteData>>[TypedGoRoute<WordFrequencyRoute>(path: '/word-frequency')],
    ),
    TypedStatefulShellBranch<MorphologyBranch>(
      routes: [
        TypedGoRoute<MorphologicalSearchRoute>(path: '/morph-search'),
        TypedGoRoute<MorphologicalDataRoute>(path: '/morph-detail/:keys'),
        TypedGoRoute<NumeralReadingsRoute>(path: '/morph-numeral/:expansion'),
      ],
    ),
    TypedStatefulShellBranch<ConcordanceBranch>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<ConcordanceRoute>(
          path: '/concordance',
          routes: [TypedGoRoute<ConcordanceHitsRoute>(path: 'hits')],
        ),
      ],
    ),
  ],
)
/// Serves as a type definition for the router's shell navigation structure.
///
/// The class is intentionally kept as a minimal implementation, serving
/// primarily as a type definition which is why the [builder] method is not
/// redefined. The actual shell route behavior is handled explicitly in the
/// router configuration using [StatefulShellRoute.indexedStack]
class const MainRoute() extends StatefulShellRouteData;

class const LibraryBranch() extends StatefulShellBranchData;

class const DictionariesBranch() extends StatefulShellBranchData;

class const WordFrequencyBranch() extends StatefulShellBranchData;

class const MorphologyBranch() extends StatefulShellBranchData;

class const ConcordanceBranch() extends StatefulShellBranchData;

/// Redirects to the authors or works list, whichever the user chose last.
///
/// It has no page
class const LibraryRoute() extends GoRouteData with $LibraryRoute {
  //
  @override
  Future<String?> redirect(context, state) async {
    final settings = await ProviderScope.containerOf(
      context,
      listen: false,
    ).read(librarySettingsProvider.future);
    return libraryListRoute(settings.view).location;
  }

  //
}

/// The route to the authors list or the works list, depending on [view]
GoRouteData libraryListRoute(LibraryView view) => switch (view) {
  LibraryView.authors => const AuthorsRoute(),
  LibraryView.works => const WorksRoute(),
};

class const AuthorsRoute() extends GoRouteData with $AuthorsRoute {
  //
  @override
  Widget build(context, state) => const AuthorsPage();
  //
}

class const AuthorDetailsRoute(
  final String authorId,
) extends GoRouteData with $AuthorDetailsRoute {
  //
  @override
  Widget build(context, state) => AuthorDetailsPage(authorId);
  //
}

/// Work details opened from the author details page
class const AuthorWorkDetailsRoute(
  final String authorId,
  final String workId,
) extends GoRouteData with $AuthorWorkDetailsRoute {
  //
  @override
  Widget build(context, state) => WorkDetailsPage(workId, underAuthor: authorId);
  //
}

class const WorksRoute() extends GoRouteData with $WorksRoute {
  //
  @override
  Widget build(context, state) => const WorksPage();
  //
}

/// Work details opened from anywhere except the author details page.
class const WorkDetailsRoute(
  final String workId,
) extends GoRouteData with $WorkDetailsRoute {
  //
  @override
  Widget build(context, state) => WorkDetailsPage(workId);
  //
}

class const ReaderRoute(
  final String workId, {

  /// Where the first page starts at.
  /// The beginning of the work when `null`.
  final int? startingPoint,

  /// Tokens marked on the page
  final List<int> highlights = const [],

  /// Whether the work's reading places follow the visit
  final bool savesReadingPlaces = false,
}) extends GoRouteData with $ReaderRoute {
  //
  @override
  Page<void> buildPage(context, state) => MaterialPage(
    fullscreenDialog: true,
    // The root's, because the router gives its pages no restoration scope
    child: RootRestorationScope(
      restorationId: state.pageKey.value,
      child: TextPage(
        workId,
        startingPoint: startingPoint,
        highlights: highlights,
        savesReadingPlaces: savesReadingPlaces,
      ),
    ),
  );
  //
}

class const DictionariesRoute() extends GoRouteData with $DictionariesRoute {
  //
  @override
  Page<void> buildPage(context, state) => const MaterialPage(child: DictionariesPage());
  //
}

class const DictionaryEntriesRoute(
  final String dictionaryId,
) extends GoRouteData with $DictionaryEntriesRoute {
  //
  @override
  Page<void> buildPage(context, state) => MaterialPage(child: DictionaryEntriesPage(dictionaryId));
  //
}

class const DictionaryEntryRoute(
  final String dictionaryId,
  final String entryKey,
) extends GoRouteData with $DictionaryEntryRoute {
  //
  @override
  Page<void> buildPage(context, state) =>
      MaterialPage(child: DictionaryEntryPage(dictionaryId, entryKey));
  //
}

class const WordFrequencyRoute() extends GoRouteData with $WordFrequencyRoute {
  //
  @override
  Widget build(context, state) => const WordFrequencyPage();
  //
}

/// The picked analyses are part of the location, so leaving them is going to the clean search
class const MorphologicalSearchRoute({
  /// The analyses shown. Null before a form is picked
  @TypedQueryParameter(encoder: _keysToJson, decoder: AnalysisKeys.fromJson)
  final AnalysisKeys? keys,
}) extends GoRouteData with $MorphologicalSearchRoute {
  //
  @override
  Widget build(context, state) => MorphologicalSearchPage(keys: keys);
  //
}

class const MorphologicalDataRoute(
  // It converts a part of the path too, despite its name
  @TypedQueryParameter(encoder: _keysToJson, decoder: AnalysisKeys.fromJson)
  final AnalysisKeys keys,
) extends GoRouteData with $MorphologicalDataRoute {
  //
  @override
  Widget build(context, state) => MorphologicalDataPage(keys);
  //
}

/// The readings of each word of a numeral
class const NumeralReadingsRoute(
  final String expansion, {
  required final bool matchMacrons,

  /// Null for an expansion that stands for several tokens
  @TypedQueryParameter(encoder: _printedNumeralToJson, decoder: PrintedNumeral.fromJson)
  final PrintedNumeral? printedNumeral,
}) extends GoRouteData with $NumeralReadingsRoute {
  //
  @override
  Widget build(context, state) => NumeralReadingsPage(
    expansion,
    matchMacrons: matchMacrons,
    printedNumeral: printedNumeral,
  );
  //
}

/// The Concordance tab's first page (the search).
/// The searches themselves are part of [ConcordanceHitsRoute].
class const ConcordanceRoute({
  /// The query to fill the form with.
  /// Null for a blank one
  @TypedQueryParameter(encoder: _queryToJson, decoder: ConcordanceQuery.fromJson)
  final ConcordanceQuery? search,
}) extends GoRouteData with $ConcordanceRoute {
  //
  @override
  Widget build(context, state) => ConcordancePage(query: search);
  //
}

class const ConcordanceHitsRoute({
  @TypedQueryParameter(encoder: _queryToJson, decoder: ConcordanceQuery.fromJson)
  required final ConcordanceQuery search,
  final int offset = 0,

  /// Whether the cannot be edited
  final bool locked = true,
}) extends GoRouteData with $ConcordanceHitsRoute {
  //
  @override
  Widget build(context, state) => ConcordanceHitsPage(
    query: search,
    offset: offset,
    locked: locked,
  );
  //
}

String _keysToJson(AnalysisKeys keys) => keys.toJson();

String _printedNumeralToJson(PrintedNumeral numeral) => numeral.toJson();

String _queryToJson(ConcordanceQuery query) => query.toJson();
