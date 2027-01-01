import 'package:flutter/foundation.dart' show immutable;

//domain

/// An edition of a work, out of one revision of the library's catalogue.
@immutable
class const WorkEdition({
  required final String workId,
  required final String urn,
  required final String? zipSha256,
  required final int revision,
}) {
  //
  /// The one CTS URN of all editions of the work.
  String get workUrn => urn.substring(0, urn.lastIndexOf('.'));

  @override
  String toString() => 'WorkEdition{urn: $urn, revision: $revision}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkEdition &&
          urn == other.urn &&
          zipSha256 == other.zipSha256 &&
          revision == other.revision);

  @override
  int get hashCode => Object.hash(urn, zipSha256, revision);
  //
}
