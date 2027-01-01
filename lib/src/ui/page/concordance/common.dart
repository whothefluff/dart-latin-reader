import 'package:collection/collection.dart';

import '../../../component/concordance/concordance_query.dart';
import '../../../component/library/catalog_api.dart';
import '../../../component/library/semivowel_orthography.dart';
import '../../../component/library/work_index_api.dart' show WorkIndexEntry;
import '../../../component/word_frequency/library_selection_api.dart';
import '../../widget/lemma_text.dart';

String sortLabel(ConcordanceSort sort) => switch (sort) {
  ConcordanceSort.textOrder => 'Text order',
  ConcordanceSort.followingWord => 'Following word',
  ConcordanceSort.precedingWord => 'Preceding word',
};

final Map<ConcordanceSort, String> sortLabels = Map.fromIterables(
  ConcordanceSort.values,
  ConcordanceSort.values.map(sortLabel),
);

String titlesLabel(ConcordanceTitles titles) => switch (titles) {
  ConcordanceTitles.included => 'Included',
  ConcordanceTitles.excluded => 'Left out',
  ConcordanceTitles.only => 'Only titles',
};

final Map<ConcordanceTitles, String> titlesLabels = Map.fromIterables(
  ConcordanceTitles.values,
  ConcordanceTitles.values.map(titlesLabel),
);

String featureLabel(GrammarFeature feature) => switch (feature) {
  GrammarFeature.partOfSpeech => 'Part of speech',
  GrammarFeature.gramCase => 'Case',
  GrammarFeature.number => 'Number',
  GrammarFeature.gender => 'Gender',
  GrammarFeature.declension => 'Declension',
  GrammarFeature.person => 'Person',
  GrammarFeature.verbForm => 'Verb form',
  GrammarFeature.tense => 'Tense',
  GrammarFeature.voice => 'Voice',
};

/// A value as stored (ablative, future perfect), capitalized
String grammarValueLabel(String value) =>
    value.isEmpty ? value : '${value[0].toUpperCase()}${value.substring(1)}';

/// [values] in the order grammars list them (nominative before genitive),
/// anything else alphabetically after them
List<String> grammarOrder(Iterable<String> values) {
  int rank(String value) {
    final index = _grammarOrder.indexOf(value);
    return index < 0 ? _grammarOrder.length : index;
  }

  return values.sorted((a, b) => rank(a) == rank(b) ? a.compareTo(b) : rank(a) - rank(b));
}

const _grammarOrder = [
  'nominative', 'genitive', 'dative', 'accusative', 'ablative', 'vocative', 'locative', //
  'singular', 'plural',
  'masculine', 'feminine', 'neuter',
  '1st', '1st & 2nd', '2nd', '3rd', '4th', '5th',
  'indicative', 'subjunctive', 'imperative', 'infinitive', 'participle', 'gerund', 'gerundive',
  'supine',
  'present', 'imperfect', 'future', 'perfect', 'pluperfect', 'future perfect',
  'active', 'passive',
];

/// Returns the part of speech and inflection that Lewis & Short gives [lemma]'s entry, to tell
/// homographs apart, or "Not in Lewis & Short" when it gives neither. A sublemma gets none
/// (Ciceronianus isn't "ōnis, m.").
String lemmaDetails(LemmaChoice lemma) {
  final details = [lemma.partOfSpeech, lemma.inflection].nonNulls.join(' · ');
  return switch (lemma.sublemma) {
    '' when details.isEmpty => 'Not in Lewis & Short',
    '' => details,
    _ => '',
  };
}

/// "All authors & works", or "2 sources, 7 works" by the current [catalog], if it's there already
String selectionSummary(LibrarySelection selection, LibraryCatalog? catalog) {
  final current = catalog == null ? selection : selection.reconciledWith(catalog);
  final works = current.allWorkIds.length;
  final sources = current.sourceCount;
  return selection.isEmpty
      ? 'All authors & works'
      : '$sources source${sources == 1 ? '' : 's'}, $works work${works == 1 ? '' : 's'}';
}

