import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:drift/drift.dart' show QueryExecutor;
import 'package:drift/native.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../logger.dart';
import '../component/library/work_edition.dart';
import 'database.dart';
import 'db_util.dart';
import 'library_changes.dart';
import 'library_release.dart' as library_release;

part 'library_writer.g.dart';

@Riverpod(keepAlive: true)
Future<LibraryWriter> libraryWriter(Ref ref) async {
  final file = await ref.watch(libraryFileProvider.future);
  return LibraryWriter(file.path, onCommit: ref.read(libraryCommitsProvider.notifier).add);
}

typedef _Change = Future<void> Function(AppDb db);

QueryExecutor _openForAChange(File library) =>
    NativeDatabase(library, setup: setUpLibraryConnection);

/// Changes the library on connections and in isolates of its own, so that the app's reads go on.
class LibraryWriter(
  String path, {
  required final void Function() _onCommit,
  QueryExecutor Function(File library) open = _openForAChange,
}) {
  //
  final _library = _LibraryInAnotherIsolate(path, open);

  /// Installs [editions] from [files], whose authors get the ids in [canonicalAuthorIds].
  Future<void> install(
    List<WorkEdition> editions,
    CsvSource files, {
    required Map<String, String> canonicalAuthorIds,
  }) => _commit(
    (db) => installWorks(db, editions),
    _FilesWithCanonicalAuthorIds(files, canonicalAuthorIds),
  );

  /// Takes what is newer in the database file [release].
  Future<void> takeRelease(File release) =>
      _commit((db) => library_release.takeRelease(db, release), const _NoFiles());

  Future<void> remove(String workId) => _commit((db) => removeWork(db, workId), const _NoFiles());

  /// Empties the journal, unless an open read still needs it.
  Future<void> emptyJournal() async {
    try {
      _logJournal(isEmpty: await _library.emptyJournal());
    } on Object catch (error, stack) {
      _logFailureAfterTheCommit(error, stack);
    }
  }

  /// Ends well once [change] is committed, whatever becomes of the journal after it.
  Future<void> _commit(_Change change, CsvSource files) async {
    var isCommitted = false;
    final commits = ReceivePort()
      ..listen((_) {
        isCommitted = true;
        _onCommit();
      });
    try {
      _logJournal(isEmpty: await _library.commit(change, files, commits.sendPort));
    } on Object catch (error, stack) {
      if (isCommitted) {
        _logFailureAfterTheCommit(error, stack);
      } else {
        rethrow;
      }
    } finally {
      commits.close();
    }
  }

  void _logJournal({required bool isEmpty}) => log.info(
    () => isEmpty ? 'The journal is empty' : 'An open read keeps the journal until the next try',
  );

  void _logFailureAfterTheCommit(Object error, StackTrace stack) =>
      log.warning(() => 'The journal stays until the next try', error, stack);
  //
}

/// The library's file, on a new connection in a new isolate for each call.
class const _LibraryInAnotherIsolate(
  final String _path,
  final QueryExecutor Function(File library) _open,
) {
  //
  /// Makes [change], tells [commits] about it, and returns whether the journal is empty after it.
  Future<bool> commit(_Change change, CsvSource files, SendPort commits) => _run(files, (db) async {
    await change(db);
    commits.send(null);
    return await _emptyJournal(db);
  });

  /// Returns whether the journal is empty now.
  Future<bool> emptyJournal() => _run(const _NoFiles(), _emptyJournal);

  Future<T> _run<T>(CsvSource files, Future<T> Function(AppDb db) action) => Isolate.run(() async {
    final db = AppDb(
      executor: _open(File(_path)),
      populateFromCsv: false,
      csvSource: files,
    );
    try {
      return await action(db);
    } finally {
      await db.close();
    }
  });

  static Future<bool> _emptyJournal(AppDb db) async {
    final checkpoint = await db.customSelect('PRAGMA wal_checkpoint(TRUNCATE);').getSingle();
    return checkpoint.read<int>('busy') == 0;
  }

  //
}

/// The files of a change that reads none.
class const _NoFiles() implements CsvSource {
  //
  @override
  Future<String> loadString(String fileName) => throw UnsupportedError(fileName);
  //
}

class const _FilesWithCanonicalAuthorIds(
  final CsvSource _files,
  final Map<String, String> _canonicalAuthorIds,
) implements CsvSource {
  //
  @override
  Future<String> loadString(String fileName) async => _canonicalAuthorIds.entries.fold<String>(
    await _files.loadString(fileName),
    (csvData, id) => csvData.replaceAll(id.key, id.value),
  );
  //
}
