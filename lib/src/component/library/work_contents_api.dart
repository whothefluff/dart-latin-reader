import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import 'library.drift.dart';
import 'proper_noun_state.dart';
import 'subdivision_type.dart';

part 'work_contents_api.g.dart';

//infrastructure

@riverpod
Future<WorkContentsSegments> workContents(Ref ref, String id, int fromIndex, int toIndex) async {
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = LibraryRepository(db.libraryDrift);
  return await GetPartialWorkContentsUseCase(repo, id, fromIndex, toIndex).invoke();
}

class LibraryRepository(
  final LibraryDrift _db,
) implements ILibraryRepository {
  //
  @override
  Future<WorkContentsSegments> getWorkContents(String id, int fromIndex, int toIndex) async {
    log.fine('reading contents ($fromIndex - $toIndex) of work "$id" from db');
    final dbData = await _db
        .getLibraryWorkContentsPartial(workId: id, fromIndex: fromIndex, toIndex: toIndex)
        .get();
    return WorkContentsSegments(dbData);
  }

  //
}

//interactors

abstract interface class ILibraryRepository() {
  //
  Future<WorkContentsSegments> getWorkContents(String id, int fromIndex, int toIndex);
  //
}

class GetPartialWorkContentsUseCase(
  final ILibraryRepository _repository,
  final String _id,
  final int _fromIndex,
  final int _toIndex,
) implements IGetPartialWorkContentsUseCase {
  //
  @override
  Future<WorkContentsSegments> invoke() async =>
      await _repository.getWorkContents(_id, _fromIndex, _toIndex);
  //
}

//domain

abstract interface class IGetPartialWorkContentsUseCase() {
  //
  Future<WorkContentsSegments> invoke();
  //
}

@immutable
extension type const WorkContentsSegments._(UnmodifiableListView<WorkContentsSegment> unm)
    implements UnmodifiableListView<WorkContentsSegment> {
  new(
    Iterable<WorkContentsSegment> iter,
  ) : this._(UnmodifiableListView(iter));
}

@immutable
class const WorkContentsSegment({
  required final String workId,
  required final String? parent,
  required final String node,
  required final int idx,
  required final String word,
  required final String macronizedWord,

  /// Set bits mark uncertain characters, starting at bit 0.
  /// A value of -1 marks the whole word as uncertain.
  required final int uncertaintyBitMask,

  /// Set bits mark the characters that the edition prints with the acute of the ictus, starting at
  /// bit 0.
  required final int ictusBitMask,
  required final SubdivisionType typ,
  required final int depth,

  /// The node of the poem, prologue, epilogue, chapter, scene or letter that it belongs to, or else
  /// of its book or oration. `null` for the title of a book, an act or an oration, and outside all
  /// of those.
  required final String? piece,
  required final String? editionLabel,
  required final bool startsNodeRow,

  /// How the word is looked up in the analyses.
  /// `null` for tokens that aren't counted words.
  required final String? lookupForm,

  /// [lookupForm] but macronized
  required final String? macronLookupForm,

  /// The word without its enclitic, or its expansion, cased like [lookupForm]
  required final String? baseNormForm,

  /// `null` when unknown
  required final ProperNounState? properNounState,
  required final String language,
  required final bool isNumeral,

  /// `null` when it isn't a numeral
  required final int? numeralValue,
  required final bool isAbbreviation,
  required final bool isLatin,
  required final bool isPrintedShort,
  required final bool isUnderBlockquote,
  required final String sourceReference,
}) {
  //
  @override
  String toString() => 'WorkContentsSegment{index: $idx, word: $word}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkContentsSegment && other.workId == workId && other.idx == idx);

  @override
  int get hashCode => Object.hash(workId, idx);
  //
}
