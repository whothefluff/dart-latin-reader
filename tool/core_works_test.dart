import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

const _list = 'tool/core_editions.txt';

const _fables = 'urn:cts:latinLit:phi0975.phi001';
const _amphitruo = 'urn:cts:latinLit:phi0119.phi001';
const _carmina = 'urn:cts:latinLit:phi0472.phi001';

/// Returns the works that [_list] had in some commit of [repository], and has no more.
Set<String> _missingWorksOf(Directory repository) {
  // By default git leaves a branch out of the history when its end has the same file as its start
  final history = _git(repository, ['log', '--full-history', '--format=', '--patch', '--', _list]);
  final present = File(p.join(repository.path, _list)).readAsLinesSync();
  return const LineSplitter()
      .convert(history)
      .where((line) => line.startsWith('+urn:'))
      .map((line) => _withoutItsEdition(line.substring(1)))
      .toSet()
      .difference(present.map(_withoutItsEdition).toSet());
}

String _withoutItsEdition(String editionUrn) =>
    editionUrn.substring(0, editionUrn.lastIndexOf('.'));

String _git(Directory repository, List<String> arguments) {
  final result = Process.runSync(
    'git',
    ['-c', 'user.name=Test', '-c', 'user.email=test@localhost', ...arguments],
    workingDirectory: repository.path,
    stdoutEncoding: utf8,
  );
  expect(result.exitCode, 0, reason: '${result.stderr}');
  return result.stdout as String;
}

/// Checks that no work leaves the bundle.
///
/// After a change of the import, a library on a device can take the text of a work from there alone.
/// The history has to be whole, so this isn't part of `flutter test`:
///
/// ```sh
/// flutter test tool/core_works_test.dart
/// ```
void main() {
  test('the bundle has every work of its history', () {
    expect(
      _missingWorksOf(Directory.current),
      isEmpty,
      reason: 'No work can leave $_list before the app downloads works.',
    );
  });

  group('the works missing from the bundle', () {
    late Directory repository;

    void commitTheList(List<String> editionUrns) {
      File(p.join(repository.path, _list))
        ..createSync(recursive: true)
        ..writeAsStringSync(editionUrns.map((urn) => '$urn\n').join());
      _git(repository, ['add', '.']);
      _git(repository, ['commit', '--message', '${editionUrns.length} editions']);
    }

    void commitOnMain() {
      _git(repository, ['switch', 'main']);
      _git(repository, ['commit', '--allow-empty', '--message', 'Another change']);
    }

    setUp(() {
      repository = Directory.systemTemp.createTempSync('latin_reader_core_');
      addTearDown(() => repository.deleteSync(recursive: true));
      _git(repository, ['init', '--initial-branch', 'main']);
      commitTheList(['$_fables.perseus-lat2', '$_amphitruo.perseus-lat2']);
      _git(repository, ['switch', '--create', 'pull-request']);
    });

    test('are none after another edition of a work', () {
      commitTheList(['$_fables.perseus-lat3', '$_amphitruo.perseus-lat2']);

      expect(_missingWorksOf(repository), isEmpty);
    });

    test('include a removed one', () {
      commitTheList(['$_fables.perseus-lat2']);

      expect(_missingWorksOf(repository), {_amphitruo});
    });

    group('include one that came and went within a pull request,', () {
      setUp(() {
        commitTheList([
          '$_fables.perseus-lat2',
          '$_amphitruo.perseus-lat2',
          '$_carmina.perseus-lat2',
        ]);
        commitTheList(['$_fables.perseus-lat2', '$_amphitruo.perseus-lat2']);
        commitOnMain();
      });

      test('in its own run, on a merge commit', () {
        _git(repository, ['merge', '--no-ff', '--message', 'Merge', 'pull-request']);

        expect(_missingWorksOf(repository), {_carmina});
      });

      test('on main, after a rebase', () {
        _git(repository, ['rebase', 'main', 'pull-request']);

        expect(_missingWorksOf(repository), {_carmina});
      });
    });
  });
}
