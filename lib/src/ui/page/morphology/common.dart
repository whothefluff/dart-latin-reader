import 'dart:async';
import 'dart:collection';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/dictionary/lewis_and_short_api.dart';
import '../../../component/morph_analysis/enriched_morph_details_api.dart';
import '../../../component/morph_analysis/morphological_details_api.dart';
import '../../router/config.dart';
import '../../widget/lemma_text.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';

// Called from limited and controlled places
// ignore: avoid_annotating_with_dynamic
({String title, String dictRef, String sublemma, String? pos, String? add}) Function(dynamic r)
consolidatedForm() =>
    (r) => (
      // Same
      // ignore: avoid_dynamic_calls
      title: (r.macronizedForm ?? r.form) as String,
      // Same
      // ignore: avoid_dynamic_calls
      dictRef: r.dictionaryRef as String,
      // Same
      // ignore: avoid_dynamic_calls
      sublemma: r.sublemma as String,
      // Same
      // ignore: avoid_dynamic_calls
      pos: r.partOfSpeech as String?,
      // Same
      // ignore: avoid_dynamic_calls
      add: r.additional as String?,
    );

/// Loads and displays the morphological analyses identified by [keys]
class MorphologicalDataView extends ConsumerWidget {
  const MorphologicalDataView({
    super.key,
    required this.keys,
  });

  final AnalysisKeys keys;

  @override
  Widget build(context, ref) => ref
      .watch(enrichedMorphologicalAnalysesProvider(keys))
      .when(
        data: (data) => data.isEmpty
            ? const Center(child: Text('No morphological analysis is available'))
            : _MorphDataSlides(key: ObjectKey(data), analyses: data),
        error: showError(ref, enrichedMorphologicalAnalysesProvider(keys)),
        loading: showLoading,
      );
  //
}

/// There will be one "slide" for each entry in the grouping logic, which is
/// the the same grouping used to display entries when searching for analyses
///
/// That means, when coming from the search page, there will only be one slide.
/// Only when coming from other sources (like the reader), there will be
/// several slides potentially
///
/// On mobile, the user should drag to navigate between slides, while on other
/// platforms the user will use the buttons
class _MorphDataSlides extends StatefulWidget {
  const _MorphDataSlides({
    super.key,
    required this.analyses,
  });

  final EnrichedAnalyses analyses;

  @override
  State<_MorphDataSlides> createState() => _MorphDataSlidesState();
  //
}

class _MorphDataSlidesState extends State<_MorphDataSlides> with TickerProviderStateMixin {
  //
  /// Each entry will correspond to a slide
  // dart format off
  late final Map<({String? add, String dictRef, String? pos, String sublemma, String title}),
                  List<EnrichedAnalysis>>
      _groupedAnalyses;
  // dart format on
  final Duration _animationDuration = kTabScrollDuration;
  late PageController _pageViewController;
  late TabController _tabController;
  var _currentPageIndex = 0;
  var _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _pageViewController = PageController(initialPage: _currentPageIndex);
    _groupedAnalyses = widget.analyses.groupListsBy(consolidatedForm());
    _tabController = TabController(length: _groupedAnalyses.length, vsync: this);
  }

  @override
  void dispose() {
    _pageViewController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    final analysisCards = _groupedAnalyses.values
        .map((value) => _MorphEntryCard(analyses: EnrichedAnalyses(value)))
        .toList();
    final cardInsets = const EdgeInsets.all(16.0).add(const EdgeInsets.only(bottom: 12));
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        PageView(
          controller: _pageViewController,
          onPageChanged: _handlePageViewChanged,
          // Each MorphEntryCard is a page
          // Some padding so it doesn't fill the entire screen
          // Wrapped in Align to make the card only as tall as its contents
          children: analysisCards
              .map(
                (c) => Align(
                  alignment: Alignment.topCenter,
                  child: Padding(padding: cardInsets, child: c),
                ),
              )
              .toList(),
        ),
        _PageIndicator(
          tabController: _tabController,
          currentPageIndex: _currentPageIndex,
          onPageChangeRequestedByButton: _onPageChangeRequestedByButton,
          isOnDesktopOrWeb: _isOnDesktopOrWeb(),
          totalPages: analysisCards.length,
        ),
      ],
    );
  }

  void _handlePageViewChanged(int currentPageIndex) {
    _updateDotsState(currentPageIndex);
  }

  /// Prevents multiple simultaneous animations (i.e. changes of PageView)
  void _onPageChangeRequestedByButton(int index) {
    if (!_isAnimating) {
      _isAnimating = true;
      _updateDotsState(index);
      // Synchronously mark _isAnimating only when the animation finishes
      unawaited(() async {
        try {
          await _pageViewController.animateToPage(
            index,
            duration: _animationDuration,
            curve: Curves.easeInOut,
          );
        } finally {
          _isAnimating = false;
        }
      }());
    }
  }

  void _updateDotsState(int index) {
    if (_currentPageIndex != index) {
      setState(() {
        _currentPageIndex = index;
      });
      _tabController.animateTo(index, duration: _animationDuration);
    }
  }

  //
}

