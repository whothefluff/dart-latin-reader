import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../library/work_index_api.dart';
import 'concordance_query.dart';

part 'current_subdivision_api.g.dart';

//infrastructure

/// The subdivision of the work's current text that is certainly [part], or `null` without one.
@riverpod
Future<WorkIndexEntry?> currentSubdivision(Ref ref, WorkPart part) async {
  final index = await ref.watch(workIndexProvider(part.workId).future);
  return index.entryAt(part.citation);
}
