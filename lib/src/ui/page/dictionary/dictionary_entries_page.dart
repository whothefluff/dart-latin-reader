import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/dictionary/dictionary_alphabets_api.dart';
import '../../../component/dictionary/dictionary_entries_api.dart';
import '../../router/config.dart';
import '../../widget/choice_menu.dart';
import '../../widget/custom_adaptive_scaffold/breakpoints.dart';
import '../../widget/lemma_text.dart';
import '../../widget/page_scaffold.dart';
import '../../widget/search_results.dart';
import '../../widget/searchable_app_bar.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';
import '../settings/settings_shell_page.dart' show SettingsTab;

/// Scroll duration and easing for the dictionary list.
const ({Duration duration, Curve curve}) dictionaryScrollAnimation = (
  duration: Durations.medium2,
  curve: Easing.standard,
);

/// Hold and fade durations for the search-result highlight.
const ({Duration hold, Duration fade}) searchResultHighlight = (
  //keep the highlight visible after the search view closes
  hold: Duration(milliseconds: 1500),
  fade: Duration(milliseconds: 500),
);

class DictionaryEntriesPage extends ConsumerStatefulWidget {
  const DictionaryEntriesPage(
    this.dictionary, {
    super.key,
  });

  final String dictionary;

  @override
  ConsumerState<DictionaryEntriesPage> createState() => _DictionaryEntriesPageState();
  //
}

class _DictionaryEntriesPageState extends ConsumerState<DictionaryEntriesPage> {
  //

  /// The entry waiting to be scrolled into view.
  Entry? _scrollTarget;
  Entry? _highlighted;
  Timer? _highlightTimer;
  final _scrollController = ScrollController();
  final GlobalKey _prototypeKey = GlobalKey();
  var _listTileHeight = 48.0; // Fallback height

  @override
  Widget build(context) => SafeBodyScaffold(
    appBar: SearchableAppBar(
      onSortPressed: () {},
      onSettingsPressed: () async {
        await const SettingsRoute(tab: SettingsTab.dictionaries).push<void>(context);
      },
      searchHintText: 'Search entries (e.g., amo, am*, "do")...',
      searchSuggestionsBuilder: (_, controller) => [
        SearchResults(
          provider: dictionaryEntriesSearchProvider(widget.dictionary, controller.text.trim()),
          tiles: (entries) => entries.map((entry) => _foundEntry(controller, entry)),
        ),
      ],
    ),
    body: entriesList(ref, context),
  );

  ListTile _foundEntry(SearchController controller, Entry entry) => ListTile(
    title: _entryTitle(
      entry,
      Theme.of(context).listTileTheme.titleTextStyle,
      subtitleTextStyle(context),
    ),
    trailing: IconButton(
      icon: const Icon(Icons.list),
      tooltip: 'Browse the dictionary around ${entryRefText(entry.key)}',
      onPressed: () => _showInList(controller, entry),
    ),
    onTap: () async {
      _showInList(controller, entry);
      await DictionaryEntryRoute(entry.dictionary, entry.key).push<void>(context);
      if (mounted) {
        _highlight(entry); // the first highlight may have expired behind the definition page
      }
    },
  );

  /// Closes search and reveals [entry] when the list is ready.
  void _showInList(SearchController controller, Entry entry) {
    controller.closeView(controller.text);
    _scrollTarget = entry;
    _scrollToTarget();
  }

  /// Reveals and highlights the pending entry, leaving a row above it when possible.
  ///
  /// The request stays pending until the list is ready.
  void _scrollToTarget() {
    final target = _scrollTarget;
    final entries = ref.read(dictionaryEntriesProvider(widget.dictionary)).value;
    if (target != null && entries != null && _scrollController.hasClients) {
      _scrollTarget = null;
      final index = entries.indexOf(target);
      if (index != -1) {
        final position = _scrollController.position;
        unawaited(
          position.animateTo(
            ((index - 1) * _listTileHeight).clamp(0.0, position.maxScrollExtent),
            duration: dictionaryScrollAnimation.duration,
            curve: dictionaryScrollAnimation.curve,
          ),
        );
        _highlight(target);
      }
    }
  }

  /// Briefly highlights [entry], then fades it out.
  void _highlight(Entry entry) {
    _highlightTimer?.cancel();
    setState(() => _highlighted = entry);
    _highlightTimer = Timer(searchResultHighlight.hold, () => setState(() => _highlighted = null));
  }

