import '../component/library/work_edition.dart';
import 'release_file.dart';

/// The files of works and of reference data on the device.
abstract interface class DownloadedFiles() {
  //
  /// Returns the files of [editions], and of the reference data of [referenceDataRevision], if any.
  ///
  /// Throws a [MissingFilesException] with everything that isn't on the device.
  Future<ReleaseFiles> filesOf(List<WorkEdition> editions, {required int? referenceDataRevision});
  //
}

/// The files on a device that has downloaded none.
class const NoDownloadedFiles() implements DownloadedFiles {
  //
  @override
  Future<ReleaseFiles> filesOf(
    List<WorkEdition> editions, {
    required int? referenceDataRevision,
  }) async => throw MissingFilesException(editions, referenceDataRevision: referenceDataRevision);
  //
}

class const MissingFilesException(
  final List<WorkEdition> _editions, {
  required final int? _referenceDataRevision,
}) implements Exception {
  //
  @override
  String toString() =>
      'No files on the device for ${[
        if (_referenceDataRevision != null) 'the reference data of revision $_referenceDataRevision',
        ..._editions,
      ].join(', ')}';
  //
}
