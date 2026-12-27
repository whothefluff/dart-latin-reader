// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LibrarySettingsNotifier)
final librarySettingsProvider = LibrarySettingsNotifierProvider._();

final class LibrarySettingsNotifierProvider
    extends $AsyncNotifierProvider<LibrarySettingsNotifier, LibrarySettings> {
  LibrarySettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'librarySettingsProvider',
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
    r'3ca7430c6f44a845e327d88f26782ec3fee10211';

abstract class _$LibrarySettingsNotifier
    extends $AsyncNotifier<LibrarySettings> {
  FutureOr<LibrarySettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LibrarySettings>, LibrarySettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LibrarySettings>, LibrarySettings>,
              AsyncValue<LibrarySettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
