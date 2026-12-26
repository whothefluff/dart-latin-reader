import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';

import '../../core/semivowel_search.dart';
import 'concordance_query.dart';

//infrastructure

/// Search parameters for a concordance query
///
/// The query only compares: typed text is normalized here, into every
/// spelling the match columns can have for it
@immutable
class ConcordanceParameters {
  /// [workIds] in the order of the hits, never empty
  factory ConcordanceParameters.of(
    ConcordanceQuery query,
    List<String> workIds, {
    required SpellingsWithSemivowels spellingsWithSemivowels,
  }) {
    assert(workIds.isNotEmpty, 'Nothing to search in');
    assert(query.isComplete, 'Incomplete query $query');
    final part = query.part;
    final phrase = query.slots.mapIndexed(
      (i, criterion) => _word(
        criterion,
        distance: i == 0 ? null : query.distanceBefore(i),
        matchMacrons: query.matchMacrons,
        spellingsWithSemivowels: spellingsWithSemivowels,
      ),
    );
    return ConcordanceParameters._(
      works: jsonEncode(workIds),
      phrase: jsonEncode(phrase.toList()),
      fromIdx: part?.fromIndex ?? 0,
      toIdx: part?.toIndex ?? _pastAnyToken,
      isTitleValues: switch (query.titles) {
        ConcordanceTitles.included => const [true, false],
        ConcordanceTitles.excluded => const [false],
        ConcordanceTitles.only => const [true],
      },
      sortNeighbour: switch (query.sort) {
        ConcordanceSort.textOrder => 0,
        ConcordanceSort.followingWord => 1,
        ConcordanceSort.precedingWord => -1,
      },
      workCount: workIds.length,
    );
  }

  const ConcordanceParameters._({
    required this.works,
    required this.phrase,
    required this.fromIdx,
    required this.toIdx,
    required this.isTitleValues,
    required this.sortNeighbour,
    required int workCount,
  }) : _workCount = workCount;

  /// JSON array of work IDs
  final String works;

  /// JSON array with an object per word
  final String phrase;

  final int fromIdx;
  final int toIdx;

  /// What [ConcordanceTitles] leaves in, as the isTitle values a hit may have
  final List<bool> isTitleValues;

  /// The word [ConcordanceSort] sorts by, counted from the hit (0 for none)
  final int sortNeighbour;

  final int _workCount;

  /// The whole work, when there's no part
  static const _pastAnyToken = 0x7FFFFFFF;

  /// For the log: the phrase in full, the rest in short
  @override
  String toString() =>
      'ConcordanceParameters{phrase: $phrase, $_workCount works, idx: $fromIdx-$toIdx, '
      'isTitle: $isTitleValues, sortNeighbour: $sortNeighbour}';
  //
}

@immutable
class SpellingsWithSemivowels {
  const SpellingsWithSemivowels(
    this._spellings,
    this._semivowelSearchRules,
  );

  static const none = SpellingsWithSemivowels(
    {},
    SemivowelSearchRules(iFindsJ: false, uFindsV: false),
  );

  final Set<String> _spellings;
  final SemivowelSearchRules _semivowelSearchRules;

  Iterable<String> foundBy(String typedSpelling) =>
      _spellings.where((spelling) => _semivowelSearchRules.allows(typedSpelling, spelling));

  @override
  String toString() => 'SpellingsWithSemivowels{semivowelSearchRules: $_semivowelSearchRules}';
  //
}

/// Returns every spelling that the form criteria of [query] match as typed, with macrons and
/// without them.
Set<String> typedSpellingsOf(ConcordanceQuery query) => query.slots
    .whereType<FormCriterion>()
    .expand(
      (criterion) => [
        ..._spellings(_withoutMacrons(_typed(criterion.text)), exactCase: criterion.exactCase),
        if (query.matchMacrons)
          ..._spellings(_typed(criterion.text), exactCase: criterion.exactCase),
      ],
    )
    .toSet();

