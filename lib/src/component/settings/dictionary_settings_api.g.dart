// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionary_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DictionarySettingsNotifier)
final dictionarySettingsProvider = DictionarySettingsNotifierProvider._();

final class DictionarySettingsNotifierProvider
    extends
        $AsyncNotifierProvider<DictionarySettingsNotifier, DictionarySettings> {
  DictionarySettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dictionarySettingsProvider',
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
    r'347b18e505721cb947f2741e747b215142270705';

abstract class _$DictionarySettingsNotifier
    extends $AsyncNotifier<DictionarySettings> {
  FutureOr<DictionarySettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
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
    return element.handleCreate(ref, build);
  }
}
