// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_writer.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(libraryWriter)
final libraryWriterProvider = LibraryWriterProvider._();

final class LibraryWriterProvider
    extends
        $FunctionalProvider<
          AsyncValue<LibraryWriter>,
          LibraryWriter,
          FutureOr<LibraryWriter>
        >
    with $FutureModifier<LibraryWriter>, $FutureProvider<LibraryWriter> {
  LibraryWriterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryWriterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryWriterHash();

  @$internal
  @override
  $FutureProviderElement<LibraryWriter> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LibraryWriter> create(Ref ref) {
    return libraryWriter(ref);
  }
}

String _$libraryWriterHash() => r'd33e5b7d4b5ef12852dd8196c191e51082398e8c';
