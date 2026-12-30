// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$settingsRoute, $mainRoute];

RouteBase get $settingsRoute => GoRouteData.$route(
  path: '/settings/:tab',
  hasOverriddenOnExit: false,
  factory: $SettingsRoute._fromState,
);

mixin $SettingsRoute on GoRouteData {
  static SettingsRoute _fromState(GoRouterState state) =>
      SettingsRoute(tab: state.pathParameters['tab'] ?? 'general');

  SettingsRoute get _self => this as SettingsRoute;

  @override
  String get location =>
      GoRouteData.$location('/settings/${Uri.encodeComponent(_self.tab)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $mainRoute => StatefulShellRouteData.$route(
  factory: $MainRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/library',
          hasOverriddenOnExit: false,
          factory: $LibraryRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/library/authors',
          hasOverriddenOnExit: false,
          factory: $AuthorsRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: ':authorId',
              hasOverriddenOnExit: false,
              factory: $AuthorDetailsRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'works/:workId',
                  hasOverriddenOnExit: false,
                  factory: $AuthorWorkDetailsRoute._fromState,
                ),
              ],
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/library/works',
          hasOverriddenOnExit: false,
          factory: $WorksRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: ':workId',
              hasOverriddenOnExit: false,
              factory: $WorkDetailsRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/library/reader/:workId',
          hasOverriddenOnExit: false,
          factory: $ReaderRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/dictionaries',
          hasOverriddenOnExit: false,
          factory: $DictionariesRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: ':dictionaryId',
              hasOverriddenOnExit: false,
              factory: $DictionaryEntriesRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'entries/:entryKey',
                  hasOverriddenOnExit: false,
                  factory: $DictionaryEntryRoute._fromState,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/word-frequency',
          hasOverriddenOnExit: false,
          factory: $WordFrequencyRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/morph-search',
          hasOverriddenOnExit: false,
          factory: $MorphologicalSearchRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/morph-detail/:keys',
          hasOverriddenOnExit: false,
          factory: $MorphologicalDataRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/morph-numeral/:expansion',
          hasOverriddenOnExit: false,
          factory: $NumeralReadingsRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/concordance',
          hasOverriddenOnExit: false,
          factory: $ConcordanceRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'hits',
              hasOverriddenOnExit: false,
              factory: $ConcordanceHitsRoute._fromState,
            ),
          ],
        ),
      ],
    ),
  ],
);

extension $MainRouteExtension on MainRoute {
  static MainRoute _fromState(GoRouterState state) => const MainRoute();
}

