import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';

void main() {
  test('a form is one word or several, by the blanks inside it', () {
    for (final word in [' puellam ', 'M.', 'XII', 'rosā', 'populusque']) {
      expect(FormCriterion(word).hasSeveralWords, isFalse, reason: word);
      expect(FormCriterion(word).isComplete, isTrue, reason: word);
    }
    for (final words in ['centum octoginta', 'centum\toctoginta', 'centum octoginta']) {
      expect(FormCriterion(words).hasSeveralWords, isTrue, reason: words);
      expect(FormCriterion(words).isComplete, isTrue, reason: words);
    }
    expect(const FormCriterion(' ').hasSeveralWords, isFalse);
    expect(const FormCriterion(' ').isComplete, isFalse);
  });

  test("an entry's own lemma and its sublemma are two lemmas", () {
    LemmaChoice ofBonus(String sublemma) =>
        LemmaChoice(entryRef: 'bonus', dictionaryRefs: const ['bonus'], sublemma: sublemma);

    expect(ofBonus('bonae'), ofBonus('bonae'));
    expect(ofBonus('bonae'), isNot(ofBonus('')));
  });
}
