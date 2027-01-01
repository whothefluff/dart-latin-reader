import 'dart:async';
import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../logger.dart';
import '../../../component/library/printed_numeral.dart';
import '../../../component/library/proper_noun_state.dart';
import '../../../component/library/reading_places_api.dart';
import '../../../component/library/reading_start_api.dart';
import '../../../component/library/semivowel_orthography.dart';
import '../../../component/library/subdivision_type.dart';
import '../../../component/library/work_contents_api.dart';
import '../../../component/library/work_details_api.dart';
import '../../../component/morph_analysis/enriched_morph_details_api.dart';
import '../../../component/morph_analysis/macronization.dart';
import '../../../component/morph_analysis/morphological_details_api.dart';
import '../../../component/morph_analysis/numeral_readings_api.dart';
import '../../../component/settings/reader_settings_api.dart';
import '../../../component/word_frequency/lookup_frequency_api.dart';
import '../../../external/provider_ext.dart';
import '../../app.dart';
import '../../router/config.dart';
import '../../widget/custom_adaptive_scaffold.dart';
import '../../widget/custom_adaptive_scaffold/adaptive_layout.dart';
import '../../widget/custom_adaptive_scaffold/adaptive_scaffold.dart';
import '../../widget/custom_adaptive_scaffold/breakpoints.dart';
import '../../widget/custom_adaptive_scaffold/slot_layout.dart';
import '../../widget/page_scaffold.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';
import '../settings/settings_shell_page.dart' show SettingsTab;
import 'page_segments.dart';
import 'reader_input.dart';
import 'selection_lookups.dart';
import 'work_index_sheet.dart';

/// Line terminator that will be stable across all platforms even after rendering
const _lineTerminator = '\n';

const _blank = ' ';

enum _PageFlow() {
  previous,
  next,
}

class const TextPage(
  final String workId, {
  super.key,

  /// Where the first page starts at.
  /// The beginning of the work when `null`.
  final int? startingPoint,

  /// Tokens marked on a page
  final List<int> highlights = const [],

  /// Whether the work's reading places follow the visit
  final bool savesReadingPlaces = false,
}) extends ConsumerStatefulWidget {
  //
  @override
  TextPageState createState() => TextPageState();
  //
}

class TextPageState() extends ConsumerState<TextPage> with RestorationMixin {
  //
  /// Fetch buffer for pagination. Grows when necessary to be reused by later pages
  static const _initialBufferSize = 250;
  late int _lastIndex; // Highest token index, punctuation included
  int _bufferSize = _initialBufferSize;
  var _currentFirstVisibleIndex = 0;
  var _currentLastVisibleIndex = 0;
  var _fromIndex = 0;
  var _contentGeneration = 0;
  var _pageReady = false;
  var _indexOpen = false;
  var _navMenuOpen = false;
  int _toIndex = _initialBufferSize - 1;
  _PageFlow _pageFlow = _PageFlow.next;

  // An opening has the page flow of a page turn forward, so the flow can't tell the two apart
  var _cameByTurnForwardOrJump = false;

  final _restorablePageStart = RestorableIntN(null);

