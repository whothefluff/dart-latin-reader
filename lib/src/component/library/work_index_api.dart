import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../core/value_list.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import 'library.drift.dart';
import 'semivowel_orthography.dart';
import 'subdivision_type.dart';

part 'work_index_api.g.dart';

//infrastructure

@riverpod
Future<WorkIndex> workIndex(Ref ref, String work) async {
  ref.cacheFor(const Duration(minutes: 10));
  final db = await ref.watch(dbProvider.future);
  final repo = LibraryRepository(db.libraryDrift);
  return await GetWorkIndexUseCase(repo, work).invoke();
}

class LibraryRepository(
  final LibraryDrift _db,
) implements ILibraryRepository {
  //
  @override
  Future<WorkIndex> getWorkIndexOf(String work) async {
    log.fine('reading index of work "$work" from db');
    final dbData = await _db.getLibraryWorkIndexes(work).get();
    return WorkIndex(dbData);
  }

  //
}

//interactors

abstract interface class ILibraryRepository() {
  //
  Future<WorkIndex> getWorkIndexOf(String work);
  //
}

class GetWorkIndexUseCase(
  final ILibraryRepository _repository,
  final String _work,
) implements IGetWorkIndexUseCase {
  //
  @override
  Future<WorkIndex> invoke() async => await _repository.getWorkIndexOf(_work);
  //
}

//domain

abstract interface class IGetWorkIndexUseCase() {
  //
  Future<WorkIndex> invoke();
  //
}

/// A book, poem, prologue, epilogue, chapter, act, scene, letter or oration of a work, or a section
/// outside a chapter or a letter
@immutable
class const WorkIndexEntry({
  required final String workId,
  required final String node,
  required final String? parent,

  /// 0 for works (the root)
  required final int depth,
  required final SubdivisionType typ,

  /// Position among the siblings of the same type. Zero-based.
  required final int cnt,

  /// First WorkContents.idx of the subdivision. Inclusive.
  required final int fromIndex,

  /// Last WorkContents.idx of the subdivision. Inclusive.
  required final int toIndex,

  /// Its TEI n, such as 1, 14a, prologus or appendix.
  required final String editionLabel,

  /// `null` when the edition gives it none.
  required final String? title,
  required final LabelWordIndexes numeralWordIndexes,

  /// Source reference of its first token (e.g. 1.3). Display only.
  required final String startReference,

  /// Source reference of its last token. Display only.
  required final String endReference,
}) {
  new fromSql({
    required String workId,
    required String node,
    required String? parent,
    required int depth,
    required SubdivisionType typ,
    required int cnt,
    required int fromIndex,
    required int toIndex,
    required String editionLabel,
    required String? title,
    required String? numeralWordIndexes,
    required String startReference,
    required String endReference,
  }) : this(
         workId: workId,
         node: node,
         parent: parent,
         depth: depth,
         typ: typ,
         cnt: cnt,
         fromIndex: fromIndex,
         toIndex: toIndex,
         editionLabel: editionLabel,
         title: title,
         numeralWordIndexes: LabelWordIndexes.fromSql(numeralWordIndexes),
         startReference: startReference,
         endReference: endReference,
       );

  String get referenceLabel =>
      startReference == endReference ? startReference : '$startReference – $endReference';

  // Counters are zero-based within their parent.
  // A book, act or scene whose TEI n isn't a number is labelled by its position.
  String get typeLabel => switch (typ) {
    SubdivisionType.book => 'Book ${int.tryParse(editionLabel) ?? cnt + 1}',
    SubdivisionType.poem => 'Poem $editionLabel',
    SubdivisionType.prologue => 'Prologue',
    SubdivisionType.epilogue => 'Epilogue',
    SubdivisionType.chapter => 'Chapter $editionLabel',
    SubdivisionType.section => 'Section $editionLabel',
    SubdivisionType.act => 'Act ${int.tryParse(editionLabel) ?? cnt + 1}',
    SubdivisionType.scene => 'Scene ${int.tryParse(editionLabel) ?? cnt + 1}',
    SubdivisionType.letter => 'Letter $editionLabel',
    SubdivisionType.oration => 'Oration $editionLabel',
    SubdivisionType.lineGroup => 'Line group ${cnt + 1}',
    SubdivisionType.speech => 'Speech ${cnt + 1}',
    SubdivisionType.verse => 'Verse $editionLabel',
    SubdivisionType.paragraph => 'Paragraph ${cnt + 1}',
    SubdivisionType.title => 'Title',
  };

  /// Returns [title] with [orthography], except for its numerals, or [typeLabel] as it is when
  /// there's no title.
  String labelSpelledWith(SemivowelOrthography orthography) => switch (title) {
    final title? => _spelledWith(title, orthography),
    null => typeLabel,
  };

  String _spelledWith(String title, SemivowelOrthography orthography) {
    final words = _word
        .allMatches(title)
        .indexed
        .map(
          (word) =>
              numeralWordIndexes.contains(word.$1) ? word.$2[0]! : orthography.respell(word.$2[0]!),
        );
    final gaps = title.split(_word);
    return [
      gaps.first,
      ...IterableZip([words, gaps.skip(1)]).expand((pair) => pair),
    ].join();
  }

  static final _word = RegExp(r'\p{L}+', unicode: true);

  @override
  String toString() => 'WorkIndexEntry{title: $title, typ: $typ}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkIndexEntry && other.workId == workId && other.node == node);

  @override
  int get hashCode => Object.hash(workId, node);
  //
}

