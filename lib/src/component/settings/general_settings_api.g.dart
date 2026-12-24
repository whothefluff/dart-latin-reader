// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'general_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A Notifier that many Widgets can interact with to read global user settings,
/// update user settings, or listen to user settings changes.
///
/// It uses the [SettingsRepository] to persist these settings

@ProviderFor(GeneralSettingsNotifier)
final generalSettingsNotifierProvider = GeneralSettingsNotifierProvider._();

/// A Notifier that many Widgets can interact with to read global user settings,
/// update user settings, or listen to user settings changes.
///
/// It uses the [SettingsRepository] to persist these settings
final class GeneralSettingsNotifierProvider
    extends $AsyncNotifierProvider<GeneralSettingsNotifier, GeneralSettings> {
  /// A Notifier that many Widgets can interact with to read global user settings,
  /// update user settings, or listen to user settings changes.
  ///
  /// It uses the [SettingsRepository] to persist these settings
  GeneralSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'generalSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$generalSettingsNotifierHash();

  @$internal
  @override
  GeneralSettingsNotifier create() => GeneralSettingsNotifier();
}

String _$generalSettingsNotifierHash() =>
    r'24bdfb00f3a6aaa4ec26c2321ab5442a025ddd91';

/// A Notifier that many Widgets can interact with to read global user settings,
/// update user settings, or listen to user settings changes.
///
/// It uses the [SettingsRepository] to persist these settings

abstract class _$GeneralSettingsNotifier
    extends $AsyncNotifier<GeneralSettings> {
  FutureOr<GeneralSettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<GeneralSettings>, GeneralSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GeneralSettings>, GeneralSettings>,
              AsyncValue<GeneralSettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
