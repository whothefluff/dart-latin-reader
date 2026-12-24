// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_details_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(workDetails)
final workDetailsProvider = WorkDetailsFamily._();

final class WorkDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkDetails>,
          WorkDetails,
          FutureOr<WorkDetails>
        >
    with $FutureModifier<WorkDetails>, $FutureProvider<WorkDetails> {
  WorkDetailsProvider._({
    required WorkDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workDetailsHash();

  @override
  String toString() {
    return r'workDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkDetails> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkDetails> create(Ref ref) {
    final argument = this.argument as String;
    return workDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workDetailsHash() => r'9c14d88f20c0f9f97d1d8119bc6a6c118c79852f';

final class WorkDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WorkDetails>, String> {
  WorkDetailsFamily._()
    : super(
        retry: null,
        name: r'workDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkDetailsProvider call(String work) =>
      WorkDetailsProvider._(argument: work, from: this);

  @override
  String toString() => r'workDetailsProvider';
}
