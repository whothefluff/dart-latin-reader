import 'package:flutter/foundation.dart' show immutable;
import 'package:google_fonts/google_fonts_lite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../external/settings.dart';
import '../library/semivowel_orthography.dart';
import '../word_frequency/lookup_frequency_api.dart' show FrequencyScope;

part 'reader_settings_api.g.dart';

//infrastructure

@Riverpod(keepAlive: true)
class ReaderSettingsNotifier extends _$ReaderSettingsNotifier {
  //
  static const _prefix = 'reader.';
  static const _macronsOn = '${_prefix}showMacrons';
  static const _ictusOn = '${_prefix}showIctus';
  static const _fontFamily = '${_prefix}fontFamily';
  static const _fontSize = '${_prefix}fontSize';
  static const _lineHeight = '${_prefix}lineHeight';
  static const _letterSpacing = '${_prefix}letterSpacing';
  static const _wordSpacing = '${_prefix}wordSpacing';
  static const _markCommonWords = '${_prefix}markCommonWords';
  static const _commonWordsPercent = '${_prefix}commonWordsPercent';
  static const _markUncommonWords = '${_prefix}markUncommonWords';
  static const _uncommonWordsPercent = '${_prefix}uncommonWordsPercent';
  static const _frequencyScope = '${_prefix}frequencyScope';
  static const _semivowelOrthographyChoice = '${_prefix}semivowelOrthographyChoice';
  static const _uvLowercase = '${_prefix}uvLowercase';
  static const _uvCapitals = '${_prefix}uvCapitals';
  static const _ijLowercase = '${_prefix}ijLowercase';
  static const _ijCapitals = '${_prefix}ijCapitals';

  /// Stored by name.
  /// A family that google_fonts no longer has falls back to the default.
  static final Set<String> _fontFamiliesOfGoogleFonts = GoogleFontsLite.fontsMap.keys.toSet();

  /// Stored by name.
  /// A renamed value falls back to the default.
  static final Map<String, FrequencyScope> _frequencyScopesByName = FrequencyScope.values
      .asNameMap();

  /// Stored by name.
  /// A renamed value falls back to the default.
  static final Map<String, SemivowelForm> _semivowelFormsByName = SemivowelForm.values.asNameMap();

  /// Stored by name.
  /// A renamed value falls back to the default.
  static final Map<String, SemivowelOrthographyChoice> _semivowelOrthographyChoicesByName =
      SemivowelOrthographyChoice.values.asNameMap();

  @override
  Future<ReaderSettings> build() async {
    final repo = ref.watch(settingsRepositoryProvider);
    final savedShowMacrons = await repo.get(_macronsOn, PrefBool.hint);
    final savedShowIctus = await repo.get(_ictusOn, PrefBool.hint);
    final savedFontFamily = await repo.get(_fontFamily, PrefString.hint);
    final savedFontSize = await repo.get(_fontSize, PrefDouble.hint);
    final savedLineHeight = await repo.get(_lineHeight, PrefDouble.hint);
    final savedLetterSpacing = await repo.get(_letterSpacing, PrefDouble.hint);
    final savedWordSpacing = await repo.get(_wordSpacing, PrefDouble.hint);
    final savedMarkCommonWords = await repo.get(_markCommonWords, PrefBool.hint);
    final savedCommonWordsPercent = await repo.get(_commonWordsPercent, PrefInt.hint);
    final savedMarkUncommonWords = await repo.get(_markUncommonWords, PrefBool.hint);
    final savedUncommonWordsPercent = await repo.get(_uncommonWordsPercent, PrefInt.hint);
    final savedFrequencyScope = await repo.get(_frequencyScope, PrefString.hint);
    final savedSemivowelOrthographyChoice = await repo.get(
      _semivowelOrthographyChoice,
      PrefString.hint,
    );
    final savedUvLowercase = await repo.get(_uvLowercase, PrefString.hint);
    final savedUvCapitals = await repo.get(_uvCapitals, PrefString.hint);
    final savedIjLowercase = await repo.get(_ijLowercase, PrefString.hint);
    final savedIjCapitals = await repo.get(_ijCapitals, PrefString.hint);
    return ReaderSettings(
      showMacrons: savedShowMacrons?.value ?? ReaderSettings._defaultShowMacrons,
      showIctus: savedShowIctus?.value ?? ReaderSettings._defaultShowIctus,
      fontFamily: _fontFamiliesOfGoogleFonts.contains(savedFontFamily?.value)
          ? savedFontFamily?.value
          : ReaderSettings._defaultFontFamily,
      fontSize: savedFontSize?.value ?? ReaderSettings._defaultFontSize,
      lineHeight: savedLineHeight?.value ?? ReaderSettings._defaultLineHeight,
      letterSpacing: savedLetterSpacing?.value ?? ReaderSettings._defaultLetterSpacing,
      wordSpacing: savedWordSpacing?.value ?? ReaderSettings._defaultWordSpacing,
      markCommonWords: savedMarkCommonWords?.value ?? ReaderSettings._defaultMarkCommonWords,
      commonWordsPercent:
          savedCommonWordsPercent?.value ?? ReaderSettings._defaultCommonWordsPercent,
      markUncommonWords: savedMarkUncommonWords?.value ?? ReaderSettings._defaultMarkUncommonWords,
      uncommonWordsPercent:
          savedUncommonWordsPercent?.value ?? ReaderSettings._defaultUncommonWordsPercent,
      frequencyScope:
          _frequencyScopesByName[savedFrequencyScope?.value] ??
          ReaderSettings._defaultFrequencyScope,
      semivowelOrthographyChoice:
          _semivowelOrthographyChoicesByName[savedSemivowelOrthographyChoice?.value] ??
          ReaderSettings._defaultSemivowelOrthographyChoice,
      uvLowercase:
          _semivowelFormsByName[savedUvLowercase?.value] ?? ReaderSettings._defaultUvLowercase,
      uvCapitals: _semivowelFormsByName[savedUvCapitals?.value],
      ijLowercase:
          _semivowelFormsByName[savedIjLowercase?.value] ?? ReaderSettings._defaultIjLowercase,
      ijCapitals: _semivowelFormsByName[savedIjCapitals?.value],
    );
  }

