import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';

import '../../core/value_list.dart';
import '../library/subdivision_type.dart';
import '../library/work_index_api.dart' show SubdivisionCitation;
import '../word_frequency/library_selection_api.dart' show LibrarySelection;

//domain

/// What the concordance looks for: up to [maxSlots] words, each one after the
/// previous in the same sentence, within the selected works
@immutable
// Wrong report: the initializers of slots and distances are no constants
// ignore: prefer_const_constructors_in_immutables
class ConcordanceQuery({
  required Iterable<ConcordanceCriterion> slots,
  Iterable<int?> distances = const [],

  /// Whether form criteria must also match the macrons they were typed with
  final bool matchMacrons = false,

  /// Works to search. Empty for the whole library
  final LibrarySelection selection = const LibrarySelection.empty(),

  /// When set, only this part of one of the [selection]'s works is searched
  final WorkPart? part,
  final ConcordanceTitles titles = ConcordanceTitles.included,
  final ConcordanceSort sort = ConcordanceSort.textOrder,
}) {
  /// Reads a query written by [toJson]
  factory fromJson(String source) {
    final map = jsonDecode(source) as Map<String, Object?>;
    final part = map['part'] as Map<String, Object?>?;
    return ConcordanceQuery(
      slots: (map['slots']! as List).map(
        (slot) => ConcordanceCriterion.fromJsonMap(slot as Map<String, Object?>),
      ),
      distances: (map['distances']! as List).cast<int?>(),
      matchMacrons: map['macrons'] == true,
      selection: LibrarySelection.fromJsonMap(map['works']! as Map<String, Object?>),
      part: part == null ? null : WorkPart.fromJsonMap(part),
      titles: ConcordanceTitles.values.byName(map['titles']! as String),
      sort: ConcordanceSort.values.byName(map['sort']! as String),
    );
  }

  static const maxSlots = 3;

  /// The words of the phrase, in order
  final ValueList<ConcordanceCriterion> slots = ValueList(slots);

  /// How far each slot after the first may come after the previous one, in
  /// words: 1 is right after it, and null anywhere later in the same sentence.
  /// See [distanceBefore]
  final ValueList<int?> distances = ValueList(distances);

  /// Whether it can be searched: one to [maxSlots] slots, none of them blank
  bool get isComplete =>
      slots.isNotEmpty && slots.length <= maxSlots && slots.every((slot) => slot.isComplete);

  /// How far [slot] may come after the previous one: its entry in
  /// [distances], or right after it when there's none. The first slot has no
  /// previous one
  int? distanceBefore(int slot) {
    assert(slot > 0, 'The first slot has nothing before it');
    return slot - 1 < distances.length ? distances[slot - 1] : 1;
  }

  /// Returns a copy that orders hits by [sort]
  ConcordanceQuery withSort(ConcordanceSort sort) => ConcordanceQuery(
    slots: slots,
    distances: distances,
    matchMacrons: matchMacrons,
    selection: selection,
    part: part,
    titles: titles,
    sort: sort,
  );

  /// Compact JSON, fit for a route parameter
  String toJson() => jsonEncode({
    'slots': slots.map((slot) => slot.toJsonMap()).toList(),
    'distances': distances.toList(),
    'macrons': matchMacrons,
    'works': selection.toJsonMap(),
    'part': part?.toJsonMap(),
    'titles': titles.name,
    'sort': sort.name,
  });

  @override
  String toString() =>
      'ConcordanceQuery{slots: $slots, distances: $distances, macrons: $matchMacrons, '
      'selection: $selection, part: $part, titles: ${titles.name}, sort: ${sort.name}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConcordanceQuery &&
          other.slots == slots &&
          other.distances == distances &&
          other.matchMacrons == matchMacrons &&
          other.selection == selection &&
          other.part == part &&
          other.titles == titles &&
          other.sort == sort);

  @override
  int get hashCode => Object.hash(slots, distances, matchMacrons, selection, part, titles, sort);
  //
}

/// Whether titles (TITL subdivisions) are searched
enum ConcordanceTitles() {
  /// Like the rest of the text, which is also how frequency counts them
  included,

  /// Only the text
  excluded,

  /// Only titles
  only,
}

enum ConcordanceSort() {
  /// By work, then position in the work
  textOrder,

  /// Alphabetically by the word after the last slot
  followingWord,

