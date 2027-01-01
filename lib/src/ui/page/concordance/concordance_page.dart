import 'dart:math';

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../../../../logger.dart';
import '../../../component/concordance/concordance_api.dart';
import '../../../component/concordance/concordance_query.dart';
import '../../../component/concordance/current_subdivision_api.dart';
import '../../../component/library/catalog_api.dart';
import '../../../component/library/punctuation.dart';
import '../../../component/library/reading_start_api.dart';
import '../../../component/library/work_contents_api.dart';
import '../../../component/settings/concordance_settings_api.dart';
import '../../../component/settings/reader_settings_api.dart';
import '../../router/config.dart';
import '../../widget/choice_menu.dart';
import '../../widget/custom_adaptive_scaffold/breakpoints.dart';
import '../../widget/page_scaffold.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';
import '../library/page_segments.dart';
import '../settings/settings_shell_page.dart' show SettingsTab;
import 'common.dart';
import 'query_editor.dart';

/// Searches the library for how words are used: the search form, the tab's
/// first page
///
/// Searching goes to [ConcordanceHitsPage], over this page, so back from the
/// hits comes here to edit their search
class const ConcordancePage({
  super.key,

  /// What the form starts with. Null for a new search
  required final ConcordanceQuery? query,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) => SafeBodyScaffold(
    appBar: AppBar(
      title: const Text('Concordance'),
      actions: const [_SettingsButton()],
    ),
    // RawAutocomplete fits its options into the nearest overlay
    body: Overlay.wrap(child: _Editor(initial: query)),
  );

  //
}

/// A page of the hits of a search
///
/// The query and the page are part of the route, so a search is always
/// something to go to: [ConcordanceHitsRoute]
class const ConcordanceHitsPage({
  super.key,
  required final ConcordanceQuery query,
  required final int offset,
  required final bool locked,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) => SafeBodyScaffold(
    appBar: AppBar(
      title: const Text('Concordance'),
      notificationPredicate: (_) => false, //only the hits scroll
      actions: const [_SettingsButton()],
    ),
    body: _Results(query: query, offset: offset, locked: locked),
  );

  //
}

class const _SettingsButton() extends StatelessWidget {
  //
  @override
  Widget build(context) => IconButton(
    tooltip: 'Concordance settings',
    icon: const Icon(Icons.settings),
    onPressed: () async =>
        await const SettingsRoute(tab: SettingsTab.concordance).push<void>(context),
  );

  //
}

/// Shows the hits over the form, which then holds [query]
void _search(BuildContext context, ConcordanceQuery query, {int offset = 0, bool locked = false}) {
  final route = ConcordanceHitsRoute(search: query, offset: offset, locked: locked);
  if (locked) {
    route.replace(context);
  } else {
    route.go(context);
  }
}

/// The query editor, introduced when the search is a new one
class const _Editor({
  /// Null for a new search
  required final ConcordanceQuery? initial,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      // The hits' margin, so the form lines up with them
      padding: EdgeInsets.all(_margin(context)),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          if (initial == null) ...[
            Text(
              'Find how words are used in the library. A word can be a form as '
              'written, any form of a lemma, or a grammatical description. Add '
              'more words to find them together in a sentence.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
          ],
          QueryEditor(
            // Starts over when the hits above are of another search (from
            // Frequency, sorted another way), not for another page of them
            key: ValueKey(initial?.toJson()),
            initial: initial,
            onSearch: (query) => _search(context, query),
          ),
        ],
      ),
    );
  }

  //
}

class const _Results({
  required final ConcordanceQuery query,
  required final int offset,
  required final bool locked,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) {
    final provider = concordanceSettingsProvider;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        _QuerySummary(query: query, locked: locked),
        const Divider(height: 1),
        Expanded(
          child: ref
              .watch(provider)
              .when(
                data: (settings) => _Page(
                  query: query,
                  offset: offset,
                  size: settings.pageSize,
                  locked: locked,
                ),
                loading: showLoading,
                error: showError(ref, provider),
              ),
        ),
      ],
    );
  }

  //
}

/// [size] hits from [offset] on
class const _Page({
  required final ConcordanceQuery query,
  required final int offset,
  required final int size,
  required final bool locked,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) {
    final provider = concordanceHitsProvider(query, offset, size);
    return ref
        .watch(provider)
        .when(
          data: (hits) => hits == null
              ? const _LostPart()
              : _HitList(
                  query: query,
                  provider: provider,
                  hits: hits,
                  pageSize: size,
                  locked: locked,
                ),
          loading: showLoading,
          error: showError(ref, provider),
        );
  }

  //
}