extension type const LabelWordIndexes._(UnmodifiableSetView<int> unm)
    implements UnmodifiableSetView<int> {
  new fromSql(
    String? column,
  ) : this._(
        UnmodifiableSetView(
          (column ?? '').split(',').where((index) => index.isNotEmpty).map(int.parse).toSet(),
        ),
      );
}

/// A subdivision by the edition's own labels and titles from the root down, such as those of book 1,
/// poem 10a.
typedef SubdivisionCitation =
    ValueList<({SubdivisionType typ, String editionLabel, String? title})>;

/// The tree of a work's books, poems, prologues, epilogues, chapters, acts, scenes, letters and
/// orations, and of its sections outside a chapter or a letter
@immutable
// Wrong report: the initializers of _byNode and _children are no constants
// ignore: prefer_const_constructors_in_immutables
class WorkIndex._(
  /// Every entry in reading order
  final UnmodifiableListView<WorkIndexEntry> entries,
) {
  new(
    Iterable<WorkIndexEntry> source,
  ) : this._(UnmodifiableListView(source.toList(growable: false)));

  final Map<String, WorkIndexEntry> _byNode = Map.fromEntries(
    entries.map((entry) => MapEntry(entry.node, entry)),
  );
  final Map<String?, List<WorkIndexEntry>> _children = groupBy(entries, (entry) => entry.parent);

  /// The works
  UnmodifiableListView<WorkIndexEntry> get roots => childrenOf(null);

  /// Direct children of [node] (or the root entries when [node] is `null`)
  UnmodifiableListView<WorkIndexEntry> childrenOf(String? node) =>
      UnmodifiableListView(_children[node] ?? const []);

  /// All parents of [entry], ordered from the root down to its direct parent
  List<WorkIndexEntry> ancestorsOf(WorkIndexEntry entry) => switch (_byNode[entry.parent]) {
    final parent? => [...ancestorsOf(parent), parent],
    null => const [],
  };

  SubdivisionCitation citationOf(WorkIndexEntry entry) => ValueList(
    [
      ...ancestorsOf(entry),
      entry,
    ].map(
      (cited) => (
        typ: cited.typ,
        editionLabel: cited.editionLabel,
        // After a renumbering another subdivision has the label, under a title of its own
        title: cited.title,
      ),
    ),
  );

  /// Returns the only entry with [citation], or `null`.
  ///
  /// A citation without titles leads to its labels' entry of today, after a renumbering too.
  WorkIndexEntry? entryAt(SubdivisionCitation citation) =>
      entries.singleWhereOrNull((entry) => citationOf(entry) == citation);

  /// The deepest subdivision containing [tokenIndex], or `null` if none contains it
  WorkIndexEntry? currentAt(int tokenIndex) => entries.lastWhereOrNull(
    (entry) => entry.fromIndex <= tokenIndex && tokenIndex <= entry.toIndex,
  );

  @override
  String toString() => 'WorkIndex{entries: ${entries.length}}';
  //
}
