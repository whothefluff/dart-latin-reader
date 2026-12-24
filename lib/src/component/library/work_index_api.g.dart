// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_index_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(workIndex)
final workIndexProvider = WorkIndexFamily._();

final class WorkIndexProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkIndex>,
          WorkIndex,
          FutureOr<WorkIndex>
        >
    with $FutureModifier<WorkIndex>, $FutureProvider<WorkIndex> {
  WorkIndexProvider._({
    required WorkIndexFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workIndexProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workIndexHash();

  @override
  String toString() {
    return r'workIndexProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkIndex> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<WorkIndex> create(Ref ref) {
    final argument = this.argument as String;
    return workIndex(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkIndexProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workIndexHash() => r'9a4dd9d69d261e5b3d2812477e2b4f369bea215c';

final class WorkIndexFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WorkIndex>, String> {
  WorkIndexFamily._()
    : super(
        retry: null,
        name: r'workIndexProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkIndexProvider call(String work) =>
      WorkIndexProvider._(argument: work, from: this);

  @override
  String toString() => r'workIndexProvider';
}
