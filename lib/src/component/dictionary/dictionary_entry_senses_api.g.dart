// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionary_entry_senses_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dictionaryEntrySenses)
final dictionaryEntrySensesProvider = DictionaryEntrySensesFamily._();

final class DictionaryEntrySensesProvider
    extends
        $FunctionalProvider<
          AsyncValue<DictionaryEntrySenses>,
          DictionaryEntrySenses,
          FutureOr<DictionaryEntrySenses>
        >
    with
        $FutureModifier<DictionaryEntrySenses>,
        $FutureProvider<DictionaryEntrySenses> {
  DictionaryEntrySensesProvider._({
    required DictionaryEntrySensesFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'dictionaryEntrySensesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dictionaryEntrySensesHash();

  @override
  String toString() {
    return r'dictionaryEntrySensesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<DictionaryEntrySenses> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DictionaryEntrySenses> create(Ref ref) {
    final argument = this.argument as (String, String);
    return dictionaryEntrySenses(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is DictionaryEntrySensesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dictionaryEntrySensesHash() =>
    r'ae1267a7c00eaf912ad18c71b3ab4fdac635c129';

final class DictionaryEntrySensesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<DictionaryEntrySenses>,
          (String, String)
        > {
  DictionaryEntrySensesFamily._()
    : super(
        retry: null,
        name: r'dictionaryEntrySensesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DictionaryEntrySensesProvider call(String dictionary, String entryKey) =>
      DictionaryEntrySensesProvider._(
        argument: (dictionary, entryKey),
        from: this,
      );

  @override
  String toString() => r'dictionaryEntrySensesProvider';
}
