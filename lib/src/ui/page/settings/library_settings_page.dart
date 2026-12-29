import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/reading_places_api.dart' show ReadingPlace;
import '../../../component/library/semivowel_orthography.dart';
import '../../../component/settings/library_settings_api.dart';
import '../../../component/settings/reader_settings_api.dart';
import '../../../component/word_frequency/lookup_frequency_api.dart' show FrequencyScope;
import '../../../core/bundled_fonts.dart';
import '../../../core/contains_text.dart';
import '../../../core/font_previews.dart';
import '../../../core/fonts_for_macronized_latin.dart';
import '../../widget/page_scaffold.dart';
import '../../widget/responsive_coordinate_grid.dart';
import '../../widget/search_results.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';
import 'common.dart';

/// Displays the settings of the works' pages and of the reader.
///
/// When a user changes a setting, the [LibrarySettingsNotifier] or the [ReaderSettingsNotifier] is
/// updated and widgets that listen to [librarySettingsProvider] or [readerSettingsProvider] are
/// rebuilt.
class const LibrarySettingsPage({
  super.key,
}) extends ConsumerWidget {
  //
  static const ictusToggleKey = Key('librarySettings.ictusToggle');
  static const commonWordsToggleKey = Key('librarySettings.commonWordsToggle');
  static const wordSpaceSliderRowKey = Key('librarySettings.wordSpaceSliderRow');

  @override
  Widget build(context, ref) => SafeBodyScaffold(
    appBar: AppBar(title: const Text('Library Settings')),
    body: ref
        .watch(readerSettingsProvider)
        .when(
          loading: showLoading,
          error: showError(ref, readerSettingsProvider),
          data: (settings) {
            final notifier = ref.read(readerSettingsProvider.notifier);
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ResponsiveCoordinateGrid(
                  slots: [
                    const GridSlot(
                      row: 1,
                      col: 1,
                      child: _ReadingPlacesSection(),
                    ),
                    GridSlot(
                      row: 2,
                      col: 1,
                      child: _ReaderSettingsSection(settings: settings, notifier: notifier),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
  );
  //
}

class const _ReadingPlacesSection() extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) => ref
      .watch(librarySettingsProvider)
      .when(
        loading: showLoading,
        error: showError(ref, librarySettingsProvider),
        data: (settings) => SettingsSection(
          title: 'Reading Places',
          icon: Icons.menu_book,
          groups: [
            _mainReadingPlaceGroup(settings, ref.read(librarySettingsProvider.notifier)),
          ],
        ),
      );

  SettingsGroup _mainReadingPlaceGroup(
    LibrarySettings settings,
    LibrarySettingsNotifier notifier,
  ) => SettingsGroup(
    rows: [
      ChipChoice(
        title: 'Main Button of a Work',
        subtitle:
            'Comes first while your last visit and your reading progress are at different pages',
        chips: choiceChips(
          values: ReadingPlace.values,
          current: settings.mainReadingPlace,
          label: _readingPlaceLabel,
          onChanged: (place) => notifier.updateSettings(
            settings.copyWith(mainReadingPlace: place),
          ),
        ),
      ),
    ],
  );

  static String _readingPlaceLabel(ReadingPlace place) => switch (place) {
    ReadingPlace.lastVisit => 'Last Visit',
    ReadingPlace.progress => 'Reading Progress',
  };
  //
}

class const _ReaderSettingsSection({
  required final ReaderSettings settings,
  required final ReaderSettingsNotifier notifier,
}) extends StatelessWidget {
  //
  static const _defaults = ReaderSettings.defaults();
  static const _fontSizeMin = 12.0;
  static const _fontSizeMax = 40.0;
  static const _fontSizeStep = 1.0;
  static const int _fontSizeDivisions = (_fontSizeMax - _fontSizeMin) ~/ _fontSizeStep;
  static const _lineHeightMin = 0.5;
  static const _lineHeightMax = 3.0;
  static const _lineHeightStep = 0.1;
  static const int _lineHeightDivisions = (_lineHeightMax - _lineHeightMin) ~/ _lineHeightStep;
  static const _letterSpaceMin = -1.0;
  static const _letterSpaceMax = 5.0;
  static const _letterSpaceStep = 0.1;
  static const int _letterSpaceDivisions = (_letterSpaceMax - _letterSpaceMin) ~/ _letterSpaceStep;
  static const _wordSpaceMin = 0.0;
  static const _wordSpaceMax = 10.0;
  static const _wordSpaceStep = 0.5;
  static const int _wordSpaceDivisions = (_wordSpaceMax - _wordSpaceMin) ~/ _wordSpaceStep;
  static const double _commonPercentMin = 10;
  static const double _commonPercentMax = 60;
  static const double _uncommonPercentMin = 5;
  static const double _uncommonPercentMax = 30;
  static const double _freqPercentStep = 5;

  @override
  Widget build(context) => SettingsSection(
    title: 'Reader Settings',
    icon: Icons.my_library_books,
    groups: [
      _readerDiacritics(),
      _readerSemivowels(context),
      _readerTypography(context),
      _readerFrequencies(context),
    ],
  );

  SettingsGroup _readerDiacritics() => SettingsGroup(
    rows: [
      _macronsToggle(),
      _ictusToggle(),
    ],
  );

  SettingsGroup _readerSemivowels(BuildContext context) => SettingsGroup(
    rows: [
      _semivowelsHeader(context),
      const Divider(height: 1),
      _semivowelOrthographyChoice(),
      if (settings.semivowelOrthographyChoice == SemivowelOrthographyChoice.manual) ...[
        _semivowelLowercaseChoice(
          vowelLetter: 'u',
          semivowelLetter: 'v',
          current: settings.uvLowercase,
          onChanged: (form) => notifier.updateSettings(
            settings.copyWith(uvLowercase: form),
          ),
        ),
        _semivowelCapitalsChoice(
          vowelLetter: 'U',
          semivowelLetter: 'V',
          current: settings.uvCapitals,
          onChanged: (form) => notifier.updateSettings(
            settings.copyWith(uvCapitals: form),
          ),
        ),
        _semivowelLowercaseChoice(
          vowelLetter: 'i',
          semivowelLetter: 'j',
          current: settings.ijLowercase,
          onChanged: (form) => notifier.updateSettings(
            settings.copyWith(ijLowercase: form),
          ),
        ),
        _semivowelCapitalsChoice(
          vowelLetter: 'I',
          semivowelLetter: 'J',
          current: settings.ijCapitals,
          onChanged: (form) => notifier.updateSettings(
            settings.copyWith(ijCapitals: form),
          ),
        ),
      ],
    ],
  );

  SettingsGroup _readerFrequencies(BuildContext context) => SettingsGroup(
    rows: [
      _frequenciesHeader(context),
      const Divider(height: 1),
      _commonWordsToggle(),
      if (settings.markCommonWords) _commonWordsSlider(),
      _uncommonWordsToggle(),
      if (settings.markUncommonWords) _uncommonWordsSlider(),
      if (settings.marksFrequencies) _frequencyScopeChoice(),
    ],
  );

  SettingsGroup _readerTypography(BuildContext context) => SettingsGroup(
    rows: [
      _typographyHeader(context),
      const Divider(height: 1),
      _fontFamilyPicker(),
      const SizedBox(height: 8),
      _fontSizeSlider(),
      _lineHeightSlider(),
      _letterSpaceSlider(),
      _wordSpaceSlider(),
      const SizedBox(height: 12),
    ],
  );

  SwitchListTile _macronsToggle() => SwitchListTile(
    title: const Text('Show Macrons'),
    value: settings.showMacrons,
    onChanged: (val) => notifier.updateSettings(
      settings.copyWith(showMacrons: val),
    ),
  );

  SwitchListTile _ictusToggle() => SwitchListTile(
    key: LibrarySettingsPage.ictusToggleKey,
    title: const Text('Show Ictus'),
    value: settings.showIctus,
    onChanged: (val) => notifier.updateSettings(
      settings.copyWith(showIctus: val),
    ),
  );

  Widget _semivowelsHeader(BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surfaceContainer,
    child: const ListTile(
      leading: Icon(Icons.abc),
      title: Text('Orthography', style: TextStyle(fontWeight: .bold)),
      subtitle: Text('How the text writes u/v, and i/j'),
    ),
  );

  ChipChoice _semivowelOrthographyChoice() => ChipChoice(
    title: 'Write the Text With',
    subtitle: "Each work's edition, or the same letters for every work",
    chips: choiceChips(
      values: SemivowelOrthographyChoice.values,
      current: settings.semivowelOrthographyChoice,
      label: _semivowelOrthographyChoiceLabel,
      onChanged: (choice) => notifier.updateSettings(
        settings.copyWith(semivowelOrthographyChoice: choice),
      ),
    ),
  );

  static String _semivowelOrthographyChoiceLabel(SemivowelOrthographyChoice choice) =>
      switch (choice) {
        SemivowelOrthographyChoice.edition => 'Original Edition',
        SemivowelOrthographyChoice.allVocalicConsonantal => 'Modern Edition (u/v, i/j)',
        SemivowelOrthographyChoice.manual => 'Manual',
      };

  ChipChoice _semivowelLowercaseChoice({
    required String vowelLetter,
    required String semivowelLetter,
    required SemivowelForm current,
    required ValueChanged<SemivowelForm> onChanged,
  }) => ChipChoice(
    title: '${vowelLetter.toUpperCase()} and ${semivowelLetter.toUpperCase()}',
    subtitle: 'Letters for the vowel "$vowelLetter" and the consonant "$semivowelLetter"',
    chips: choiceChips(
      values: SemivowelForm.values,
      current: current,
      label: (form) => _semivowelFormLabel(form, vowelLetter, semivowelLetter),
      onChanged: onChanged,
    ),
  );

  ChipChoice _semivowelCapitalsChoice({
    required String vowelLetter,
    required String semivowelLetter,
    required SemivowelForm? current,
    required ValueChanged<SemivowelForm?> onChanged,
  }) => ChipChoice(
    title: 'Capital $vowelLetter and $semivowelLetter',
    subtitle: 'Letters for the capitals',
    chips: choiceChips(
      values: const [null, ...SemivowelForm.values],
      current: current,
      label: (form) =>
          form == null ? 'Like Lowercase' : _semivowelFormLabel(form, vowelLetter, semivowelLetter),
      onChanged: onChanged,
    ),
  );

  static String _semivowelFormLabel(
    SemivowelForm form,
    String vowelLetter,
    String semivowelLetter,
  ) => switch (form) {
    SemivowelForm.vocalicConsonantal => '"$vowelLetter" and "$semivowelLetter"',
    SemivowelForm.vocalic => '"$vowelLetter" only',
    SemivowelForm.consonantal => '"$semivowelLetter" only',
  };

  Widget _frequenciesHeader(BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surfaceContainer,
    child: ListTile(
      leading: const Icon(Icons.bar_chart),
      title: const Text('Word Frequency', style: TextStyle(fontWeight: .bold)),
      subtitle: const Text('Mark words by how much of the text their lemma covers'),
      trailing: IconButton(
        tooltip: 'How it works',
        icon: const Icon(Icons.info_outline),
        onPressed: () => _showFrequencyNotes(context),
      ),
    ),
  );

  Future<void> _showFrequencyNotes(BuildContext context) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Common and uncommon words'),
      content: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Text(
              'The percentages measure how much of the selected texts to mark, counting '
              'repeated words each time. For example, Common 50% colors the most frequent '
              'words that together cover at least half the text. Uncommon 10% fades the '
              'rarest words that together cover at least a tenth. Words in between stay '
              'unmarked, even at the highest settings.',
            ),
            SizedBox(height: 12),
            Text(
              'Inflected forms are counted together under their lemma. If a form has several '
              'possible lemmas, like \'est\' (sum "is" or edo "eats"), the most frequent one is '
              'used. A lemma is left out where the text is certain a vowel is short and the '
              "lemma needs it long: a certain short e in 'est' rules out edo ('ēst'). It's the "
              "same data the 'COVER.' column shows in the frequency report when grouped by lemma.",
            ),
            SizedBox(height: 12),
            Text(
              'Because words with the same frequency are marked together, the marked share may '
              'be larger than the percentage you set. For example, if words occurring only once '
              'make up 15% of the text, setting Uncommon to 10% still fades all of them. '
              'Frequent words behave the same way.',
            ),
            SizedBox(height: 12),
            Text(
              'If the common/uncommon groups overlap (which would only happen in very short '
              'works), common takes priority. Words without an identified lemma stay unmarked.',
            ),
            SizedBox(height: 12),
            Text(
              "'Counted Within' chooses which texts to use for the frequencies: the current "
              'work, all works by its author, or the whole library.',
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
      ],
    ),
  );

  SwitchListTile _commonWordsToggle() => SwitchListTile(
    key: LibrarySettingsPage.commonWordsToggleKey,
    title: const Text('Mark Common Words'),
    subtitle: const Text(
      'Color the most frequent lemmas that together make up at least this share of the text',
    ),
    value: settings.markCommonWords,
    onChanged: (val) => notifier.updateSettings(
      settings.copyWith(markCommonWords: val),
    ),
  );

  SwitchListTile _uncommonWordsToggle() => SwitchListTile(
    title: const Text('Mark Uncommon Words'),
    subtitle: const Text(
      'Fade the rarest lemmas that together make up at least this share of the text',
    ),
    value: settings.markUncommonWords,
    onChanged: (val) => notifier.updateSettings(
      settings.copyWith(markUncommonWords: val),
    ),
  );

  _LabeledSliderRow _commonWordsSlider() => _LabeledSliderRow(
    label: 'Common Words: ${settings.commonWordsPercent}%',
    icon: Icons.trending_up,
    value: settings.commonWordsPercent.toDouble().clamp(_commonPercentMin, _commonPercentMax),
    defaultValue: _defaults.commonWordsPercent.toDouble(),
    min: _commonPercentMin,
    max: _commonPercentMax,
    divisions: (_commonPercentMax - _commonPercentMin) ~/ _freqPercentStep,
    divisionLabelFormatter: (v) => '${v.round()}%',
    onChangeEnd: (val) => notifier.updateSettings(
      settings.copyWith(commonWordsPercent: val.round()),
    ),
    onReset: () => notifier.updateSettings(
      settings.copyWith(commonWordsPercent: _defaults.commonWordsPercent),
    ),
  );

  _LabeledSliderRow _uncommonWordsSlider() => _LabeledSliderRow(
    label: 'Uncommon Words: ${settings.uncommonWordsPercent}%',
    icon: Icons.trending_down,
    value: settings.uncommonWordsPercent.toDouble().clamp(
      _uncommonPercentMin,
      _uncommonPercentMax,
    ),
    defaultValue: _defaults.uncommonWordsPercent.toDouble(),
    min: _uncommonPercentMin,
    max: _uncommonPercentMax,
    divisions: (_uncommonPercentMax - _uncommonPercentMin) ~/ _freqPercentStep,
    divisionLabelFormatter: (v) => '${v.round()}%',
    onChangeEnd: (val) => notifier.updateSettings(
      settings.copyWith(uncommonWordsPercent: val.round()),
    ),
    onReset: () => notifier.updateSettings(
      settings.copyWith(uncommonWordsPercent: _defaults.uncommonWordsPercent),
    ),
  );

  ChipChoice _frequencyScopeChoice() => ChipChoice(
    title: 'Counted Within',
    subtitle: 'Choose which texts to use for the counts',
    chips: choiceChips(
      values: FrequencyScope.values,
      current: settings.frequencyScope,
      label: _frequencyScopeLabel,
      onChanged: (scope) => notifier.updateSettings(
        settings.copyWith(frequencyScope: scope),
      ),
    ),
  );

  static String _frequencyScopeLabel(FrequencyScope scope) => switch (scope) {
    FrequencyScope.work => 'This Work',
    FrequencyScope.author => 'Its Author',
    FrequencyScope.library => 'Whole Library',
  };

  Widget _typographyHeader(BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surfaceContainer,
    child: const Column(
      mainAxisSize: .min,
      children: [
        ListTile(
          leading: Icon(Icons.font_download),
          title: Text('Typography', style: TextStyle(fontWeight: .bold)),
          subtitle: Text('Font family, size, and spacing options'),
        ),
        Divider(height: 1),
      ],
    ),
  );

  _FontPicker _fontFamilyPicker() => _FontPicker(
    currentFont: settings.fontFamily,
    onFontSelected: _selectFont,
  );

  Future<void> _selectFont(String? font) async {
    if (font != null) {
      _downloadTitleWeightOf(font);
    }
    await notifier.updateSettings(settings.copyWith(fontFamily: font));
  }

  /// Downloads the weight of most titles, because the first page with one can lack a network.
  void _downloadTitleWeightOf(String font) => GoogleFontsLite.getFont(font, fontWeight: .w500);

  _LabeledSliderRow _fontSizeSlider() => _LabeledSliderRow(
    label: 'Font Size',
    icon: Icons.format_size,
    value: settings.fontSize.clamp(_fontSizeMin, _fontSizeMax),
    defaultValue: _defaults.fontSize,
    min: _fontSizeMin,
    max: _fontSizeMax,
    divisions: _fontSizeDivisions,
    divisionLabelFormatter: (v) => v.toStringAsFixed(0),
    onChangeEnd: (val) => notifier.updateSettings(
      settings.copyWith(fontSize: val),
    ),
    onReset: () => notifier.updateSettings(
      settings.copyWith(fontSize: _defaults.fontSize),
    ),
  );

  _LabeledSliderRow _lineHeightSlider() => _LabeledSliderRow(
    label: 'Line Height',
    icon: Icons.format_line_spacing,
    value: settings.lineHeight.clamp(_lineHeightMin, _lineHeightMax),
    defaultValue: _defaults.lineHeight,
    min: _lineHeightMin,
    max: _lineHeightMax,
    divisions: _lineHeightDivisions,
    divisionLabelFormatter: (v) => v.toStringAsFixed(1),
    onChangeEnd: (val) => notifier.updateSettings(
      settings.copyWith(lineHeight: val),
    ),
    onReset: () => notifier.updateSettings(
      settings.copyWith(lineHeight: _defaults.lineHeight),
    ),
  );

  _LabeledSliderRow _letterSpaceSlider() => _LabeledSliderRow(
    label: 'Letter Spacing',
    icon: Icons.text_rotation_none,
    value: settings.letterSpacing.clamp(_letterSpaceMin, _letterSpaceMax),
    defaultValue: _defaults.letterSpacing,
    min: _letterSpaceMin,
    max: _letterSpaceMax,
    divisions: _letterSpaceDivisions,
    divisionLabelFormatter: (v) => v.toStringAsFixed(1),
    onChangeEnd: (val) => notifier.updateSettings(
      settings.copyWith(letterSpacing: val),
    ),
    onReset: () => notifier.updateSettings(
      settings.copyWith(letterSpacing: _defaults.letterSpacing),
    ),
  );

  _LabeledSliderRow _wordSpaceSlider() => _LabeledSliderRow(
    key: LibrarySettingsPage.wordSpaceSliderRowKey,
    label: 'Word Spacing',
    icon: Icons.space_bar,
    value: settings.wordSpacing.clamp(_wordSpaceMin, _wordSpaceMax),
    defaultValue: _defaults.wordSpacing,
    min: _wordSpaceMin,
    max: _wordSpaceMax,
    divisions: _wordSpaceDivisions,
    divisionLabelFormatter: (v) => v.toStringAsFixed(1),
    onChangeEnd: (val) => notifier.updateSettings(
      settings.copyWith(wordSpacing: val),
    ),
    onReset: () => notifier.updateSettings(
      settings.copyWith(wordSpacing: _defaults.wordSpacing),
    ),
  );
  //
}

class const _FontPicker({
  required final String? currentFont,
  required final ValueChanged<String?> onFontSelected,
}) extends StatefulWidget {
  //
  @override
  State<_FontPicker> createState() => _FontPickerState();
  //
}

class _FontPickerState() extends State<_FontPicker> {
  //
  static const _minQueryLength = 3;
  static final Set<String> _curatedDefaults = bundledFonts.map((f) => f.family).toSet();

  @override
  Widget build(context) => SearchAnchor(
    viewHintText: 'Select recommended or search Google fonts...',
    builder: (context, controller) => ListTile(
      title: const Text('Font Family'),
      subtitle: Text(
        widget.currentFont ?? 'System Default',
        style: widget.currentFont != null ? GoogleFontsLite.getFont(widget.currentFont!) : null,
      ),
      trailing: const Icon(Icons.arrow_drop_down),
      onTap: () => controller
        ..clear()
        ..openView(),
    ),
    viewBuilder: _resultsFromTheFirst,
    suggestionsBuilder: (context, controller) {
      final query = controller.text.trim().toLowerCase();
      final List<String> results;
      if (query.isEmpty) {
        results = ['System Default', ..._curatedDefaults];
      } else if (query.length < _minQueryLength) {
        results = [];
      } else {
        results = fontsForMacronizedLatin.where((font) => containsText([font], query)).toList();
      }
      return [_resultsSliver(results, query, controller)];
    },
  );

  /// The scroll position of an earlier search would build every row above it.
  Widget _resultsFromTheFirst(Iterable<Widget> results) =>
      KeyedSubtree(key: ValueKey(results), child: searchResultsView(results));

  Widget _resultsSliver(List<String> results, String query, SearchController controller) =>
      results.isEmpty
      ? SliverToBoxAdapter(
          child: ListTile(
            title: Text(
              query.isNotEmpty && query.length < _minQueryLength
                  ? 'Keep typing…'
                  : 'No fonts found',
            ),
          ),
        )
      : SliverList.builder(
          itemCount: results.length,
          // Lazy, because a row outside the screen would load its preview too
          itemBuilder: (context, index) {
            final fontName = results[index];
            final previewStyle = fontName == 'System Default' ? null : fontPreviewStyle(fontName);
            return ListTile(
              title: Text(fontName, style: previewStyle),
              subtitle: Text(
                fontPreviewLine,
                style: previewStyle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                widget.onFontSelected(fontName == 'System Default' ? null : fontName);
                controller.closeView(controller.text);
                FocusScope.of(context).unfocus();
              },
            );
          },
        );

  //
}

class const _LabeledSliderRow({
  super.key,
  required final String label,
  required final IconData icon,
  required final double value,
  required final double defaultValue,
  required final double min,
  required final double max,
  final int? divisions,
  required final String Function(double value) divisionLabelFormatter,
  required final ValueChanged<double> onChangeEnd,
  required final VoidCallback onReset,
}) extends StatefulWidget {
  //
  @override
  State<_LabeledSliderRow> createState() => _LabeledSliderRowState();
  //
}

class _LabeledSliderRowState() extends State<_LabeledSliderRow> {
  //
  late double _localValue;

  @override
  void initState() {
    super.initState();
    _localValue = widget.value;
  }

  @override
  void didUpdateWidget(_LabeledSliderRow old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) {
      _localValue = widget.value;
    }
  }

  @override
  Widget build(context) => Column(
    crossAxisAlignment: .start,
    children: [
      Row(
        children: [
          const SizedBox(width: 16),
          Icon(widget.icon, size: 18, color: Theme.of(context).colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Text(widget.label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
      Row(
        children: [
          Expanded(
            child: SliderTheme(
              data: Theme.of(context).sliderTheme.copyWith(
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: Slider(
                value: _localValue,
                min: widget.min,
                max: widget.max,
                divisions: widget.divisions,
                label: widget.divisionLabelFormatter(_localValue),
                onChanged: (val) => setState(() => _localValue = val),
                onChangeEnd: widget.onChangeEnd,
              ),
            ),
          ),
          // maintainSize/Animation/State keeps the reset button occupying space
          Visibility(
            visible: _localValue != widget.defaultValue,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: IconButton(
              icon: const Icon(Icons.restart_alt),
              tooltip: 'Reset to default',
              onPressed: widget.onReset,
            ),
          ),
        ],
      ),
    ],
  );
  //
}