  Future<void> updateSettings(ReaderSettings newSettings) async {
    log.entry(args: [newSettings]);
    final previous = state.value;
    if (previous != null && previous != newSettings) {
      // Optimistic update: state reflects the change before persistence completes
      state = AsyncData(newSettings);
      // Persist (with rollback on failure)
      try {
        final repo = ref.read(settingsRepositoryProvider);
        await repo.set(_macronsOn, PrefBool(newSettings.showMacrons));
        await repo.set(_ictusOn, PrefBool(newSettings.showIctus));
        await repo.set(_fontFamily, _fontFamilyValue(newSettings));
        await repo.set(_fontSize, PrefDouble(newSettings.fontSize));
        await repo.set(_lineHeight, PrefDouble(newSettings.lineHeight));
        await repo.set(_letterSpacing, PrefDouble(newSettings.letterSpacing));
        await repo.set(_wordSpacing, PrefDouble(newSettings.wordSpacing));
        await repo.set(_markCommonWords, PrefBool(newSettings.markCommonWords));
        await repo.set(_commonWordsPercent, PrefInt(newSettings.commonWordsPercent));
        await repo.set(_markUncommonWords, PrefBool(newSettings.markUncommonWords));
        await repo.set(_uncommonWordsPercent, PrefInt(newSettings.uncommonWordsPercent));
        await repo.set(_frequencyScope, PrefString(newSettings.frequencyScope.name));
        await repo.set(
          _semivowelOrthographyChoice,
          PrefString(newSettings.semivowelOrthographyChoice.name),
        );
        await repo.set(_uvLowercase, PrefString(newSettings.uvLowercase.name));
        await repo.set(_uvCapitals, _semivowelFormValue(newSettings.uvCapitals));
        await repo.set(_ijLowercase, PrefString(newSettings.ijLowercase.name));
        await repo.set(_ijCapitals, _semivowelFormValue(newSettings.ijCapitals));
      } on Exception catch (e, st) {
        log
          ..catching(e, stackTrace: st)
          ..warning(() => 'Rolling back settings to $previous');
        state = AsyncData(previous);
      }
    } else {
      log.fine('no-op: settings unchanged');
    }
    log.exit<void>();
  }

  PrefString? _fontFamilyValue(ReaderSettings newSettings) =>
      newSettings.fontFamily != null ? PrefString(newSettings.fontFamily!) : null;

  PrefString? _semivowelFormValue(SemivowelForm? form) =>
      form != null ? PrefString(form.name) : null;

  //
}

//domain