  Widget entriesList(WidgetRef ref, BuildContext context) => ref
      .watch(dictionaryEntriesProvider(widget.dictionary))
      .when(
        data: (entries) => Row(
          children: [
            ScrollableEntries(
              dictId: widget.dictionary,
              data: entries,
              highlighted: _highlighted,
              scrollController: _scrollController,
              prototypeKey: _prototypeKey,
              onHeightCalculated: (height) {
                _listTileHeight = height;
                _scrollToTarget();
              },
            ),
            AlphabetNavigation(
              dictId: widget.dictionary,
              scrollController: _scrollController,
              getListTileHeight: () => _listTileHeight,
            ),
          ],
        ),
        loading: showLoading,
        error: showError(ref, dictionaryEntriesProvider(widget.dictionary)),
      );

  @override
  void dispose() {
    _highlightTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  //
}

class ScrollableEntries extends ConsumerStatefulWidget {
  const ScrollableEntries({
    super.key,
    required this.dictId,
    required this.data,
    required this.highlighted,
    required this.scrollController,
    required this.prototypeKey,
    required this.onHeightCalculated,
  });

  final String dictId;
  final DictionaryEntries data;
  final Entry? highlighted;
  final ScrollController scrollController;
  final GlobalKey prototypeKey;
  final ValueChanged<double> onHeightCalculated;

  @override
  ConsumerState<ScrollableEntries> createState() => _ScrollableEntriesState();
  //
}

class _ScrollableEntriesState extends ConsumerState<ScrollableEntries> {
  //
  static const _prototypeEntry = Entry(
    dictionary: '',
    key: 'a',
    inflection: 'a',
    partOfSpeech: null,
    numberOfSenses: 0,
  );
  double? _lastMeasuredHeight;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final context = widget.prototypeKey.currentContext;
        if (context != null) {
          final newHeight = context.size!.height;
          // Trigger the callback if the height changed
          if (newHeight != _lastMeasuredHeight) {
            _lastMeasuredHeight = newHeight;
            widget.onHeightCalculated(newHeight);
          }
        }
      }
    });
  }

  @override
  Widget build(context) {
    final titleStyle = Theme.of(context).listTileTheme.titleTextStyle;
    final subtitleStyle = subtitleTextStyle(context);
    final highlightColor = ColorScheme.of(context).secondaryContainer;
    return Expanded(
      child: ListView.builder(
        controller: widget.scrollController,
        itemCount: widget.data.length,
        prototypeItem: ListTile(
          key: widget.prototypeKey,
          title: _entryTitle(_prototypeEntry, titleStyle, subtitleStyle),
        ),
        addAutomaticKeepAlives: false,
        itemBuilder: (context, index) =>
            tile(context, index, titleStyle, subtitleStyle, highlightColor),
      ),
    );
  }

  Widget tile(
    BuildContext context,
    int index,
    TextStyle? titleStyle,
    TextStyle subtitleStyle,
    Color highlightColor,
  ) {
    final entry = widget.data[index];
    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: entry == widget.highlighted ? highlightColor : Colors.transparent),
      duration: searchResultHighlight.fade,
      builder: (_, color, title) => ListTile(
        tileColor: color,
        title: title,
        onTap: () async {
          await DictionaryEntryRoute(widget.dictId, entry.key).push<void>(context);
        },
      ),
      child: _entryTitle(entry, titleStyle, subtitleStyle),
    );
  }

  //
}

/// The entry key followed by its inflection
Text _entryTitle(Entry entry, TextStyle? titleStyle, TextStyle subtitleStyle) => Text.rich(
  TextSpan(
    children: [
      TextSpan(
        text: entryRefText(entry.key),
        style: titleStyle,
      ),
      const TextSpan(text: ' '),
      TextSpan(
        text: entry.inflection,
        style: subtitleStyle,
      ),
    ],
  ),
);

class AlphabetNavigation extends ConsumerStatefulWidget {
  const AlphabetNavigation({
    super.key,
    required this.dictId,
    required this.scrollController,
    required this.getListTileHeight,
  });

  final String dictId;
  final ScrollController scrollController;
  final double Function() getListTileHeight;

  @override
  ConsumerState<AlphabetNavigation> createState() => _AlphabetNavigationState();
  //
}

