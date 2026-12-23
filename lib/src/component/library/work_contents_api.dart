// Exception for APIs
// ignore_for_file: one_member_abstracts

import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
  log.info(() => '@riverpod - with $id, $fromIndex, $toIndex');
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = LibraryRepository(db.libraryDrift);
  return GetPartialWorkContentsUseCase(repo, id, fromIndex, toIndex).invoke();
}

class LibraryRepository implements ILibraryRepository {
  LibraryRepository(
    this._db,
  );

  final LibraryDrift _db;

  @override
  Future<WorkContentsSegments> getWorkContents(String id, int fromIndex, int toIndex) async {
    log.fine('reading contents ($fromIndex - $toIndex) of work "$id" from db');
    final dbData = await _db.getLibraryWorkContentsPartial(id, fromIndex, toIndex).get();
    return WorkContentsSegments(dbData);
  }

  //
}

//interactors

abstract interface class ILibraryRepository {
  //
  Future<WorkContentsSegments> getWorkContents(String id, int fromIndex, int toIndex);
  //
}

class GetPartialWorkContentsUseCase implements IGetPartialWorkContentsUseCase {
  GetPartialWorkContentsUseCase(
    this._repository,
    this._id,
    this._fromIndex,
    this._toIndex,
  );

  final ILibraryRepository _repository;
  final String _id;
  final int _fromIndex;
  final int _toIndex;

  @override
  Future<WorkContentsSegments> invoke() async =>
      _repository.getWorkContents(_id, _fromIndex, _toIndex);
  //
}

//domain

abstract interface class IGetPartialWorkContentsUseCase {
  //
  Future<WorkContentsSegments> invoke();
  //
}

@immutable
extension type const WorkContentsSegments._(UnmodifiableListView<WorkContentsSegment> unm)
    implements UnmodifiableListView<WorkContentsSegment> {
  WorkContentsSegments(
    Iterable<WorkContentsSegment> iter,
  ) : this._(UnmodifiableListView(iter));
}

@immutable
class WorkContentsSegment {
  const WorkContentsSegment({
    required this.workId,
    required this.parent,
    required this.node,
    required this.idx,
    required this.word,
    required this.macronizedWord,
    required this.uncertaintyBitMask,
    required this.ictusBitMask,
    required this.typ,
    required this.depth,
    required this.piece,
    required this.editionLabel,
    required this.startsNodeRow,
    required this.lookupForm,
    required this.macronLookupForm,
    required this.baseNormForm,
    required this.properNounState,
    required this.language,
    required this.isNumeral,
    required this.isAbbreviation,
    required this.isLatin,
    required this.isPrintedShort,
    required this.isUnderBlockquote,
    required this.sourceReference,
  });

  /// Set bits mark uncertain characters, starting at bit 0.
  /// A value of -1 marks the whole word as uncertain.
  final int uncertaintyBitMask;

  /// Set bits mark the characters that the edition prints with the acute of the ictus, starting at
  /// bit 0.
  final int ictusBitMask;

  /// How the word is looked up in the analyses.
  /// `null` for tokens that aren't counted words.
  final String? lookupForm;

  /// [lookupForm] but macronized
  final String? macronLookupForm;

  /// The word without its enclitic, or its expansion, cased like [lookupForm]
  final String? baseNormForm;

  /// `null` when unknown
  final ProperNounState? properNounState;

  /// The node of the poem, prologue, epilogue, chapter, scene or letter that it belongs to, or else
  /// of its book or oration. `null` for the title of a book, an act or an oration, and outside all
  /// of those.
  final String? piece;

  final bool startsNodeRow;
  final bool isNumeral;
  final bool isAbbreviation;
  final String language;
  final bool isLatin;
  final bool isPrintedShort;
  final bool isUnderBlockquote;
  final String macronizedWord;
  final String workId;
  final String? parent;
  final String node;
  final int idx;
  final String word;
  final SubdivisionType typ;
  final int depth;
  final String? editionLabel;
  final String sourceReference;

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
