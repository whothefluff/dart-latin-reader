import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../core/last_page_start.dart';
import '../../core/semivowel_search.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import '../library/catalog_api.dart';
import '../library/work_index_api.dart' show WorkIndexEntry;
import '../settings/general_settings_api.dart';
import 'concordance.drift.dart';
import 'concordance_parameters.dart';
import 'concordance_query.dart';
import 'current_subdivision_api.dart';

part 'concordance_api.g.dart';

//infrastructure

/// The hits of [query], or `null` while its part has to be picked again.
///
/// [limit] entries starting from [offset], or the last page if the library has none left there.
@riverpod
Future<ConcordanceHits?> concordanceHits(
  Ref ref,
  ConcordanceQuery query,
  int offset,
  int limit,
) async {
  ref.cacheFor(const Duration(minutes: 5));
  final catalog = await ref.watch(libraryCatalogProvider.future);
  final settings = await ref.watch(generalSettingsProvider.future);
  final part = query.part;
  final subdivision = part == null
      ? null
      : await ref.watch(currentSubdivisionProvider(part).future);
  final db = await ref.watch(dbProvider.future);
  final repo = ConcordanceRepository(db.concordanceDrift);
  final semivowelSearchRules = settings.semivowelSearchRules;
  return await GetConcordanceHitsUseCase(
    repo,
    query,
    catalog,
    offset,
    limit,
    semivowelSearchRules,
    currentSubdivisionOfThePart: subdivision,
  ).invoke();
}

class ConcordanceRepository(
  final ConcordanceDrift _db,
) implements IConcordanceRepository {
  //
  @override
  Future<ConcordanceHits> getHits(
    query,
    workIds,
    offset,
    limit,
    spellingsWithSemivowels, {
    subdivision,
  }) async {
    final parameters = ConcordanceParameters.of(
      query,
      workIds,
      subdivision: subdivision,
      spellingsWithSemivowels: spellingsWithSemivowels,
    );
    final stopwatch = Stopwatch()..start();
    final rows = await _db
        .getConcordanceHits(
          works: parameters.works,
          phrase: parameters.phrase,
          fromIdx: parameters.fromIdx,
          toIdx: parameters.toIdx,
          isTitleValues: parameters.isTitleValues,
          sortNeighbour: parameters.sortNeighbour,
          limit: limit,
          offset: offset,
        )
        .get();
    final elapsed = stopwatch.elapsedMilliseconds;
    //groupBy keeps the order of the rows and hits
    final byHit = groupBy(rows, (row) => (row.workId, row.slot1Idx, row.slot2Idx, row.slot3Idx));
    final hits = ConcordanceHits(
      hits: byHit.values.map(_hit),
      total: rows.firstOrNull?.totalHits ?? 0,
      offset: offset,
    );
    log.fine(() => 'read ${hits.hits.length} of ${hits.total} hits in $elapsed ms: $parameters');
    return hits;
  }

  @override
  Future<Set<String>> getSpellingsWithSemivowelsOf(spellingsInVowelLetters) async {
    log.fine(() => 'reading the spellings with semivowel letters of $spellingsInVowelLetters');
    final spellings = await _db
        .getConcordanceSpellingsWithSemivowelsOf(
          spellingsInVowelLetters: spellingsInVowelLetters.toList(),
        )
        .get();
    return spellings.toSet();
  }

  static ConcordanceHit _hit(List<GetConcordanceHitsResult> rows) {
    final head = rows.first;
    return ConcordanceHit(
      workId: head.workId,
      reference: head.reference,
      slotIndices: [head.slot1Idx, head.slot2Idx, head.slot3Idx].nonNulls,
      context: rows.map(
        (row) => ConcordanceToken(
          idx: row.contextIdx,
          word: row.contextWord,
          macronizedWord: row.contextMacronizedWord,
          isPrintedShort: row.contextIsPrintedShort,
          reference: row.contextReference,
        ),
      ),
    );
  }

  //
}

//interactors

abstract interface class IConcordanceRepository() {
  //
  /// [workIds] in the order hits are sorted by.
  /// Never empty.
  /// The tokens of the query's part are those of [subdivision].
  Future<ConcordanceHits> getHits(
    ConcordanceQuery query,
    List<String> workIds,
    int offset,
    int limit,
    SpellingsWithSemivowels spellingsWithSemivowels, {
    WorkIndexEntry? subdivision,
  });

  Future<Set<String>> getSpellingsWithSemivowelsOf(Set<String> spellingsInVowelLetters);
  //
}

