import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/morph_analysis/macronization.dart';

void main() {
  group('isMacronizedAs', () {
    test('every vowel must have the same quantity, marked in the text or not', () {
      expect(isMacronizedAs('venīre', form: 'venire', macronizedForm: 'venīre'), isTrue);
      expect(isMacronizedAs('venīre', form: 'venire', macronizedForm: 'vēnīre'), isFalse);
      expect(isMacronizedAs('vēnit', form: 'venit', macronizedForm: 'venit'), isFalse);
    });

    test('an enclitic Morpheus leaves out of its spelling is taken from the form', () {
      expect(isMacronizedAs('longēque', form: 'longeque', macronizedForm: 'longē'), isTrue);
    });

    test('case does not matter, macronized letters included', () {
      expect(isMacronizedAs('Ēsca', form: 'esca', macronizedForm: 'ēsca'), isTrue);
    });

    test('j and i are different letters, as are v and u', () {
      expect(isMacronizedAs('Jūnō', form: 'Juno', macronizedForm: 'Jūnō'), isTrue);
      expect(isMacronizedAs('Iūnō', form: 'Juno', macronizedForm: 'Jūnō'), isFalse);
      expect(isMacronizedAs('voluit', form: 'voluit', macronizedForm: 'volvit'), isFalse);
    });
  });
}