  /// Alphabetically by the word before the first slot
  precedingWord,
}

/// What a single word of the phrase has to be
@immutable
sealed class const ConcordanceCriterion() {
  factory fromJsonMap(Map<String, Object?> map) => switch (map) {
    {'form': final String text} => FormCriterion(
      text,
      exactCase: map['exactCase'] == true,
      exactLetters: map['exactLetters'] == true,
    ),
    {'grammar': final Map<String, Object?> grammar} => GrammarCriterion(
      GrammarFilter.fromJsonMap(grammar),
      lemma: switch (map['lemma']) {
        final Map<String, Object?> lemma => LemmaChoice.fromJsonMap(lemma),
        _ => null,
      },
    ),
    {'lemma': final Map<String, Object?> lemma} => LemmaCriterion(LemmaChoice.fromJsonMap(lemma)),
    _ => throw FormatException('Not a concordance criterion: $map'),
  };

  /// Whether there is something to search for
  bool get isComplete;

  Map<String, Object?> toJsonMap();
  //
}

/// A spelling, matched the way frequency counts words: as the word itself
/// (`populus` in populusque, `Marcus` for M.), as an enclitic (`que`), or as
/// written (`populusque`)
final class const FormCriterion(
  final String text, {

  /// When false, a word matches whether it's capitalized (a proper noun) or
  /// not. When true, only the capitalization of [text] does
  final bool exactCase = false,

  /// Whether [text] is a stored spelling, such as a frequency row's, so that
  /// its i and u never find a j or a v, whatever the search settings
  final bool exactLetters = false,
}) extends ConcordanceCriterion {
  //
  static final _space = RegExp(r'\s');

  bool get hasSeveralWords => _space.hasMatch(text.trim());

  @override
  bool get isComplete => text.trim().isNotEmpty;

  @override
  Map<String, Object?> toJsonMap() => {
    'form': text,
    if (exactCase) 'exactCase': true,
    if (exactLetters) 'exactLetters': true,
  };

  @override
  String toString() =>
      'FormCriterion{text: $text, exactCase: $exactCase, exactLetters: $exactLetters}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FormCriterion &&
          other.text == text &&
          other.exactCase == exactCase &&
          other.exactLetters == exactLetters);

  @override
  int get hashCode => Object.hash(text, exactCase, exactLetters);
  //
}

/// Any form one of whose analyses belongs to [lemma]
final class const LemmaCriterion(
  final LemmaChoice lemma,
) extends ConcordanceCriterion {
  //
  @override
  bool get isComplete => true;

  @override
  Map<String, Object?> toJsonMap() => {'lemma': lemma.toJsonMap()};

  @override
  String toString() => 'LemmaCriterion{lemma: $lemma}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is LemmaCriterion && other.lemma == lemma);

  @override
  int get hashCode => lemma.hashCode;
  //
}

/// Any form with an analysis that has every value in [grammar] (and belongs
/// to [lemma], when given)
final class const GrammarCriterion(
  final GrammarFilter grammar, {
  final LemmaChoice? lemma,
}) extends ConcordanceCriterion {
  //
  @override
  bool get isComplete => !grammar.isEmpty || lemma != null;

  @override
  Map<String, Object?> toJsonMap() => {
    'grammar': grammar.toJsonMap(),
    'lemma': ?lemma?.toJsonMap(),
  };

  @override
  String toString() => 'GrammarCriterion{grammar: $grammar, lemma: $lemma}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarCriterion && other.grammar == grammar && other.lemma == lemma);

  @override
  int get hashCode => Object.hash(grammar, lemma);
  //
}

