import '../../logger.dart';
import 'database.dart';

/// A step of the population, usually for one table.
typedef PopulationOperation = ({
  String id,
  Future<void> Function(AppDb db) delete,
  Future<void> Function(AppDb db, List<String> workIds) insert,
});

/// Empties the tables of [operations], and fills them for the works in [workIds].
Future<void> refill(
  AppDb db,
  List<PopulationOperation> operations,
  List<String> workIds,
) async {
  // Foreign keys are enforced immediately so every dependent table has to be
  // emptied before the table it points at
  await operations.reversed.fold(
    Future<void>.value(),
    (previousFuture, op) => previousFuture.then((_) async {
      log.fine(() => 'deleting ${op.id}');
      await op.delete(db);
    }),
  );
  await fill(db, operations, workIds);
}

/// Adds the rows of [operations] for the works in [workIds].
Future<void> fill(
  AppDb db,
  List<PopulationOperation> operations,
  List<String> workIds,
) => operations.fold(
  Future<void>.value(),
  (previousFuture, op) => previousFuture.then((_) async {
    log.fine(() => 'inserting ${op.id}');
    await op.insert(db, workIds);
  }),
);
