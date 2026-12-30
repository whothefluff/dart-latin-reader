// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'morphological_details_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(morphologicalAnalyses)
final morphologicalAnalysesProvider = MorphologicalAnalysesFamily._();

final class MorphologicalAnalysesProvider
    extends
        $FunctionalProvider<AsyncValue<Analyses>, Analyses, FutureOr<Analyses>>
    with $FutureModifier<Analyses>, $FutureProvider<Analyses> {
  MorphologicalAnalysesProvider._({
    required MorphologicalAnalysesFamily super.from,
    required AnalysisKeys super.argument,
  }) : super(
         retry: null,
         name: r'morphologicalAnalysesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$morphologicalAnalysesHash();

  @override
  String toString() {
    return r'morphologicalAnalysesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Analyses> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Analyses> create(Ref ref) {
    final argument = this.argument as AnalysisKeys;
    return morphologicalAnalyses(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MorphologicalAnalysesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$morphologicalAnalysesHash() =>
    r'e453eabd33e716246c53b7a1b7dd4bd5c0259a4b';

final class MorphologicalAnalysesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Analyses>, AnalysisKeys> {
  MorphologicalAnalysesFamily._()
    : super(
        retry: null,
        name: r'morphologicalAnalysesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MorphologicalAnalysesProvider call(AnalysisKeys keys) =>
      MorphologicalAnalysesProvider._(argument: keys, from: this);

  @override
  String toString() => r'morphologicalAnalysesProvider';
}

@ProviderFor(morphologicalAnalysisKeys)
final morphologicalAnalysisKeysProvider = MorphologicalAnalysisKeysFamily._();

final class MorphologicalAnalysisKeysProvider
    extends
        $FunctionalProvider<
          AsyncValue<AnalysisKeys>,
          AnalysisKeys,
          FutureOr<AnalysisKeys>
        >
    with $FutureModifier<AnalysisKeys>, $FutureProvider<AnalysisKeys> {
  MorphologicalAnalysisKeysProvider._({
    required MorphologicalAnalysisKeysFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'morphologicalAnalysisKeysProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$morphologicalAnalysisKeysHash();

  @override
  String toString() {
    return r'morphologicalAnalysisKeysProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AnalysisKeys> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AnalysisKeys> create(Ref ref) {
    final argument = this.argument as String;
    return morphologicalAnalysisKeys(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MorphologicalAnalysisKeysProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$morphologicalAnalysisKeysHash() =>
    r'f6262f64bb4cfedffcaa52335d9b33d570ec113d';

final class MorphologicalAnalysisKeysFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AnalysisKeys>, String> {
  MorphologicalAnalysisKeysFamily._()
    : super(
        retry: null,
        name: r'morphologicalAnalysisKeysProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MorphologicalAnalysisKeysProvider call(String form) =>
      MorphologicalAnalysisKeysProvider._(argument: form, from: this);

  @override
  String toString() => r'morphologicalAnalysisKeysProvider';
}

@ProviderFor(lookupFormCandidateAnalysisKeys)
final lookupFormCandidateAnalysisKeysProvider =
    LookupFormCandidateAnalysisKeysFamily._();

final class LookupFormCandidateAnalysisKeysProvider
    extends
        $FunctionalProvider<
          AsyncValue<AnalysisKeys>,
          AnalysisKeys,
          FutureOr<AnalysisKeys>
        >
    with $FutureModifier<AnalysisKeys>, $FutureProvider<AnalysisKeys> {
  LookupFormCandidateAnalysisKeysProvider._({
    required LookupFormCandidateAnalysisKeysFamily super.from,
    required (String, int) super.argument,
  }) : super(
         retry: null,
         name: r'lookupFormCandidateAnalysisKeysProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$lookupFormCandidateAnalysisKeysHash();

  @override
  String toString() {
    return r'lookupFormCandidateAnalysisKeysProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<AnalysisKeys> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AnalysisKeys> create(Ref ref) {
    final argument = this.argument as (String, int);
    return lookupFormCandidateAnalysisKeys(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is LookupFormCandidateAnalysisKeysProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$lookupFormCandidateAnalysisKeysHash() =>
    r'419a6cbf331e261420a788279b71b80dc7da4790';

final class LookupFormCandidateAnalysisKeysFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AnalysisKeys>, (String, int)> {
  LookupFormCandidateAnalysisKeysFamily._()
    : super(
        retry: null,
        name: r'lookupFormCandidateAnalysisKeysProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LookupFormCandidateAnalysisKeysProvider call(String workId, int idx) =>
      LookupFormCandidateAnalysisKeysProvider._(
        argument: (workId, idx),
        from: this,
      );

  @override
  String toString() => r'lookupFormCandidateAnalysisKeysProvider';
}

@ProviderFor(numberWordAnalysisKeys)
final numberWordAnalysisKeysProvider = NumberWordAnalysisKeysFamily._();

final class NumberWordAnalysisKeysProvider
    extends
        $FunctionalProvider<
          AsyncValue<AnalysisKeys>,
          AnalysisKeys,
          FutureOr<AnalysisKeys>
        >
    with $FutureModifier<AnalysisKeys>, $FutureProvider<AnalysisKeys> {
  NumberWordAnalysisKeysProvider._({
    required NumberWordAnalysisKeysFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'numberWordAnalysisKeysProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$numberWordAnalysisKeysHash();

  @override
  String toString() {
    return r'numberWordAnalysisKeysProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AnalysisKeys> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AnalysisKeys> create(Ref ref) {
    final argument = this.argument as String;
    return numberWordAnalysisKeys(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is NumberWordAnalysisKeysProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$numberWordAnalysisKeysHash() =>
    r'c24e2911a381fa2bb144ad810b63290b0d2873f1';

final class NumberWordAnalysisKeysFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AnalysisKeys>, String> {
  NumberWordAnalysisKeysFamily._()
    : super(
        retry: null,
        name: r'numberWordAnalysisKeysProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  NumberWordAnalysisKeysProvider call(String form) =>
      NumberWordAnalysisKeysProvider._(argument: form, from: this);

  @override
  String toString() => r'numberWordAnalysisKeysProvider';
}