  @override
  String get restorationId => 'reader';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_restorablePageStart, 'pageStart');
    _restartAt(_restorablePageStart.value ?? widget.startingPoint ?? 0);
  }

  @override
  void dispose() {
    _restorablePageStart.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    final workProvider = ref.watch(workDetailsProvider(widget.workId));
    //the scaffold wraps both stages so the loading and error states are padded too
    return SafeBodyScaffold(
      //keep outside the loading/data/error content so its FocusScope survives page replacement
      body: ReaderKeysAndWheel(
        onNext: _loadNextPage,
        onPrevious: _loadPreviousPage,
        onOpenMenu: _openMenu,
        child: workProvider.when(
          skipLoadingOnReload: true, // keep the page and its selection
          data: (work) {
            _lastIndex = work.lastIndex;
            return _fromIndex > work.lastIndex ? _contentsFromTheLastVerse(work) : _contents(work);
          },
          loading: showLoading,
          error: showError(ref, workDetailsProvider(widget.workId)),
        ),
      ),
    );
  }

  /// Moves a page that a cut of the edition has left past the end of the text.
  Widget _contentsFromTheLastVerse(WorkDetails work) {
    final lastVerseStart = readingStartProvider(widget.workId, work.lastIndex);
    return ref
        .watch(lastVerseStart)
        .when(
          data: (start) {
            _restartAt(start);
            return _contents(work);
          },
          loading: showLoading,
          error: showError(ref, lastVerseStart),
        );
  }

  Widget _contents(WorkDetails work) {
    final segmentsProvider = ref.watch(workContentsProvider(widget.workId, _fromIndex, _toIndex));
    return segmentsProvider.when(
      skipLoadingOnReload: true, // keep the page and its selection
      data: (segments) => _withFrequencies(segments, work.editionSemivowelOrthography),
      loading: showLoading,
      error: showError(ref, workContentsProvider(widget.workId, _fromIndex, _toIndex)),
    );
  }

  /// Waits for the frequencies only while common or uncommon words are marked
  Widget _withFrequencies(
    WorkContentsSegments segments,
    SemivowelOrthography editionSemivowelOrthography,
  ) {
    final (:marks, :scope) = ref.watch(
      readerSettingsProvider.select(
        (settings) => (
          marks: settings.value?.marksFrequencies ?? false,
          scope: settings.value?.frequencyScope ?? const ReaderSettings.defaults().frequencyScope,
        ),
      ),
    );
    final provider = lookupFrequenciesProvider(
      widget.workId,
      scope,
      LookupForms(segments.map((segment) => segment.lookupForm).nonNulls),
    );
    return marks
        ? ref
              .watch(provider)
              .when(
                skipLoadingOnReload: true, // keep the page and its selection
                data: (frequencies) =>
                    _buildResponsiveContent(segments, frequencies, editionSemivowelOrthography),
                loading: showLoading,
                error: showError(ref, provider),
              )
        : _buildResponsiveContent(segments, null, editionSemivowelOrthography);
  }

  Widget _buildResponsiveContent(
    WorkContentsSegments segments,
    LookupFrequencies? frequencies,
    SemivowelOrthography editionSemivowelOrthography,
  ) => LayoutBuilder(
    builder: (context, pageConstraints) {
      //keep the generation that produced these segments (so stale callbacks can be ignored)
      final generation = _contentGeneration;
      return _StyledWordList(
        key: ValueKey((widget.workId, generation)), // Recreate selection state after explicit nav
        segments: segments,
        frequencies: frequencies,
        editionSemivowelOrthography: editionSemivowelOrthography,
        highlights: widget.highlights,
        onNavigateNext: _loadNextPage,
        onNavigatePrevious: _loadPreviousPage,
        onOpenMenu: _openMenu,
        onVisibleIndicesChanged: (first, last, {required fitsWholeBuffer}) => _updateVisibleIndices(
          first,
          last,
          fitsWholeBuffer: fitsWholeBuffer,
          generation: generation,
        ),
        pageFlow: _pageFlow,
        geometry: ReaderGeometry.inWindow(context, pageConstraints.maxWidth),
      );
    },
  );

  // A reader gets new layouts while it closes, in a hidden tab, and under its menu, whose flag
  // holds for the contents and the settings behind it too
  bool get _isOnScreen => !_navMenuOpen && isTopPageOfOpenTab(context);

  void _updateVisibleIndices(
    int first,
    int last, {
    required bool fitsWholeBuffer,
    required int generation,
  }) {
    final isCurrentContent = mounted && generation == _contentGeneration;
    final isWithinBuffer = first >= _fromIndex && last <= _toIndex && first <= last;
    final isBufferCut = switch (_pageFlow) {
      _PageFlow.next => _toIndex < _lastIndex,
      _PageFlow.previous => _fromIndex > 0,
    };
    // A page holding the whole buffer may break at the cut instead of at a real
    // break, and there's more text it could show
    final needsMoreText = fitsWholeBuffer && isBufferCut;
    if (isCurrentContent && isWithinBuffer && needsMoreText) {
      _growBuffer();
    } else if (isCurrentContent && isWithinBuffer) {
      log.info(() => 'displaying range ($first - $last)');
      _currentFirstVisibleIndex = first;
      _currentLastVisibleIndex = last;
      _pageReady = true;
      _shrinkBufferIfOversized(first, last, fitsWholeBuffer: fitsWholeBuffer);
      if (_isOnScreen) {
        _restorablePageStart.value = first;
        _savePageOnScreen(
          (first: first, last: last),
          cameByTurnForwardOrJump: _cameByTurnForwardOrJump,
        );
      }
    }
  }

  void _savePageOnScreen(TokenRange page, {required bool cameByTurnForwardOrJump}) => unawaited(
    _updateReadingPlaces(
      page,
      (places) => places.withPageOnScreen(
        page,
        cameByTurnForwardOrJump: cameByTurnForwardOrJump,
        lastIndex: _lastIndex,
      ),
    ),
  );

  void _saveTurnForward() {
    final page = (first: _currentFirstVisibleIndex, last: _currentLastVisibleIndex);
    unawaited(
      _updateReadingPlaces(
        page,
        (places) => places.withTurnForwardFrom(page, lastIndex: _lastIndex),
      ),
    );
  }

  /// Saves the result of [change] over the saved places, or over a first visit at [page].
  Future<void> _updateReadingPlaces(
    TokenRange page,
    ReadingPlaces Function(ReadingPlaces places) change,
  ) async {
    if (widget.savesReadingPlaces) {
      final provider = readingPlacesProvider(widget.workId);
      // In place of ref, because the reader can close during the wait
      final container = ProviderScope.containerOf(context, listen: false);
      // A restored app opens the reader before the work's page has loaded the places
      await container.read(provider.future);
      // Not the future's value, because an earlier page can have waited for it too
      final savedPlaces = container.read(provider).requireValue;
      await container
          .read(provider.notifier)
          .updatePlaces(change(savedPlaces ?? ReadingPlaces.firstVisit(page.first)));
    }
  }

  /// Refetches the current page with twice as many tokens
  void _growBuffer() {
    log.info(() => 'page holds all $_bufferSize fetched tokens, fetching more');
    setState(() {
      _contentGeneration++;
      _pageReady = false;
      _bufferSize *= 2;
      switch (_pageFlow) {
        case _PageFlow.next:
          _toIndex = min(_fromIndex + _bufferSize - 1, _lastIndex);
        case _PageFlow.previous:
          _fromIndex = max(0, _toIndex - _bufferSize + 1);
      }
    });
  }

  /// Halves the buffer when a full page uses a quarter of it or less
  void _shrinkBufferIfOversized(int first, int last, {required bool fitsWholeBuffer}) {
    // Only a page cut short by the viewport tells how much a page holds. One
    // that holds the whole buffer may just have reached the end of the work
    final pageTokens = last - first + 1;
    final isOversized = !fitsWholeBuffer && pageTokens * 4 <= _bufferSize;
    if (isOversized && _bufferSize > _initialBufferSize) {
      _bufferSize = max(_initialBufferSize, _bufferSize ~/ 2);
      log.info(() => 'page holds $pageTokens tokens, fetching $_bufferSize from now on');
    }
  }

  void _loadNextPage() {
    log.info(() => 'attempting to navigate to next page');
    if (_pageReady && _currentLastVisibleIndex < _lastIndex) {
      _saveTurnForward();
      setState(() {
        _contentGeneration++;
        _pageReady = false;
        _pageFlow = _PageFlow.next;
        _cameByTurnForwardOrJump = true;
        _fromIndex = _currentLastVisibleIndex + 1;
        _toIndex = min(_currentLastVisibleIndex + _bufferSize, _lastIndex);
      });
    }
  }

  void _loadPreviousPage() {
    log.info(() => 'attempting to navigate to previous page');
    if (_pageReady && _currentFirstVisibleIndex > 0) {
      setState(() {
        _contentGeneration++;
        _pageReady = false;
        _pageFlow = _PageFlow.previous;
        _cameByTurnForwardOrJump = false;
        _currentLastVisibleIndex = _currentFirstVisibleIndex - 1;
        _fromIndex = max(0, _currentLastVisibleIndex - _bufferSize + 1);
        _toIndex = _currentLastVisibleIndex;
      });
    }
  }

  @override
  void didUpdateWidget(TextPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.workId != widget.workId || oldWidget.startingPoint != widget.startingPoint) {
      _restartAt(widget.startingPoint ?? 0);
    }
  }

  /// Discards the current page and lays out a new one from [start]
  void _restartAt(int start) {
    _contentGeneration++;
    _pageReady = false;
    _currentFirstVisibleIndex = start;
    _currentLastVisibleIndex = start;
    _fromIndex = start;
    _toIndex = start + _bufferSize - 1;
    _pageFlow = _PageFlow.next;
    _cameByTurnForwardOrJump = false;
  }

  Future<void> _openMenu() async {
    final canOpen = !_navMenuOpen;
    if (canOpen) {
      _navMenuOpen = true;
      try {
        ContextMenuController.removeAny();
        final navigationShell = StatefulNavigationShell.of(context);
        //the menu closes registers what to do, but it doesn't run yet
        final action = await showDialog<Future<void> Function()>(
          context: context,
          useSafeArea: false,
          animationStyle: const AnimationStyle(duration: Duration(milliseconds: 250)),
          builder: (menuContext) => _NavMenuModal(
            scaffoldKey: customAdaptiveScaffoldKey,
            onNavigate: (index) => _closeMenu(
              menuContext,
              () async => navigationShell.goBranch(
                index,
                //navigate to the initial location when tapping the item that is already active
                initialLocation: index == navigationShell.currentIndex,
              ),
            ),
            onIndex: () => _closeMenu(menuContext, _openIndex),
            onSettings: () => _closeMenu(
              menuContext,
              () async => await const SettingsRoute(tab: SettingsTab.library).push<void>(context),
            ),
            onBack: () => _closeMenu(menuContext, () async => context.pop()),
          ),
        );
        if (mounted && action != null) {
          await action();
        }
      } finally {
        // Built again, because the page on screen can have a layout from under the menu
        if (mounted) {
          setState(() => _navMenuOpen = false);
        }
      }
    }
  }

  /// Only the first choice closes the menu (popping again while it closes would pop the reader)
  void _closeMenu(BuildContext menuContext, Future<void> Function() action) {
    if (ModalRoute.isCurrentOf(menuContext) ?? false) {
      Navigator.of(menuContext).pop(action);
    }
  }

  Future<void> _openIndex() async {
    final canOpen = !_indexOpen;
    if (canOpen) {
      _indexOpen = true;
      final workId = widget.workId;
      try {
        ContextMenuController.removeAny();
        final work = ref.read(workDetailsProvider(workId)).value;
        final settings = ref.read(readerSettingsProvider).value ?? const ReaderSettings.defaults();
        final selected = await showWorkIndex(
          context: context,
          workId: workId,
          workName: work?.name ?? 'This work',
          semivowelOrthography: settings.semivowelOrthographyFor(
            work?.editionSemivowelOrthography ?? SemivowelOrthography.allVocalicConsonantal,
          ),
          currentIndex: _currentFirstVisibleIndex,
        );
        // The displayed work may have changed while the sheet was open
        final target = mounted && widget.workId == workId && selected?.workId == workId
            ? selected
            : null;
        if (target != null) {
          _jumpToIndex(target.fromIndex);
        }
      } finally {
        _indexOpen = false;
      }
    }
  }

  void _jumpToIndex(int tokenIndex) {
    final hasContent = _lastIndex >= 0;
    if (hasContent) {
      final target = tokenIndex.clamp(0, _lastIndex);
      log.info(() => 'Jumping to token $target in ${widget.workId}');
      setState(() {
        _contentGeneration++;
        _pageReady = false;
        _pageFlow = _PageFlow.next; //the selected subdivision starts the page
        _cameByTurnForwardOrJump = true;
        _fromIndex = target;
        _toIndex = min(target + _bufferSize - 1, _lastIndex);
        _currentFirstVisibleIndex = target;
        _currentLastVisibleIndex = target;
      });
    }
  }

  //
}

