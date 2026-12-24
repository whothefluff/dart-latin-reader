// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grammar_values_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What each grammatical feature can be, for the grammar criteria

@ProviderFor(grammarValues)
final grammarValuesProvider = GrammarValuesProvider._();

/// What each grammatical feature can be, for the grammar criteria

final class GrammarValuesProvider
    extends
        $FunctionalProvider<
          AsyncValue<GrammarValues>,
          GrammarValues,
          FutureOr<GrammarValues>
        >
    with $FutureModifier<GrammarValues>, $FutureProvider<GrammarValues> {
  /// What each grammatical feature can be, for the grammar criteria
  GrammarValuesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'grammarValuesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$grammarValuesHash();

  @$internal
  @override
  $FutureProviderElement<GrammarValues> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GrammarValues> create(Ref ref) {
    return grammarValues(ref);
  }
}

String _$grammarValuesHash() => r'8259e9bc21d89f0257ddf2cf70efdde728c3fa07';
