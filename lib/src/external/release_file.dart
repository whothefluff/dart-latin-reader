import 'dart:io';

import 'package:drift/native.dart';

import '../component/dictionary/db_util.dart' as dict_util;
import '../component/library/work_edition.dart';
import '../component/morph_analysis/db_util.dart' as morp_util;
import 'database.dart';
import 'db_util.dart';
import 'library_changes.dart';
import 'population_operation.dart';

/// The files of the morphology and the dictionary, out of one revision of the catalogue.
typedef ReferenceData = ({int revision, CsvSource files});

/// The files of a work, with the canonical ids of its authors.
typedef WorkFiles = ({WorkEdition edition, CsvSource files});

/// The files of a release, which can come without reference data.
typedef ReleaseFiles = ({ReferenceData? referenceData, List<WorkFiles> works});

/// Writes a release from [files] into the new [file].
Future<void> writeRelease(File file, ReleaseFiles files) async {
  final (:referenceData, :works) = files;
  await _write(file, referenceData?.files, (release) async {
    if (referenceData != null) {
      await fill(release, [...morp_util.referenceOperations, ...dict_util.operations], const []);
    }
    await recordRevisions(
      release,
      bundleRevision: 0,
      referenceDataRevision: referenceData?.revision ?? 0,
      editions: const [],
    );
  });
  await works.fold(
    Future<void>.value(),
    (previous, work) => previous.then(
      (_) => _write(file, work.files, (release) => addTexts(release, [work.edition])),
    ),
  );
}

/// Makes one part of a release, in one transaction on a connection of its own.
Future<void> _write(
  File file,
  CsvSource? files,
  Future<void> Function(AppDb release) write,
) async {
  final release = AppDb(
    executor: NativeDatabase(file, setup: setupRegExp),
    populateFromCsv: false,
    startsEmpty: true,
    csvSource: files,
  );
  try {
    await release.transaction(() => write(release));
  } finally {
    await release.close();
  }
}
