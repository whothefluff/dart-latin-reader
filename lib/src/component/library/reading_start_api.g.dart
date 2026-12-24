// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_start_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The token a reader page has to start at to show [tokenIndex] of [workId]

@ProviderFor(readingStart)
final readingStartProvider = ReadingStartFamily._();

/// The token a reader page has to start at to show [tokenIndex] of [workId]

final class ReadingStartProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// The token a reader page has to start at to show [tokenIndex] of [workId]
  ReadingStartProvider._({
    required ReadingStartFamily super.from,
    required (String, int) super.argument,
  }) : super(
         retry: null,
         name: r'readingStartProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$readingStartHash();

  @override
  String toString() {
    return r'readingStartProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as (String, int);
    return readingStart(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ReadingStartProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$readingStartHash() => r'8ef89d2f3a5125208c50b95fe17cf938586015d0';

/// The token a reader page has to start at to show [tokenIndex] of [workId]

final class ReadingStartFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, (String, int)> {
  ReadingStartFamily._()
    : super(
        retry: null,
        name: r'readingStartProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The token a reader page has to start at to show [tokenIndex] of [workId]

  ReadingStartProvider call(String workId, int tokenIndex) =>
      ReadingStartProvider._(argument: (workId, tokenIndex), from: this);

  @override
  String toString() => r'readingStartProvider';
}
