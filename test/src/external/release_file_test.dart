import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/library_changes.dart';
import 'package:latin_reader/src/external/library_release.dart';
import 'package:latin_reader/src/external/release_file.dart';
import 'package:path/path.dart' as p;

import 'two_works_fixture.dart';

const _revision = 2;

final ReferenceData _referenceData = (revision: _revision, files: ReferenceFilesAnd(null));
final WorkFiles _prima = (
  edition: editionOfCarminaPrima.inRevision(_revision),
  files: filesOfCarminaPrima,
);
final WorkFiles _altera = (
  edition: editionOfCarminaAltera.inRevision(_revision),
  files: filesOfCarminaAlteraByFictor,
);

void main() {
  late File release;
  late AppDb earlierLibrary;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final directory = Directory.systemTemp.createTempSync('latin_reader_release_file_');
    addTearDown(() => directory.deleteSync(recursive: true));
    release = File(p.join(directory.path, 'release.db'));
    earlierLibrary = await openPopulated(EarlierReferenceFilesAnd(filesOfCarminaPrima));
    addTearDown(earlierLibrary.close);
    await recordRevisions(
      earlierLibrary,
      bundleRevision: 1,
      referenceDataRevision: 1,
      editions: [editionOfCarminaPrima],
    );
  });

  test('a release from files brings the rows of a full build from them', () async {
    await writeRelease(release, (referenceData: _referenceData, works: [_prima, _altera]));

    await takeRelease(earlierLibrary, release);

    final fullBuild = await openPopulated(const TwoWorksCsvFiles());
    addTearDown(fullBuild.close);
    expect(await rowsByTable(earlierLibrary), await rowsByTable(fullBuild));
    final versions = await earlierLibrary.select(earlierLibrary.libraryVersions).getSingle();
    expect((versions.bundleRevision, versions.referenceDataRevision), (1, _revision));
  });

  test('a release from files of two revisions has the later rows of their author', () async {
    final WorkFiles laterPrima = (
      edition: editionOfCarminaPrima.inRevision(5),
      files: const FilesWithALaterFictor(filesOfCarminaPrima),
    );
    await writeRelease(release, (referenceData: null, works: [laterPrima, _altera]));

    await takeRelease(earlierLibrary, release);

    await expectALaterFictor(earlierLibrary);
  });

  test('a release without reference data leaves the one of the library', () async {
    await writeRelease(release, (referenceData: null, works: [_altera]));

    await takeRelease(earlierLibrary, release);

    final fullBuild = await openPopulated(EarlierReferenceFilesAnd(const TwoWorksCsvFiles()));
    addTearDown(fullBuild.close);
    expect(await rowsByTable(earlierLibrary), await rowsByTable(fullBuild));
    final versions = await earlierLibrary.select(earlierLibrary.libraryVersions).getSingle();
    expect((versions.bundleRevision, versions.referenceDataRevision), (1, 1));
  });
}
