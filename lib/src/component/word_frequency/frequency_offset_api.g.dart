// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frequency_offset_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Tracks the pagination cursor for the word frequency report. Session state only.
///
/// Resets to zero when the frequency settings or library selection change.

@ProviderFor(FrequencyOffsetNotifier)
final frequencyOffsetProvider = FrequencyOffsetNotifierProvider._();

/// Tracks the pagination cursor for the word frequency report. Session state only.
///
/// Resets to zero when the frequency settings or library selection change.
final class FrequencyOffsetNotifierProvider
    extends $NotifierProvider<FrequencyOffsetNotifier, int> {
  /// Tracks the pagination cursor for the word frequency report. Session state only.
  ///
  /// Resets to zero when the frequency settings or library selection change.
  FrequencyOffsetNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'frequencyOffsetProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$frequencyOffsetNotifierHash();

  @$internal
  @override
  FrequencyOffsetNotifier create() => FrequencyOffsetNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$frequencyOffsetNotifierHash() =>
    r'7068318e9185e27279a10487c2df68750f3d0990';

/// Tracks the pagination cursor for the word frequency report. Session state only.
///
/// Resets to zero when the frequency settings or library selection change.

abstract class _$FrequencyOffsetNotifier extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