class GetConcordanceHitsUseCase(
  final IConcordanceRepository _repository,
  final ConcordanceQuery _query,
  final LibraryCatalog _catalog,
  final int _offset,
  final int _limit,
  final SemivowelSearchRules _semivowelSearchRules, {
  final WorkIndexEntry? _currentSubdivisionOfThePart,
}) implements IGetConcordanceHitsUseCase {
  //
  @override
  Future<ConcordanceHits?> invoke() async {
    final hasToPickThePartAgain = _query.part != null && _currentSubdivisionOfThePart == null;
    final workIds = _searchedWorks();
    return hasToPickThePartAgain
        ? null
        : workIds.isEmpty || !_query.isComplete
        ? ConcordanceHits(hits: const [], total: 0, offset: 0)
        : await _pageOrTheLastOne(workIds, await _spellingsWithSemivowels());
  }

  /// Returns the page at the offset, or the last one if the library has no hits left there.
  Future<ConcordanceHits> _pageOrTheLastOne(
    List<String> workIds,
    SpellingsWithSemivowels spellingsWithSemivowels,
  ) async {
    Future<ConcordanceHits> pageAt(int offset) => _repository.getHits(
      _query,
      workIds,
      offset,
      _limit,
      spellingsWithSemivowels,
      subdivision: _currentSubdivisionOfThePart,
    );
    final page = await pageAt(_offset);
    return page.hits.isEmpty && _offset > 0 ? await _lastPage(pageAt) : page;
  }

  Future<ConcordanceHits> _lastPage(Future<ConcordanceHits> Function(int offset) pageAt) async {
    // A page without hits has no total
    final firstPage = await pageAt(0);
    return firstPage.hasNextPage
        ? await pageAt(lastPageStart(total: firstPage.total, pageSize: _limit))
        : firstPage;
  }

  Future<SpellingsWithSemivowels> _spellingsWithSemivowels() async => SpellingsWithSemivowels(
    await _repository.getSpellingsWithSemivowelsOf(
      typedSpellingsOf(_query).map(toVowelLetters).toSet(),
    ),
    _semivowelSearchRules,
  );

  /// The works to search, by author and then by name (the catalog's order)
  List<String> _searchedWorks() {
    final selected = _query.selection.reconciledWith(_catalog).allWorkIds;
    // a work written by several authors is listed once for each
    final catalogOrder = _catalog.allWorkIds.toSet();
    return switch (_currentSubdivisionOfThePart) {
      final subdivision? => [subdivision.workId],
      null =>
        catalogOrder.where((id) => _query.selection.isEmpty || selected.contains(id)).toList(),
    };
  }

  //
}

//domain

abstract interface class IGetConcordanceHitsUseCase() {
  //
  Future<ConcordanceHits?> invoke();
  //
}

/// A page of hits
@immutable
// Wrong report: the initializer of hits is no constant
// ignore: prefer_const_constructors_in_immutables
class ConcordanceHits({
  required Iterable<ConcordanceHit> hits,

  /// Hits on every page
  required final int total,

  /// Hits on the pages before this one
  required final int offset,
}) {
  //
  final UnmodifiableListView<ConcordanceHit> hits = UnmodifiableListView(
    hits.toList(growable: false),
  );

  bool get hasNextPage => offset + hits.length < total;

  @override
  String toString() => 'ConcordanceHits{hits: ${hits.length}, total: $total, offset: $offset}';
  //
}

/// Where the words of a query were found, with the text around them
@immutable
// Wrong report: the initializers of slotIndices and context are no constants
// ignore: prefer_const_constructors_in_immutables
class ConcordanceHit({
  required final String workId,

  /// Citation of the first word (e.g. 1.3.12). Display only
  required final String reference,
  required Iterable<int> slotIndices,
  required Iterable<ConcordanceToken> context,
}) {
  //
  /// The token of each slot, in order
  final UnmodifiableListView<int> slotIndices = UnmodifiableListView(
    slotIndices.toList(growable: false),
  );

  /// Up to 12 tokens before the first slot, every token up to the last slot,
  /// and as many after it
  final UnmodifiableListView<ConcordanceToken> context = UnmodifiableListView(
    context.toList(growable: false),
  );

  int get firstIdx => slotIndices.first;
  int get lastIdx => slotIndices.last;

  Iterable<ConcordanceToken> get before => context.where((token) => token.idx < firstIdx);

  /// From the first slot to the last, words in between included
  Iterable<ConcordanceToken> get match =>
      context.where((token) => token.idx >= firstIdx && token.idx <= lastIdx);

  Iterable<ConcordanceToken> get after => context.where((token) => token.idx > lastIdx);

  bool isSlot(ConcordanceToken token) => slotIndices.contains(token.idx);

  @override
  String toString() => 'ConcordanceHit{workId: $workId, slots: $slotIndices}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConcordanceHit &&
          other.workId == workId &&
          const ListEquality<int>().equals(other.slotIndices, slotIndices));

  @override
  int get hashCode => Object.hash(workId, const ListEquality<int>().hash(slotIndices));
  //
}

@immutable
class const ConcordanceToken({
  required final int idx,
  required final String word,
  required final String macronizedWord,
  required final bool isPrintedShort,

  /// Citation of the token's line (a verse, a title...).
  /// Where it changes, a new line starts.
  required final String reference,
}) {
  //
  @override
  String toString() => 'ConcordanceToken{idx: $idx, word: $word}';
  //
}
