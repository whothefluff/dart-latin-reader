// dart format width=80
// ignore_for_file: type=lint
import 'package:drift/drift.dart' as i0;
import 'package:latin_reader/src/component/concordance/concordance.drift.dart'
    as i1;
import 'package:latin_reader/src/component/word_frequency/word_frequency.drift.dart'
    as i2;
import 'package:latin_reader/src/component/morph_analysis/morph_analysis.drift.dart'
    as i3;
import 'package:latin_reader/src/component/dictionary/dictionary.drift.dart'
    as i4;
import 'package:latin_reader/src/component/library/library.drift.dart' as i5;
import 'package:latin_reader/src/external/library_versions.drift.dart' as i6;
import 'package:latin_reader/src/external/data_version.drift.dart' as i7;
import 'package:drift/internal/modular.dart' as i8;
import 'package:sqlite3/common.dart' as i9;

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
  late final i1.ConcordanceWorkContents concordanceWorkContents =
      i1.ConcordanceWorkContents(this);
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
  late final i2.ScopedFormFreq scopedFormFreq = i2.ScopedFormFreq(this);
  late final i2.ResolvedFreqMorphForms resolvedFreqMorphForms =
      i2.ResolvedFreqMorphForms(this);
  late final i2.ScopedFormLemmaFreq scopedFormLemmaFreq =
      i2.ScopedFormLemmaFreq(this);
  late final i2.ScopedLemmaFreq scopedLemmaFreq = i2.ScopedLemmaFreq(this);
  late final i2.ScopedFreqTotals scopedFreqTotals = i2.ScopedFreqTotals(this);
  late final i2.ScopedLookupFreq scopedLookupFreq = i2.ScopedLookupFreq(this);
  late final i2.ScopedLookupLemmas scopedLookupLemmas = i2.ScopedLookupLemmas(
    this,
  );
  late final i3.MorphologicalDetails morphologicalDetails =
      i3.MorphologicalDetails(this);
  late final i3.MorphologicalDetailInflections morphologicalDetailInflections =
      i3.MorphologicalDetailInflections(this);
  late final i3.CountableWordCandidateAnalyses countableWordCandidateAnalyses =
      i3.CountableWordCandidateAnalyses(this);
  late final i3.SearchableMorphDetInflections searchableMorphDetInflections =
      i3.SearchableMorphDetInflections(this);
  late final i3.MorphologyPeek morphologyPeek = i3.MorphologyPeek(this);
  late final i3.MorphologyLookupFormCandidateInflections
  morphologyLookupFormCandidateInflections =
      i3.MorphologyLookupFormCandidateInflections(this);
  late final i3.MorphologyNumberWordInflections
  morphologyNumberWordInflections = i3.MorphologyNumberWordInflections(this);
  late final i3.MorphologyAnalyses morphologyAnalyses = i3.MorphologyAnalyses(
    this,
  );
  late final i4.Dictionaries dictionaries = i4.Dictionaries(this);
  late final i4.DictionaryEntries dictionaryEntries = i4.DictionaryEntries(
    this,
  );
  late final i4.DictionaryAlphabets dictionaryAlphabets =
      i4.DictionaryAlphabets(this);
  late final i4.DictEntrySenses dictEntrySenses = i4.DictEntrySenses(this);
  late final i4.DictEntrySenseQuotes dictEntrySenseQuotes =
      i4.DictEntrySenseQuotes(this);
  late final i4.LnsRefResolutions lnsRefResolutions = i4.LnsRefResolutions(
    this,
  );
  late final i4.DictionaryDictionaries dictionaryDictionaries =
      i4.DictionaryDictionaries(this);
  late final i4.DictionaryLewisAndShortDictionary
  dictionaryLewisAndShortDictionary = i4.DictionaryLewisAndShortDictionary(
    this,
  );
  late final i4.DictionaryDictionaryEntries dictionaryDictionaryEntries =
      i4.DictionaryDictionaryEntries(this);
  late final i4.SearchableDictionaryEntries searchableDictionaryEntries =
      i4.SearchableDictionaryEntries(this);
  late final i4.DictionaryResolvedLnsRefs dictionaryResolvedLnsRefs =
      i4.DictionaryResolvedLnsRefs(this);
  late final i5.Authors authors = i5.Authors(this);
  late final i5.AuthorAbbreviations authorAbbreviations =
      i5.AuthorAbbreviations(this);
  late final i5.Works works = i5.Works(this);
  late final i5.WorkAbbreviations workAbbreviations = i5.WorkAbbreviations(
    this,
  );
  late final i5.WorkContents workContents = i5.WorkContents(this);
  late final i5.WorkContentSubdivisions workContentSubdivisions =
      i5.WorkContentSubdivisions(this);
  late final i5.WorkContentSupplementary workContentSupplementary =
      i5.WorkContentSupplementary(this);
  late final i5.WorkContentRomanDays workContentRomanDays =
      i5.WorkContentRomanDays(this);
  late final i5.UnambiguousMacronizations unambiguousMacronizations =
      i5.UnambiguousMacronizations(this);
  late final i5.WorkMacronizations workMacronizations = i5.WorkMacronizations(
    this,
  );
  late final i5.AuthorsAndWorks authorsAndWorks = i5.AuthorsAndWorks(this);
  late final i5.InstalledEditions installedEditions = i5.InstalledEditions(
    this,
  );
  late final i5.RemovedWorks removedWorks = i5.RemovedWorks(this);
  late final i5.EditionIds editionIds = i5.EditionIds(this);
  late final i5.LibraryStagingResolvedMacronizations
  libraryStagingResolvedMacronizations =
      i5.LibraryStagingResolvedMacronizations(this);
  late final i5.LibraryWorkContentSubdivisionsHierarchy
  libraryWorkContentSubdivisionsHierarchy =
      i5.LibraryWorkContentSubdivisionsHierarchy(this);
  late final i5.LibraryAuthors libraryAuthors = i5.LibraryAuthors(this);
  late final i5.LibraryAuthorDetails libraryAuthorDetails =
      i5.LibraryAuthorDetails(this);
  late final i5.LibraryInstalledEditionsByAnyId
  libraryInstalledEditionsByAnyId = i5.LibraryInstalledEditionsByAnyId(this);
  late final i5.LibraryWorkDetails libraryWorkDetails = i5.LibraryWorkDetails(
    this,
  );
  late final i5.LibraryWorkContents libraryWorkContents =
      i5.LibraryWorkContents(this);
  late final i5.LibraryReadingStarts libraryReadingStarts =
      i5.LibraryReadingStarts(this);
  late final i5.LibraryWorkIndexes libraryWorkIndexes = i5.LibraryWorkIndexes(
    this,
  );
  late final i5.LibraryCatalog libraryCatalog = i5.LibraryCatalog(this);
  late final i6.LibraryVersions libraryVersions = i6.LibraryVersions(this);
  late final i7.DataVersion dataVersion = i7.DataVersion(this);
  late final i7.LatestDataVersion latestDataVersion = i7.LatestDataVersion(
    this,
  );
  i5.LibraryDrift get libraryDrift =>
      i8.ReadDatabaseContainer(this)
          .accessor<i5.LibraryDrift>(i5.LibraryDrift.new);
  i4.DictionaryDrift get dictionaryDrift =>
      i8.ReadDatabaseContainer(this)
          .accessor<i4.DictionaryDrift>(i4.DictionaryDrift.new);
  i3.MorphAnalysisDrift get morphAnalysisDrift =>
      i8.ReadDatabaseContainer(this)
          .accessor<i3.MorphAnalysisDrift>(i3.MorphAnalysisDrift.new);
  i2.WordFrequencyDrift get wordFrequencyDrift =>
      i8.ReadDatabaseContainer(this)
          .accessor<i2.WordFrequencyDrift>(i2.WordFrequencyDrift.new);
  i1.ConcordanceDrift get concordanceDrift =>
      i8.ReadDatabaseContainer(this)
          .accessor<i1.ConcordanceDrift>(i1.ConcordanceDrift.new);
  @override
  Iterable<i0.TableInfo<i0.Table, Object?>> get allTables =>
      allSchemaEntities.whereType<i0.TableInfo<i0.Table, Object?>>();
  @override
  List<i0.DatabaseSchemaEntity> get allSchemaEntities => [
    concordanceDetails,
    i1.concordanceDetailsDictRef,
    concordanceDetailInflections,
    concordanceResolvedLnsRefs,
    concordanceWorkContents,
    i1.concordanceWorkContentsLookupForm,
    i1.concordanceWorkContentsEncliticHostForm,
    i1.concordanceWorkContentsEnclitic,
    i1.concordanceWorkContentsWordPosition,
    concordanceCountableWordCandidateAnalyses,
    i1.concordanceCountableWordCandidateAnalysesAnalysis,
    concordanceSpellingsWithSemivowels,
    concordanceAnalysesWithOptionalInflections,
    concordanceLemmas,
    concordanceGrammarValues,
    scopedFormFreq,
    resolvedFreqMorphForms,
    i2.resolvedFreqMorphFormsLemma,
    scopedFormLemmaFreq,
    i2.scopedFormLemmaFreqMacronForm,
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
    morphologyNumberWordInflections,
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
    works,
    workAbbreviations,
    workContents,
    workContentSubdivisions,
    i5.workContentSubdivisionsParent,
    i5.workContentSubdivisionsTitle,
    workContentSupplementary,
    workContentRomanDays,
    unambiguousMacronizations,
    workMacronizations,
    authorsAndWorks,
    installedEditions,
    removedWorks,
    editionIds,
    libraryStagingResolvedMacronizations,
    libraryWorkContentSubdivisionsHierarchy,
    libraryAuthors,
    libraryAuthorDetails,
    libraryInstalledEditionsByAnyId,
    libraryWorkDetails,
    libraryWorkContents,
    libraryReadingStarts,
    libraryWorkIndexes,
    libraryCatalog,
    libraryVersions,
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
  i1.$ConcordanceWorkContentsTableManager get concordanceWorkContents =>
      i1.$ConcordanceWorkContentsTableManager(_db, _db.concordanceWorkContents);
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
  i2.$ScopedFormFreqTableManager get scopedFormFreq =>
      i2.$ScopedFormFreqTableManager(_db, _db.scopedFormFreq);
  i2.$ResolvedFreqMorphFormsTableManager get resolvedFreqMorphForms =>
      i2.$ResolvedFreqMorphFormsTableManager(_db, _db.resolvedFreqMorphForms);
  i2.$ScopedFormLemmaFreqTableManager get scopedFormLemmaFreq =>
      i2.$ScopedFormLemmaFreqTableManager(_db, _db.scopedFormLemmaFreq);
  i2.$ScopedLemmaFreqTableManager get scopedLemmaFreq =>
      i2.$ScopedLemmaFreqTableManager(_db, _db.scopedLemmaFreq);
  i2.$ScopedFreqTotalsTableManager get scopedFreqTotals =>
      i2.$ScopedFreqTotalsTableManager(_db, _db.scopedFreqTotals);
  i2.$ScopedLookupFreqTableManager get scopedLookupFreq =>
      i2.$ScopedLookupFreqTableManager(_db, _db.scopedLookupFreq);
  i2.$ScopedLookupLemmasTableManager get scopedLookupLemmas =>
      i2.$ScopedLookupLemmasTableManager(_db, _db.scopedLookupLemmas);
  i3.$MorphologicalDetailsTableManager get morphologicalDetails =>
      i3.$MorphologicalDetailsTableManager(_db, _db.morphologicalDetails);
  i3.$MorphologicalDetailInflectionsTableManager
  get morphologicalDetailInflections =>
      i3.$MorphologicalDetailInflectionsTableManager(
        _db,
        _db.morphologicalDetailInflections,
      );
  i3.$CountableWordCandidateAnalysesTableManager
  get countableWordCandidateAnalyses =>
      i3.$CountableWordCandidateAnalysesTableManager(
        _db,
        _db.countableWordCandidateAnalyses,
      );
  i3.$SearchableMorphDetInflectionsTableManager
  get searchableMorphDetInflections =>
      i3.$SearchableMorphDetInflectionsTableManager(
        _db,
        _db.searchableMorphDetInflections,
      );
  i4.$DictionariesTableManager get dictionaries =>
      i4.$DictionariesTableManager(_db, _db.dictionaries);
  i4.$DictionaryEntriesTableManager get dictionaryEntries =>
      i4.$DictionaryEntriesTableManager(_db, _db.dictionaryEntries);
  i4.$DictionaryAlphabetsTableManager get dictionaryAlphabets =>
      i4.$DictionaryAlphabetsTableManager(_db, _db.dictionaryAlphabets);
  i4.$DictEntrySensesTableManager get dictEntrySenses =>
      i4.$DictEntrySensesTableManager(_db, _db.dictEntrySenses);
  i4.$DictEntrySenseQuotesTableManager get dictEntrySenseQuotes =>
      i4.$DictEntrySenseQuotesTableManager(_db, _db.dictEntrySenseQuotes);
  i4.$LnsRefResolutionsTableManager get lnsRefResolutions =>
      i4.$LnsRefResolutionsTableManager(_db, _db.lnsRefResolutions);
  i4.$SearchableDictionaryEntriesTableManager get searchableDictionaryEntries =>
      i4.$SearchableDictionaryEntriesTableManager(
        _db,
        _db.searchableDictionaryEntries,
      );
  i5.$AuthorsTableManager get authors =>
      i5.$AuthorsTableManager(_db, _db.authors);
  i5.$AuthorAbbreviationsTableManager get authorAbbreviations =>
      i5.$AuthorAbbreviationsTableManager(_db, _db.authorAbbreviations);
  i5.$WorksTableManager get works => i5.$WorksTableManager(_db, _db.works);
  i5.$WorkAbbreviationsTableManager get workAbbreviations =>
      i5.$WorkAbbreviationsTableManager(_db, _db.workAbbreviations);
  i5.$WorkContentsTableManager get workContents =>
      i5.$WorkContentsTableManager(_db, _db.workContents);
  i5.$WorkContentSubdivisionsTableManager get workContentSubdivisions =>
      i5.$WorkContentSubdivisionsTableManager(_db, _db.workContentSubdivisions);
  i5.$WorkContentSupplementaryTableManager get workContentSupplementary => i5
      .$WorkContentSupplementaryTableManager(_db, _db.workContentSupplementary);
  i5.$WorkContentRomanDaysTableManager get workContentRomanDays =>
      i5.$WorkContentRomanDaysTableManager(_db, _db.workContentRomanDays);
  i5.$UnambiguousMacronizationsTableManager get unambiguousMacronizations =>
      i5.$UnambiguousMacronizationsTableManager(
        _db,
        _db.unambiguousMacronizations,
      );
  i5.$WorkMacronizationsTableManager get workMacronizations =>
      i5.$WorkMacronizationsTableManager(_db, _db.workMacronizations);
  i5.$AuthorsAndWorksTableManager get authorsAndWorks =>
      i5.$AuthorsAndWorksTableManager(_db, _db.authorsAndWorks);
  i5.$InstalledEditionsTableManager get installedEditions =>
      i5.$InstalledEditionsTableManager(_db, _db.installedEditions);
  i5.$RemovedWorksTableManager get removedWorks =>
      i5.$RemovedWorksTableManager(_db, _db.removedWorks);
  i5.$EditionIdsTableManager get editionIds =>
      i5.$EditionIdsTableManager(_db, _db.editionIds);
  i6.$LibraryVersionsTableManager get libraryVersions =>
      i6.$LibraryVersionsTableManager(_db, _db.libraryVersions);
  i7.$DataVersionTableManager get dataVersion =>
      i7.$DataVersionTableManager(_db, _db.dataVersion);
}

extension DefineFunctions on i9.CommonDatabase {
  void defineFunctions({required int Function(String, String) regexp}) {
    createFunction(
      functionName: 'regexp',
      argumentCount: const i9.AllowedArgumentCount(2),
      function: (args) {
        final arg0 = args[0] as String;
        final arg1 = args[1] as String;
        return regexp(arg0, arg1);
      },
    );
  }
}
