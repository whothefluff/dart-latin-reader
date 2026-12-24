// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LibrarySettingsNotifier)
final librarySettingsNotifierProvider = LibrarySettingsNotifierProvider._();

final class LibrarySettingsNotifierProvider
    extends $AsyncNotifierProvider<LibrarySettingsNotifier, LibrarySettings> {
  LibrarySettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'librarySettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$librarySettingsNotifierHash();

  @$internal
  @override
  LibrarySettingsNotifier create() => LibrarySettingsNotifier();
}

String _$librarySettingsNotifierHash() =>
    r'a3a68b395b9205562b5dcdfed0f4a503d61499d5';

abstract class _$LibrarySettingsNotifier
    extends $AsyncNotifier<LibrarySettings> {
  FutureOr<LibrarySettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LibrarySettings>, LibrarySettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LibrarySettings>, LibrarySettings>,
              AsyncValue<LibrarySettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
