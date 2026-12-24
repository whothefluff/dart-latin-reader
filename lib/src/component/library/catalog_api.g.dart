// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(libraryCatalog)
final libraryCatalogProvider = LibraryCatalogProvider._();

final class LibraryCatalogProvider
    extends
        $FunctionalProvider<
          AsyncValue<LibraryCatalog>,
          LibraryCatalog,
          FutureOr<LibraryCatalog>
        >
    with $FutureModifier<LibraryCatalog>, $FutureProvider<LibraryCatalog> {
  LibraryCatalogProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryCatalogProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryCatalogHash();

  @$internal
  @override
  $FutureProviderElement<LibraryCatalog> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LibraryCatalog> create(Ref ref) {
    return libraryCatalog(ref);
  }
}

String _$libraryCatalogHash() => r'd034fd909065ec4f864a9af27c83c68b63498904';
