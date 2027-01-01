// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the app's one db connection, again after each commit to the library.
///
/// So a commit reaches every provider with a read behind it, a cached one too.

@ProviderFor(db)
final dbProvider = DbProvider._();

/// Provides the app's one db connection, again after each commit to the library.
///
/// So a commit reaches every provider with a read behind it, a cached one too.

final class DbProvider
    extends $FunctionalProvider<AsyncValue<AppDb>, AppDb, FutureOr<AppDb>>
    with $FutureModifier<AppDb>, $FutureProvider<AppDb> {
  /// Provides the app's one db connection, again after each commit to the library.
  ///
  /// So a commit reaches every provider with a read behind it, a cached one too.
  DbProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dbProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dbHash();

  @$internal
  @override
  $FutureProviderElement<AppDb> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AppDb> create(Ref ref) {
    return db(ref);
  }
}

String _$dbHash() => r'06776028255ea6fb004a3ff35739de7d7314b5b8';

/// Counts the commits to the library since the launch.

@ProviderFor(LibraryCommitsNotifier)
final libraryCommitsProvider = LibraryCommitsNotifierProvider._();

/// Counts the commits to the library since the launch.
final class LibraryCommitsNotifierProvider
    extends $NotifierProvider<LibraryCommitsNotifier, int> {
  /// Counts the commits to the library since the launch.
  LibraryCommitsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryCommitsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryCommitsNotifierHash();

  @$internal
  @override
  LibraryCommitsNotifier create() => LibraryCommitsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$libraryCommitsNotifierHash() =>
    r'c5cb6fe5c45dde53db19e14ffa8e8a59657229ee';

/// Counts the commits to the library since the launch.

abstract class _$LibraryCommitsNotifier extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Keeps one db connection open for the lifetime of the app

@ProviderFor(dbConnection)
final dbConnectionProvider = DbConnectionProvider._();

/// Keeps one db connection open for the lifetime of the app

final class DbConnectionProvider
    extends $FunctionalProvider<AsyncValue<AppDb>, AppDb, FutureOr<AppDb>>
    with $FutureModifier<AppDb>, $FutureProvider<AppDb> {
  /// Keeps one db connection open for the lifetime of the app
  DbConnectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dbConnectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dbConnectionHash();

  @$internal
  @override
  $FutureProviderElement<AppDb> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AppDb> create(Ref ref) {
    return dbConnection(ref);
  }
}

String _$dbConnectionHash() => r'fc6d088fadb9c59a562e23a3580b01908be0c9d4';

/// The database file with the installed library

@ProviderFor(libraryFile)
final libraryFileProvider = LibraryFileProvider._();

/// The database file with the installed library

final class LibraryFileProvider
    extends $FunctionalProvider<AsyncValue<File>, File, FutureOr<File>>
    with $FutureModifier<File>, $FutureProvider<File> {
  /// The database file with the installed library
  LibraryFileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryFileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryFileHash();

  @$internal
  @override
  $FutureProviderElement<File> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<File> create(Ref ref) {
    return libraryFile(ref);
  }
}

String _$libraryFileHash() => r'3fb4b5abfc2c060ca114ded0e5f3ab7865e33d34';
