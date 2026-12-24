// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lemma_choices_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Returns the lemma choices whose 1) dictionaryRef, 2) Lewis & Short entry key or 3) sublemma
/// starts with [prefix].
/// An exact match comes first, then the shortest, comparing the sublemma, or the
/// [LemmaChoice.entryRef] of the entry's own lemma.

@ProviderFor(lemmaChoices)
final lemmaChoicesProvider = LemmaChoicesFamily._();

/// Returns the lemma choices whose 1) dictionaryRef, 2) Lewis & Short entry key or 3) sublemma
/// starts with [prefix].
/// An exact match comes first, then the shortest, comparing the sublemma, or the
/// [LemmaChoice.entryRef] of the entry's own lemma.

final class LemmaChoicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<LemmaChoices>,
          LemmaChoices,
          FutureOr<LemmaChoices>
        >
    with $FutureModifier<LemmaChoices>, $FutureProvider<LemmaChoices> {
  /// Returns the lemma choices whose 1) dictionaryRef, 2) Lewis & Short entry key or 3) sublemma
  /// starts with [prefix].
  /// An exact match comes first, then the shortest, comparing the sublemma, or the
  /// [LemmaChoice.entryRef] of the entry's own lemma.
  LemmaChoicesProvider._({
    required LemmaChoicesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'lemmaChoicesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$lemmaChoicesHash();

  @override
  String toString() {
    return r'lemmaChoicesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<LemmaChoices> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LemmaChoices> create(Ref ref) {
    final argument = this.argument as String;
    return lemmaChoices(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LemmaChoicesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$lemmaChoicesHash() => r'9245671a6959f5ccea807428a40a99d092a802ea';

/// Returns the lemma choices whose 1) dictionaryRef, 2) Lewis & Short entry key or 3) sublemma
/// starts with [prefix].
/// An exact match comes first, then the shortest, comparing the sublemma, or the
/// [LemmaChoice.entryRef] of the entry's own lemma.

final class LemmaChoicesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<LemmaChoices>, String> {
  LemmaChoicesFamily._()
    : super(
        retry: null,
        name: r'lemmaChoicesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns the lemma choices whose 1) dictionaryRef, 2) Lewis & Short entry key or 3) sublemma
  /// starts with [prefix].
  /// An exact match comes first, then the shortest, comparing the sublemma, or the
  /// [LemmaChoice.entryRef] of the entry's own lemma.

  LemmaChoicesProvider call(String prefix) =>
      LemmaChoicesProvider._(argument: prefix, from: this);

  @override
  String toString() => r'lemmaChoicesProvider';
}
