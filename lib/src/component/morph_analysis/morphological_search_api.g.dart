// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'morphological_search_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(morphologicalSearch)
final morphologicalSearchProvider = MorphologicalSearchFamily._();

final class MorphologicalSearchProvider
    extends $FunctionalProvider<AsyncValue<Results>, Results, FutureOr<Results>>
    with $FutureModifier<Results>, $FutureProvider<Results> {
  MorphologicalSearchProvider._({
    required MorphologicalSearchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'morphologicalSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$morphologicalSearchHash();

  @override
  String toString() {
    return r'morphologicalSearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Results> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Results> create(Ref ref) {
    final argument = this.argument as String;
    return morphologicalSearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MorphologicalSearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$morphologicalSearchHash() =>
    r'69ee6aebefd6136e2f1de42472258d6b58f63d99';

final class MorphologicalSearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Results>, String> {
  MorphologicalSearchFamily._()
    : super(
        retry: null,
        name: r'morphologicalSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MorphologicalSearchProvider call(String form) =>
      MorphologicalSearchProvider._(argument: form, from: this);

  @override
  String toString() => r'morphologicalSearchProvider';
}
