// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionary_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DictionarySettingsNotifier)
final dictionarySettingsNotifierProvider =
    DictionarySettingsNotifierProvider._();

final class DictionarySettingsNotifierProvider
    extends
        $AsyncNotifierProvider<DictionarySettingsNotifier, DictionarySettings> {
  DictionarySettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dictionarySettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dictionarySettingsNotifierHash();

  @$internal
  @override
  DictionarySettingsNotifier create() => DictionarySettingsNotifier();
}

String _$dictionarySettingsNotifierHash() =>
    r'499b024e6b0894a86be5b7f7949133967e50d110';

abstract class _$DictionarySettingsNotifier
    extends $AsyncNotifier<DictionarySettings> {
  FutureOr<DictionarySettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<DictionarySettings>, DictionarySettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DictionarySettings>, DictionarySettings>,
              AsyncValue<DictionarySettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
