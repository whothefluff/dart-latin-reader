import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../core/contains_text.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import 'abbreviations.dart';
import 'library.drift.dart';

part 'catalog_api.g.dart';

//infrastructure

@riverpod
Future<LibraryCatalog> libraryCatalog(Ref ref) async {
  ref.cacheFor(const Duration(minutes: 120));
  final db = await ref.watch(dbProvider.future);
  final repo = LibraryRepository(db.libraryDrift);
  return await GetLibraryCatalogUseCase(repo).invoke();
}

class LibraryRepository(
  final LibraryDrift _db,
) implements ILibraryRepository {
  //
  @override
  Future<LibraryCatalog> getCatalog() async {
    log.fine('reading library catalog from db');
    final rows = await _db.getLibraryCatalog().get();
    final byAuthor = groupBy(rows.where((r) => r.authorId != null), (r) => r.authorId);
    final authors = byAuthor.entries
        .map(
          (e) => CatalogAuthor(
            id: e.key!,
            name: e.value.first.authorName!,
            abbreviations: abbreviationsOf(e.value.first.authorAbbreviations),
            works: UnmodifiableListView(e.value.map(_workOf)),
          ),
        )
        .sortedBy((a) => a.name);
    final anonymous = rows.where((r) => r.authorId == null).map(_workOf);
    final earlierEditions = await _db.getLibraryIdsOfEarlierEditions().get();
    return LibraryCatalog(
      authors: UnmodifiableListView(authors),
      anonymousWorks: UnmodifiableListView(anonymous),
      installedIdsByEarlierId: Map.fromEntries(
        earlierEditions.map((edition) => MapEntry(edition.id, edition.installedId)),
      ),
    );
  }

  CatalogWork _workOf(LibraryCatalogData row) => CatalogWork(
    id: row.workId,
    name: row.workName,
    abbreviations: abbreviationsOf(row.workAbbreviations),
  );

  //
}

// interactors

abstract interface class ILibraryRepository() {
  //
  Future<LibraryCatalog> getCatalog();
  //
}

class GetLibraryCatalogUseCase(
  final ILibraryRepository _repo,
) implements IGetLibraryCatalogUseCase {
  //
  @override
  Future<LibraryCatalog> invoke() => _repo.getCatalog();
  //
}

// domain

abstract interface class IGetLibraryCatalogUseCase() {
  //
  Future<LibraryCatalog> invoke();
  //
}

@immutable
class const CatalogWork({
  required final String id,
  required final String name,
  final List<String> abbreviations = const [],
}) {
  //
  /// Whether [text] is part of the title or of an abbreviation, whatever the case
  bool matches(String text) => containsText([name, ...abbreviations], text);

  @override
  String toString() => 'CatalogWork{name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is CatalogWork && other.id == id);

  @override
  int get hashCode => id.hashCode;
  //
}

@immutable
class const CatalogAuthor({
  required final String id,
  required final String name,
  required final UnmodifiableListView<CatalogWork> works,
  final List<String> abbreviations = const [],
}) {
  //
  /// Whether [text] is part of the name or of an abbreviation, whatever the case
  bool matches(String text) => containsText([name, ...abbreviations], text);

  @override
  String toString() => 'CatalogAuthor{name: $name, works: ${works.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is CatalogAuthor && other.id == id);

  @override
  int get hashCode => id.hashCode;
  //
}

@immutable
class const LibraryCatalog({
  required final UnmodifiableListView<CatalogAuthor> authors,
  required final UnmodifiableListView<CatalogWork> anonymousWorks,
  final Map<String, String> _installedIdsByEarlierId = const {},
}) {
  //
  Iterable<String> get allWorkIds =>
      authors.expand((a) => a.works).followedBy(anonymousWorks).map((w) => w.id).toList();

  /// The works without an author are under `null`.
  Map<String?, Set<String>> get workIdsByAuthorId => {
    ...Map.fromEntries(
      authors.map((author) => MapEntry(author.id, author.works.map((work) => work.id).toSet())),
    ),
    null: anonymousWorks.map((work) => work.id).toSet(),
  };

  /// Returns the id of the installed edition of a work, by the id of any edition.
  String toInstalledId(String idOfAnyEdition) =>
      _installedIdsByEarlierId[idOfAnyEdition] ?? idOfAnyEdition;

  @override
  String toString() =>
      'LibraryCatalog{authors: ${authors.length}, anonymousWorks: ${anonymousWorks.length}}';
  //
}