/// A lemma as the user picks it: its dictionaryRefs, which can be several that resolve to one
/// entry (ad-tingo and attingo to attingo), and its sublemma.
@immutable
// Wrong report: the initializer of dictionaryRefs is no constant
// ignore: prefer_const_constructors_in_immutables
class LemmaChoice({
  /// The Lewis & Short entry key of the choice's dictionaryRefs, such as sum1, or the
  /// dictionaryRef itself when it has no entry.
  required final String entryRef,
  required Iterable<String> dictionaryRefs,

  /// The sublemma, or '' for the entry's own lemma.
  required final String sublemma,

  /// From the dictionary entry, to tell homographs apart
  final String? partOfSpeech,
  final String? inflection,
}) {
  new fromSql({
    required String entryRef,
    required String dictionaryRefs,
    required String sublemma,
    String? partOfSpeech,
    String? inflection,
  }) : this(
         entryRef: entryRef,
         // same separator as GROUP_CONCAT's default
         dictionaryRefs: dictionaryRefs.split(','),
         sublemma: sublemma,
         partOfSpeech: partOfSpeech,
         inflection: inflection,
       );

  new fromJsonMap(
    Map<String, Object?> map,
  ) : this(
        entryRef: map['entryRef']! as String,
        dictionaryRefs: (map['refs']! as List).cast<String>(),
        sublemma: map['sublemma']! as String,
        partOfSpeech: map['pos'] as String?,
        inflection: map['inflection'] as String?,
      );

  final ValueList<String> dictionaryRefs = ValueList(
    dictionaryRefs.toSet().sorted((a, b) => a.compareTo(b)),
  );

  Map<String, Object?> toJsonMap() => {
    'entryRef': entryRef,
    'refs': dictionaryRefs.toList(),
    'sublemma': sublemma,
    'pos': ?partOfSpeech,
    'inflection': ?inflection,
  };

  @override
  String toString() =>
      'LemmaChoice{entryRef: $entryRef, refs: $dictionaryRefs, sublemma: $sublemma}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LemmaChoice &&
          other.dictionaryRefs == dictionaryRefs &&
          other.sublemma == sublemma);

  @override
  int get hashCode => Object.hash(dictionaryRefs, sublemma);
  //
}

/// A grammatical feature of an analysis. The name is its column in
/// "concordance.AnalysesWithOptionalInflections"
enum GrammarFeature() {
  partOfSpeech,
  gramCase,
  number,
  gender,
  declension,
  person,
  verbForm,
  tense,
  voice,
}

/// Required values of grammatical features. A feature without a value can be
/// anything
@immutable
class GrammarFilter {
  new(
    Map<GrammarFeature, String> values,
  ) : values = UnmodifiableMapView(
        Map.fromEntries(values.entries.where((entry) => entry.value.isNotEmpty)),
      );

  const new empty() : values = const {};

  new fromJsonMap(
    Map<String, Object?> map,
  ) : this(
        map.map((name, value) => MapEntry(GrammarFeature.values.byName(name), value! as String)),
      );

  final Map<GrammarFeature, String> values;

  static const _equality = MapEquality<GrammarFeature, String>();

  bool get isEmpty => values.isEmpty;

  /// Returns a copy that requires [value] for [feature], or anything when null
  GrammarFilter withValue(GrammarFeature feature, String? value) =>
      GrammarFilter({...values, feature: value ?? ''});

  Map<String, Object?> toJsonMap() => values.map((feature, value) => MapEntry(feature.name, value));

  @override
  String toString() => 'GrammarFilter{${values.entries.map((e) => '${e.key.name}: ${e.value}')}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is GrammarFilter && _equality.equals(other.values, values));

  @override
  int get hashCode => _equality.hash(values);
  //
}

/// A subdivision of a work (a book, a poem...), wherever its tokens are in the current text
@immutable
class const WorkPart({
  required final String workId,
  required final SubdivisionCitation citation,
  required final String labelWhenPicked,
}) {
  new fromJsonMap(
    Map<String, Object?> map,
  ) : this(
        workId: map['work']! as String,
        // A search from an earlier version of the app has token numbers in its place
        citation: _citationFromJson(map['citation'] as List? ?? const []),
        labelWhenPicked: map['label']! as String,
      );

  static SubdivisionCitation _citationFromJson(List<Object?> json) => ValueList(
    json.cast<Map<String, Object?>>().map(
      (cited) => (
        typ: SubdivisionType.values.byName(cited['type']! as String),
        editionLabel: cited['label']! as String,
        title: cited['title'] as String?,
      ),
    ),
  );

  Map<String, Object?> toJsonMap() => {
    'work': workId,
    'citation': citation
        .map(
          (cited) => {
            'type': cited.typ.name,
            'label': cited.editionLabel,
            'title': cited.title,
          },
        )
        .toList(),
    'label': labelWhenPicked,
  };

  @override
  String toString() => 'WorkPart{label: $labelWhenPicked}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkPart && other.workId == workId && other.citation == citation);

  @override
  int get hashCode => Object.hash(workId, citation);
  //
}