class _AlphabetNavigationState extends ConsumerState<AlphabetNavigation> {
  //
  @override
  Widget build(context) => LayoutBuilder(
    builder: (context, constraints) => this.fits(context, constraints)
        ? sidebar(constraints)
        : AlphabetDropdown(alphabet, onLetterSelected: scrollToLetter),
  );

  Widget sidebar(BoxConstraints constraints) =>
      constraints.maxHeight < Breakpoints.large.beginHeight!
      ? ScrubbableAlphabetSidebar(alphabet, constraints, onLetterSelected: scrollToLetter)
      : TappableAlphabetSidebar(alphabet, onLetterSelected: scrollToLetter);

  bool fits(BuildContext context, BoxConstraints constraints) {
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(text: '', style: TextTheme.of(context).bodyMedium),
    )..layout(maxWidth: constraints.maxWidth);
    final letterHeight = textPainter.height;
    final totalHeightNeeded = letterHeight * alphabet.length;
    return constraints.maxHeight >= totalHeightNeeded;
  }

  Future<void> scrollToLetter(String letter) async {
    final listTileDynHeight = widget.getListTileHeight();
    final index = await ref.read(
      dictionaryAlphabetLetterPositionProvider(widget.dictId, letter).future,
    );
    final target = index.calculateHeight(listTileDynHeight);
    final clamped = target.clamp(0.0, widget.scrollController.position.maxScrollExtent);
    await widget.scrollController.animateTo(
      clamped,
      duration: dictionaryScrollAnimation.duration,
      curve: dictionaryScrollAnimation.curve,
    );
  }

  //
}

class TappableAlphabetSidebar extends StatelessWidget {
  const TappableAlphabetSidebar(
    this.alphabet, {
    super.key,
    required this.onLetterSelected,
  });

  final Alphabet alphabet;
  final void Function(String letter) onLetterSelected;

  @override
  Widget build(context) => SizedBox(
    width: 30,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: alphabet
          .map(
            (letter) => Expanded(
              child: InkWell(
                onTap: () => onLetterSelected(letter),
                customBorder: const CircleBorder(),
                child: Container(
                  alignment: Alignment.center,
                  child: Text(letter),
                ),
              ),
            ),
          )
          .toList(),
    ),
  );
  //
}

class ScrubbableAlphabetSidebar extends StatefulWidget {
  const ScrubbableAlphabetSidebar(
    this.alphabet,
    this.constraints, {
    super.key,
    required this.onLetterSelected,
  });

  final BoxConstraints constraints;
  final Alphabet alphabet;
  final void Function(String letter) onLetterSelected;

  @override
  State<ScrubbableAlphabetSidebar> createState() => _ScrubbableAlphabetSidebarState();
  //
}

class _ScrubbableAlphabetSidebarState extends State<ScrubbableAlphabetSidebar> {
  //
  static const double _bubbleSize = 56;

  /// space between the bubble and the sidebar, so the finger on the sidebar doesn't cover it
  static const double _bubbleGap = 16;

  late final double totalHeight = widget.constraints.maxHeight;
  late final double letterHeight = totalHeight / widget.alphabet.length;
  var _currentLetter = '';
  Offset _bubbleTopLeft = Offset.zero;
  OverlayEntry? _overlayEntry;

