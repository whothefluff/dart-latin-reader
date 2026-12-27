// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'concordance_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConcordanceSettingsNotifier)
final concordanceSettingsProvider = ConcordanceSettingsNotifierProvider._();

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
        name: r'concordanceSettingsProvider',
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
    r'a4951e1354e26f120710d34b9a83f7b9e6f818bf';

abstract class _$ConcordanceSettingsNotifier
    extends $AsyncNotifier<ConcordanceSettings> {
  FutureOr<ConcordanceSettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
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
    return element.handleCreate(ref, build);
  }
}
