import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../component/concordance/concordance_query.dart';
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
class SettingsRoute extends GoRouteData with $SettingsRoute {
  const SettingsRoute({
    this.tab = 'general',
  });

  final String tab;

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
class MainRoute extends StatefulShellRouteData {
  const MainRoute();
}

class LibraryBranch extends StatefulShellBranchData {
  const LibraryBranch();
}

class DictionariesBranch extends StatefulShellBranchData {
  const DictionariesBranch();
}

class WordFrequencyBranch extends StatefulShellBranchData {
  const WordFrequencyBranch();
}

class MorphologyBranch extends StatefulShellBranchData {
  const MorphologyBranch();
}

class ConcordanceBranch extends StatefulShellBranchData {
  const ConcordanceBranch();
}

/// Redirects to the authors or works list, whichever the user chose last.
///
/// It has no page
class LibraryRoute extends GoRouteData with $LibraryRoute {
  const LibraryRoute();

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

class AuthorsRoute extends GoRouteData with $AuthorsRoute {
  const AuthorsRoute();

  @override
  Widget build(context, state) => const AuthorsPage();
  //
}

class AuthorDetailsRoute extends GoRouteData with $AuthorDetailsRoute {
  const AuthorDetailsRoute(
    this.authorId,
  );

  final String authorId;

  @override
  Widget build(context, state) => AuthorDetailsPage(authorId);
  //
}

/// Work details opened from the author details page
class AuthorWorkDetailsRoute extends GoRouteData with $AuthorWorkDetailsRoute {
  const AuthorWorkDetailsRoute(
    this.authorId,
    this.workId,
  );

  final String authorId;
  final String workId;

  @override
  Widget build(context, state) => WorkDetailsPage(workId, underAuthor: authorId);
  //
}

class WorksRoute extends GoRouteData with $WorksRoute {
  const WorksRoute();

  @override
  Widget build(context, state) => const WorksPage();
  //
}

/// Work details opened from anywhere except the author details page.
class WorkDetailsRoute extends GoRouteData with $WorkDetailsRoute {
  const WorkDetailsRoute(
    this.workId,
  );

  final String workId;

  @override
  Widget build(context, state) => WorkDetailsPage(workId);
  //
}

class ReaderRoute extends GoRouteData with $ReaderRoute {
  const ReaderRoute(
    this.workId, {
    this.startingPoint,
    this.highlights = const [],
  });

  final String workId;

  /// Where the first page starts at.
  /// The beginning of the work when `null`.
  final int? startingPoint;

  /// Tokens marked on the page
  final List<int> highlights;

  @override
  Page<void> buildPage(context, state) => MaterialPage(
    fullscreenDialog: true,
    child: TextPage(
      workId,
      startingPoint: startingPoint,
      highlights: highlights,
    ),
  );
  //
}

class DictionariesRoute extends GoRouteData with $DictionariesRoute {
  const DictionariesRoute();

  @override
  Page<void> buildPage(context, state) => const MaterialPage(child: DictionariesPage());
  //
}

class DictionaryEntriesRoute extends GoRouteData with $DictionaryEntriesRoute {
  const DictionaryEntriesRoute(
    this.dictionaryId,
  );

  final String dictionaryId;

  @override
  Page<void> buildPage(context, state) => MaterialPage(child: DictionaryEntriesPage(dictionaryId));
  //
}

class DictionaryEntryRoute extends GoRouteData with $DictionaryEntryRoute {
  const DictionaryEntryRoute(
    this.dictionaryId,
    this.entryKey,
  );

  final String dictionaryId;
  final String entryKey;

  @override
  Page<void> buildPage(context, state) =>
      MaterialPage(child: DictionaryEntryPage(dictionaryId, entryKey));
  //
}

class WordFrequencyRoute extends GoRouteData with $WordFrequencyRoute {
  const WordFrequencyRoute();

  @override
  Widget build(context, state) => const WordFrequencyPage();
  //
}

/// The picked analyses are part of the location, so leaving them is going to the clean search
class MorphologicalSearchRoute extends GoRouteData with $MorphologicalSearchRoute {
  const MorphologicalSearchRoute({
    @TypedQueryParameter(encoder: _keysToJson, decoder: AnalysisKeys.fromJson) this.keys,
  });

  /// The analyses shown. Null before a form is picked
  final AnalysisKeys? keys;

  @override
  Widget build(context, state) => MorphologicalSearchPage(keys: keys);
  //
}

class MorphologicalDataRoute extends GoRouteData with $MorphologicalDataRoute {
  const MorphologicalDataRoute(
    // It converts a part of the path too, despite its name
    @TypedQueryParameter(encoder: _keysToJson, decoder: AnalysisKeys.fromJson) this.keys,
  );

  final AnalysisKeys keys;

  @override
  Widget build(context, state) => MorphologicalDataPage(keys);
  //
}

/// The Concordance tab's first page (the search).
/// The searches themselves are part of [ConcordanceHitsRoute].
class ConcordanceRoute extends GoRouteData with $ConcordanceRoute {
  const ConcordanceRoute({
    @TypedQueryParameter(encoder: _queryToJson, decoder: ConcordanceQuery.fromJson) this.search,
  });

  /// The query to fill the form with.
  /// Null for a blank one
  final ConcordanceQuery? search;

  @override
  Widget build(context, state) => ConcordancePage(query: search);
  //
}

class ConcordanceHitsRoute extends GoRouteData with $ConcordanceHitsRoute {
  const ConcordanceHitsRoute({
    @TypedQueryParameter(encoder: _queryToJson, decoder: ConcordanceQuery.fromJson)
    required this.search,
    this.offset = 0,
    this.locked = true,
  });

  final ConcordanceQuery search;

  final int offset;

  /// Whether the cannot be edited
  final bool locked;

  @override
  Widget build(context, state) => ConcordanceHitsPage(
    query: search,
    offset: offset,
    locked: locked,
  );
  //
}

String _keysToJson(AnalysisKeys keys) => keys.toJson();

String _queryToJson(ConcordanceQuery query) => query.toJson();
