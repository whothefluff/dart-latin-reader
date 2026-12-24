// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reader_settings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReaderSettingsNotifier)
final readerSettingsNotifierProvider = ReaderSettingsNotifierProvider._();

final class ReaderSettingsNotifierProvider
    extends $AsyncNotifierProvider<ReaderSettingsNotifier, ReaderSettings> {
  ReaderSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readerSettingsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readerSettingsNotifierHash();

  @$internal
  @override
  ReaderSettingsNotifier create() => ReaderSettingsNotifier();
}

String _$readerSettingsNotifierHash() =>
    r'c7b300a3566c977d742771916c003afb08a5f61e';

abstract class _$ReaderSettingsNotifier extends $AsyncNotifier<ReaderSettings> {
  FutureOr<ReaderSettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ReaderSettings>, ReaderSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ReaderSettings>, ReaderSettings>,
              AsyncValue<ReaderSettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
