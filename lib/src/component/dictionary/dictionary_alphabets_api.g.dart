// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionary_alphabets_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dictionaryAlphabetLetterPosition)
final dictionaryAlphabetLetterPositionProvider =
    DictionaryAlphabetLetterPositionFamily._();

final class DictionaryAlphabetLetterPositionProvider
    extends
        $FunctionalProvider<
          AsyncValue<DictionaryAlphabetLetterPosition>,
          DictionaryAlphabetLetterPosition,
          FutureOr<DictionaryAlphabetLetterPosition>
        >
    with
        $FutureModifier<DictionaryAlphabetLetterPosition>,
        $FutureProvider<DictionaryAlphabetLetterPosition> {
  DictionaryAlphabetLetterPositionProvider._({
    required DictionaryAlphabetLetterPositionFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'dictionaryAlphabetLetterPositionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dictionaryAlphabetLetterPositionHash();

  @override
  String toString() {
    return r'dictionaryAlphabetLetterPositionProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<DictionaryAlphabetLetterPosition> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DictionaryAlphabetLetterPosition> create(Ref ref) {
    final argument = this.argument as (String, String);
    return dictionaryAlphabetLetterPosition(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is DictionaryAlphabetLetterPositionProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dictionaryAlphabetLetterPositionHash() =>
    r'f74ae9eef6dd134e0a1c2cb603241295c40660b7';

final class DictionaryAlphabetLetterPositionFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<DictionaryAlphabetLetterPosition>,
          (String, String)
        > {
  DictionaryAlphabetLetterPositionFamily._()
    : super(
        retry: null,
        name: r'dictionaryAlphabetLetterPositionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DictionaryAlphabetLetterPositionProvider call(
    String dictionary,
    String letter,
  ) => DictionaryAlphabetLetterPositionProvider._(
    argument: (dictionary, letter),
    from: this,
  );

  @override
  String toString() => r'dictionaryAlphabetLetterPositionProvider';
}
