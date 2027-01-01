import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import 'library.drift.dart';
import 'semivowel_orthography.dart';

part 'work_details_api.g.dart';

//infrastructure

@riverpod
Future<WorkDetails> workDetails(Ref ref, String idOfAnyEdition) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = LibraryRepository(db.libraryDrift);
  return await GetWorkDetailsUseCase(repo, idOfAnyEdition).invoke();
}

class LibraryRepository(
  final LibraryDrift _db,
) implements ILibraryRepository {
  //
  @override
  Future<WorkDetails> getWorkDetailsOf(String idOfAnyEdition) async {
    log.fine('reading details of work "$idOfAnyEdition" from db');
    final dbData = await _db.getLibraryWorkDetails(idOfAnyEdition: idOfAnyEdition).getSingle();
    return dbData;
  }

  //
}

//interactors

abstract interface class ILibraryRepository() {
  //
  Future<WorkDetails> getWorkDetailsOf(String idOfAnyEdition);
  //
}

class GetWorkDetailsUseCase(
  final ILibraryRepository _repository,
  final String _idOfAnyEdition,
) implements IGetWorkDetailsUseCase {
  //
  @override
  Future<WorkDetails> invoke() async => await _repository.getWorkDetailsOf(_idOfAnyEdition);
  //
}

//domain

abstract interface class IGetWorkDetailsUseCase() {
  //
  Future<WorkDetails> invoke();
  //
}

@immutable
class const WorkDetails({
  /// Of the installed edition
  required final String id,

  /// The same for every edition of the work, like its reading places
  required final String permanentId,
  required final String name,
  required final String about,

  /// Highest WorkContents.idx in the work, counting punctuation. Inclusive.
  required final int lastIndex,
  required final int numberOfWords, // display only
  required final String? authorId,
  required final String? authorName,
  required final SemivowelForm _uvLowercase,
  required final SemivowelForm _uvCapitals,
  required final SemivowelForm _ijLowercase,
  required final SemivowelForm _ijCapitals,
}) {
  //
  SemivowelOrthography get editionSemivowelOrthography => SemivowelOrthography(
    uvLowercase: _uvLowercase,
    uvCapitals: _uvCapitals,
    ijLowercase: _ijLowercase,
    ijCapitals: _ijCapitals,
  );

  @override
  String toString() => 'WorkDetails{name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is WorkDetails && other.id == id);

  @override
  int get hashCode => id.hashCode;
  //
}