mixin $LibraryRoute on GoRouteData {
  static LibraryRoute _fromState(GoRouterState state) => const LibraryRoute();

  @override
  String get location => GoRouteData.$location('/library');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AuthorsRoute on GoRouteData {
  static AuthorsRoute _fromState(GoRouterState state) => const AuthorsRoute();

  @override
  String get location => GoRouteData.$location('/library/authors');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AuthorDetailsRoute on GoRouteData {
  static AuthorDetailsRoute _fromState(GoRouterState state) =>
      AuthorDetailsRoute(state.pathParameters['authorId']!);

  AuthorDetailsRoute get _self => this as AuthorDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/library/authors/${Uri.encodeComponent(_self.authorId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AuthorWorkDetailsRoute on GoRouteData {
  static AuthorWorkDetailsRoute _fromState(GoRouterState state) =>
      AuthorWorkDetailsRoute(
        state.pathParameters['authorId']!,
        state.pathParameters['workId']!,
      );

  AuthorWorkDetailsRoute get _self => this as AuthorWorkDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/library/authors/${Uri.encodeComponent(_self.authorId)}/works/${Uri.encodeComponent(_self.workId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorksRoute on GoRouteData {
  static WorksRoute _fromState(GoRouterState state) => const WorksRoute();

  @override
  String get location => GoRouteData.$location('/library/works');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorkDetailsRoute on GoRouteData {
  static WorkDetailsRoute _fromState(GoRouterState state) =>
      WorkDetailsRoute(state.pathParameters['workId']!);

  WorkDetailsRoute get _self => this as WorkDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/library/works/${Uri.encodeComponent(_self.workId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ReaderRoute on GoRouteData {
  static ReaderRoute _fromState(GoRouterState state) => ReaderRoute(
    state.pathParameters['workId']!,
    startingPoint: _$convertMapValue(
      'starting-point',
      state.uri.queryParameters,
      int.tryParse,
    ),
    highlights:
        state.uri.queryParametersAll['highlights']
            ?.map(int.parse)
            .cast<int>()
            .toList() ??
        const [],
    savesReadingPlaces:
        _$convertMapValue(
          'saves-reading-places',
          state.uri.queryParameters,
          _$boolConverter,
        ) ??
        false,
  );

  ReaderRoute get _self => this as ReaderRoute;

  @override
  String get location => GoRouteData.$location(
    '/library/reader/${Uri.encodeComponent(_self.workId)}',
    queryParams: {
      if (_self.startingPoint != null)
        'starting-point': _self.startingPoint!.toString(),
      if (!_$iterablesEqual(_self.highlights, const []))
        'highlights': _self.highlights.map((e) => e.toString()).toList(),
      if (_self.savesReadingPlaces != false)
        'saves-reading-places': _self.savesReadingPlaces.toString(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $DictionariesRoute on GoRouteData {
  static DictionariesRoute _fromState(GoRouterState state) =>
      const DictionariesRoute();

  @override
  String get location => GoRouteData.$location('/dictionaries');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $DictionaryEntriesRoute on GoRouteData {
  static DictionaryEntriesRoute _fromState(GoRouterState state) =>
      DictionaryEntriesRoute(state.pathParameters['dictionaryId']!);

  DictionaryEntriesRoute get _self => this as DictionaryEntriesRoute;

  @override
  String get location => GoRouteData.$location(
    '/dictionaries/${Uri.encodeComponent(_self.dictionaryId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $DictionaryEntryRoute on GoRouteData {
  static DictionaryEntryRoute _fromState(GoRouterState state) =>
      DictionaryEntryRoute(
        state.pathParameters['dictionaryId']!,
        state.pathParameters['entryKey']!,
      );

  DictionaryEntryRoute get _self => this as DictionaryEntryRoute;

  @override
  String get location => GoRouteData.$location(
    '/dictionaries/${Uri.encodeComponent(_self.dictionaryId)}/entries/${Uri.encodeComponent(_self.entryKey)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WordFrequencyRoute on GoRouteData {
  static WordFrequencyRoute _fromState(GoRouterState state) =>
      const WordFrequencyRoute();

  @override
  String get location => GoRouteData.$location('/word-frequency');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MorphologicalSearchRoute on GoRouteData {
  static MorphologicalSearchRoute _fromState(GoRouterState state) =>
      MorphologicalSearchRoute(
        keys: (state.uri.queryParameters['keys'] == null
            ? null
            : AnalysisKeys.fromJson(state.uri.queryParameters['keys']!)),
      );

  MorphologicalSearchRoute get _self => this as MorphologicalSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/morph-search',
    queryParams: {
      if (_self.keys != null)
        'keys': _self.keys != null ? _keysToJson(_self.keys!) : null,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MorphologicalDataRoute on GoRouteData {
  static MorphologicalDataRoute _fromState(GoRouterState state) =>
      MorphologicalDataRoute(
        AnalysisKeys.fromJson(state.pathParameters['keys']!),
      );

  MorphologicalDataRoute get _self => this as MorphologicalDataRoute;

  @override
  String get location => GoRouteData.$location(
    '/morph-detail/${Uri.encodeComponent(_keysToJson(_self.keys))}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $NumeralReadingsRoute on GoRouteData {
  static NumeralReadingsRoute _fromState(GoRouterState state) =>
      NumeralReadingsRoute(
        state.pathParameters['expansion']!,
        matchMacrons: _$boolConverter(
          state.uri.queryParameters['match-macrons']!,
        ),
        printedNumeral: (state.uri.queryParameters['printed-numeral'] == null
            ? null
            : PrintedNumeral.fromJson(
                state.uri.queryParameters['printed-numeral']!,
              )),
      );

  NumeralReadingsRoute get _self => this as NumeralReadingsRoute;

  @override
  String get location => GoRouteData.$location(
    '/morph-numeral/${Uri.encodeComponent(_self.expansion)}',
    queryParams: {
      'match-macrons': _self.matchMacrons.toString(),
      if (_self.printedNumeral != null)
        'printed-numeral': _self.printedNumeral != null
            ? _printedNumeralToJson(_self.printedNumeral!)
            : null,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ConcordanceRoute on GoRouteData {
  static ConcordanceRoute _fromState(GoRouterState state) => ConcordanceRoute(
    search: (state.uri.queryParameters['search'] == null
        ? null
        : ConcordanceQuery.fromJson(state.uri.queryParameters['search']!)),
  );

  ConcordanceRoute get _self => this as ConcordanceRoute;

  @override
  String get location => GoRouteData.$location(
    '/concordance',
    queryParams: {
      if (_self.search != null)
        'search': _self.search != null ? _queryToJson(_self.search!) : null,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ConcordanceHitsRoute on GoRouteData {
  static ConcordanceHitsRoute _fromState(GoRouterState state) =>
      ConcordanceHitsRoute(
        search: ConcordanceQuery.fromJson(state.uri.queryParameters['search']!),
        offset:
            _$convertMapValue('offset', state.uri.queryParameters, int.parse) ??
            0,
        locked:
            _$convertMapValue(
              'locked',
              state.uri.queryParameters,
              _$boolConverter,
            ) ??
            true,
      );

  ConcordanceHitsRoute get _self => this as ConcordanceHitsRoute;

  @override
  String get location => GoRouteData.$location(
    '/concordance/hits',
    queryParams: {
      'search': _queryToJson(_self.search),
      if (_self.offset != 0) 'offset': _self.offset.toString(),
      if (_self.locked != true) 'locked': _self.locked.toString(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

bool _$iterablesEqual<T>(Iterable<T>? iterable1, Iterable<T>? iterable2) {
  if (identical(iterable1, iterable2)) return true;
  if (iterable1 == null || iterable2 == null) return false;
  final iterator1 = iterable1.iterator;
  final iterator2 = iterable2.iterator;
  while (true) {
    final hasNext1 = iterator1.moveNext();
    final hasNext2 = iterator2.moveNext();
    if (hasNext1 != hasNext2) return false;
    if (!hasNext1) return true;
    if (iterator1.current != iterator2.current) return false;
  }
}