class _TextRenderer(
  final ThemeData theme,
  final WorkContentsSegments workSegments,
  final ReaderSettings readerSettings,
  final SemivowelOrthography semivowelOrthography,

  /// Token indices to mark
  final List<int> highlights,

  /// `null` unless common or uncommon words are marked
  final FrequencyBands? bands,
) {
  //
  static const _empty = '';

  /// Keeps faded text above 4.5:1 contrast on the page, in both themes
  static const _uncommonAlpha = 0.65;

  /// Should be used to open every page no matter what preceded its first segment
  static const String _pageStartBreak = _lineTerminator;

  /// Theme style for a block of [type]
  TextStyle _themeStyle(SubdivisionType type) => switch (type) {
    SubdivisionType.book => textTheme.headlineSmall!,
    SubdivisionType.act => textTheme.headlineSmall!,
    SubdivisionType.prologue => textTheme.titleMedium!,
    SubdivisionType.epilogue => textTheme.titleMedium!,
    SubdivisionType.poem => textTheme.titleMedium!,
    SubdivisionType.chapter => textTheme.titleMedium!,
    SubdivisionType.section => textTheme.titleSmall!,
    SubdivisionType.scene => textTheme.titleMedium!,
    SubdivisionType.letter => textTheme.titleMedium!,
    SubdivisionType.oration => textTheme.headlineSmall!,
    SubdivisionType.lineGroup => textTheme.bodyLarge!,
    SubdivisionType.speech => textTheme.titleSmall!,
    SubdivisionType.title => textTheme.bodyMedium!,
    SubdivisionType.verse => textTheme.bodyLarge!,
    SubdivisionType.paragraph => textTheme.bodyMedium!,
  };

  TextTheme get textTheme => theme.textTheme;

  String _getSpace(int index, WorkContentsSegment segment) =>
      isSpacedFromNext(
        index > 0 ? workSegments[index - 1] : null,
        segment,
        index + 1 < workSegments.length ? workSegments[index + 1] : null,
      )
      ? _blank
      : _empty;

  List<TextSpan> createSpans() {
    final baseTextStyle = TextStyle(
      fontFamily: readerSettings.fontFamily,
      fontSize: readerSettings.fontSize,
      height: readerSettings.lineHeight,
      letterSpacing: readerSettings.letterSpacing,
      wordSpacing: readerSettings.wordSpacing,
    );
    final font = readerSettings.fontFamily;
    final regularFamily = font == null ? null : GoogleFontsLite.getFont(font).fontFamily;
    return workSegments.mapIndexed((i, segment) {
      final previousSegment = i > 0 ? workSegments[i - 1] : null;
      final currStyle = segment.typ;
      // Merge the theme style for this block (e.g. TITL vs VERS) with the user settings
      final blockThemeStyle = _themeStyle(currStyle);
      final mergedStyle = blockThemeStyle.merge(baseTextStyle);
      final finalStyle = font != null
          ? _withFallbackTo(regularFamily, GoogleFontsLite.getFont(font, textStyle: mergedStyle))
          : mergedStyle;
      // Pagination expects one outer span per segment
      return TextSpan(
        text:
            _lineTerminator * lineBreaksBefore(previousSegment, segment) +
            indentAtNodeRowStart(segment),
        style: finalStyle,
        children: [
          ..._wordSpans(segment, finalStyle.color ?? theme.colorScheme.onSurface),
          TextSpan(text: _getSpace(i, segment)),
        ],
      );
    }).toList();
  }

  /// Returns [style] with [regularFamily] ahead of its other fallbacks, unless it's in that family.
  TextStyle _withFallbackTo(String? regularFamily, TextStyle style) =>
      style.fontFamily == regularFamily
      ? style
      : style.copyWith(
          // google_fonts downloads each weight apart, so a title's can be missing offline
          fontFamilyFallback: [?regularFamily, ...?style.fontFamilyFallback],
        );

  /// Spans for segments [first]..[last], as laid out on a page
  static List<TextSpan> pageSpans(
    List<TextSpan> spans,
    WorkContentsSegments segments,
    int first,
    int last,
  ) {
    final opening = spans[first];
    return [
      TextSpan(
        text: _pageStartBreak + indentAtNodeRowStart(segments[first]),
        style: opening.style,
        children: opening.children,
      ),
      ...spans.sublist(first + 1, last + 1),
    ];
  }

  /// Letter spans for [segment], colored by frequency and inside a marked span when highlighted
  List<TextSpan> _wordSpans(WorkContentsSegment segment, Color textColor) {
    final mask = readerSettings.showMacrons ? segment.uncertaintyBitMask : 0;
    final uncertainStyle = TextStyle(
      decoration: TextDecoration.underline,
      decorationStyle: TextDecorationStyle.wavy,
      decorationColor: theme.colorScheme.primary,
      decorationThickness: 1,
    );
    final shown = shownLetters(
      segment,
      semivowelOrthography,
      showMacrons: readerSettings.showMacrons,
      showIctus: readerSettings.showIctus,
    );
    // mask bits follow the stored characters, and shownLetters writes one string for each
    final letters = mask == 0
        ? [TextSpan(text: shown.join())]
        : shown.mapIndexed((i, letter) {
            final isUncertain = ((mask >> i) & 1) != 0;
            return TextSpan(
              text: letter,
              style: isUncertain ? uncertainStyle : null,
            );
          }).toList();
    final isHighlighted = highlights.contains(segment.idx);
    //color and background do not affect pagination
    final highlightStyle = TextStyle(
      backgroundColor: theme.colorScheme.tertiaryContainer,
      color: theme.colorScheme.onTertiaryContainer,
    );
    final frequencyColor = _frequencyColor(
      segment,
      isHighlighted ? theme.colorScheme.onTertiaryContainer : textColor,
    );
    final colored = frequencyColor == null
        ? letters
        : [
            TextSpan(
              style: TextStyle(color: frequencyColor),
              children: letters,
            ),
          ];
    return isHighlighted ? [TextSpan(style: highlightStyle, children: colored)] : colored;
  }

  /// Primary for common words, a faded [textColor] for uncommon ones, null for the rest
  Color? _frequencyColor(WorkContentsSegment segment, Color textColor) =>
      switch (_bandOf(segment)) {
        FrequencyBand.common => theme.colorScheme.primary,
        FrequencyBand.uncommon => textColor.withValues(alpha: _uncommonAlpha),
        null => null,
      };

  FrequencyBand? _bandOf(WorkContentsSegment segment) {
    final lookupForm = segment.lookupForm;
    final macronLookupForm = segment.macronLookupForm;
    final bands = this.bands;
    return lookupForm == null || macronLookupForm == null || bands == null
        ? null
        : bands.bandOf(
            Lookup.of(
              lookupForm,
              segment.properNounState,
              isNumeral: segment.isNumeral,
              macronized: (form: macronLookupForm, uncertaintyBitMask: segment.uncertaintyBitMask),
            ),
          );
  }

  //
}