/// "Author · Work" (or just the work, without an author) by work ID
Map<String, String> workLabels(LibraryCatalog catalog) {
  final authorsByWork = groupBy(
    catalog.authors.expand((author) => author.works.map((work) => (work: work, author: author))),
    (entry) => entry.work,
  );
  return {
    ...Map.fromEntries(
      authorsByWork.entries.map(
        (entry) => MapEntry(
          entry.key.id,
          '${entry.value.map((e) => e.author.name).join(' & ')} · ${entry.key.name}',
        ),
      ),
    ),
    ...Map.fromEntries(catalog.anonymousWorks.map((work) => MapEntry(work.id, work.name))),
  };
}

/// The words of [query], e.g. “lupus” + sum¹ (lemma, within 3 words)
String describePhrase(ConcordanceQuery query) => query.slots
    .mapIndexed((i, slot) {
      final distance = i == 0 ? null : _distanceText(query.distanceBefore(i));
      return switch (slot) {
        final FormCriterion form => '“${form.text.trim()}”${_notes(_formNotes(form, distance))}',
        LemmaCriterion(:final lemma) =>
          '${lemmaLabel(lemma.entryRef, lemma.sublemma)}${_notes(['lemma', ?distance])}',
        GrammarCriterion(:final grammar, :final lemma) =>
          '${_grammarText(grammar)}'
              '${lemma == null ? '' : ' of ${lemmaLabel(lemma.entryRef, lemma.sublemma)}'}'
              '${_notes(['grammar', ?distance])}',
      };
    })
    .join(' + ');

/// The label and the citations of [subdivision], e.g. Poem 10 (10.1 – 10.13)
String partLabel(WorkIndexEntry subdivision) =>
    '${subdivision.labelSpelledWith(SemivowelOrthography.allVocalicConsonantal)} '
    '(${subdivision.referenceLabel})';

/// Where and how [query] searches, e.g. All authors & works · macrons · following word
///
/// A part without a [currentSubdivisionOfThePart] keeps the label of its pick.
String describeScope(
  ConcordanceQuery query,
  LibraryCatalog? catalog,
  WorkIndexEntry? currentSubdivisionOfThePart,
) => [
  if (currentSubdivisionOfThePart != null)
    partLabel(currentSubdivisionOfThePart)
  else
    query.part?.labelWhenPicked ?? selectionSummary(query.selection, catalog),
  if (query.matchMacrons) 'macrons',
  ?_titlesNote(query.titles),
  if (query.sort != ConcordanceSort.textOrder) 'by ${sortLabel(query.sort).toLowerCase()}',
].join(' · ');

/// e.g. noun, 3rd declension, accusative: the part of speech and the
/// declension, then the rest as grammars order them
String _grammarText(GrammarFilter grammar) {
  const leading = {GrammarFeature.partOfSpeech, GrammarFeature.declension};
  final partOfSpeech = grammar.values[GrammarFeature.partOfSpeech];
  final declension = grammar.values[GrammarFeature.declension];
  final others = grammar.values.entries
      .where((entry) => !leading.contains(entry.key))
      .map((entry) => entry.value);
  final text = [
    ?partOfSpeech,
    if (declension != null) '$declension declension',
    ...grammarOrder(others),
  ].join(', ');
  return text.isEmpty ? 'any form' : text;
}

String? _titlesNote(ConcordanceTitles titles) => switch (titles) {
  ConcordanceTitles.included => null,
  ConcordanceTitles.excluded => 'no titles',
  ConcordanceTitles.only => 'titles only',
};

String? _distanceText(int? distance) => switch (distance) {
  1 => null,
  null => 'same sentence',
  final words => 'within $words words',
};

String _notes(List<String> notes) => notes.isEmpty ? '' : ' (${notes.join(', ')})';

/// Returns the options of [form] that narrow what it finds, then [distance].
List<String> _formNotes(FormCriterion form, String? distance) => [
  if (form.exactCase) 'exact case',
  if (form.exactLetters) 'exact letters',
  ?distance,
];
