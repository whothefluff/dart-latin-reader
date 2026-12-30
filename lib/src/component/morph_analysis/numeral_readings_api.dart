import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/contains_text.dart';
import '../../external/provider_ext.dart';
import 'enriched_morph_details_api.dart';
import 'macronization.dart';
import 'morphological_details_api.dart';

part 'numeral_readings_api.g.dart';

//infrastructure

/// Returns each word of [expansion], in its order, with its readings as a number word.
///
/// If [matchMacrons] is true, the readings must also have the word's macrons.
@riverpod
Future<NumeralReadings> numeralReadings(
  Ref ref,
  String expansion, {
  required bool matchMacrons,
}) async {
  ref.cacheFor(const Duration(minutes: 5));
  final words = await Future.wait(
    expansion.split(' ').map((word) async {
      final keys = await ref.watch(
        numberWordAnalysisKeysProvider(lowercaseWithoutMacrons(word)).future,
      );
      final analyses = await ref.watch(enrichedMorphologicalAnalysesProvider(keys).future);
      final analysesWithItsMacrons = EnrichedAnalyses(
        analyses.where((analysis) => _isMacronizedAs(word, analysis)).toList(),
      );
      return NumeralWordReadings(
        word: word,
        analyses: matchMacrons ? analysesWithItsMacrons : analyses,
        hasOtherMacronsInMorpheus: analysesWithItsMacrons.length < analyses.length,
      );
    }),
  );
  return NumeralReadings(words);
}

bool _isMacronizedAs(String word, EnrichedAnalysis analysis) =>
    isMacronizedAs(word, form: analysis.form, macronizedForm: analysis.macronizedForm);

//domain

/// Whether [form] is the expansion of a numeral of several words. No other form has a space.
bool isNumeralOfSeveralWords(String form) => form.contains(' ');

@immutable
extension type const NumeralReadings._(UnmodifiableListView<NumeralWordReadings> unm)
    implements UnmodifiableListView<NumeralWordReadings> {
  new(
    Iterable<NumeralWordReadings> iter,
  ) : this._(UnmodifiableListView(iter));
}

/// A word of a numeral's expansion with its readings as a number word.
@immutable
class const NumeralWordReadings({
  required final String word,
  required final EnrichedAnalyses analyses,
  required final bool hasOtherMacronsInMorpheus,
}) {
  //
  @override
  String toString() => 'NumeralWordReadings{word: $word}';
  //
}
