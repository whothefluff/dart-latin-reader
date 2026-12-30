import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/library/printed_numeral.dart';
import 'package:latin_reader/src/component/morph_analysis/morphological_details_api.dart';
import 'package:latin_reader/src/ui/router/config.dart';

void main() {
  test('reader and concordance URLs keep positions and every criterion', () {
    final reader = Uri.parse(
      const ReaderRoute(
        'work',
        startingPoint: 42,
        highlights: [43, 45],
        savesReadingPlaces: true,
      ).location,
    );
    expect(reader.path, '/library/reader/work');
    expect(reader.queryParameters['starting-point'], '42');
    expect(reader.queryParametersAll['highlights'], ['43', '45']);
    expect(reader.queryParameters['saves-reading-places'], 'true');
    final query = ConcordanceQuery(
      slots: [
        const FormCriterion('rosā', exactCase: true, exactLetters: true),
        LemmaCriterion(
          LemmaChoice(entryRef: 'sum1', dictionaryRefs: const ['sum1', 'esum'], sublemma: ''),
        ),
        GrammarCriterion(
          GrammarFilter(const {
            GrammarFeature.partOfSpeech: 'adjective',
            GrammarFeature.declension: '1st & 2nd',
          }),
          lemma: LemmaChoice(
            entryRef: 'Dardanus1',
            dictionaryRefs: const ['Dardanus1'],
            sublemma: 'Dardanius',
          ),
        ),
      ],
      distances: const [null, 3],
      matchMacrons: true,
    );
    final hits = Uri.parse(ConcordanceHitsRoute(search: query, offset: 50).location);
    final read = ConcordanceQuery.fromJson(hits.queryParameters['search']!);
    expect(read, query);
    expect(
      read.slots.last,
      isA<GrammarCriterion>().having((grammar) => grammar.lemma?.sublemma, 'sublemma', 'Dardanius'),
    );
    expect(hits.queryParameters['offset'], '50');
  });

  test('the URL of the morphology details keeps every analysis', () {
    final keys = AnalysisKeys(const [
      AnalysisKey(form: 'levis', item: 0, cnt: 0),
      AnalysisKey(form: 'levis', item: 1, cnt: 2),
      AnalysisKey(form: 'levi', item: 0, cnt: 1),
    ]);
    final details = Uri.parse(MorphologicalDataRoute(keys).location);
    expect(details.pathSegments.first, 'morph-detail');
    expect(AnalysisKeys.fromJson(details.pathSegments.last), keys);
  });

  test("the URL of a numeral's readings keeps its words, their comparison and its value", () {
    const ccxl = PrintedNumeral(letters: 'CCXL', value: 240);
    final readings = Uri.parse(
      const NumeralReadingsRoute(
        'ducenta quadrāgintā',
        matchMacrons: true,
        printedNumeral: ccxl,
      ).location,
    );
    expect(readings.pathSegments, ['morph-numeral', 'ducenta quadrāgintā']);
    expect(readings.queryParameters['match-macrons'], 'true');
    expect(PrintedNumeral.fromJson(readings.queryParameters['printed-numeral']!), ccxl);
  });
}
