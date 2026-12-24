// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_contents_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(workContents)
final workContentsProvider = WorkContentsFamily._();

final class WorkContentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkContentsSegments>,
          WorkContentsSegments,
          FutureOr<WorkContentsSegments>
        >
    with
        $FutureModifier<WorkContentsSegments>,
        $FutureProvider<WorkContentsSegments> {
  WorkContentsProvider._({
    required WorkContentsFamily super.from,
    required (String, int, int) super.argument,
  }) : super(
         retry: null,
         name: r'workContentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workContentsHash();

  @override
  String toString() {
    return r'workContentsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<WorkContentsSegments> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkContentsSegments> create(Ref ref) {
    final argument = this.argument as (String, int, int);
    return workContents(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkContentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workContentsHash() => r'e1b5af549e2d48d4b6fdb99c9a2463d9a3136515';

final class WorkContentsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<WorkContentsSegments>,
          (String, int, int)
        > {
  WorkContentsFamily._()
    : super(
        retry: null,
        name: r'workContentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkContentsProvider call(String id, int fromIndex, int toIndex) =>
      WorkContentsProvider._(argument: (id, fromIndex, toIndex), from: this);

  @override
  String toString() => r'workContentsProvider';
}
