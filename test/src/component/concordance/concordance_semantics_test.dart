import 'package:collection/collection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_api.dart';
import 'package:latin_reader/src/component/concordance/concordance_parameters.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/concordance/grammar_values_api.dart' as grammar;
import 'package:latin_reader/src/component/concordance/lemma_choices_api.dart' as lemmas;
import 'package:latin_reader/src/component/library/catalog_api.dart' as catalog;
import 'package:latin_reader/src/component/library/proper_noun_state.dart';
import 'package:latin_reader/src/component/word_frequency/library_selection_api.dart';
import 'package:latin_reader/src/core/semivowel_search.dart';

import 'concordance_fixture.dart';

/// Returns the lemma criterion of [reference] and [sublemma] ('' for the entry's own lemma).
LemmaCriterion _lemma(String reference, {String sublemma = ''}) => LemmaCriterion(
  LemmaChoice(entryRef: reference, dictionaryRefs: [reference], sublemma: sublemma),
);

const _neither = SemivowelSearchRules(iFindsJ: false, uFindsV: false);
const _iFindsJ = SemivowelSearchRules(iFindsJ: true, uFindsV: false);
const _uFindsV = SemivowelSearchRules(iFindsJ: false, uFindsV: true);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FixtureDb db;
  late ConcordanceRepository repository;

  setUp(() async {
    db = FixtureDb();
    repository = ConcordanceRepository(db.concordanceDrift);
    await seedCatalog(db);
  });

  tearDown(() async => await db.close());

  /// The first token of each hit
  Future<List<int>> starts(
    List<ConcordanceCriterion> slots, {
    bool macrons = false,
    List<int?> distances = const [],
  }) async {
    await populateConcordanceTables(db);
    final page = await repository.getHits(
      ConcordanceQuery(slots: slots, matchMacrons: macrons, distances: distances),
      [work],
      0,
      100,
      SpellingsWithSemivowels.none,
    );
    return page.hits.map((hit) => hit.firstIdx).toList();
  }

  test('with macrons on, a vowel typed without one only matches a vowel without one', () async {
    await token(db, 0, 'rosa');
    await token(db, 1, 'rosa', macron: 'rosā');
    expect(await starts([const FormCriterion('rosa')]), [0, 1]);
    expect(await starts([const FormCriterion('rosa')], macrons: true), [0]);
    expect(await starts([const FormCriterion('rosā')], macrons: true), [1]);
    expect(await starts([const FormCriterion('rosā')], macrons: true), [1]);
  });

  test('capitals beyond ASCII follow the exact case option', () async {
    await token(db, 0, 'Apis', macron: 'Āpis', proper: ProperNounState.proper);
    await token(db, 1, 'apis', macron: 'āpis');
    expect(await starts([const FormCriterion('ĀPIS')], macrons: true), [0, 1]);
    expect(await starts([const FormCriterion('ĀPIS', exactCase: true)], macrons: true), [0]);
  });

  test(
    "exact case finds a proper word printed lowercase, like Phaedrus's tartareo, only capitalized",
    () async {
      await token(db, 0, 'tartareo', proper: ProperNounState.proper);
      expect(await starts([const FormCriterion('Tartareo', exactCase: true)]), [0]);
      expect(await starts([const FormCriterion('tartareo', exactCase: true)]), isEmpty);
      expect(await starts([const FormCriterion('tartareo')]), [0]);
    },
  );

  test('a host, its enclitic and an expansion all find their own token', () async {
    await token(db, 0, 'populusque', enclitic: 'que');
    await token(db, 1, 'M.', type: 2, proper: ProperNounState.proper, expansion: 'Mārcus');
    await token(db, 2, 'XII', type: 3, numeralValue: 12);
    expect(await starts([const FormCriterion('populus')]), [0]);
    expect(await starts([const FormCriterion('que')]), [0]);
    expect(await starts([const FormCriterion('populusque')]), [0]);
    expect(await starts([const FormCriterion('Mārcus')], macrons: true), [1]);
    expect(await starts([const FormCriterion('xii')]), isEmpty);
    // one token can't be two words of the phrase
    expect(await starts([const FormCriterion('populus'), const FormCriterion('que')]), isEmpty);
  });

  test('a numeral of several words is found by all of them, in one form', () async {
    await token(db, 0, 'CLXXX', type: 3, expansion: 'centum octōgintā', numeralValue: 180);
    await token(db, 1, 'centum');
    await token(db, 2, 'octoginta', macron: 'octōgintā');
    expect(await starts([const FormCriterion('centum octoginta')]), [0]);
    expect(await starts([const FormCriterion('centum  octoginta')]), [0]);
    expect(await starts([const FormCriterion('centum octōgintā')], macrons: true), [0]);
    expect(await starts(const [FormCriterion('centum'), FormCriterion('octoginta')]), [1]);
  });

  test('a numeral is found by its number word, and not by another lemma of its spelling', () async {
    await token(db, 0, 'X', type: 3, expansion: 'decimae', numeralValue: 10);
    await token(db, 1, 'decimae');
    await analysis(db, 'decimae', 'decimus', isNumberWord: true);
    await analysis(db, 'decimae', 'decima', item: 1);
    expect(await starts([_lemma('decimus')]), [0, 1]);
    expect(await starts([_lemma('decima')]), [1]);
  });

  test('with macrons on, a host is found by its own macrons', () async {
    await token(db, 0, 'rosaque', macron: 'rosāque', enclitic: 'que');
    expect(await starts([const FormCriterion('rosā')], macrons: true), [0]);
    expect(await starts([const FormCriterion('rosa')], macrons: true), isEmpty);
  });

  test('each word of a contraction is found by its whole word, and is shown with it', () async {
    await token(db, 0, 'locutu', macron: 'locūtu', expansion: 'locūtus');
    await token(db, 1, "'", type: 4);
    await token(db, 2, 's', position: 1, expansion: 'es');
    expect(await starts([const FormCriterion('locutus')]), [0]);
    expect(await starts([const FormCriterion('es')]), [2]);
    final page = await repository.getHits(
      ConcordanceQuery(slots: const [FormCriterion('es')]),
      [work],
      0,
      100,
      SpellingsWithSemivowels.none,
    );
    expect(page.hits.single.context.map((token) => (token.word, token.isPrintedShort)), [
      ('locutu', true),
      ("'", false),
      ('s', true),
    ]);
  });

  test('a word divided between two verses is found once, right before the word after it', () async {
    await token(db, 0, 'ulti', expansion: 'ultimōsque');
    await token(db, 1, '-', type: 4);
    await token(db, 2, 'mosque', macron: 'mōsque', type: 6);
    await token(db, 3, 'Britannos', position: 1, proper: ProperNounState.proper);
    expect(await starts([const FormCriterion('ultimosque')]), [0]);
    expect(await starts([const FormCriterion('mosque')]), isEmpty);
    expect(
      await starts(const [FormCriterion('ultimosque'), FormCriterion('Britannos')]),
      [0],
    );
  });

  test('distance counts words: punctuation and gaps in idx add none', () async {
    await token(db, 10, 'puellam', position: 0);
    await token(db, 11, ',', type: 4);
    await token(db, 15, 'pulchram', position: 1);
    await token(db, 18, 'videt', position: 2);
    await token(db, 20, 'puellam', position: 3);
    await token(db, 21, 'pulchram', sentence: 1, position: 4);
    expect(
      await starts(const [
        FormCriterion('puellam'),
        FormCriterion('pulchram'),
        FormCriterion('videt'),
      ]),
      [10],
    );
    expect(await starts(const [FormCriterion('puellam'), FormCriterion('videt')]), isEmpty);
    expect(
      await starts(const [FormCriterion('puellam'), FormCriterion('videt')], distances: const [2]),
      [10],
    );
    expect(await starts(const [FormCriterion('puellam'), FormCriterion('pulchram')]), [10]);
  });

  test('a repeated criterion finds every ordered pair of tokens', () async {
    for (var idx = 0; idx < 3; idx++) {
      await token(db, idx, 'et');
    }
    await populateConcordanceTables(db);
    final page = await repository.getHits(
      ConcordanceQuery(
        slots: const [FormCriterion('et'), FormCriterion('et')],
        distances: const [2],
      ),
      [work],
      0,
      100,
      SpellingsWithSemivowels.none,
    );
    expect(page.hits.map((hit) => hit.slotIndices), [
      [0, 1],
      [0, 2],
      [1, 2],
    ]);
  });

  test('a lemma found by one of its dictionaryRefs keeps all of them', () async {
    await token(db, 0, 'rosam');
    await token(db, 1, 'rosas');
    await analysis(db, 'rosam', 'rosa');
    await analysis(db, 'rosam', 'flos-rosa', item: 1);
    await analysis(db, 'rosas', 'rosa');
    await resolution(db, 'rosa', 'rosa1');
    await resolution(db, 'flos-rosa', 'rosa1');
    await populateConcordanceTables(db);
    final choices = await lemmas.SearchLemmaChoicesUseCase(
      lemmas.ConcordanceRepository(db.concordanceDrift),
      'flos-',
    ).invoke();
    expect(choices.single.entryRef, 'rosa1');
    expect(choices.single.dictionaryRefs, unorderedEquals(['rosa', 'flos-rosa']));
    expect(await starts([LemmaCriterion(choices.single)]), [0, 1]);
  });

  test('the lemmas of one entry find their own tokens, also with a grammar criterion', () async {
    // bonis may be bonus or its sublemma bonae, bonos only bonus, bonae only bonae
    await token(db, 0, 'bonis');
    await token(db, 1, 'bonos');
    await token(db, 2, 'bonae');
    await analysis(db, 'bonis', 'bonus', pos: 'adjective');
    await analysis(db, 'bonis', 'bonus', sublemma: 'bonae', item: 1);
    await analysis(db, 'bonos', 'bonus', pos: 'adjective');
    await analysis(db, 'bonae', 'bonus', sublemma: 'bonae');
    expect(await starts([_lemma('bonus')]), [0, 1]);
    expect(await starts([_lemma('bonus', sublemma: 'bonae')]), [0, 2]);
    final noun = GrammarFilter(const {GrammarFeature.partOfSpeech: 'noun'});
    expect(await starts([GrammarCriterion(noun, lemma: _lemma('bonus').lemma)]), isEmpty);
  });

  test('typing a sublemma suggests it, with its own tokens alone', () async {
    await token(db, 0, 'Cybeles', proper: ProperNounState.proper);
    await token(db, 1, 'Cybeleia', proper: ProperNounState.proper);
    await analysis(db, 'Cybeles', 'Cybele');
    await analysis(db, 'Cybeleia', 'Cybele', sublemma: 'Cybeleius', pos: 'adjective');
    await resolution(db, 'Cybele', 'Cybele');
    await populateConcordanceTables(db);
    final choices = await lemmas.SearchLemmaChoicesUseCase(
      lemmas.ConcordanceRepository(db.concordanceDrift),
      'Cybeleius',
    ).invoke();
    expect(choices.map((choice) => (choice.entryRef, choice.sublemma)), [('Cybele', 'Cybeleius')]);
    expect(await starts([LemmaCriterion(choices.single)]), [1]);
  });

  test('suggestions rank by sublemma or else entryRef, and equal sublemmas by entryRef', () async {
    await token(db, 0, 'Dardani', proper: ProperNounState.proper);
    await token(db, 1, 'Dardaniae', proper: ProperNounState.proper);
    await token(db, 2, 'Dardanius', proper: ProperNounState.proper);
    await token(db, 3, 'Dardanum', proper: ProperNounState.proper);
    await analysis(db, 'Dardani', 'Dardani');
    await analysis(db, 'Dardaniae', 'Dardanus1', sublemma: 'Dardania');
    await analysis(db, 'Dardaniae', 'Dardani', sublemma: 'Dardania', item: 1);
    await analysis(db, 'Dardanius', 'Dardanus1', sublemma: 'Dardanius', pos: 'adjective');
    await analysis(db, 'Dardanum', 'Dardanus1');
    await resolution(db, 'Dardani', 'Dardani');
    await resolution(db, 'Dardanus1', 'Dardanus1');
    await populateConcordanceTables(db);
    final choices = await lemmas.SearchLemmaChoicesUseCase(
      lemmas.ConcordanceRepository(db.concordanceDrift),
      'Dardan',
    ).invoke();
    expect(choices.map((choice) => (choice.entryRef, choice.sublemma)), [
      ('Dardani', ''),
      ('Dardani', 'Dardania'),
      ('Dardanus1', 'Dardania'),
      ('Dardanus1', 'Dardanius'),
      ('Dardanus1', ''),
    ]);
  });

  test("a lemma matches each token's own analyses, not frequency's pooled ones", () async {
    await token(db, 0, 'populus');
    await token(db, 1, 'populusque', enclitic: 'que');
    await analysis(db, 'populus', 'tree');
    await analysis(db, 'populusque', 'people');
    await analysis(db, '-que', 'que', pos: 'conjunction');
    expect(await starts([_lemma('people')]), [1]);
    expect(await starts([_lemma('tree')]), [0]);
    expect(await starts([_lemma('que')]), [1]);
  });

  test('a detached enclitic has its own analyses, not those of a word spelled the same', () async {
    await token(db, 0, 'ne');
    await token(db, 1, 'tune', enclitic: 'ne');
    await analysis(db, 'ne', 'ne1', pos: 'conjunction');
    await analysis(db, 'tune', 'tu', pos: 'pronoun');
    await analysis(db, '-ne', 'ne2', pos: 'adverb');
    expect(await starts([_lemma('ne1')]), [0]);
    expect(await starts([_lemma('ne2')]), [1]);
  });

  test('a lemma is not found where a vowel it needs long is certainly short', () async {
    await token(db, 0, 'est');
    await token(db, 1, 'est', uncertaintyBitMask: 1); // the e
    await analysis(db, 'est', 'sum1', pos: 'verb', person: '3rd');
    await analysis(db, 'est', 'edo1', item: 1, pos: 'verb', person: '3rd', macronizedForm: 'ēst');
    expect(await starts([_lemma('sum1')]), [0, 1]);
    expect(await starts([_lemma('edo1')]), [1]);
    final thirdPerson = GrammarFilter(const {GrammarFeature.person: '3rd'});
    expect(await starts([GrammarCriterion(thirdPerson, lemma: _lemma('edo1').lemma)]), [1]);
    expect(await starts([GrammarCriterion(thirdPerson)]), [0, 1]);
  });

  test('a name that may be a common word has the analyses of both', () async {
    await token(db, 0, 'Venere', proper: ProperNounState.either);
    await token(db, 1, 'Venere', proper: ProperNounState.proper);
    await token(db, 2, 'venere');
    await analysis(db, 'Venere', 'Venus');
    await analysis(db, 'venere', 'venio', pos: 'verb');
    expect(await starts([_lemma('Venus')]), [0, 1]);
    expect(await starts([_lemma('venio')]), [0, 2]);
  });

  test('every feature of a grammar criterion, and its lemma, hold in one analysis', () async {
    await token(db, 0, 'idem');
    await analysis(db, 'idem', 'idem', pos: 'pronoun', gender: 'masculine', gramCase: 'nominative');
    await analysis(
      db,
      'idem',
      'idem',
      count: 1,
      pos: 'pronoun',
      gender: 'neuter',
      gramCase: 'accusative',
    );
    expect(
      await starts([
        GrammarCriterion(
          GrammarFilter(const {
            GrammarFeature.gender: 'masculine',
            GrammarFeature.gramCase: 'accusative',
          }),
        ),
      ]),
      isEmpty,
    );
    final accusative = GrammarFilter(const {GrammarFeature.gramCase: 'accusative'});
    expect(await starts([GrammarCriterion(accusative, lemma: _lemma('idem').lemma)]), [0]);
    await analysis(db, 'idem', 'other', item: 1, gramCase: 'nominative');
    expect(await starts([GrammarCriterion(accusative, lemma: _lemma('other').lemma)]), isEmpty);
  });

  test('forms, lemmas and grammar combine in one phrase', () async {
    await token(db, 0, 'puellam');
    await token(db, 1, 'pulchram');
    await token(db, 2, 'videt');
    await analysis(db, 'puellam', 'puella');
    await analysis(db, 'videt', 'video', pos: 'verb', verbForm: 'indicative', person: '3rd');
    expect(
      await starts([
        _lemma('puella'),
        const FormCriterion('pulchram'),
        GrammarCriterion(
          GrammarFilter(const {
            GrammarFeature.partOfSpeech: 'verb',
            GrammarFeature.person: '3rd',
          }),
        ),
      ]),
      [0],
    );
  });

  test('a combined gender matches each of its genders, as offered per part of speech', () async {
    await token(db, 0, 'felix');
    await token(db, 1, 'videt');
    await analysis(db, 'felix', 'felix', pos: 'adjective', gender: 'masculine/feminine/neuter');
    await analysis(db, 'videt', 'video', pos: 'verb', verbForm: 'indicative');
    expect(
      await starts([
        GrammarCriterion(
          GrammarFilter(const {
            GrammarFeature.partOfSpeech: 'adjective',
            GrammarFeature.gender: 'feminine',
          }),
        ),
      ]),
      [0],
    );
    final values = await grammar.ConcordanceRepository(db.concordanceDrift).getGrammarValues();
    expect(
      values.valuesOf(GrammarFeature.gender, partOfSpeech: 'adjective'),
      unorderedEquals(['feminine', 'masculine', 'neuter']),
    );
    expect(values.valuesOf(GrammarFeature.gender, partOfSpeech: 'verb'), isEmpty);
  });

  test('a declension holds in one analysis with the rest, and 1st & 2nd is not 1st', () async {
    await token(db, 0, 'reges');
    await token(db, 1, 'dominos');
    await token(db, 2, 'bonos');
    await token(db, 3, 'nos');
    await token(db, 4, 'mixta');
    await analysis(db, 'reges', 'rex', gramCase: 'accusative', declension: '3rd');
    await analysis(db, 'dominos', 'dominus', gramCase: 'accusative', declension: '2nd');
    await analysis(db, 'bonos', 'bonus', pos: 'adjective', declension: '1st & 2nd');
    await analysis(db, 'nos', 'ego', pos: 'pronoun', gramCase: 'accusative');
    await analysis(db, 'mixta', 'mixtum', gramCase: 'nominative', declension: '3rd');
    await analysis(db, 'mixta', 'mixtum', count: 1, gramCase: 'accusative', declension: '2nd');
    Future<List<int>> declined(
      String declension, {
      Map<GrammarFeature, String> others = const {},
      String? lemma,
    }) => starts([
      GrammarCriterion(
        GrammarFilter({GrammarFeature.declension: declension, ...others}),
        lemma: lemma == null ? null : _lemma(lemma).lemma,
      ),
    ]);
    expect(await declined('3rd', others: const {GrammarFeature.gramCase: 'accusative'}), [0]);
    expect(await declined('3rd', others: const {GrammarFeature.partOfSpeech: 'noun'}), [0, 4]);
    expect(await declined('2nd'), [1, 4]);
    expect(await declined('1st & 2nd'), [2]);
    expect(await declined('1st'), isEmpty);
    expect(await declined('3rd', others: const {GrammarFeature.partOfSpeech: 'pronoun'}), isEmpty);
    expect(await declined('3rd', lemma: 'rex'), [0]);
    expect(await declined('3rd', lemma: 'dominus'), isEmpty);
    // without a declension, analyses that have none still match
    expect(
      await starts([
        GrammarCriterion(GrammarFilter(const {GrammarFeature.gramCase: 'accusative'})),
      ]),
      [0, 1, 3, 4],
    );
    final values = await grammar.ConcordanceRepository(db.concordanceDrift).getGrammarValues();
    expect(
      values.valuesOf(GrammarFeature.declension, partOfSpeech: 'noun'),
      unorderedEquals(['2nd', '3rd']),
    );
    expect(values.valuesOf(GrammarFeature.declension, partOfSpeech: 'adjective'), {'1st & 2nd'});
    expect(values.valuesOf(GrammarFeature.declension, partOfSpeech: 'pronoun'), isEmpty);
  });

  test('macrons filter before the count and the pages', () async {
    for (var idx = 0; idx < 8; idx++) {
      await token(db, idx, 'rosa', macron: idx.isEven ? 'rosā' : 'rosa');
    }
    await populateConcordanceTables(db);
    final query = ConcordanceQuery(slots: const [FormCriterion('rosā')], matchMacrons: true);
    final first = await repository.getHits(query, [work], 0, 2, SpellingsWithSemivowels.none);
    final second = await repository.getHits(
      query,
      [work],
      2,
      2,
      SpellingsWithSemivowels.none,
    );
    expect(first.hits.map((hit) => hit.firstIdx), [0, 2]);
    expect(first.total, 4);
    expect(first.hasNextPage, isTrue);
    expect(second.hits.map((hit) => hit.firstIdx), [4, 6]);
    expect(second.total, 4);
    expect(second.hasNextPage, isFalse);
  });

  test('a selected work without an author is searched, and only it', () async {
    await token(db, 0, 'rosa');
    await token(db, 4, 'rosa', workId: otherWork);
    await populateConcordanceTables(db);
    final library = await catalog.LibraryRepository(db.libraryDrift).getCatalog();
    final selected = ConcordanceQuery(
      slots: const [FormCriterion('rosa')],
      selection: LibrarySelection(const {
        null: {otherWork},
      }),
    );
    final page = await GetConcordanceHitsUseCase(
      repository,
      selected,
      library,
      0,
      100,
      _neither,
    ).invoke();
    expect(page!.hits.single.workId, otherWork);
    expect(page.hits.single.firstIdx, 4);
    expect(page.hits.single.reference, '1.1');
  });

  test('a selection from before a change of the library searches its own works alone', () async {
    const earlierId = '00000000-0000-0000-0000-000000000009';
    await token(db, 0, 'rosa');
    await token(db, 4, 'rosa', workId: otherWork);
    await populateConcordanceTables(db);
    final library = catalog.LibraryCatalog(
      authors: UnmodifiableListView(const []),
      anonymousWorks: UnmodifiableListView(const [
        catalog.CatalogWork(id: work, name: work),
        catalog.CatalogWork(id: otherWork, name: otherWork),
      ]),
      installedIdsByEarlierId: const {earlierId: otherWork},
    );
    Future<Iterable<String>> worksFoundIn(String selectedWork) async {
      final page = await GetConcordanceHitsUseCase(
        repository,
        ConcordanceQuery(
          slots: const [FormCriterion('rosa')],
          selection: LibrarySelection({
            null: {selectedWork},
          }),
        ),
        library,
        0,
        100,
        _neither,
      ).invoke();
      return page!.hits.map((hit) => hit.workId);
    }

    expect(await worksFoundIn(earlierId), [otherWork]);
    expect(await worksFoundIn('a work outside the library'), isEmpty);
  });

  test('a typed i also finds j as the settings say, and a typed j only finds j', () async {
    await token(db, 0, 'jam');
    await token(db, 1, 'iam');
    await token(db, 2, 'jamque', enclitic: 'que');
    await token(db, 3, 'Jam', proper: ProperNounState.proper);
    await populateConcordanceTables(db);
    final library = await catalog.LibraryRepository(db.libraryDrift).getCatalog();
    Future<List<int>> found(FormCriterion form, SemivowelSearchRules search) async {
      final query = ConcordanceQuery(slots: [form]);
      final page = await GetConcordanceHitsUseCase(
        repository,
        query,
        library,
        0,
        100,
        search,
      ).invoke();
      return page!.hits.map((hit) => hit.firstIdx).toList();
    }

    expect(await found(const FormCriterion('iam'), _neither), [1]);
    expect(await found(const FormCriterion('iam'), _iFindsJ), [0, 1, 2, 3]);
    expect(await found(const FormCriterion('iam', exactCase: true), _iFindsJ), [0, 1, 2]);
    expect(await found(const FormCriterion('jam'), _iFindsJ), [0, 2, 3]);
  });

  test('a form with exact letters, such as a frequency row, ignores the settings', () async {
    await token(db, 0, 'voluit');
    await token(db, 1, 'volvit');
    await populateConcordanceTables(db);
    final library = await catalog.LibraryRepository(db.libraryDrift).getCatalog();
    Future<List<int>> found(FormCriterion form) async {
      final page = await GetConcordanceHitsUseCase(
        repository,
        ConcordanceQuery(slots: [form]),
        library,
        0,
        100,
        _uFindsV,
      ).invoke();
      return page!.hits.map((hit) => hit.firstIdx).toList();
    }

    expect(await found(const FormCriterion('voluit', exactCase: true)), [0, 1]);
    expect(await found(const FormCriterion('voluit', exactCase: true, exactLetters: true)), [0]);
  });

  test('with macrons on, a typed i also finds the macronized j', () async {
    await token(db, 0, 'jus', macron: 'jūs');
    await populateConcordanceTables(db);
    final library = await catalog.LibraryRepository(db.libraryDrift).getCatalog();
    final query = ConcordanceQuery(slots: const [FormCriterion('iūs')], matchMacrons: true);

    final page = await GetConcordanceHitsUseCase(
      repository,
      query,
      library,
      0,
      100,
      _iFindsJ,
    ).invoke();

    expect(page!.hits.map((hit) => hit.firstIdx), [0]);
  });

  test('an apostrophe is part of a word, and _ and % are no wildcards', () async {
    await token(db, 0, "viden'");
    await token(db, 1, 'rosa');
    expect(await starts([const FormCriterion("viden'")]), [0]);
    expect(await starts([const FormCriterion('ros_')]), isEmpty);
    expect(await starts([const FormCriterion('ros%')]), isEmpty);
  });
}
