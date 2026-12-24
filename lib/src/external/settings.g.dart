// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A pure, asynchronous abstraction over the platform's local storage.
///
/// It does *not* hold any domain knowledge (e.g., it knows nothing about
/// theme modes or specific app features).
/// Instead, it serves as a pure, asynchronous abstraction over the
/// persistence layer (currently [SharedPreferencesAsync]).
///
/// Feature-specific Notifiers (like `AppSettingsNotifier` or `ReaderSettingsNotifier`)
/// should use this service to persist their state using namespaced keys
/// (e.g., `'app.themeMode'` or `'reader.showMacrons'`).

@ProviderFor(settingsRepository)
final settingsRepositoryProvider = SettingsRepositoryProvider._();

/// A pure, asynchronous abstraction over the platform's local storage.
///
/// It does *not* hold any domain knowledge (e.g., it knows nothing about
/// theme modes or specific app features).
/// Instead, it serves as a pure, asynchronous abstraction over the
/// persistence layer (currently [SharedPreferencesAsync]).
///
/// Feature-specific Notifiers (like `AppSettingsNotifier` or `ReaderSettingsNotifier`)
/// should use this service to persist their state using namespaced keys
/// (e.g., `'app.themeMode'` or `'reader.showMacrons'`).

final class SettingsRepositoryProvider
    extends
        $FunctionalProvider<
          SettingsRepository,
          SettingsRepository,
          SettingsRepository
        >
    with $Provider<SettingsRepository> {
  /// A pure, asynchronous abstraction over the platform's local storage.
  ///
  /// It does *not* hold any domain knowledge (e.g., it knows nothing about
  /// theme modes or specific app features).
  /// Instead, it serves as a pure, asynchronous abstraction over the
  /// persistence layer (currently [SharedPreferencesAsync]).
  ///
  /// Feature-specific Notifiers (like `AppSettingsNotifier` or `ReaderSettingsNotifier`)
  /// should use this service to persist their state using namespaced keys
  /// (e.g., `'app.themeMode'` or `'reader.showMacrons'`).
  SettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<SettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettingsRepository create(Ref ref) {
    return settingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsRepository>(value),
    );
  }
}

String _$settingsRepositoryHash() =>
    r'84994e63dcbd6d626238378302ee6605a7f36aec';
