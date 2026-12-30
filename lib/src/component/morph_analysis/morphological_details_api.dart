import 'dart:collection';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../core/value_list.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import 'morph_analysis.drift.dart';

part 'morphological_details_api.g.dart';

//infrastructure

@riverpod
Future<Analyses> morphologicalAnalyses(Ref ref, AnalysisKeys keys) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = MorphologicalDataRepository(db.morphAnalysisDrift);
  return await GetMorphologicalAnalysesUseCase(repo, keys).invoke();
}

@riverpod
Future<AnalysisKeys> morphologicalAnalysisKeys(Ref ref, String form) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = MorphologicalDataRepository(db.morphAnalysisDrift);
  return await GetMorphologicalAnalysisKeysUseCase(repo, form).invoke();
}

@riverpod
Future<AnalysisKeys> lookupFormCandidateAnalysisKeys(Ref ref, String workId, int idx) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = MorphologicalDataRepository(db.morphAnalysisDrift);
  return await GetLookupFormCandidateAnalysisKeysUseCase(repo, workId, idx).invoke();
}

@riverpod
Future<AnalysisKeys> numberWordAnalysisKeys(Ref ref, String form) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = MorphologicalDataRepository(db.morphAnalysisDrift);
  return await GetNumberWordAnalysisKeysUseCase(repo, form).invoke();
}

class MorphologicalDataRepository(
  final MorphAnalysisDrift _db,
) implements IMorphologicalDataRepository {
  //
  @override
  Future<Analyses> getMorphAnalyses(AnalysisKeys keys) async {
    log.fine('retrieving analyses of $keys from db');
    // TODO(whothefluff): replace by final dbData = await _db.morphAnalysisDrift.getMorphAnalyses(predicate: _keysMatch(keys)).get();
    // Keep reading order and numbering stable for the selected keys.
    final query = _db.select(_db.morphologyAnalyses)..where(_keysMatch(keys));
    final dbData = await query.get();
    return Analyses(dbData);
  }

  /// The keys of the analyses stored under exactly [form]
  @override
  Future<AnalysisKeys> getMorphAnalysisKeys(String form) async {
    log.fine(() => 'retrieve AnalysisKeys WHERE form = "$form"');
    final dbData = await _db.getAnalysisKeysOf(form).get();
    return AnalysisKeys(dbData);
  }

  @override
  Future<AnalysisKeys> getLookupFormCandidateAnalysisKeys(String workId, int idx) async {
    log.fine(() => 'retrieve the candidate AnalysisKeys of the lookup form at $idx in $workId');
    final dbData = await _db.getLookupFormCandidateAnalysisKeys(workId, idx).get();
    return AnalysisKeys(dbData);
  }

  /// The keys of the analyses that read exactly [form] as a number word
  @override
  Future<AnalysisKeys> getNumberWordAnalysisKeys(String form) async {
    log.fine(() => 'retrieve the AnalysisKeys of the number words WHERE form = "$form"');
    final dbData = await _db.getNumberWordAnalysisKeysOf(form).get();
    return AnalysisKeys(dbData);
  }

  Expression<bool> Function(MorphologyAnalyses a) _keysMatch(AnalysisKeys keys) =>
      (a) => Expression.or(
        keys.map(
          (k) => Expression.and([
            a.form.equals(k.form),
            a.item.equals(k.item),
            a.cnt.equals(k.cnt),
          ]),
        ),
      );
  //
}

//interactors

abstract interface class IMorphologicalDataRepository() {
  //
  Future<Analyses> getMorphAnalyses(AnalysisKeys keys);

  Future<AnalysisKeys> getMorphAnalysisKeys(String form);

  Future<AnalysisKeys> getLookupFormCandidateAnalysisKeys(String workId, int idx);

  Future<AnalysisKeys> getNumberWordAnalysisKeys(String form);
  //
}

class GetMorphologicalAnalysesUseCase(
  final IMorphologicalDataRepository _repository,
  final AnalysisKeys _keys,
) implements IGetMorphologicalAnalysesUseCase {
  //
  @override
  Future<Analyses> invoke() async => await _repository.getMorphAnalyses(_keys);
  //
}

