// dart format width=80
// ignore_for_file: type=lint
import 'package:drift/drift.dart' as i0;
import 'package:latin_reader/src/component/concordance/concordance.drift.dart'
    as i1;
import 'package:latin_reader/src/component/library/library.drift.dart' as i2;
import 'package:latin_reader/src/component/word_frequency/word_frequency.drift.dart'
    as i3;
import 'package:latin_reader/src/component/morph_analysis/morph_analysis.drift.dart'
    as i4;
import 'package:latin_reader/src/component/dictionary/dictionary.drift.dart'
    as i5;
import 'package:latin_reader/src/external/data_version.drift.dart' as i6;
import 'package:drift/internal/modular.dart' as i7;
import 'package:sqlite3/common.dart' as i8;

abstract class $AppDb extends i0.GeneratedDatabase {
  $AppDb(i0.QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final i1.ConcordanceDetails concordanceDetails = i1.ConcordanceDetails(
    this,
  );
  late final i1.ConcordanceDetailInflections concordanceDetailInflections =
      i1.ConcordanceDetailInflections(this);
  late final i1.ConcordanceResolvedLnsRefs concordanceResolvedLnsRefs =
      i1.ConcordanceResolvedLnsRefs(this);
  late final i1.ConcordanceCountableWordCandidateAnalyses
  concordanceCountableWordCandidateAnalyses =
      i1.ConcordanceCountableWordCandidateAnalyses(this);
  late final i1.ConcordanceSpellingsWithSemivowels
  concordanceSpellingsWithSemivowels = i1.ConcordanceSpellingsWithSemivowels(
    this,
  );
  late final i1.ConcordanceAnalysesWithOptionalInflections
  concordanceAnalysesWithOptionalInflections =
      i1.ConcordanceAnalysesWithOptionalInflections(this);
  late final i1.ConcordanceLemmas concordanceLemmas = i1.ConcordanceLemmas(
    this,
  );
  late final i1.ConcordanceGrammarValues concordanceGrammarValues =
      i1.ConcordanceGrammarValues(this);
  late final i2.Works works = i2.Works(this);
  late final i2.WorkContents workContents = i2.WorkContents(this);
  late final i3.ScopedFormFreq scopedFormFreq = i3.ScopedFormFreq(this);
  late final i3.ResolvedFreqMorphForms resolvedFreqMorphForms =
      i3.ResolvedFreqMorphForms(this);
  late final i3.ScopedFormLemmaFreq scopedFormLemmaFreq =
      i3.ScopedFormLemmaFreq(this);
  late final i3.ScopedLemmaFreq scopedLemmaFreq = i3.ScopedLemmaFreq(this);
  late final i3.ScopedFreqTotals scopedFreqTotals = i3.ScopedFreqTotals(this);
  late final i3.ScopedLookupFreq scopedLookupFreq = i3.ScopedLookupFreq(this);
  late final i3.ScopedLookupLemmas scopedLookupLemmas = i3.ScopedLookupLemmas(
    this,
  );
  late final i4.MorphologicalDetails morphologicalDetails =
      i4.MorphologicalDetails(this);
  late final i4.MorphologicalDetailInflections morphologicalDetailInflections =
      i4.MorphologicalDetailInflections(this);
  late final i4.CountableWordCandidateAnalyses countableWordCandidateAnalyses =
      i4.CountableWordCandidateAnalyses(this);
  late final i4.SearchableMorphDetInflections searchableMorphDetInflections =
      i4.SearchableMorphDetInflections(this);
  late final i4.MorphologyPeek morphologyPeek = i4.MorphologyPeek(this);
  late final i4.MorphologyLookupFormCandidateInflections
  morphologyLookupFormCandidateInflections =
      i4.MorphologyLookupFormCandidateInflections(this);
  late final i4.MorphologyAnalyses morphologyAnalyses = i4.MorphologyAnalyses(
    this,
  );
  late final i5.Dictionaries dictionaries = i5.Dictionaries(this);
  late final i5.DictionaryEntries dictionaryEntries = i5.DictionaryEntries(
    this,
  );
  late final i5.DictionaryAlphabets dictionaryAlphabets =
      i5.DictionaryAlphabets(this);
  late final i5.DictEntrySenses dictEntrySenses = i5.DictEntrySenses(this);
  late final i5.DictEntrySenseQuotes dictEntrySenseQuotes =
      i5.DictEntrySenseQuotes(this);
  late final i5.LnsRefResolutions lnsRefResolutions = i5.LnsRefResolutions(
    this,
  );
  late final i5.DictionaryDictionaries dictionaryDictionaries =
      i5.DictionaryDictionaries(this);
  late final i5.DictionaryLewisAndShortDictionary
  dictionaryLewisAndShortDictionary = i5.DictionaryLewisAndShortDictionary(
    this,
  );
  late final i5.DictionaryDictionaryEntries dictionaryDictionaryEntries =
      i5.DictionaryDictionaryEntries(this);
  late final i5.SearchableDictionaryEntries searchableDictionaryEntries =
      i5.SearchableDictionaryEntries(this);
  late final i5.DictionaryResolvedLnsRefs dictionaryResolvedLnsRefs =
      i5.DictionaryResolvedLnsRefs(this);
  late final i2.Authors authors = i2.Authors(this);
  late final i2.AuthorAbbreviations authorAbbreviations =
      i2.AuthorAbbreviations(this);
  late final i2.WorkAbbreviations workAbbreviations = i2.WorkAbbreviations(
    this,
  );
  late final i2.WorkContentSubdivisions workContentSubdivisions =
      i2.WorkContentSubdivisions(this);
  late final i2.WorkContentSupplementary workContentSupplementary =
      i2.WorkContentSupplementary(this);
  late final i2.UnambiguousMacronizations unambiguousMacronizations =
      i2.UnambiguousMacronizations(this);
  late final i2.WorkMacronizations workMacronizations = i2.WorkMacronizations(
    this,
  );
  late final i2.AuthorsAndWorks authorsAndWorks = i2.AuthorsAndWorks(this);
  late final i2.LibraryStagingResolvedMacronizations
  libraryStagingResolvedMacronizations =
      i2.LibraryStagingResolvedMacronizations(this);
  late final i2.LibraryWorkContentSubdivisionsHierarchy
  libraryWorkContentSubdivisionsHierarchy =
      i2.LibraryWorkContentSubdivisionsHierarchy(this);
  late final i2.LibraryAuthors libraryAuthors = i2.LibraryAuthors(this);
  late final i2.LibraryAuthorDetails libraryAuthorDetails =
      i2.LibraryAuthorDetails(this);
  late final i2.LibraryWorkDetails libraryWorkDetails = i2.LibraryWorkDetails(
    this,
  );
  late final i2.LibraryWorkContents libraryWorkContents =
      i2.LibraryWorkContents(this);
  late final i2.LibraryReadingStarts libraryReadingStarts =
      i2.LibraryReadingStarts(this);
  late final i2.LibraryWorkIndexes libraryWorkIndexes = i2.LibraryWorkIndexes(
    this,
  );
  late final i2.LibraryCatalog libraryCatalog = i2.LibraryCatalog(this);
  late final i6.DataVersion dataVersion = i6.DataVersion(this);
  late final i6.LatestDataVersion latestDataVersion = i6.LatestDataVersion(
    this,
  );
  i2.LibraryDrift get libraryDrift => i7.ReadDatabaseContainer(
    this,
  ).accessor<i2.LibraryDrift>(i2.LibraryDrift.new);
  i5.DictionaryDrift get dictionaryDrift => i7.ReadDatabaseContainer(
    this,
  ).accessor<i5.DictionaryDrift>(i5.DictionaryDrift.new);
  i4.MorphAnalysisDrift get morphAnalysisDrift => i7.ReadDatabaseContainer(
    this,
  ).accessor<i4.MorphAnalysisDrift>(i4.MorphAnalysisDrift.new);
  i3.WordFrequencyDrift get wordFrequencyDrift => i7.ReadDatabaseContainer(
    this,
  ).accessor<i3.WordFrequencyDrift>(i3.WordFrequencyDrift.new);
  i1.ConcordanceDrift get concordanceDrift => i7.ReadDatabaseContainer(
    this,
  ).accessor<i1.ConcordanceDrift>(i1.ConcordanceDrift.new);
  @override
  Iterable<i0.TableInfo<i0.Table, Object?>> get allTables =>
      allSchemaEntities.whereType<i0.TableInfo<i0.Table, Object?>>();
  @override
  List<i0.DatabaseSchemaEntity> get allSchemaEntities => [
    concordanceDetails,
    i1.concordanceDetailsDictRef,
    concordanceDetailInflections,
    concordanceResolvedLnsRefs,
    concordanceCountableWordCandidateAnalyses,
    i1.concordanceCountableWordCandidateAnalysesAnalysis,
    concordanceSpellingsWithSemivowels,
    concordanceAnalysesWithOptionalInflections,
    concordanceLemmas,
    concordanceGrammarValues,
    works,
    workContents,
    scopedFormFreq,
    resolvedFreqMorphForms,
    i3.resolvedFreqMorphFormsLemma,
    scopedFormLemmaFreq,
    i3.scopedFormLemmaFreqMacronForm,
    scopedLemmaFreq,
    scopedFreqTotals,
    scopedLookupFreq,
    scopedLookupLemmas,
    morphologicalDetails,
    morphologicalDetailInflections,
    countableWordCandidateAnalyses,
    searchableMorphDetInflections,
    morphologyPeek,
    morphologyLookupFormCandidateInflections,
    morphologyAnalyses,
    dictionaries,
    dictionaryEntries,
    dictionaryAlphabets,
    dictEntrySenses,
    dictEntrySenseQuotes,
    lnsRefResolutions,
    dictionaryDictionaries,
    dictionaryLewisAndShortDictionary,
    dictionaryDictionaryEntries,
    searchableDictionaryEntries,
    dictionaryResolvedLnsRefs,
    authors,
    authorAbbreviations,
    workAbbreviations,
    i2.workContentsLookupForm,
    i2.workContentsEncliticHost,
    i2.workContentsEnclitic,
    i2.workContentsWordPosition,
    workContentSubdivisions,
    i2.workContentSubdivisionsParent,
    i2.workContentSubdivisionsTitle,
    workContentSupplementary,
    unambiguousMacronizations,
    workMacronizations,
    authorsAndWorks,
    libraryStagingResolvedMacronizations,
    libraryWorkContentSubdivisionsHierarchy,
    libraryAuthors,
    libraryAuthorDetails,
    libraryWorkDetails,
    libraryWorkContents,
    libraryReadingStarts,
    libraryWorkIndexes,
    libraryCatalog,
    dataVersion,
    latestDataVersion,
  ];
  @override
  i0.DriftDatabaseOptions get options =>
      const i0.DriftDatabaseOptions(storeDateTimeAsText: true);
}

class $AppDbManager {
  final $AppDb _db;
  $AppDbManager(this._db);
  i1.$ConcordanceDetailsTableManager get concordanceDetails =>
      i1.$ConcordanceDetailsTableManager(_db, _db.concordanceDetails);
  i1.$ConcordanceDetailInflectionsTableManager
  get concordanceDetailInflections =>
      i1.$ConcordanceDetailInflectionsTableManager(
        _db,
        _db.concordanceDetailInflections,
      );
  i1.$ConcordanceResolvedLnsRefsTableManager get concordanceResolvedLnsRefs =>
      i1.$ConcordanceResolvedLnsRefsTableManager(
        _db,
        _db.concordanceResolvedLnsRefs,
      );
  i1.$ConcordanceCountableWordCandidateAnalysesTableManager
  get concordanceCountableWordCandidateAnalyses =>
      i1.$ConcordanceCountableWordCandidateAnalysesTableManager(
        _db,
        _db.concordanceCountableWordCandidateAnalyses,
      );
  i1.$ConcordanceSpellingsWithSemivowelsTableManager
  get concordanceSpellingsWithSemivowels =>
      i1.$ConcordanceSpellingsWithSemivowelsTableManager(
        _db,
        _db.concordanceSpellingsWithSemivowels,
      );
  i2.$WorksTableManager get works => i2.$WorksTableManager(_db, _db.works);
  i2.$WorkContentsTableManager get workContents =>
      i2.$WorkContentsTableManager(_db, _db.workContents);
  i3.$ScopedFormFreqTableManager get scopedFormFreq =>
      i3.$ScopedFormFreqTableManager(_db, _db.scopedFormFreq);
  i3.$ResolvedFreqMorphFormsTableManager get resolvedFreqMorphForms =>
      i3.$ResolvedFreqMorphFormsTableManager(_db, _db.resolvedFreqMorphForms);
  i3.$ScopedFormLemmaFreqTableManager get scopedFormLemmaFreq =>
      i3.$ScopedFormLemmaFreqTableManager(_db, _db.scopedFormLemmaFreq);
  i3.$ScopedLemmaFreqTableManager get scopedLemmaFreq =>
      i3.$ScopedLemmaFreqTableManager(_db, _db.scopedLemmaFreq);
  i3.$ScopedFreqTotalsTableManager get scopedFreqTotals =>
      i3.$ScopedFreqTotalsTableManager(_db, _db.scopedFreqTotals);
  i3.$ScopedLookupFreqTableManager get scopedLookupFreq =>
      i3.$ScopedLookupFreqTableManager(_db, _db.scopedLookupFreq);
  i3.$ScopedLookupLemmasTableManager get scopedLookupLemmas =>
      i3.$ScopedLookupLemmasTableManager(_db, _db.scopedLookupLemmas);
  i4.$MorphologicalDetailsTableManager get morphologicalDetails =>
      i4.$MorphologicalDetailsTableManager(_db, _db.morphologicalDetails);
  i4.$MorphologicalDetailInflectionsTableManager
  get morphologicalDetailInflections =>
      i4.$MorphologicalDetailInflectionsTableManager(
        _db,
        _db.morphologicalDetailInflections,
      );
  i4.$CountableWordCandidateAnalysesTableManager
  get countableWordCandidateAnalyses =>
      i4.$CountableWordCandidateAnalysesTableManager(
        _db,
        _db.countableWordCandidateAnalyses,
      );
  i4.$SearchableMorphDetInflectionsTableManager
  get searchableMorphDetInflections =>
      i4.$SearchableMorphDetInflectionsTableManager(
        _db,
        _db.searchableMorphDetInflections,
      );
  i5.$DictionariesTableManager get dictionaries =>
      i5.$DictionariesTableManager(_db, _db.dictionaries);
  i5.$DictionaryEntriesTableManager get dictionaryEntries =>
      i5.$DictionaryEntriesTableManager(_db, _db.dictionaryEntries);
  i5.$DictionaryAlphabetsTableManager get dictionaryAlphabets =>
      i5.$DictionaryAlphabetsTableManager(_db, _db.dictionaryAlphabets);
  i5.$DictEntrySensesTableManager get dictEntrySenses =>
      i5.$DictEntrySensesTableManager(_db, _db.dictEntrySenses);
  i5.$DictEntrySenseQuotesTableManager get dictEntrySenseQuotes =>
      i5.$DictEntrySenseQuotesTableManager(_db, _db.dictEntrySenseQuotes);
  i5.$LnsRefResolutionsTableManager get lnsRefResolutions =>
      i5.$LnsRefResolutionsTableManager(_db, _db.lnsRefResolutions);
  i5.$SearchableDictionaryEntriesTableManager get searchableDictionaryEntries =>
      i5.$SearchableDictionaryEntriesTableManager(
        _db,
        _db.searchableDictionaryEntries,
      );
  i2.$AuthorsTableManager get authors =>
      i2.$AuthorsTableManager(_db, _db.authors);
  i2.$AuthorAbbreviationsTableManager get authorAbbreviations =>
      i2.$AuthorAbbreviationsTableManager(_db, _db.authorAbbreviations);
  i2.$WorkAbbreviationsTableManager get workAbbreviations =>
      i2.$WorkAbbreviationsTableManager(_db, _db.workAbbreviations);
  i2.$WorkContentSubdivisionsTableManager get workContentSubdivisions =>
      i2.$WorkContentSubdivisionsTableManager(_db, _db.workContentSubdivisions);
  i2.$WorkContentSupplementaryTableManager get workContentSupplementary => i2
      .$WorkContentSupplementaryTableManager(_db, _db.workContentSupplementary);
  i2.$UnambiguousMacronizationsTableManager get unambiguousMacronizations =>
      i2.$UnambiguousMacronizationsTableManager(
        _db,
        _db.unambiguousMacronizations,
      );
  i2.$WorkMacronizationsTableManager get workMacronizations =>
      i2.$WorkMacronizationsTableManager(_db, _db.workMacronizations);
  i2.$AuthorsAndWorksTableManager get authorsAndWorks =>
      i2.$AuthorsAndWorksTableManager(_db, _db.authorsAndWorks);
  i6.$DataVersionTableManager get dataVersion =>
      i6.$DataVersionTableManager(_db, _db.dataVersion);
}

extension DefineFunctions on i8.CommonDatabase {
  void defineFunctions({required int Function(String, String) regexp}) {
    createFunction(
      functionName: 'regexp',
      argumentCount: const i8.AllowedArgumentCount(2),
      function: (args) {
        final arg0 = args[0] as String;
        final arg1 = args[1] as String;
        return regexp(arg0, arg1);
      },
    );
  }
}
