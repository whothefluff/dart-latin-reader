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
    r'bf86006728531ee080f55c10edb23c421f6afb9a';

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
    r'0e913c2b2ef501f245430cef7d275ae8f11ebe83';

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
    r'136942e9fba1a0b1afcf1310461dfe11448cf236';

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