/// Analysis keys and the enriched morphological analyses found for them.
typedef _WordReadings = ({AnalysisKeys keys, EnrichedAnalyses analyses});

/// Wiktionary pages, morphology lookups, and macron comparison status for a word.
typedef _WordLookups = ({
  Set<String> wiktionaryPages,
  bool hasExpansion,
  String? shownNumeralValue,
  String shownLookupForm,
  Future<void> Function() openReadings,
  Future<void> Function() openReadingsIgnoringMacrons,
  ({bool pending, bool showIgnoringMacrons}) macronComparison,
});

/// A context menu button that opens a word's morphological analyses.
// Wrong report: the arguments of super are no constants
// ignore: prefer_const_constructors_in_immutables
class _WordDetailsButton({
  required String word,
  String? expansion,
  bool expansionStartsALine = false,
  String? numeralValue,
  required super.onPressed,
  required bool compact,
  bool ignoreMacrons = false,
}) extends ContextMenuButtonItem {
  this
    : super(
        label: labelFor(
          word,
          expansion: expansion,
          expansionStartsALine: expansionStartsALine,
          numeralValue: numeralValue,
          compact: compact,
          ignoreMacrons: ignoreMacrons,
        ),
      );

  static String labelFor(
    String word, {
    String? expansion,
    bool expansionStartsALine = false,
    String? numeralValue,
    required bool compact,
    required bool ignoreMacrons,
  }) {
    final gap = expansionStartsALine ? '\n' : ' ';
    final value = numeralValue == null ? '' : ' ($numeralValue)';
    // The value goes before the expansion, because iOS and macOS cut the end of a long line
    return switch ((compact, ignoreMacrons)) {
      (true, false) when expansion != null => 'Morph$value:$gap$expansion',
      (true, false) => 'Morph',
      (true, true) => 'Morph (plain)',
      (false, false) when expansion != null => 'See details$value for$gap$expansion',
      (false, false) => 'See details for "$word"',
      (false, true) => 'See details ignoring macrons',
    };
  }

  static Future<void> openWord(
    Future<_WordReadings> Function() lookUp,
    BuildContext pageContext,
  ) async {
    ContextMenuController.removeAny();
    await lookUpThenOpen(
      pageContext,
      lookUp: lookUp,
      open: (readings) => _showReadings(readings, pageContext),
    );
  }

  static Future<void> _showReadings(_WordReadings readings, BuildContext pageContext) async {
    log.entry(args: [readings.keys]);
    if (readings.analyses.isNotEmpty) {
      log.exit<void>();
      await MorphologicalDataRoute(readings.keys).push<void>(pageContext);
    } else {
      log
        ..warning(() => 'Nothing found when using morph data button with ${readings.keys}')
        ..exit(
          r: ScaffoldMessenger.of(pageContext).showSnackBar(
            const SnackBar(
              content: Text('Not found'),
            ),
          ),
        );
    }
  }

  static Future<void> openNumeral(
    String expansion,
    BuildContext pageContext, {
    required bool matchMacrons,
    required PrintedNumeral printedNumeral,
  }) async {
    ContextMenuController.removeAny();
    await lookUpThenOpen(
      pageContext,
      lookUp: () => ProviderScope.containerOf(
        pageContext,
        listen: false,
      ).readRetryingFailures(numeralReadingsProvider(expansion, matchMacrons: matchMacrons)),
      open: (_) => NumeralReadingsRoute(
        expansion,
        matchMacrons: matchMacrons,
        printedNumeral: printedNumeral,
      ).push<void>(pageContext),
    );
  }

  //
}

/// A context menu button that opens an English Wiktionary entry.
// Wrong report: the arguments of super are no constants
// ignore: prefer_const_constructors_in_immutables
class _WiktionaryButton({
  required String page,
  required BuildContext pageContext,
  required bool compact,
}) extends ContextMenuButtonItem {
  this
    : super(
        label: labelFor(compact: compact),
        onPressed: () => open(page, pageContext),
      );

  static String labelFor({required bool compact}) =>
      compact ? 'Wiktionary' : 'Look up in Wiktionary';

  static Future<void> open(String page, BuildContext pageContext) async {
    log.entry(args: [page]);
    ContextMenuController.removeAny();
    try {
      if (await launchUrl(Uri.parse('https://en.wiktionary.org/wiki/$page#Latin'))) {
        log.exit<void>();
      } else {
        log.warning(() => 'Could not launch browser when using Wiktionary button');
        if (pageContext.mounted) {
          log.exit(
            r: ScaffoldMessenger.of(pageContext).showSnackBar(
              const SnackBar(content: Text('Could not launch browser')),
            ),
          );
        }
      }
    } on Exception catch (e) {
      log.catching(e);
      if (pageContext.mounted) {
        log.exit(
          r: ScaffoldMessenger.of(pageContext).showSnackBar(
            const SnackBar(content: Text('Browser error')),
          ),
        );
      }
    }
  }

  //
}

