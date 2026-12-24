// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resolved_freq_morph_form_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Returns the stored morphological matches for [form] in [workIds].
///
/// If [macronForm] is provided, results must also match that macronized spelling.
/// Page size, page offset, and sort order do not affect this lookup.

@ProviderFor(resolvedFreqMorphForms)
final resolvedFreqMorphFormsProvider = ResolvedFreqMorphFormsFamily._();

/// Returns the stored morphological matches for [form] in [workIds].
///
/// If [macronForm] is provided, results must also match that macronized spelling.
/// Page size, page offset, and sort order do not affect this lookup.

final class ResolvedFreqMorphFormsProvider
    extends
        $FunctionalProvider<
          AsyncValue<FrequencyMorphCandidates>,
          FrequencyMorphCandidates,
          FutureOr<FrequencyMorphCandidates>
        >
    with
        $FutureModifier<FrequencyMorphCandidates>,
        $FutureProvider<FrequencyMorphCandidates> {
  /// Returns the stored morphological matches for [form] in [workIds].
  ///
  /// If [macronForm] is provided, results must also match that macronized spelling.
  /// Page size, page offset, and sort order do not affect this lookup.
  ResolvedFreqMorphFormsProvider._({
    required ResolvedFreqMorphFormsFamily super.from,
    required (WorkIds, String, {String? macronForm}) super.argument,
  }) : super(
         retry: null,
         name: r'resolvedFreqMorphFormsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$resolvedFreqMorphFormsHash();

  @override
  String toString() {
    return r'resolvedFreqMorphFormsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<FrequencyMorphCandidates> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FrequencyMorphCandidates> create(Ref ref) {
    final argument = this.argument as (WorkIds, String, {String? macronForm});
    return resolvedFreqMorphForms(
      ref,
      argument.$1,
      argument.$2,
      macronForm: argument.macronForm,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ResolvedFreqMorphFormsProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$resolvedFreqMorphFormsHash() =>
    r'e138316d485690bac6b34d4f49f474048280fb92';

/// Returns the stored morphological matches for [form] in [workIds].
///
/// If [macronForm] is provided, results must also match that macronized spelling.
/// Page size, page offset, and sort order do not affect this lookup.

final class ResolvedFreqMorphFormsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<FrequencyMorphCandidates>,
          (WorkIds, String, {String? macronForm})
        > {
  ResolvedFreqMorphFormsFamily._()
    : super(
        retry: null,
        name: r'resolvedFreqMorphFormsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns the stored morphological matches for [form] in [workIds].
  ///
  /// If [macronForm] is provided, results must also match that macronized spelling.
  /// Page size, page offset, and sort order do not affect this lookup.

  ResolvedFreqMorphFormsProvider call(
    WorkIds workIds,
    String form, {
    String? macronForm,
  }) => ResolvedFreqMorphFormsProvider._(
    argument: (workIds, form, macronForm: macronForm),
    from: this,
  );

  @override
  String toString() => r'resolvedFreqMorphFormsProvider';
}

/// Returns the stored morphological matches for [lemma] in [workIds].
///
/// Results may include several inflected forms of the lemma.

@ProviderFor(resolvedFreqMorphFormsOfLemma)
final resolvedFreqMorphFormsOfLemmaProvider =
    ResolvedFreqMorphFormsOfLemmaFamily._();

/// Returns the stored morphological matches for [lemma] in [workIds].
///
/// Results may include several inflected forms of the lemma.

final class ResolvedFreqMorphFormsOfLemmaProvider
    extends
        $FunctionalProvider<
          AsyncValue<FrequencyMorphCandidates>,
          FrequencyMorphCandidates,
          FutureOr<FrequencyMorphCandidates>
        >
    with
        $FutureModifier<FrequencyMorphCandidates>,
        $FutureProvider<FrequencyMorphCandidates> {
  /// Returns the stored morphological matches for [lemma] in [workIds].
  ///
  /// Results may include several inflected forms of the lemma.
  ResolvedFreqMorphFormsOfLemmaProvider._({
    required ResolvedFreqMorphFormsOfLemmaFamily super.from,
    required (WorkIds, Lemma) super.argument,
  }) : super(
         retry: null,
         name: r'resolvedFreqMorphFormsOfLemmaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$resolvedFreqMorphFormsOfLemmaHash();

  @override
  String toString() {
    return r'resolvedFreqMorphFormsOfLemmaProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<FrequencyMorphCandidates> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FrequencyMorphCandidates> create(Ref ref) {
    final argument = this.argument as (WorkIds, Lemma);
    return resolvedFreqMorphFormsOfLemma(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ResolvedFreqMorphFormsOfLemmaProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$resolvedFreqMorphFormsOfLemmaHash() =>
    r'd133076d44d921d1f17680fa55cb36251abf2d7c';

/// Returns the stored morphological matches for [lemma] in [workIds].
///
/// Results may include several inflected forms of the lemma.

final class ResolvedFreqMorphFormsOfLemmaFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<FrequencyMorphCandidates>,
          (WorkIds, Lemma)
        > {
  ResolvedFreqMorphFormsOfLemmaFamily._()
    : super(
        retry: null,
        name: r'resolvedFreqMorphFormsOfLemmaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns the stored morphological matches for [lemma] in [workIds].
  ///
  /// Results may include several inflected forms of the lemma.

  ResolvedFreqMorphFormsOfLemmaProvider call(WorkIds workIds, Lemma lemma) =>
      ResolvedFreqMorphFormsOfLemmaProvider._(
        argument: (workIds, lemma),
        from: this,
      );

  @override
  String toString() => r'resolvedFreqMorphFormsOfLemmaProvider';
}
