import 'dart:io';
import 'dart:isolate';

import 'package:path/path.dart' as p;

import '../../logger.dart';
import 'db_util.dart';
import 'downloaded_files.dart';
import 'library_format.dart';
import 'library_replacement.dart';
import 'library_writer.dart';

/// The library of the builds from `main`, in one file that outlives the updates of the app.
class PersistentLibrary({
  required final Directory _directory,
  required final int _bundleRevision,
  required final Future<void> Function(File copy) _copyBundle,
  required final DownloadedFiles _downloads,
}) {
  //
  // An unreferenced file closes at some point, and its lock ends with it
  static final _locksUntilTheEndOfTheProcess = <String, RandomAccessFile>{};

  File get _library => _fileNamed('library.db');

  /// Puts a library for this version of the app in place, unless one is there, and returns its file.
  ///
  /// Throws a [FileSystemException] while another instance of the app has the library.
  Future<File> prepare() async {
    await _lockOutOtherInstances();
    if (!_library.existsSync()) {
      log.info(() => 'Installing the bundled library');
      await _install();
    } else if (!await fitsTheApp(_library)) {
      log.info(() => 'Replacing the library, whose schema or population is another one');
      await _replace();
    }
    return _library;
  }

  /// Takes what is newer in the bundled database, once for each revision.
  Future<void> takeTheBundle(LibraryWriter writer) async {
    if (_revisionOfTheLastBundle() < _bundleRevision) {
      log.info(() => 'Taking the bundled database of revision $_bundleRevision');
      await _withFiles(['bundle.db'], (files) async {
        final [bundle] = files;
        await _copyBundle(bundle);
        await writer.takeRelease(bundle);
      });
    }
  }

  Future<void> _lockOutOtherInstances() async {
    final path = _fileNamed('library.lock').path;
    // On Windows a second lock fails in the same process too
    if (!_locksUntilTheEndOfTheProcess.containsKey(path)) {
      await _directory.create(recursive: true);
      final file = await File(path).open(mode: FileMode.write);
      try {
        await file.lock();
        _locksUntilTheEndOfTheProcess[path] = file;
      } on FileSystemException {
        await file.close();
        rethrow;
      }
    }
  }

  Future<void> _install() => _withFiles(['new-library.db'], (files) async {
    final [newLibrary] = files;
    await _copyBundle(newLibrary);
    // A deleted library can have left its journal
    _deleteDatabase(_library);
    await newLibrary.rename(_library.path);
  });

  Future<void> _replace() => _withFiles(['new-library.db', 'release.db'], (files) async {
    final [replacement, downloadedRelease] = files;
    await _copyBundle(replacement);
    final (library, downloads) = (_library, _downloads);
    await Isolate.run(
      () => replaceLibrary(
        library,
        replacement: replacement,
        downloadedRelease: downloadedRelease,
        downloads: downloads,
      ),
    );
  });

  int _revisionOfTheLastBundle() {
    final library = openToRead(_library);
    try {
      return library.select('SELECT bundleRevision FROM LibraryVersions').single['bundleRevision']
          as int;
    } finally {
      library.close();
    }
  }

  /// Runs [action] with new files of these [names], which last no longer than it.
  Future<void> _withFiles(
    List<String> names,
    Future<void> Function(List<File> files) action,
  ) async {
    final files = names.map(_fileNamed).toList()
      // The app can have died before the end of an earlier try
      ..forEach(_deleteDatabase);
    try {
      await action(files);
    } finally {
      files.forEach(_deleteDatabase);
    }
  }

  File _fileNamed(String name) => File(p.join(_directory.path, name));

  static void _deleteDatabase(File database) => ['', '-wal', '-shm', '-journal']
      .map((suffix) => File('${database.path}$suffix'))
      .where((file) => file.existsSync())
      .forEach((file) => file.deleteSync());
  //
}
