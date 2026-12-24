// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'concordance_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConcordanceSettingsNotifier)
final concordanceSettingsNotifierProvider =
    ConcordanceSettingsNotifierProvider._();

final class ConcordanceSettingsNotifierProvider
    extends
        $AsyncNotifierProvider<
          ConcordanceSettingsNotifier,
          ConcordanceSettings
        > {
  ConcordanceSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'concordanceSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$concordanceSettingsNotifierHash();

  @$internal
  @override
  ConcordanceSettingsNotifier create() => ConcordanceSettingsNotifier();
}

String _$concordanceSettingsNotifierHash() =>
    r'7a17b73e818c3ad4e643cd441c7c642b2b338869';

abstract class _$ConcordanceSettingsNotifier
    extends $AsyncNotifier<ConcordanceSettings> {
  FutureOr<ConcordanceSettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ConcordanceSettings>, ConcordanceSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ConcordanceSettings>, ConcordanceSettings>,
              AsyncValue<ConcordanceSettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
