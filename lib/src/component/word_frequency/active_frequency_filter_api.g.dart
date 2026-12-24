// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_frequency_filter_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The [FrequencyFilter] the report is currently showing.
///
/// Builds the word frequency filter from the library selection, settings,
/// and current page offset.
///
/// An empty selection includes all works in the library.

@ProviderFor(activeFrequencyFilter)
final activeFrequencyFilterProvider = ActiveFrequencyFilterProvider._();

/// The [FrequencyFilter] the report is currently showing.
///
/// Builds the word frequency filter from the library selection, settings,
/// and current page offset.
///
/// An empty selection includes all works in the library.

final class ActiveFrequencyFilterProvider
    extends
        $FunctionalProvider<
          AsyncValue<FrequencyFilter>,
          FrequencyFilter,
          FutureOr<FrequencyFilter>
        >
    with $FutureModifier<FrequencyFilter>, $FutureProvider<FrequencyFilter> {
  /// The [FrequencyFilter] the report is currently showing.
  ///
  /// Builds the word frequency filter from the library selection, settings,
  /// and current page offset.
  ///
  /// An empty selection includes all works in the library.
  ActiveFrequencyFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeFrequencyFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeFrequencyFilterHash();

  @$internal
  @override
  $FutureProviderElement<FrequencyFilter> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FrequencyFilter> create(Ref ref) {
    return activeFrequencyFilter(ref);
  }
}

String _$activeFrequencyFilterHash() =>
    r'2fdd655473fdc7b61ec5756ec2f654ad25ea19ca';
