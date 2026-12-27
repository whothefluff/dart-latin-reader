// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frequency_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Deliberately separate from [FrequencyFilterSettingsNotifier]

@ProviderFor(FrequencyViewSettingsNotifier)
final frequencyViewSettingsProvider = FrequencyViewSettingsNotifierProvider._();

/// Deliberately separate from [FrequencyFilterSettingsNotifier]
final class FrequencyViewSettingsNotifierProvider
    extends
        $AsyncNotifierProvider<
          FrequencyViewSettingsNotifier,
          FrequencySettings
        > {
  /// Deliberately separate from [FrequencyFilterSettingsNotifier]
  FrequencyViewSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'frequencyViewSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$frequencyViewSettingsNotifierHash();

  @$internal
  @override
  FrequencyViewSettingsNotifier create() => FrequencyViewSettingsNotifier();
}

String _$frequencyViewSettingsNotifierHash() =>
    r'036fb660ebb057ecc2d6b2d014b788a49ef701c7';

/// Deliberately separate from [FrequencyFilterSettingsNotifier]

abstract class _$FrequencyViewSettingsNotifier
    extends $AsyncNotifier<FrequencySettings> {
  FutureOr<FrequencySettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<FrequencySettings>, FrequencySettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<FrequencySettings>, FrequencySettings>,
              AsyncValue<FrequencySettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
