import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';

part 'dictionaries_api.g.dart';

//infrastructure

@riverpod
Future<Dictionaries> dictionaries(Ref ref) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = DictionaryRepository(db);
  return await GetDictionariesUseCase(repo).invoke();
}

class DictionaryRepository(
  final AppDb _db,
) implements IDictionaryRepository {
  //
  @override
  Future<Dictionaries> getDictionaries() async {
    log.fine('reading all dictionaries from db');
    final dbData = await _db.dictionaryDrift.getDictionaries().get();
    return Dictionaries(dbData);
  }

  //
}

//interactors

abstract interface class IDictionaryRepository() {
  //
  Future<Dictionaries> getDictionaries();
  //
}

class GetDictionariesUseCase(
  final IDictionaryRepository _repository,
) implements IGetDictionariesUseCase {
  //
  @override
  Future<Dictionaries> invoke() async => await _repository.getDictionaries();
  //
}

//domain

abstract interface class IGetDictionariesUseCase() {
  //
  Future<Dictionaries> invoke();
  //
}

@immutable
extension type const Dictionaries._(UnmodifiableListView<Dictionary> unm)
    implements UnmodifiableListView<Dictionary> {
  Dictionaries(
    Iterable<Dictionary> iter,
  ) : this._(UnmodifiableListView(iter));
}

@immutable
class const Dictionary({
  required final String id,
  required final String name,
  required final String language,
  required final String publisher,
  required final DateTime publicationDate,
  required final int numberOfEntries,
}) {
  //
  @override
  String toString() => 'Dictionary{name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Dictionary && other.id == id);

  @override
  int get hashCode => id.hashCode;
  //
}