bool _isOnDesktopOrWeb() {
  const desktopPlatforms = {
    TargetPlatform.macOS,
    TargetPlatform.linux,
    TargetPlatform.windows,
  };
  return kIsWeb || desktopPlatforms.contains(defaultTargetPlatform);
}

/// One will be used inside each PageView element
class _MorphEntryCard extends ConsumerWidget {
  const _MorphEntryCard({
    required this.analyses,
  });

  final EnrichedAnalyses analyses;

  CrossAxisAlignment get _cardContentAlignment => CrossAxisAlignment.start;

  @override
  Widget build(context, ref) {
    final theme = Theme.of(context);
    final groupedData = _GroupedAnalysisData(analyses);
    return Card(
      child: SingleChildScrollView(
        // add some padding so that the contents don't touch the borders
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: _cardContentAlignment,
          children: [
            _header(context, theme, ref),
            const SizedBox(height: 10),
            const Divider(thickness: 3),
            _commonSection(theme, groupedData.commonProperties),
            ?_differencesSection(theme, groupedData),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context, ThemeData theme, WidgetRef ref) {
    final themeTextStyle = theme.textTheme.titleMedium!;
    final themeColor = theme.colorScheme;
    final textStyle = themeTextStyle.copyWith(color: themeColor.tertiary);
    final firstAnalysis = analyses.first;
    return Column(
      crossAxisAlignment: _cardContentAlignment,
      children: [
        ..._styledGroup(textStyle, [
          Text(_lemmaHeading(firstAnalysis)),
          Text(firstAnalysis.partOfSpeech),
          ?_additional(firstAnalysis),
        ]),
        ...[
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: dictButton(themeColor, firstAnalysis, context, ref),
          ),
        ],
      ],
    );
  }

  ActionChip dictButton(
    ColorScheme themeColor,
    EnrichedAnalysis firstAnalysis,
    BuildContext context,
    WidgetRef ref,
  ) => ActionChip(
    avatar: Icon(Icons.translate, color: themeColor.secondary),
    label: const Text('View in Dictionary'),
    onPressed: () async {
      final entryKey = firstAnalysis.lnsEntryKey;
      if (entryKey == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No dictionary entry found for this form.')),
        );
      } else {
        final lns = await ref.read(lewisAndShortDictionaryProvider.future);
        if (context.mounted) {
          await DictionaryEntryRoute(lns.id, entryKey).push<void>(context);
        }
      }
    },
  );

  /// Returns the lemma's label and, for the entry's own lemma, its L&S inflection. A sublemma
  /// doesn't take the entry's inflection (Ciceronianus isn't "ōnis, m.").
  String _lemmaHeading(EnrichedAnalysis analysis) => [
    lemmaLabel(analysis.dictionaryRef, analysis.sublemma),
    if (analysis.sublemma.isEmpty) ?analysis.lnsInflection,
  ].join(', ');

  Text? _additional(EnrichedAnalysis analysis) =>
      analysis.additional != null ? Text(analysis.additional!) : null;

  Widget _commonSection(ThemeData theme, Map<String, String> commonProperties) => Column(
    crossAxisAlignment: _cardContentAlignment,
    children: commonProperties.entries.map((e) => _detailRow(theme, e.key, e.value)).toList(),
  );

  Widget? _differencesSection(ThemeData theme, _GroupedAnalysisData groupedData) {
    final themeTextStyle = theme.textTheme.titleSmall;
    final themeColor = theme.colorScheme;
    final textStyle = themeTextStyle?.copyWith(color: themeColor.secondary);
    final content = groupedData.differences
        .where((diffMap) => diffMap.isNotEmpty)
        .mapIndexed(
          (index, diffMap) => [
            const Divider(),
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 6.0),
              child: Text('Reading ${index + 1}', style: textStyle),
            ),
            ...diffMap.entries.map((entry) => _detailRow(theme, entry.key, entry.value)),
          ],
        )
        // Flatten List<List<Widget>> into List<Widget>
        .expand((widgets) => widgets)
        .toList();
    return content.isNotEmpty
        ? Column(crossAxisAlignment: _cardContentAlignment, children: content)
        : null;
  }

  Widget _detailRow(ThemeData theme, String label, String value) {
    final textTheme = theme.textTheme;
    final themeColor = theme.colorScheme;
    final labelStyle = textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.bold,
      color: themeColor.primary,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        crossAxisAlignment: _cardContentAlignment,
        children: [
          Text('$label: ', style: labelStyle),
          Expanded(child: Text(value, style: textTheme.bodyMedium)),
        ],
      ),
    );
  }

  List<Widget> _styledGroup(TextStyle style, List<Widget> childrenToStyle) =>
      childrenToStyle.map((child) => DefaultTextStyle.merge(style: style, child: child)).toList();
  //
}

