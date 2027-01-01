import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import 'library.drift.dart';

part 'author_details_api.g.dart';

//infrastructure

/// The details of [author], or `null` without a work of his in the library.
@riverpod
Future<AuthorDetails?> authorDetails(Ref ref, String author) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = LibraryRepository(db.libraryDrift);
  return await GetAuthorDetailsUseCase(repo, author).invoke();
}

class LibraryRepository(
  final LibraryDrift _db,
) implements ILibraryRepository {
  //
  @override
  Future<AuthorDetails?> getAuthorDetailsOf(String author) async {
    log.fine(() => 'reading details of author "$author" from db');
    final dbData = await _db.getLibraryAuthorDetails(author).get();
    return switch (dbData) {
      [] => null,
      [final firstLine, ...] => AuthorDetails(
        id: firstLine.id,
        name: firstLine.name,
        about: firstLine.about,
        image: firstLine.image,
        works: UnmodifiableListView(
          dbData.map(
            (e) => (
              id: e.workId,
              name: e.workName,
              numberOfWords: e.numberOfWords,
            ),
          ),
        ),
      ),
    };
  }

  //
}

//interactors

abstract interface class ILibraryRepository() {
  //
  Future<AuthorDetails?> getAuthorDetailsOf(String author);
  //
}

class GetAuthorDetailsUseCase(
  final ILibraryRepository _repository,
  final String _author,
) implements IGetAuthorDetailsUseCase {
  //
  @override
  Future<AuthorDetails?> invoke() async => await _repository.getAuthorDetailsOf(_author);
  //
}

//domain

abstract interface class IGetAuthorDetailsUseCase() {
  //
  Future<AuthorDetails?> invoke();
  //
}

@immutable
class const AuthorDetails({
  required final String id,
  required final String name,
  required final String about,
  required final Uint8List image,
  required final UnmodifiableListView<({String id, String name, int numberOfWords})> works,
}) {
  //
  @override
  String toString() => 'AuthorDetails{name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is AuthorDetails && other.id == id);

  @override
  int get hashCode => id.hashCode;
  //
}