/// One word of the phrase: how far after the previous one it may be, and
/// either how it can be spelled or what its analyses must have
Map<String, Object> _word(
  ConcordanceCriterion criterion, {
  required int? distance,
  required bool matchMacrons,
  required SpellingsWithSemivowels spellingsWithSemivowels,
}) => {
  'distance': ?distance,
  ...switch (criterion) {
    FormCriterion(:final text, :final exactCase, :final exactLetters) => _spelled(
      _typed(text),
      exactCase: exactCase,
      matchMacrons: matchMacrons,
      spellingsWithSemivowels: exactLetters
          ? SpellingsWithSemivowels.none
          : spellingsWithSemivowels,
    ),
    LemmaCriterion(:final lemma) => _analysed(lemma, const GrammarFilter.empty()),
    GrammarCriterion(:final grammar, :final lemma) => _analysed(lemma, grammar),
  },
};

/// Every spelling [text] matches, without macrons, and with them too when
/// they have to match, plus the spellings with semivowel letters that each one finds
Map<String, Object> _spelled(
  String text, {
  required bool exactCase,
  required bool matchMacrons,
  required SpellingsWithSemivowels spellingsWithSemivowels,
}) {
  final spellings = _spellings(_withoutMacrons(text), exactCase: exactCase);
  final macronSpellings = _spellings(text, exactCase: exactCase);
  return {
    'spellings': [
      ...{...spellings, ...spellings.expand(spellingsWithSemivowels.foundBy)},
    ],
    if (matchMacrons)
      'macronSpellings': [
        ...{...macronSpellings, ...macronSpellings.expand(spellingsWithSemivowels.foundBy)},
      ],
  };
}

/// Returns the lemma (any when null), as its dictionaryRefs and its sublemma, and the values of
/// [grammar], by feature name.
Map<String, Object> _analysed(LemmaChoice? lemma, GrammarFilter grammar) => {
  if (lemma != null) ...{
    'dictionaryRefs': [...lemma.dictionaryRefs],
    'sublemma': lemma.sublemma,
  },
  ...grammar.values.map((feature, value) => MapEntry(feature.name, value)),
};

/// The spellings [text] matches in the match columns, whose casing is either
/// all lowercase or capitalized (see WorkContents.normForm)
Set<String> _spellings(String text, {required bool exactCase}) {
  final head = text.isEmpty ? '' : text.substring(0, 1);
  final lowercase = text.toLowerCase();
  final capitalized = '${head.toUpperCase()}${text.substring(head.length).toLowerCase()}';
  final typedCapitalized = head != head.toLowerCase();
  return exactCase ? {if (typedCapitalized) capitalized else lowercase} : {lowercase, capitalized};
}

/// [text] as typed, in the alphabet of the match columns: macrons as single
/// characters, one space between words, no breves, no ligatures
String _typed(String text) => text
    .trim()
    .replaceAll(RegExp(r'\s+'), ' ')
    .replaceAllMapped(
      RegExp('([aeiouyAEIOUY])\u0304'),
      (match) => _macronized[match[1]]!,
    )
    .replaceAll('\u0306', '') // combining breve
    .replaceAllMapped(RegExp('[ăĕĭŏŭĂĔĬŎŬ]'), (match) => _unbreved[match[0]]!)
    .replaceAll('æ', 'ae')
    .replaceAll('Æ', 'Ae')
    .replaceAll('œ', 'oe')
    .replaceAll('Œ', 'Oe');

String _withoutMacrons(String text) =>
    text.replaceAllMapped(RegExp('[āēīōūȳĀĒĪŌŪȲ]'), (match) => _unmacronized[match[0]]!);

const _macronized = {
  'a': 'ā', 'e': 'ē', 'i': 'ī', 'o': 'ō', 'u': 'ū', 'y': 'ȳ', //
  'A': 'Ā', 'E': 'Ē', 'I': 'Ī', 'O': 'Ō', 'U': 'Ū', 'Y': 'Ȳ',
};

const _unmacronized = {
  'ā': 'a', 'ē': 'e', 'ī': 'i', 'ō': 'o', 'ū': 'u', 'ȳ': 'y', //
  'Ā': 'A', 'Ē': 'E', 'Ī': 'I', 'Ō': 'O', 'Ū': 'U', 'Ȳ': 'Y',
};

const _unbreved = {
  'ă': 'a', 'ĕ': 'e', 'ĭ': 'i', 'ŏ': 'o', 'ŭ': 'u', //
  'Ă': 'A', 'Ĕ': 'E', 'Ĭ': 'I', 'Ŏ': 'O', 'Ŭ': 'U',
};