class const _VisibleSegmentRange._({
  required final int first,
  required final int last,

  /// The page could hold more than the buffer, so its edge at the cut may not
  /// be a real break
  required final bool fitsWholeBuffer,
}) {
  factory build(
    List<TextSpan> allSpans,
    WorkContentsSegments segments,
    _PageFlow pageFlow,
    BoxConstraints textConstraints,
    TextScaler textScaler,
    StrutStyle strutStyle,
  ) {
    //match the SelectableText strut so measurement and rendering use the same layout settings
    final painter = TextPainter(
      textDirection: .ltr,
      textScaler: textScaler,
      strutStyle: strutStyle,
    );
    try {
      final breaks = _PageBreaks(painter, allSpans, segments, textConstraints);
      return switch (pageFlow) {
        _PageFlow.next => breaks.pageFromStart(),
        _PageFlow.previous => breaks.pageToEnd(),
      };
    } finally {
      painter.dispose();
    }
  }

  //
}

/// Where a page over the fetched buffer may start or end
///
/// A page never splits a unit (a verse, a heading, or a word and the
/// signs right around it) and never separates a heading from the start of the
/// text it introduces. Neither rule may leave the page empty
class _PageBreaks(
  final TextPainter _painter,
  final List<TextSpan> _spans,
  final WorkContentsSegments _segments,
  final BoxConstraints _constraints,
) {
  //
  int get _length => _segments.length;

  /// The page that starts the buffer
  _VisibleSegmentRange pageFromStart() {
    // The page overflows from the first end that doesn't fit
    final lastFitting = _firstWhere(0, _length - 1, (end) => !_fits(0, end)) - 1;
    return _VisibleSegmentRange._(
      first: 0,
      // Keep a non-empty range even if one token exceeds the viewport
      last: PageUnits(_segments).settleEnd(max(0, lastFitting)),
      fitsWholeBuffer: lastFitting == _length - 1,
    );
  }

  /// The page that ends the buffer
  _VisibleSegmentRange pageToEnd() {
    final firstFitting = _firstWhere(0, _length - 1, (start) => _fits(start, _length - 1));
    return _VisibleSegmentRange._(
      // Keep a non-empty range even if one token exceeds the viewport
      first: PageUnits(_segments).settleStart(min(firstFitting, _length - 1)),
      last: _length - 1,
      fitsWholeBuffer: firstFitting == 0,
    );
  }

  bool _fits(int first, int last) {
    _painter
      ..text = TextSpan(children: _TextRenderer.pageSpans(_spans, _segments, first, last))
      ..layout(maxWidth: _constraints.maxWidth);
    return _painter.height <= _constraints.maxHeight;
  }

  /// Lowest index in [low]..[high] where [test] holds, or [high] + 1 when it
  /// never does. [test] must fail up to some index and hold from there on
  static int _firstWhere(int low, int high, bool Function(int) test) {
    final mid = (low + high) ~/ 2;
    return low > high
        ? low
        : test(mid)
        ? _firstWhere(low, mid - 1, test)
        : _firstWhere(mid + 1, high, test);
  }

  //
}

class const _StyledWordList({
  super.key,
  required final WorkContentsSegments segments,

  /// `null` unless common or uncommon words are marked
  required final LookupFrequencies? frequencies,
  required final SemivowelOrthography editionSemivowelOrthography,
  required final List<int> highlights,
  required final VoidCallback onNavigateNext,
  required final VoidCallback onNavigatePrevious,
  required final VoidCallback onOpenMenu,
  required final void Function(int, int, {required bool fitsWholeBuffer}) onVisibleIndicesChanged,
  required final _PageFlow pageFlow,
  required final ReaderGeometry geometry,
}) extends ConsumerStatefulWidget {
  //
  @override
  _StyledWordListState createState() => _StyledWordListState();
  //
}

class _StyledWordListState() extends ConsumerState<_StyledWordList> {
  //

  // TODO(whothefluff): add test that only passes with the mirrored gaps match
  /// [RenderEditable] implementation detail (verify with Flutter version)
  final _readerCaretGap = 1.0;
  final _readerCursorWidth = 2.0;
  final StrutStyle _readerStrut = StrutStyle.disabled;
  var _layoutRevision = 0;

  @override
  void initState() {
    super.initState();
    PaintingBinding.instance.systemFonts.addListener(_measurePageInLoadedFont);
  }

  @override
  void dispose() {
    PaintingBinding.instance.systemFonts.removeListener(_measurePageInLoadedFont);
    super.dispose();
  }

  @override
  Widget build(context) {
    _rebuildOnScreenSizeChange(context);
    final readerSettings =
        ref.watch(readerSettingsProvider).value ?? const ReaderSettings.defaults();
    final geometry = widget.geometry;
    return ReaderGestures(
      geometry: geometry,
      onNext: widget.onNavigateNext,
      onPrevious: widget.onNavigatePrevious,
      onOpenMenu: widget.onOpenMenu,
      textArea: geometry.hasMargins
          ? _buildStylizedTextArea(readerSettings)
          : _buildFullPageTextArea(readerSettings),
    );
  }

  Widget _buildFullPageTextArea(ReaderSettings settings) => Padding(
    padding: EdgeInsets.symmetric(horizontal: Breakpoints.small.margin),
    // Use a LayoutBuilder to get the correct constraints
    child: LayoutBuilder(builder: (ctx, constr) => _buildSelectionArea(ctx, constr, settings)),
  );

  Widget _buildStylizedTextArea(ReaderSettings settings) {
    const padding = EdgeInsets.only(left: 24, bottom: 14);
    return Card(
      child: Padding(
        padding: padding,
        // Use a LayoutBuilder to get the correct constraints
        child: LayoutBuilder(builder: (ctx, constr) => _buildSelectionArea(ctx, constr, settings)),
      ),
    );
  }

  Widget _buildSelectionArea(
    BuildContext context,
    BoxConstraints constraints,
    ReaderSettings settings,
  ) {
    // Built using the constraints given by SizedBox
    final page = _buildTextWithOverflowDetection(context, constraints, settings);
    return SelectableText.rich(
      page.text,
      strutStyle: _readerStrut,
      textScaler: MediaQuery.textScalerOf(context),
      textDirection: .ltr,
      cursorWidth: _readerCursorWidth,
      onSelectionChanged: (selection, _) => _preloadSelectionLookups(page, selection),
      contextMenuBuilder: (_, state) => _buildContextMenu(state, page),
    );
  }

  /// Preloads morphology results for a fully selected word, or for both words of a contraction.
  void _preloadSelectionLookups(PageSegments page, TextSelection selection) {
    if (selection.isValid) {
      log.info(() => 'user selected text "${selection.textInside(page.text.toPlainText())}"');
    }
    final words = page.selectedWords(selection);
    log.info(() => words.isEmpty ? 'no word selected' : '${words.join(', ')} selected');
    Future.wait(words.map((word) => _preloadLookups(page, word))).ignore();
  }

