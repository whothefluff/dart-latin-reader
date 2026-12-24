// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frequency_filter_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FrequencyFilterSettingsNotifier)
final frequencyFilterSettingsNotifierProvider =
    FrequencyFilterSettingsNotifierProvider._();

final class FrequencyFilterSettingsNotifierProvider
    extends
        $AsyncNotifierProvider<
          FrequencyFilterSettingsNotifier,
          FrequencyFilterSettings
        > {
  FrequencyFilterSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'frequencyFilterSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$frequencyFilterSettingsNotifierHash();

  @$internal
  @override
  FrequencyFilterSettingsNotifier create() => FrequencyFilterSettingsNotifier();
}

String _$frequencyFilterSettingsNotifierHash() =>
    r'2bb465935e566dcba4fb25c8db7a48d4d1e12a38';

abstract class _$FrequencyFilterSettingsNotifier
    extends $AsyncNotifier<FrequencyFilterSettings> {
  FutureOr<FrequencyFilterSettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<FrequencyFilterSettings>,
              FrequencyFilterSettings
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<FrequencyFilterSettings>,
                FrequencyFilterSettings
              >,
              AsyncValue<FrequencyFilterSettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
