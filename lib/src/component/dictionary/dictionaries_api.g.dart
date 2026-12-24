// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionaries_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dictionaries)
final dictionariesProvider = DictionariesProvider._();

final class DictionariesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Dictionaries>,
          Dictionaries,
          FutureOr<Dictionaries>
        >
    with $FutureModifier<Dictionaries>, $FutureProvider<Dictionaries> {
  DictionariesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dictionariesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dictionariesHash();

  @$internal
  @override
  $FutureProviderElement<Dictionaries> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Dictionaries> create(Ref ref) {
    return dictionaries(ref);
  }
}

String _$dictionariesHash() => r'6d46e2fdd9f2f761bd446894a46f07dcaa5fed5d';