  /// Preloads morphology results for [word].
  Future<void> _preloadLookups(PageSegments page, WorkContentsSegment word) async {
    final lookupForm = word.lookupForm;
    if (lookupForm != null && word.isNumeral) {
      await _providers.readRetryingFailures(_numeralReadingsOf(page, word, lookupForm));
    } else if (lookupForm != null && page.showMacrons) {
      await _lookUpCandidateReadings(word);
    } else if (lookupForm != null) {
      await _lookUpAllReadings(word, lookupForm);
    }
  }

  Widget _buildContextMenu(EditableTextState state, PageSegments page) =>
      ValueListenableBuilder<TextEditingValue>(
        valueListenable: state.widget.controller,
        builder: (_, value, _) => Consumer(
          builder: (_, menuRef, _) => _buildToolbarForSelection(state, value, menuRef, page),
        ),
      );

  Widget _buildToolbarForSelection(
    EditableTextState state,
    TextEditingValue value,
    WidgetRef menuRef,
    PageSegments page,
  ) {
    final lookups = page
        .selectedWords(value.selection)
        .map((word) => _watchWordLookups(menuRef, page, word))
        .nonNulls
        .toList();
    return lookups.any((lookup) => lookup.macronComparison.pending)
        ? const SizedBox.shrink()
        : AdaptiveTextSelectionToolbar(
            anchors: state.contextMenuAnchors,
            children: AdaptiveTextSelectionToolbar.getAdaptiveButtons(
              context,
              _arrangeButtonItems(
                state.contextMenuButtonItems,
                _buildWordLookupButtons(
                  state.contextMenuAnchors.primaryAnchor,
                  value.selection.textInside(value.text).trim(),
                  lookups,
                ),
              ),
            ).map(withWrappedLabel).toList(),
          );
  }

  /// Returns buttons set in specific order
  List<ContextMenuButtonItem> _arrangeButtonItems(
    List<ContextMenuButtonItem> builtIn,
    List<ContextMenuButtonItem> lookups,
  ) {
    const copy = ContextMenuButtonType.copy;
    const selectAll = ContextMenuButtonType.selectAll;
    return [
      ...lookups,
      ...builtIn.where((item) => item.type == copy),
      ...builtIn.where((item) => item.type == selectAll),
      ...builtIn.where((item) => item.type != copy && item.type != selectAll),
    ];
  }

  /// Returns true for devices with touchscreens
  bool _usesCompactLabels(BuildContext context) => const {
    TargetPlatform.android,
    TargetPlatform.fuchsia,
    TargetPlatform.iOS,
  }.contains(Theme.of(context).platform);

  /// Lookup data for [segment], or `null` if [segment] has no lookup form.
  _WordLookups? _watchWordLookups(
    WidgetRef menuRef,
    PageSegments page,
    WorkContentsSegment segment,
  ) => switch ((segment.lookupForm, segment.numeralValue)) {
    (null, _) => null,
    (final lookupForm?, null) => _watchLookupsOf(menuRef, page, segment, lookupForm),
    (final lookupForm?, final value?) => _watchLookupsOfNumeral(
      menuRef,
      page,
      segment,
      lookupForm,
      PrintedNumeral(letters: segment.word, value: value),
    ),
  };

  /// Lookups for [segment], based on [page]'s macron setting.
  ///
  /// `openReadings` opens all readings when macrons are hidden. Otherwise,
  /// it opens candidate readings, matching the macrons of the form that the word is looked up by
  /// if it has any. Readings are compared with that form, not with the letters shown.
  _WordLookups _watchLookupsOf(
    WidgetRef menuRef,
    PageSegments page,
    WorkContentsSegment segment,
    String lookupForm,
  ) {
    final macronized = macronizedFormToMatch(segment, showMacrons: page.showMacrons);
    Future<_WordReadings> lookUpCandidateReadings() => _lookUpCandidateReadings(segment);
    final lookUpReadings = switch ((page.showMacrons, macronized)) {
      (false, _) => () => _lookUpAllReadings(segment, lookupForm),
      (true, null) => lookUpCandidateReadings,
      (true, final macronized?) => () async => _readingsMacronizedAs(
        await lookUpCandidateReadings(),
        macronized,
      ),
    };
    return (
      wiktionaryPages: wiktionaryPagesOf(segment, widget.segments),
      hasExpansion: segment.isAbbreviation || segment.isPrintedShort,
      shownNumeralValue: null,
      shownLookupForm: page.semivowelOrthography.respell(macronized ?? lookupForm),
      openReadings: () => _WordDetailsButton.openWord(lookUpReadings, context),
      openReadingsIgnoringMacrons: () =>
          _WordDetailsButton.openWord(lookUpCandidateReadings, context),
      macronComparison: _compareWithMacrons(
        macronized == null
            ? const AsyncData(false)
            : _watchCandidateReadings(menuRef, segment).whenData(
                (readings) =>
                    readings.analyses.any((analysis) => !_isMacronizedAs(analysis, macronized)),
              ),
      ),
    );
  }

  /// Lookups for [numeral], with the readings of each of its words.
  _WordLookups _watchLookupsOfNumeral(
    WidgetRef menuRef,
    PageSegments page,
    WorkContentsSegment numeral,
    String lookupForm,
    PrintedNumeral printedNumeral,
  ) {
    final expansion = _shownExpansion(page, numeral, lookupForm);
    Future<void> open({required bool matchMacrons}) => _WordDetailsButton.openNumeral(
      expansion,
      context,
      matchMacrons: matchMacrons,
      printedNumeral: printedNumeral,
    );
    return (
      wiktionaryPages: wiktionaryPagesOf(numeral, widget.segments),
      hasExpansion: true,
      shownNumeralValue: NumberFormat.decimalPattern(
        Localizations.localeOf(context).toString(),
      ).format(printedNumeral.value),
      shownLookupForm: page.semivowelOrthography.respell(expansion),
      openReadings: () => open(matchMacrons: page.showMacrons),
      openReadingsIgnoringMacrons: () => open(matchMacrons: false),
      macronComparison: _compareWithMacrons(
        page.showMacrons
            ? menuRef
                  .watch(_numeralReadingsOf(page, numeral, lookupForm))
                  .whenData((words) => words.any((word) => word.hasOtherMacronsInMorpheus))
            : const AsyncData(false),
      ),
    );
  }

  NumeralReadingsProvider _numeralReadingsOf(
    PageSegments page,
    WorkContentsSegment numeral,
    String lookupForm,
  ) => numeralReadingsProvider(
    _shownExpansion(page, numeral, lookupForm),
    matchMacrons: page.showMacrons,
  );

  String _shownExpansion(PageSegments page, WorkContentsSegment numeral, String lookupForm) =>
      macronizedFormToMatch(numeral, showMacrons: page.showMacrons) ?? lookupForm;

  /// `pending` is true while loading without an error.
  /// `showIgnoringMacrons` is true after a failed lookup, or if a reading has other macrons.
  ({bool pending, bool showIgnoringMacrons}) _compareWithMacrons(
    AsyncValue<bool> hasOtherMacronsInMorpheus,
  ) => (
    pending: hasOtherMacronsInMorpheus.isLoading && !hasOtherMacronsInMorpheus.hasError,
    showIgnoringMacrons:
        hasOtherMacronsInMorpheus.hasError || (hasOtherMacronsInMorpheus.value ?? false),
  );

