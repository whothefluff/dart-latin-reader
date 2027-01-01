// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_subdivision_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The subdivision of the work's current text that is certainly [part], or `null` without one.

@ProviderFor(currentSubdivision)
final currentSubdivisionProvider = CurrentSubdivisionFamily._();

/// The subdivision of the work's current text that is certainly [part], or `null` without one.

final class CurrentSubdivisionProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkIndexEntry?>,
          WorkIndexEntry?,
          FutureOr<WorkIndexEntry?>
        >
    with $FutureModifier<WorkIndexEntry?>, $FutureProvider<WorkIndexEntry?> {
  /// The subdivision of the work's current text that is certainly [part], or `null` without one.
  CurrentSubdivisionProvider._({
    required CurrentSubdivisionFamily super.from,
    required WorkPart super.argument,
  }) : super(
         retry: null,
         name: r'currentSubdivisionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$currentSubdivisionHash();

  @override
  String toString() {
    return r'currentSubdivisionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkIndexEntry?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkIndexEntry?> create(Ref ref) {
    final argument = this.argument as WorkPart;
    return currentSubdivision(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CurrentSubdivisionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$currentSubdivisionHash() =>
    r'9fddc9057acca3a2beccd5b731906c07415ea62c';

/// The subdivision of the work's current text that is certainly [part], or `null` without one.

final class CurrentSubdivisionFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WorkIndexEntry?>, WorkPart> {
  CurrentSubdivisionFamily._()
    : super(
        retry: null,
        name: r'currentSubdivisionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The subdivision of the work's current text that is certainly [part], or `null` without one.

  CurrentSubdivisionProvider call(WorkPart part) =>
      CurrentSubdivisionProvider._(argument: part, from: this);

  @override
  String toString() => r'currentSubdivisionProvider';
}
