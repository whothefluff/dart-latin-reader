// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionary_entries_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dictionaryEntries)
final dictionaryEntriesProvider = DictionaryEntriesFamily._();

final class DictionaryEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<DictionaryEntries>,
          DictionaryEntries,
          FutureOr<DictionaryEntries>
        >
    with
        $FutureModifier<DictionaryEntries>,
        $FutureProvider<DictionaryEntries> {
  DictionaryEntriesProvider._({
    required DictionaryEntriesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'dictionaryEntriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dictionaryEntriesHash();

  @override
  String toString() {
    return r'dictionaryEntriesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<DictionaryEntries> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DictionaryEntries> create(Ref ref) {
    final argument = this.argument as String;
    return dictionaryEntries(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DictionaryEntriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dictionaryEntriesHash() => r'9ae1bb0ed1e93a2e441534b7e40efa0b926dc75d';

final class DictionaryEntriesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DictionaryEntries>, String> {
  DictionaryEntriesFamily._()
    : super(
        retry: null,
        name: r'dictionaryEntriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DictionaryEntriesProvider call(String dictionary) =>
      DictionaryEntriesProvider._(argument: dictionary, from: this);

  @override
  String toString() => r'dictionaryEntriesProvider';
}

@ProviderFor(dictionaryEntriesSearch)
final dictionaryEntriesSearchProvider = DictionaryEntriesSearchFamily._();

final class DictionaryEntriesSearchProvider
    extends
        $FunctionalProvider<
          AsyncValue<DictionaryEntries>,
          DictionaryEntries,
          FutureOr<DictionaryEntries>
        >
    with
        $FutureModifier<DictionaryEntries>,
        $FutureProvider<DictionaryEntries> {
  DictionaryEntriesSearchProvider._({
    required DictionaryEntriesSearchFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'dictionaryEntriesSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dictionaryEntriesSearchHash();

  @override
  String toString() {
    return r'dictionaryEntriesSearchProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<DictionaryEntries> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DictionaryEntries> create(Ref ref) {
    final argument = this.argument as (String, String);
    return dictionaryEntriesSearch(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is DictionaryEntriesSearchProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dictionaryEntriesSearchHash() =>
    r'b06d400b96268f1d5791af51b074f603c2b2906a';

final class DictionaryEntriesSearchFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<DictionaryEntries>,
          (String, String)
        > {
  DictionaryEntriesSearchFamily._()
    : super(
        retry: null,
        name: r'dictionaryEntriesSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DictionaryEntriesSearchProvider call(String dictionary, String headword) =>
      DictionaryEntriesSearchProvider._(
        argument: (dictionary, headword),
        from: this,
      );

  @override
  String toString() => r'dictionaryEntriesSearchProvider';
}
