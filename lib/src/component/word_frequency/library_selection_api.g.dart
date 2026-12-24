// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_selection_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Stores the library selection used by the word frequency report.
///
/// The selection is not saved between app sessions.

@ProviderFor(LibrarySelectionNotifier)
final librarySelectionNotifierProvider = LibrarySelectionNotifierProvider._();

/// Stores the library selection used by the word frequency report.
///
/// The selection is not saved between app sessions.
final class LibrarySelectionNotifierProvider
    extends $NotifierProvider<LibrarySelectionNotifier, LibrarySelection> {
  /// Stores the library selection used by the word frequency report.
  ///
  /// The selection is not saved between app sessions.
  LibrarySelectionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'librarySelectionNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$librarySelectionNotifierHash();

  @$internal
  @override
  LibrarySelectionNotifier create() => LibrarySelectionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LibrarySelection value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LibrarySelection>(value),
    );
  }
}

String _$librarySelectionNotifierHash() =>
    r'5c93b455174d6e7799f780dad11f2a35fbee0290';

/// Stores the library selection used by the word frequency report.
///
/// The selection is not saved between app sessions.

abstract class _$LibrarySelectionNotifier extends $Notifier<LibrarySelection> {
  LibrarySelection build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<LibrarySelection, LibrarySelection>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LibrarySelection, LibrarySelection>,
              LibrarySelection,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