/// Helper class to encapsulate the grouping logic *within* a PageView Card
///
/// Meant to be used inside independent PageView elements
///
/// Separates the properties shared by all readings from their differences
class _GroupedAnalysisData {
  _GroupedAnalysisData(
    this.analyses,
  ) {
    _computeGroupedProperties();
  }

  final EnrichedAnalyses analyses;
  late final Map<String, String> commonProperties;
  late final List<Map<String, String>> differences;

  // Versatility preferred over clarity
  // ignore: specify_nonobvious_property_types
  static final _propertyExtractors = [
    (label: 'Stem', value: (EnrichedAnalysis a) => a.stem),
    (label: 'Suffix', value: (EnrichedAnalysis a) => a.suffix),
    (label: 'Segments', value: (EnrichedAnalysis a) => a.segmentsInfo),
    (label: 'Gender', value: (EnrichedAnalysis a) => a.gender),
    (label: 'Number', value: (EnrichedAnalysis a) => a.number),
    (label: 'Declension', value: (EnrichedAnalysis a) => a.declension),
    (label: 'Case', value: (EnrichedAnalysis a) => a.gramCase),
    (label: 'Form', value: (EnrichedAnalysis a) => a.verbForm),
    (label: 'Tense', value: (EnrichedAnalysis a) => a.tense),
    (label: 'Voice', value: (EnrichedAnalysis a) => a.voice),
    (label: 'Person', value: (EnrichedAnalysis a) => a.person),
  ];

  void _computeGroupedProperties() {
    // The card already groups analyses by displayed form, dictionary reference, sublemma,
    // part of speech, and additional information. Compare the remaining displayed
    // properties to show identical readings only once.
    const equality = MapEquality<String, String>();
    final readings = LinkedHashSet<Map<String, String>>(
      equals: equality.equals,
      hashCode: equality.hash,
    )..addAll(analyses.map(_readingOf));
    // A common property must be present with the same value in every reading.
    final common = Map.fromEntries(
      readings
          .take(1)
          .expand((first) => first.entries)
          .where((entry) => readings.every((reading) => reading[entry.key] == entry.value)),
    );
    commonProperties = common;
    differences = readings
        .map(
          (reading) => Map.fromEntries(
            reading.entries.where(
              (entry) => !common.containsKey(entry.key),
            ),
          ),
        )
        .toList();
  }

  /// Builds the displayed properties for [analysis], omitting null and empty values.
  /// Properties follow the order in [_propertyExtractors].
  static Map<String, String> _readingOf(EnrichedAnalysis analysis) => Map.fromEntries(
    _propertyExtractors
        .map((extractor) => MapEntry(extractor.label, extractor.value(analysis) ?? ''))
        .where((entry) => entry.value.isNotEmpty),
  );

  //
}

/// Shows page dots when there is more than one page.
/// Desktop and web also show previous and next buttons.
class _PageIndicator extends StatelessWidget {
  const _PageIndicator({
    required this.tabController,
    required this.currentPageIndex,
    required this.onPageChangeRequestedByButton,
    required this.isOnDesktopOrWeb,
    required this.totalPages,
  });

  /// To handle page boundaries
  final int totalPages;
  final int currentPageIndex;
  final TabController tabController;
  final void Function(int) onPageChangeRequestedByButton;
  final bool isOnDesktopOrWeb;

  @override
  Widget build(context) => totalPages <= 1
      ? const SizedBox.shrink()
      : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ?goLeftButtonForDesktop(),
            // Use Flexible to allow TabPageSelector to take necessary space but not more
            Flexible(
              child: TabPageSelector(
                controller: tabController,
                selectedColor: ColorScheme.of(context).primary,
              ),
            ),
            ?_goRightButtonForDesktop(),
          ],
        );

  IconButton? _goRightButtonForDesktop() => isOnDesktopOrWeb
      ? IconButton(
          tooltip: 'Next',
          onPressed: () {
            // Use totalPages for the upper bound check
            if (currentPageIndex != totalPages - 1) {
              onPageChangeRequestedByButton(currentPageIndex + 1);
            }
          },
          icon: const Icon(Icons.arrow_right_rounded),
        )
      : null;

  IconButton? goLeftButtonForDesktop() => isOnDesktopOrWeb
      ? IconButton(
          tooltip: 'Previous',
          onPressed: () {
            // First page has constant index
            if (currentPageIndex != 0) {
              onPageChangeRequestedByButton(currentPageIndex - 1);
            }
          },
          icon: const Icon(Icons.arrow_left_rounded),
        )
      : null;
  //
}