/// Holds the settings for the reader.
@immutable
class ReaderSettings {
  const ReaderSettings({
    required this.showMacrons,
    required this.showIctus,
    required this.fontFamily,
    required this.fontSize,
    required this.lineHeight,
    required this.letterSpacing,
    required this.wordSpacing,
    required this.markCommonWords,
    required this.commonWordsPercent,
    required this.markUncommonWords,
    required this.uncommonWordsPercent,
    required this.frequencyScope,
    required this.semivowelOrthographyChoice,
    required this.uvLowercase,
    required this.uvCapitals,
    required this.ijLowercase,
    required this.ijCapitals,
  });

  const ReaderSettings.defaults()
    : this(
        showMacrons: _defaultShowMacrons,
        showIctus: _defaultShowIctus,
        fontFamily: _defaultFontFamily,
        fontSize: _defaultFontSize,
        lineHeight: _defaultLineHeight,
        letterSpacing: _defaultLetterSpacing,
        wordSpacing: _defaultWordSpacing,
        markCommonWords: _defaultMarkCommonWords,
        commonWordsPercent: _defaultCommonWordsPercent,
        markUncommonWords: _defaultMarkUncommonWords,
        uncommonWordsPercent: _defaultUncommonWordsPercent,
        frequencyScope: _defaultFrequencyScope,
        semivowelOrthographyChoice: _defaultSemivowelOrthographyChoice,
        uvLowercase: _defaultUvLowercase,
        uvCapitals: _defaultUvCapitals,
        ijLowercase: _defaultIjLowercase,
        ijCapitals: _defaultIjCapitals,
      );

  /// The font family to use in the reader, or null to use the system default.
  final String? fontFamily;

  final bool markUncommonWords;

  /// The share of the text the uncommon words make up, from their rarest lemma up
  final int uncommonWordsPercent;

  /// The share of the text the common words make up, from their most frequent lemma down
  final int commonWordsPercent;

  /// The works a word is common or uncommon in
  final FrequencyScope frequencyScope;

  final SemivowelOrthographyChoice semivowelOrthographyChoice;
  final SemivowelForm uvLowercase;

  /// `null` for the same letters as [uvLowercase].
  final SemivowelForm? uvCapitals;
  final SemivowelForm ijLowercase;

  /// `null` for the same letters as [ijLowercase].
  final SemivowelForm? ijCapitals;

  final bool showMacrons;

  /// Whether the text shows the acutes that some editions print on vowels to mark the ictus.
  final bool showIctus;
  final double fontSize;
  final double lineHeight;
  final double letterSpacing;
  final double wordSpacing;
  final bool markCommonWords;
  static const _unset = Object();
  static const _defaultShowMacrons = true;
  static const _defaultShowIctus = true;
  static const String? _defaultFontFamily = null;
  static const _defaultFontSize = 20.0;
  static const _defaultLineHeight = 1.5;
  static const _defaultLetterSpacing = 0.0;
  static const _defaultWordSpacing = 0.0;
  static const _defaultMarkCommonWords = false;
  static const _defaultCommonWordsPercent = 25;
  static const _defaultMarkUncommonWords = true;
  static const _defaultUncommonWordsPercent = 5;
  static const FrequencyScope _defaultFrequencyScope = FrequencyScope.library;
  static const SemivowelOrthographyChoice _defaultSemivowelOrthographyChoice =
      SemivowelOrthographyChoice.allVocalicConsonantal;
  static const SemivowelForm _defaultUvLowercase = SemivowelForm.vocalicConsonantal;
  static const SemivowelForm? _defaultUvCapitals = null;
  static const SemivowelForm _defaultIjLowercase = SemivowelForm.vocalicConsonantal;
  static const SemivowelForm? _defaultIjCapitals = null;

