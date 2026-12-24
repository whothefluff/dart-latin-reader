// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lewis_and_short_basic_info_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(lnsBasicInfo)
final lnsBasicInfoProvider = LnsBasicInfoFamily._();

final class LnsBasicInfoProvider
    extends
        $FunctionalProvider<
          AsyncValue<LnsBasicInfoByRef>,
          LnsBasicInfoByRef,
          FutureOr<LnsBasicInfoByRef>
        >
    with
        $FutureModifier<LnsBasicInfoByRef>,
        $FutureProvider<LnsBasicInfoByRef> {
  LnsBasicInfoProvider._({
    required LnsBasicInfoFamily super.from,
    required DictionaryRefs super.argument,
  }) : super(
         retry: null,
         name: r'lnsBasicInfoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$lnsBasicInfoHash();

  @override
  String toString() {
    return r'lnsBasicInfoProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<LnsBasicInfoByRef> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LnsBasicInfoByRef> create(Ref ref) {
    final argument = this.argument as DictionaryRefs;
    return lnsBasicInfo(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LnsBasicInfoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$lnsBasicInfoHash() => r'485ff88d1ef06f18704b7c130f2316fd7f6824e2';

final class LnsBasicInfoFamily extends $Family
    with
        $FunctionalFamilyOverride<FutureOr<LnsBasicInfoByRef>, DictionaryRefs> {
  LnsBasicInfoFamily._()
    : super(
        retry: null,
        name: r'lnsBasicInfoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LnsBasicInfoProvider call(DictionaryRefs dictionaryRefs) =>
      LnsBasicInfoProvider._(argument: dictionaryRefs, from: this);

  @override
  String toString() => r'lnsBasicInfoProvider';
}