  @override
  Widget build(context) => SizedBox(
    width: 30,
    child: GestureDetector(
      onLongPressStart: (details) => showBubble(details.localPosition),
      onLongPressMoveUpdate: (det) => updateBubble(det.localPosition),
      onLongPressEnd: (_) => hideBubble(and: widget.onLetterSelected),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.alphabet
            .map(
              (letter) => Expanded(
                child: Container(
                  alignment: Alignment.center,
                  child: Text(letter),
                ),
              ),
            )
            .toList(),
      ),
    ),
  );

  OverlayEntry createOverlayEntry() => OverlayEntry(
    builder: (context) => Positioned(
      left: _bubbleTopLeft.dx,
      top: _bubbleTopLeft.dy,
      width: _bubbleSize,
      height: _bubbleSize,
      child: Material(
        color: ColorScheme.of(context).primaryContainer,
        shape: const CircleBorder(),
        elevation: 3,
        child: Center(
          child: Text(
            _currentLetter,
            style: TextTheme.of(context).headlineMedium?.copyWith(
              color: ColorScheme.of(context).onPrimaryContainer,
            ),
          ),
        ),
      ),
    ),
  );

  void showBubble(Offset position) {
    track(position);
    _overlayEntry = createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void updateBubble(Offset position) {
    track(position);
    _overlayEntry?.markNeedsBuild();
  }

  void hideBubble({required void Function(String letter) and}) {
    setState(() {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
    and(_currentLetter);
  }

  /// Picks the letter under [localPosition] and moves the bubble next to the finger.
  ///
  /// Converts the finger position from sidebar coordinates to overlay coordinates,
  /// keeping the bubble beside the finger and within the overlay bounds.
  void track(Offset localPosition) {
    final sidebar = context.findRenderObject()! as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject()! as RenderBox;
    final index = (localPosition.dy / letterHeight).clamp(0, widget.alphabet.length - 1).toInt();
    _currentLetter = widget.alphabet[index];
    //anchor the bubble to the sidebar's left edge at the finger's vertical position
    final anchor = sidebar.localToGlobal(
      Offset(0, localPosition.dy.clamp(0.0, sidebar.size.height)),
      ancestor: overlay,
    );
    _bubbleTopLeft = Offset(
      (anchor.dx - _bubbleGap - _bubbleSize).clamp(0.0, overlay.size.width - _bubbleSize),
      (anchor.dy - _bubbleSize / 2).clamp(0.0, overlay.size.height - _bubbleSize),
    );
  }

  //
}

class AlphabetDropdown extends StatelessWidget {
  const AlphabetDropdown(
    this.alphabet, {
    super.key,
    required this.onLetterSelected,
  });

  final Alphabet alphabet;
  final void Function(String letter) onLetterSelected;

  @override
  Widget build(context) => Align(
    alignment: Alignment.bottomRight,
    child: ChoiceMenu<String>(
      labelsByChoice: Map.fromIterables(alphabet.letters, alphabet.letters),
      onPicked: onLetterSelected,
      buttonBuilder: (openOrClose) => IconButton(
        tooltip: MaterialLocalizations.of(context).showMenuTooltip,
        icon: const Icon(Icons.sort_by_alpha),
        onPressed: openOrClose,
      ),
    ),
  );
  //
}

@immutable
extension type const Alphabet(List<String> letters) {
  String operator [](int index) => letters[index];
  Iterable<T> map<T>(T Function(String e) toElement) => letters.map(toElement);
  int get length => letters.length;
  int indexOf(String letter) => letters.indexOf(letter);
}

const alphabet = Alphabet([
  'A',
  'B',
  'C',
  'D',
  'E',
  'F',
  'G',
  'H',
  'I',
  'J',
  'K',
  'L',
  'M',
  'N',
  'O',
  'P',
  'Q',
  'R',
  'S',
  'T',
  'U',
  'V',
  'X',
  'Y',
  'Z',
]);

/// stupid ass class copied from list_tile.dart because hiding implementation details is so dope
class _LisTileDefaultsM3 extends ListTileThemeData {
  _LisTileDefaultsM3(
    this.context,
  ) : super(
        contentPadding: const EdgeInsetsDirectional.only(start: 16.0, end: 24.0),
        minLeadingWidth: 24,
        minVerticalPadding: 8,
        shape: const RoundedRectangleBorder(),
      );

  final BuildContext context;
  late final ThemeData _theme = Theme.of(context);
  late final ColorScheme _colors = _theme.colorScheme;
  late final TextTheme _textTheme = _theme.textTheme;

  @override
  Color? get tileColor => Colors.transparent;

  @override
  TextStyle? get titleTextStyle => _textTheme.bodyLarge!.copyWith(color: _colors.onSurface);

  @override
  TextStyle? get subtitleTextStyle =>
      _textTheme.bodyMedium!.copyWith(color: _colors.onSurfaceVariant);

  @override
  TextStyle? get leadingAndTrailingTextStyle =>
      _textTheme.labelSmall!.copyWith(color: _colors.onSurfaceVariant);

  @override
  Color? get selectedColor => _colors.primary;

  @override
  Color? get iconColor => _colors.onSurfaceVariant;
  //
}

TextStyle subtitleTextStyle(BuildContext context) =>
    ListTileTheme.of(context).subtitleTextStyle ?? _LisTileDefaultsM3(context).subtitleTextStyle!;