  /// Returns a copy with the given fields replaced.
  ///
  /// [fontFamily], [uvCapitals] and [ijCapitals] use a sentinel default so that
  /// null can be passed explicitly (the system font, the lowercase letters),
  /// distinguishing it from "not provided".
  ReaderSettings copyWith({
    bool? showMacrons,
    bool? showIctus,
    Object? fontFamily = _unset,
    double? fontSize,
    double? lineHeight,
    double? letterSpacing,
    double? wordSpacing,
    bool? markCommonWords,
    int? commonWordsPercent,
    bool? markUncommonWords,
    int? uncommonWordsPercent,
    FrequencyScope? frequencyScope,
    SemivowelOrthographyChoice? semivowelOrthographyChoice,
    SemivowelForm? uvLowercase,
    Object? uvCapitals = _unset,
    SemivowelForm? ijLowercase,
    Object? ijCapitals = _unset,
  }) => ReaderSettings(
    showMacrons: showMacrons ?? this.showMacrons,
    showIctus: showIctus ?? this.showIctus,
    fontFamily: fontFamily == _unset ? this.fontFamily : fontFamily as String?,
    fontSize: fontSize ?? this.fontSize,
    lineHeight: lineHeight ?? this.lineHeight,
    letterSpacing: letterSpacing ?? this.letterSpacing,
    wordSpacing: wordSpacing ?? this.wordSpacing,
    markCommonWords: markCommonWords ?? this.markCommonWords,
    commonWordsPercent: commonWordsPercent ?? this.commonWordsPercent,
    markUncommonWords: markUncommonWords ?? this.markUncommonWords,
    uncommonWordsPercent: uncommonWordsPercent ?? this.uncommonWordsPercent,
    frequencyScope: frequencyScope ?? this.frequencyScope,
    semivowelOrthographyChoice: semivowelOrthographyChoice ?? this.semivowelOrthographyChoice,
    uvLowercase: uvLowercase ?? this.uvLowercase,
    uvCapitals: uvCapitals == _unset ? this.uvCapitals : uvCapitals as SemivowelForm?,
    ijLowercase: ijLowercase ?? this.ijLowercase,
    ijCapitals: ijCapitals == _unset ? this.ijCapitals : ijCapitals as SemivowelForm?,
  );

  /// `true` when the reader uses the words' frequencies in any way
  bool get marksFrequencies => markCommonWords || markUncommonWords;

  SemivowelOrthography semivowelOrthographyFor(SemivowelOrthography edition) =>
      switch (semivowelOrthographyChoice) {
        SemivowelOrthographyChoice.edition => edition,
        SemivowelOrthographyChoice.allVocalicConsonantal =>
          SemivowelOrthography.allVocalicConsonantal,
        SemivowelOrthographyChoice.manual => SemivowelOrthography(
          uvLowercase: uvLowercase,
          uvCapitals: uvCapitals ?? uvLowercase,
          ijLowercase: ijLowercase,
          ijCapitals: ijCapitals ?? ijLowercase,
        ),
      };

  @override
  String toString() =>
      'ReaderSettings{'
      'showMacrons: $showMacrons, '
      'showIctus: $showIctus, '
      'fontFamily: $fontFamily, '
      'fontSize: $fontSize, '
      'lineHeight: $lineHeight, '
      'letterSpacing: $letterSpacing, '
      'wordSpacing: $wordSpacing, '
      'markCommonWords: $markCommonWords, '
      'commonWordsPercent: $commonWordsPercent, '
      'markUncommonWords: $markUncommonWords, '
      'uncommonWordsPercent: $uncommonWordsPercent, '
      'frequencyScope: $frequencyScope, '
      'semivowelOrthographyChoice: $semivowelOrthographyChoice, '
      'uvLowercase: $uvLowercase, '
      'uvCapitals: $uvCapitals, '
      'ijLowercase: $ijLowercase, '
      'ijCapitals: $ijCapitals}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReaderSettings &&
          other.showMacrons == showMacrons &&
          other.showIctus == showIctus &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.lineHeight == lineHeight &&
          other.letterSpacing == letterSpacing &&
          other.wordSpacing == wordSpacing &&
          other.markCommonWords == markCommonWords &&
          other.commonWordsPercent == commonWordsPercent &&
          other.markUncommonWords == markUncommonWords &&
          other.uncommonWordsPercent == uncommonWordsPercent &&
          other.frequencyScope == frequencyScope &&
          other.semivowelOrthographyChoice == semivowelOrthographyChoice &&
          other.uvLowercase == uvLowercase &&
          other.uvCapitals == uvCapitals &&
          other.ijLowercase == ijLowercase &&
          other.ijCapitals == ijCapitals);

  @override
  int get hashCode => Object.hash(
    showMacrons,
    showIctus,
    fontFamily,
    fontSize,
    lineHeight,
    letterSpacing,
    wordSpacing,
    markCommonWords,
    commonWordsPercent,
    markUncommonWords,
    uncommonWordsPercent,
    frequencyScope,
    semivowelOrthographyChoice,
    uvLowercase,
    uvCapitals,
    ijLowercase,
    ijCapitals,
  );
  //
}

enum SemivowelOrthographyChoice { edition, allVocalicConsonantal, manual }