  /// Returns only the analyses matching [macronized], along with their keys.
  _WordReadings _readingsMacronizedAs(_WordReadings readings, String macronized) {
    final analyses = readings.analyses
        .where((analysis) => _isMacronizedAs(analysis, macronized))
        .toList();
    return (
      keys: AnalysisKeys(
        analyses.map(
          (analysis) => AnalysisKey(form: analysis.form, item: analysis.item, cnt: analysis.cnt),
        ),
      ),
      analyses: EnrichedAnalyses(analyses),
    );
  }

  bool _isMacronizedAs(EnrichedAnalysis analysis, String macronized) =>
      isMacronizedAs(macronized, form: analysis.form, macronizedForm: analysis.macronizedForm);

  AsyncValue<_WordReadings> _watchCandidateReadings(
    WidgetRef menuRef,
    WorkContentsSegment segment,
  ) => _watchReadings(
    menuRef,
    menuRef.watch(lookupFormCandidateAnalysisKeysProvider(segment.workId, segment.idx)),
  );

  AsyncValue<_WordReadings> _watchReadings(WidgetRef menuRef, AsyncValue<AnalysisKeys> keys) =>
      keys.when(
        data: (found) => _watchAnalysesOf(menuRef, found),
        error: AsyncError.new,
        loading: AsyncLoading.new,
      );

  AsyncValue<_WordReadings> _watchAnalysesOf(WidgetRef menuRef, AnalysisKeys keys) => menuRef
      .watch(enrichedMorphologicalAnalysesProvider(keys))
      .whenData((analyses) => (keys: keys, analyses: analyses));

  /// Returns the readings that the word's certain macrons have not ruled out.
  Future<_WordReadings> _lookUpCandidateReadings(WorkContentsSegment segment) => _lookUpReadings(
    _providers.readRetryingFailures(
      lookupFormCandidateAnalysisKeysProvider(segment.workId, segment.idx),
    ),
  );

  Future<_WordReadings> _lookUpAllReadings(WorkContentsSegment segment, String lookupForm) =>
      _lookUpReadings(_readAnalysisKeysOf(spellingsToLookUp(lookupForm, segment.properNounState)));

  /// Returns analysis keys for exact matches to the spellings in [forms].
  Future<AnalysisKeys> _readAnalysisKeysOf(Set<String> forms) async {
    final keysByForm = await Future.wait(
      forms.map((form) => _providers.readRetryingFailures(morphologicalAnalysisKeysProvider(form))),
    );
    return AnalysisKeys(keysByForm.expand((keys) => keys));
  }

  Future<_WordReadings> _lookUpReadings(Future<AnalysisKeys> keys) async {
    final found = await keys;
    final analyses = await _providers.readRetryingFailures(
      enrichedMorphologicalAnalysesProvider(found),
    );
    return (keys: found, analyses: analyses);
  }

  ProviderContainer get _providers => ProviderScope.containerOf(context, listen: false);

  /// Returns the lookup buttons of one selected word, or menus with both words of a contraction.
  List<ContextMenuButtonItem> _buildWordLookupButtons(
    Offset anchor,
    String selected,
    List<_WordLookups> words,
  ) {
    final compact = _usesCompactLabels(context);
    final wordsIgnoringMacrons = words.where((word) => word.macronComparison.showIgnoringMacrons);
    return switch (words) {
      [] => const [],
      [final word] => [
        _WordDetailsButton(
          word: selected,
          expansion: word.hasExpansion ? word.shownLookupForm : null,
          numeralValue: word.shownNumeralValue,
          // Flutter's buttons wrap no label on iOS and macOS, and Android's bar has a fixed height
          expansionStartsALine: Theme.of(context).platform != TargetPlatform.android,
          onPressed: word.openReadings,
          compact: compact,
        ),
        if (word.macronComparison.showIgnoringMacrons)
          _WordDetailsButton(
            word: selected,
            onPressed: word.openReadingsIgnoringMacrons,
            compact: compact,
            ignoreMacrons: true,
          ),
        ..._buildWiktionaryButtons(anchor, word.wiktionaryPages, compact: compact),
      ],
      _ => [
        LookupMenuButton(
          label: _WordDetailsButton.labelFor(selected, compact: compact, ignoreMacrons: false),
          anchor: anchor,
          pageContext: context,
          choices: words
              .map((word) => (label: word.shownLookupForm, open: word.openReadings))
              .toList(),
        ),
        if (wordsIgnoringMacrons.isNotEmpty)
          LookupMenuButton(
            label: _WordDetailsButton.labelFor(selected, compact: compact, ignoreMacrons: true),
            anchor: anchor,
            pageContext: context,
            choices: wordsIgnoringMacrons
                .map(
                  (word) => (label: word.shownLookupForm, open: word.openReadingsIgnoringMacrons),
                )
                .toList(),
          ),
        ..._buildWiktionaryButtons(
          anchor,
          words.expand((word) => word.wiktionaryPages).toSet(),
          compact: compact,
        ),
      ],
    };
  }

  /// Returns a Wiktionary button, a menu for multiple pages, or no buttons for an empty set.
  List<ContextMenuButtonItem> _buildWiktionaryButtons(
    Offset anchor,
    Set<String> wiktionaryPages, {
    required bool compact,
  }) => switch (wiktionaryPages.toList()) {
    [] => const [],
    [final page] => [_WiktionaryButton(page: page, pageContext: context, compact: compact)],
    final pages => [
      LookupMenuButton(
        label: _WiktionaryButton.labelFor(compact: compact),
        anchor: anchor,
        pageContext: context,
        choices: pages
            .map((page) => (label: page, open: () => _WiktionaryButton.open(page, context)))
            .toList(),
      ),
    ],
  };

  void _rebuildOnScreenSizeChange(BuildContext context) {
    MediaQuery.of(context);
  }

  /// The words that fit in a page change with the font.
  void _measurePageInLoadedFont() => setState(() {});

  PageSegments _buildTextWithOverflowDetection(
    BuildContext context,
    BoxConstraints constraints,
    ReaderSettings settings,
  ) {
    final revision = ++_layoutRevision;
    final isMeasurable =
        widget.segments.isNotEmpty && constraints.maxWidth > 0 && constraints.maxHeight > 0;
    return isMeasurable
        ? _layOutPage(context, constraints, settings, revision)
        : const PageSegments.empty();
  }