/// Stands in for the hits of a part without a certain match in the work's current text
class const _LostPart() extends StatelessWidget {
  //
  @override
  Widget build(context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: Text(
        "The work's current text has no part that is certainly this one. "
        'Edit the search to pick it again.',
        textAlign: .center,
      ),
    ),
  );

  //
}

/// The searched phrase and scope. Tapping it edits the query (over the hits on
/// wide windows; back is for editing it alone), or shows it whole when [locked]
class const _QuerySummary({
  required final ConcordanceQuery query,
  required final bool locked,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) {
    final theme = Theme.of(context);
    final margin = _margin(context);
    final catalog = ref.watch(libraryCatalogProvider).value;
    final part = query.part;
    final subdivision = part == null ? null : ref.watch(currentSubdivisionProvider(part)).value;
    return InkWell(
      onTap: () => _open(context),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(margin, 8, margin - 8, 8),
        child: Row(
          children: [
            const Icon(Icons.manage_search),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(describePhrase(query), maxLines: 2, overflow: TextOverflow.ellipsis),
                  Text(
                    describeScope(query, catalog, subdivision),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: locked ? 'See the search' : 'Edit the search',
              icon: Icon(locked ? Icons.info_outline : Icons.edit),
              onPressed: () => _open(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context) =>
      locked ? showQueryDetails(context, query) : _edit(context);

  /// In a dialog on wide windows. On narrow ones, where it would cover the
  /// hits anyway, back on the form under them, which holds their query
  Future<void> _edit(BuildContext context) async {
    if (Breakpoints.mediumAndUp.isActive(context)) {
      final edited = await showQueryEditorDialog(context, query);
      if (edited != null && context.mounted) {
        _search(context, edited);
      }
    } else {
      await Navigator.maybePop(context);
    }
  }

  //
}

class const _HitList({
  required final ConcordanceQuery query,
  required final ConcordanceHitsProvider provider,
  required final ConcordanceHits hits,
  required final int pageSize,
  required final bool locked,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) {
    final catalog = ref.watch(libraryCatalogProvider).value;
    final labels = catalog == null ? const <String, String>{} : workLabels(catalog);
    final showMacrons =
        (ref.watch(readerSettingsProvider).value ?? const ReaderSettings.defaults()).showMacrons;
    final count = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
    final wide = Breakpoints.mediumAndUp.isActive(context);
    final margin = _margin(context);
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(margin, 0, margin - 8, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _range(hits, count),
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              ChoiceMenu<ConcordanceSort>(
                labelsByChoice: sortLabels,
                current: query.sort,
                onPicked: (sort) => _search(context, query.withSort(sort), locked: locked),
                buttonBuilder: (openOrClose) => IconButton(
                  tooltip: 'Sort',
                  icon: const Icon(Icons.sort),
                  onPressed: openOrClose,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: hits.hits.isEmpty
              ? const Center(child: Text('No hits for this search.'))
              : Material(
                  //keep row hover/press ink clipped to the scrolling list
                  type: MaterialType.transparency,
                  child: ListView.separated(
                    itemCount: hits.hits.length,
                    separatorBuilder: (_, _) => wide ? const SizedBox.shrink() : const Divider(),
                    itemBuilder: (context, index) {
                      final hit = hits.hits[index];
                      final work = labels[hit.workId] ?? '';
                      final text = _HitText(hit, showMacrons: showMacrons);
                      return InkWell(
                        onTap: () => _openInReader(context, hit),
                        child: wide
                            ? _KwicLine(work: work, hit: hit, text: text, margin: margin)
                            : _HitCard(work: work, hit: hit, text: text, margin: margin),
                      );
                    },
                  ),
                ),
        ),
        const Divider(height: 1),
        Row(
          mainAxisAlignment: .center,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              tooltip: 'Previous page',
              visualDensity: .compact,
              onPressed: hits.offset > 0
                  ? () => _search(
                      context,
                      query,
                      offset: max(0, hits.offset - pageSize),
                      locked: locked,
                    )
                  : null,
            ),
            Text(_range(hits, count)),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              tooltip: 'Next page',
              visualDensity: .compact,
              onPressed: hits.hasNextPage
                  ? () => _search(
                      context,
                      query,
                      offset: hits.offset + pageSize,
                      locked: locked,
                    )
                  : null,
            ),
          ],
        ),
      ],
    );
  }

  /// "1–50 of 1,234 hits", or "No hits"
  String _range(ConcordanceHits hits, NumberFormat count) {
    final first = count.format(hits.offset + 1);
    final last = count.format(hits.offset + hits.hits.length);
    final total = hits.total;
    return hits.hits.isEmpty
        ? 'No hits'
        : '$first–$last of ${count.format(total)} hit${total == 1 ? '' : 's'}';
  }

  /// Opens the reader where the hit can be seen, with marks on its words.
  ///
  /// After a commit to the library since the search, only the list changes, to the new hits.
  Future<void> _openInReader(BuildContext context, ConcordanceHit hit) async {
    log.info(() => 'opening $hit in the reader');
    final providers = ProviderScope.containerOf(context, listen: false);
    final start = await _pageStart(providers, hit);
    if (start != null && context.mounted && _areHitsCurrent(providers)) {
      await ReaderRoute(
        hit.workId,
        startingPoint: start,
        highlights: hit.slotIndices,
      ).push<void>(context);
    }
  }

  bool _areHitsCurrent(ProviderContainer providers) {
    final page = providers.read(provider);
    return !page.isLoading && identical(page.value, hits);
  }

  /// Returns the token that starts the reader's page for [hit], never between a word and its signs,
  /// or `null` for a hit no longer in the text.
  Future<int?> _pageStart(ProviderContainer providers, ConcordanceHit hit) async {
    final readingStart = await providers.read(
      readingStartProvider(hit.workId, hit.firstIdx).future,
    );
    final segments = await providers.read(
      workContentsProvider(
        hit.workId,
        readingStart - PageUnits.segmentsReadBeforeAnIndex,
        hit.lastIdx,
      ).future,
    );
    final wordsOfTheText = segments.map((segment) => (segment.idx, segment.word)).toSet();
    final tappedWords = hit.match.where(hit.isSlot).map((token) => (token.idx, token.word));
    // The signal of a commit can come after the text of that commit
    final isInTheText = wordsOfTheText.containsAll(tappedWords);
    final position = segments.indexWhere((segment) => segment.idx == readingStart);
    return isInTheText ? segments.asMap()[PageUnits(segments).skipSplitUnit(position)]?.idx : null;
  }

  //
}

double _margin(BuildContext context) => Breakpoints.mediumAndUp.isActive(context)
    ? Breakpoints.mediumAndUp.margin
    : Breakpoints.small.margin;

/// The text of a hit, split around its words and spaced like the reader, with
/// a slash where a line (a verse, a title...) ends, as when quoting verse
class _HitText(
  final ConcordanceHit hit, {
  required final bool showMacrons,
}) {
  //
  static const _lineBreak = ' / ';

  /// Each token of the context as shown, and what separates it from the one
  /// before: a line break, a space, or nothing before punctuation and inside a contraction
  late final Map<int, ({String gap, String text})> _shown = Map.fromEntries(
    hit.context.indexed.map((entry) {
      final (i, token) = entry;
      final followsContractionApostrophe =
          i > 1 &&
          isContractionApostrophe(
            hit.context[i - 1].word,
            wordBeforeIsPrintedShort: hit.context[i - 2].isPrintedShort,
            wordAfterIsPrintedShort: token.isPrintedShort,
          );
      final gap = switch (i == 0 ? null : hit.context[i - 1]) {
        null => '',
        final previous when previous.reference != token.reference => _lineBreak,
        final previous
            when signsWithoutSpaceBefore.any(token.word.startsWith) ||
                isGreekRaisedPoint(token.word, wordBefore: previous.word) ||
                isDividedWordHyphen(
                  token.word,
                  wordBeforeIsPrintedShort: previous.isPrintedShort,
                ) ||
                signsWithoutSpaceAfter.any(previous.word.endsWith) ||
                followsContractionApostrophe =>
          '',
        _ => ' ',
      };
      final text = showMacrons ? token.macronizedWord : token.word;
      return MapEntry(token.idx, (gap: gap, text: text));
    }),
  );

  /// The text before the hit, at most [words] tokens of it. Ends with a slash
  /// when the hit starts a line
  List<TextSpan> before(TextStyle lineBreakStyle, {int? words}) {
    final tokens = hit.before.toList();
    final shown = words == null ? tokens : tokens.sublist(max(0, tokens.length - words));
    final hitStartsLine = _shown[hit.firstIdx]?.gap == _lineBreak;
    return [
      ..._spans(shown, lineBreakStyle),
      if (hitStartsLine && shown.isNotEmpty)
        TextSpan(text: _lineBreak.trimRight(), style: lineBreakStyle),
    ];
  }

  /// Whether there are more than [words] tokens before the hit
  bool moreBefore(int words) => hit.before.length > words;

  /// Whether there are more than [words] tokens after the hit
  bool moreAfter(int words) => hit.after.length > words;

  /// The hit, its slots emphasized, followed by at most [words] tokens
  List<TextSpan> matchAndAfter(TextStyle slotStyle, TextStyle lineBreakStyle, {int? words}) {
    final after = hit.after.toList();
    return _spans(
      [...hit.match, ...(words == null ? after : after.take(words))],
      lineBreakStyle,
      style: (token) => hit.isSlot(token) ? slotStyle : null,
    );
  }

  /// [tokens] with what separates them, except before the first one
  List<TextSpan> _spans(
    List<ConcordanceToken> tokens,
    TextStyle lineBreakStyle, {
    TextStyle? Function(ConcordanceToken token)? style,
  }) => tokens.indexed.expand((entry) {
    final (i, token) = entry;
    final shown = _shown[token.idx]!;
    final gap = i == 0 ? '' : shown.gap;
    return [
      if (gap.isNotEmpty) TextSpan(text: gap, style: gap == _lineBreak ? lineBreakStyle : null),
      TextSpan(text: shown.text, style: style?.call(token)),
    ];
  }).toList();

  //
}

/// The work (author · title), cut short if needed, then the hit's reference,
/// always whole
class const _Source({
  required final String work,
  required final String reference,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return Row(
      children: [
        Flexible(
          child: Text(work, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
        ),
        Text(' · $reference', maxLines: 1, style: style),
      ],
    );
  }

  //
}

/// On wide windows: the source, then the hit's words lined up with every other
/// hit's, the text before them to the left and after them to the right
class const _KwicLine({
  required final String work,
  required final ConcordanceHit hit,
  required final _HitText text,
  required final double margin,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) {
    final theme = Theme.of(context);
    final body = theme.textTheme.bodyLarge;
    final slotStyle = TextStyle(fontWeight: .bold, color: theme.colorScheme.primary);
    final lineBreakStyle = TextStyle(color: theme.colorScheme.outline);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: margin, vertical: 8),
      child: Row(
        crossAxisAlignment: .baseline,
        textBaseline: .alphabetic,
        children: [
          SizedBox(
            width: 200,
            child: _Source(work: work, reference: hit.reference),
          ),
          SizedBox(width: margin),
          Expanded(
            flex: 2,
            child: _FadingEdge(
              atStart: true,
              child: ClipRect(
                child: OverflowBox(
                  alignment: AlignmentDirectional.centerEnd,
                  // Only the text's own width: a short one ends at the hit too
                  minWidth: 0,
                  maxWidth: double.infinity,
                  fit: OverflowBoxFit.deferToChild,
                  child: Text.rich(
                    TextSpan(children: text.before(lineBreakStyle)),
                    maxLines: 1,
                    softWrap: false,
                    style: body,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: _FadingEdge(
              atStart: false,
              child: Text.rich(
                TextSpan(children: text.matchAndAfter(slotStyle, lineBreakStyle)),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.clip,
                style: body,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //
}

/// On narrow windows: the source above a few lines of text around the hit
class const _HitCard({
  required final String work,
  required final ConcordanceHit hit,
  required final _HitText text,
  required final double margin,
}) extends StatelessWidget {
  //
  /// Tokens of context on each side
  static const _before = 6;
  static const _after = 10;

  @override
  Widget build(context) {
    final theme = Theme.of(context);
    final slotStyle = TextStyle(fontWeight: .bold, color: theme.colorScheme.primary);
    final lineBreakStyle = TextStyle(color: theme.colorScheme.outline);
    final before = text.before(lineBreakStyle, words: _before);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: margin, vertical: 8),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          _Source(work: work, reference: hit.reference),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              children: [
                if (text.moreBefore(_before)) const TextSpan(text: '… '),
                ...before,
                if (before.isNotEmpty) const TextSpan(text: ' '),
                ...text.matchAndAfter(slotStyle, lineBreakStyle, words: _after),
                if (text.moreAfter(_after)) const TextSpan(text: ' …'),
              ],
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }

  //
}

/// Fades [child] out towards its start or end edge, where the text is cut
class const _FadingEdge({
  required final bool atStart,
  required final Widget child,
}) extends StatelessWidget {
  //
  static const double _fade = 24;

  @override
  Widget build(context) => ShaderMask(
    blendMode: .dstIn,
    shaderCallback: (bounds) {
      final stop = min(1, _fade / max(bounds.width, 1)).toDouble();
      return LinearGradient(
        begin: atStart ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
        end: atStart ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
        colors: const [Colors.transparent, Colors.black],
        stops: [0, stop],
      ).createShader(bounds, textDirection: Directionality.of(context));
    },
    child: child,
  );

  //
}
