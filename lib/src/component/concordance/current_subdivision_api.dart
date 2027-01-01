import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../library/catalog_api.dart';
import '../library/work_index_api.dart';
import 'concordance_query.dart';

part 'current_subdivision_api.g.dart';

//infrastructure

/// The subdivision of the work's current text that is certainly [part], or `null` without one.
@riverpod
Future<WorkIndexEntry?> currentSubdivision(Ref ref, WorkPart part) async {
  final catalog = await ref.watch(libraryCatalogProvider.future);
  final workId = catalog.toInstalledId(part.workId);
  final index = await ref.watch(workIndexProvider(workId).future);
  return index.entryAt(part.citation);
}