class GetMorphologicalAnalysisKeysUseCase(
  final IMorphologicalDataRepository _repository,
  final String _form,
) implements IGetMorphologicalAnalysisKeysUseCase {
  //
  @override
  Future<AnalysisKeys> invoke() async => await _repository.getMorphAnalysisKeys(_form);
  //
}

class GetLookupFormCandidateAnalysisKeysUseCase(
  final IMorphologicalDataRepository _repository,
  final String _workId,
  final int _idx,
) implements IGetLookupFormCandidateAnalysisKeysUseCase {
  //
  @override
  Future<AnalysisKeys> invoke() async =>
      await _repository.getLookupFormCandidateAnalysisKeys(_workId, _idx);
  //
}

class GetNumberWordAnalysisKeysUseCase(
  final IMorphologicalDataRepository _repository,
  final String _form,
) implements IGetNumberWordAnalysisKeysUseCase {
  //
  @override
  Future<AnalysisKeys> invoke() async => await _repository.getNumberWordAnalysisKeys(_form);
  //
}

//domain

abstract interface class IGetMorphologicalAnalysesUseCase() {
  //
  Future<Analyses> invoke();
  //
}

abstract interface class IGetMorphologicalAnalysisKeysUseCase() {
  //
  Future<AnalysisKeys> invoke();
  //
}

abstract interface class IGetLookupFormCandidateAnalysisKeysUseCase() {
  //
  Future<AnalysisKeys> invoke();
  //
}

abstract interface class IGetNumberWordAnalysisKeysUseCase() {
  //
  Future<AnalysisKeys> invoke();
  //
}

@immutable
extension type const Analyses._(UnmodifiableListView<Analysis> unm)
    implements UnmodifiableListView<Analysis> {
  new(
    Iterable<Analysis> iter,
  ) : this._(UnmodifiableListView(iter));
}

@immutable
class const Analysis({
  required final String form,
  required final int item,
  required final int cnt,
  required final String macronizedForm,
  required final String dictionaryRef,

  /// The sublemma, or '' for the entry's own lemma.
  required final String sublemma,
  required final String partOfSpeech,
  required final String stem,
  final String? suffix,
  final String? segmentsInfo,
  final String? gender,
  final String? number,
  final String? declension,
  final String? gramCase,
  final String? verbForm,
  final String? tense,
  final String? voice,
  final String? person,
  final String? additional,
}) {
  //
  @override
  String toString() => 'Analysis{form: $form, item: $item, cnt: $cnt}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Analysis && other.form == form && other.item == item && other.cnt == cnt);

  @override
  int get hashCode => Object.hash(form, item, cnt);
  //
}

@immutable
extension type const AnalysisKeys._(ValueList<AnalysisKey> unm) implements ValueList<AnalysisKey> {
  new(
    Iterable<AnalysisKey> iter,
  ) : this._(ValueList(iter));

  new fromJson(
    String source,
  ) : this(
        (jsonDecode(source) as List).expand((formEntry) {
          final formData = formEntry as List;
          final items = formData[1] as List;
          return items.expand((itemEntry) {
            final itemData = itemEntry as List;
            final counts = itemData[1] as List;
            return counts.map(
              (cnt) => AnalysisKey(
                form: formData[0] as String,
                item: itemData[0] as int,
                cnt: cnt as int,
              ),
            );
          });
        }),
      );

  String toJson() {
    // dart format off
    final forms = <String,
                   Map<int,
                       List<int>>>{};
    // dart format on
    forEach((k) {
      final l = (forms[k.form] ??= {})[k.item] ??= [];
      return l.add(k.cnt);
    });
    final compact = forms.entries
        .map(
          (form) => [
            form.key,
            form.value.entries.map((i) => [i.key, i.value]).toList(),
          ],
        )
        .toList();
    return jsonEncode(compact);
  }

  //
}

@immutable
extension type const AnalysisKey._(({String form, int item, int cnt}) _record) {
  const new({
    required String form,
    required int item,
    required int cnt,
  }) : this._((form: form, item: item, cnt: cnt));

  new fromSql({
    required String? form,
    required int? item,
    required int? cnt,
  }) : this(
         form: form!,
         item: item!,
         cnt: cnt!,
       );

  String get form => _record.form;
  int get item => _record.item;
  int get cnt => _record.cnt;
  //
}
