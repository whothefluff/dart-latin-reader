// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lewis_and_short_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The Lewis & Short dictionary row.
///
/// Any client that needs the L&S uses this provider

@ProviderFor(lewisAndShortDictionary)
final lewisAndShortDictionaryProvider = LewisAndShortDictionaryProvider._();

/// The Lewis & Short dictionary row.
///
/// Any client that needs the L&S uses this provider

final class LewisAndShortDictionaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<Dictionary>,
          Dictionary,
          FutureOr<Dictionary>
        >
    with $FutureModifier<Dictionary>, $FutureProvider<Dictionary> {
  /// The Lewis & Short dictionary row.
  ///
  /// Any client that needs the L&S uses this provider
  LewisAndShortDictionaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lewisAndShortDictionaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lewisAndShortDictionaryHash();

  @$internal
  @override
  $FutureProviderElement<Dictionary> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Dictionary> create(Ref ref) {
    return lewisAndShortDictionary(ref);
  }
}

String _$lewisAndShortDictionaryHash() =>
    r'736ef6eb748c3cface9322fc87c2e80bb9ac82c0';