  /// Fits as much of the buffer as the page holds and reports the range once
  /// it's on screen
  PageSegments _layOutPage(
    BuildContext context,
    BoxConstraints constraints,
    ReaderSettings settings,
    int revision,
  ) {
    final segments = widget.segments;
    final semivowelOrthography = settings.semivowelOrthographyFor(
      widget.editionSemivowelOrthography,
    );
    final allSpans = _TextRenderer(
      Theme.of(context),
      segments,
      settings,
      semivowelOrthography,
      widget.highlights,
      widget.frequencies?.bandsFor(
        commonPercent: settings.commonWordsPercent,
        uncommonPercent: settings.uncommonWordsPercent,
        markCommon: settings.markCommonWords,
        markUncommon: settings.markUncommonWords,
      ),
    ).createSpans();
    final visible = _VisibleSegmentRange.build(
      allSpans,
      segments,
      widget.pageFlow,
      BoxConstraints(
        maxWidth: max(0.0, constraints.maxWidth - _readerCursorWidth - _readerCaretGap),
        maxHeight: constraints.maxHeight,
      ),
      MediaQuery.textScalerOf(context),
      _readerStrut,
    );
    final first = segments[visible.first].idx;
    final last = segments[visible.last].idx;
    final notify = widget.onVisibleIndicesChanged;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // A newer layout pass owns the reported range
      if (mounted && revision == _layoutRevision) {
        notify(first, last, fitsWholeBuffer: visible.fitsWholeBuffer);
      }
    });
    return PageSegments(
      _TextRenderer.pageSpans(allSpans, segments, visible.first, visible.last),
      segments.sublist(visible.first, visible.last + 1),
      showMacrons: settings.showMacrons,
      showIctus: settings.showIctus,
      semivowelOrthography: semivowelOrthography,
    );
  }

  //
}

class const _NavMenuModal({
  required final GlobalKey<CustomAdaptiveScaffoldState> scaffoldKey,
  required final ValueChanged<int> onNavigate,
  required final VoidCallback onIndex,
  required final VoidCallback onSettings,
  required final VoidCallback onBack,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) {
    final state = scaffoldKey.currentState;
    return state == null ? const SizedBox.shrink() : _overlay(context, state.widget);
  }

  Widget _overlay(BuildContext context, CustomAdaptiveScaffold w) {
    // Where the AppBar's left edge should sit, per active form.
    final isBottom = w.smallBreakpoint.isActive(context);
    final isUnextended = w.mediumBreakpoint.isActive(context); // medium range only
    final railWidth = isUnextended ? w.navigationRailWidth : w.extendedNavigationRailWidth;
    final appBarLeft = isBottom
        ? 0.0
        : railWidth + CustomAdaptiveScaffold.navigationRailStartInset(context);
    return Stack(
      children: [
        AdaptiveLayout(
          transitionDuration: w.transitionDuration,
          internalAnimations: w.internalAnimations,
          animateInitialLayout: false,
          // Mirror the scaffold's primaryNavigation EXACTLY (all breakpoints!).
          primaryNavigation: SlotLayout(
            config: <Breakpoint, SlotLayoutConfig?>{
              w.mediumBreakpoint: _railSlot(
                context,
                w,
                key: const Key('navModal.primaryNavigation'),
                extended: false,
              ),
              w.mediumLargeBreakpoint: _railSlot(
                context,
                w,
                key: const Key('navModal.primaryNavigation1'),
                extended: true,
              ),
              w.largeBreakpoint: _railSlot(
                context,
                w,
                key: const Key('navModal.primaryNavigation2'),
                extended: true,
              ),
              w.extraLargeBreakpoint: _railSlot(
                context,
                w,
                key: const Key('navModal.primaryNavigation3'),
                extended: true,
              ),
            },
          ),
          bottomNavigation: SlotLayout(
            config: <Breakpoint, SlotLayoutConfig?>{
              w.smallBreakpoint: SlotLayout.from(
                key: const Key('navModal.bottomNavigation'),
                inAnimation: AdaptiveScaffold.bottomToTop,
                //outAnimation: AdaptiveScaffold.topToBottom,
                builder: (_) => CustomAdaptiveScaffold.standardBottomNavigationBar(
                  currentIndex: w.selectedIndex,
                  destinations: w.destinations,
                  onDestinationSelected: onNavigate,
                  labelBehavior: w.bottomNavigationBarLabelBehavior,
                ),
              ),
            },
          ),
          // Body is now just a transparent, tap-through area.
          body: SlotLayout(
            config: <Breakpoint, SlotLayoutConfig?>{
              Breakpoints.standard: SlotLayout.from(
                key: const Key('navModal.body'),
                builder: (_) => const IgnorePointer(child: SizedBox.expand()),
              ),
            },
          ),
        ),
        // AppBar on top, tracking the rail edge but NOT animating on open.
        AnimatedPositioned(
          duration: w.transitionDuration,
          //curve: Easing.emphasizedDecelerate,
          top: 0,
          left: appBarLeft,
          right: 0,
          //the rail covers the left safe area so the AppBar needs no left padding
          child: MediaQuery.removePadding(
            context: context,
            removeLeft: !isBottom,
            child: Material(color: Colors.transparent, child: _appBar(context)),
          ),
        ),
      ],
    );
  }

  Widget _appBar(BuildContext context) => AppBar(
    backgroundColor: Theme.of(context).colorScheme.surface.withValues(alpha: 0.95),
    elevation: 4,
    leading: BackButton(onPressed: onBack),
    actions: [
      IconButton(
        tooltip: workIndexLabel,
        icon: const Icon(workIndexIcon),
        onPressed: onIndex,
      ),
      IconButton(
        tooltip: 'Reader settings',
        icon: const Icon(Icons.settings),
        onPressed: onSettings,
      ),
    ],
  );

  SlotLayoutConfig _railSlot(
    BuildContext context,
    CustomAdaptiveScaffold w, {
    required Key key,
    required bool extended,
  }) {
    final navRailTheme = Theme.of(context).navigationRailTheme;
    final destinations = w.destinations.map(CustomAdaptiveScaffold.toRailDestination).toList();
    return SlotLayout.from(
      key: key,
      inAnimation: AdaptiveScaffold.leftOutIn, // or CustomAdaptiveScaffold.leftOutIn
      //outAnimation: AdaptiveScaffold.leftInOut,
      builder: (_) => Material(
        // Restores the opaque, edge-to-edge surface + divider/shadow you had
        // before via Material(elevation: 1.0, ...).
        color: navRailTheme.backgroundColor ?? Theme.of(context).colorScheme.surface,
        elevation: 1.0,
        child: CustomAdaptiveScaffold.standardNavigationRail(
          padding: EdgeInsets.zero, // <-- removes the 8px gap on all sides
          width: extended ? w.extendedNavigationRailWidth : w.navigationRailWidth,
          extended: extended,
          leading: extended ? w.leadingExtendedNavRail : w.leadingUnextendedNavRail,
          trailing: w.trailingNavRail,
          selectedIndex: w.selectedIndex,
          destinations: destinations,
          onDestinationSelected: onNavigate,
          backgroundColor: navRailTheme.backgroundColor,
          selectedIconTheme: navRailTheme.selectedIconTheme,
          unselectedIconTheme: navRailTheme.unselectedIconTheme,
          selectedLabelTextStyle: navRailTheme.selectedLabelTextStyle,
          unSelectedLabelTextStyle: navRailTheme.unselectedLabelTextStyle,
          labelType: navRailTheme.labelType,
          groupAlignment: w.groupAlignment,
        ),
      ),
    );
  }

  //
}
