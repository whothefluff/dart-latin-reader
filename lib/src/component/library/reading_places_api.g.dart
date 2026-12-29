// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_places_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReadingPlacesNotifier)
final readingPlacesProvider = ReadingPlacesNotifierFamily._();

final class ReadingPlacesNotifierProvider
    extends $AsyncNotifierProvider<ReadingPlacesNotifier, ReadingPlaces?> {
  ReadingPlacesNotifierProvider._({
    required ReadingPlacesNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'readingPlacesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$readingPlacesNotifierHash();

  @override
  String toString() {
    return r'readingPlacesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReadingPlacesNotifier create() => ReadingPlacesNotifier();

  @override
  bool operator ==(Object other) {
    return other is ReadingPlacesNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$readingPlacesNotifierHash() =>
    r'd39756a8befe8b8d0d39862e44f672a503388c73';

final class ReadingPlacesNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ReadingPlacesNotifier,
          AsyncValue<ReadingPlaces?>,
          ReadingPlaces?,
          FutureOr<ReadingPlaces?>,
          String
        > {
  ReadingPlacesNotifierFamily._()
    : super(
        retry: null,
        name: r'readingPlacesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  ReadingPlacesNotifierProvider call(String workId) =>
      ReadingPlacesNotifierProvider._(argument: workId, from: this);

  @override
  String toString() => r'readingPlacesProvider';
}

abstract class _$ReadingPlacesNotifier extends $AsyncNotifier<ReadingPlaces?> {
  late final _$args = ref.$arg as String;
  String get workId => _$args;

  FutureOr<ReadingPlaces?> build(String workId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ReadingPlaces?>, ReadingPlaces?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ReadingPlaces?>, ReadingPlaces?>,
              AsyncValue<ReadingPlaces?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
