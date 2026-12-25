import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../logger.dart';

/// Logs each provider's creation, changes of state and disposal at fine level, without values.
final class ProviderLifecycleLogger extends ProviderObserver {
  const ProviderLifecycleLogger();

  @override
  void didAddProvider(
    ProviderObserverContext context,
    Object? value,
  ) => log.fine(() => '${context.provider}: created, ${_nameOfState(value)}');

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) => log.fine(() => '${context.provider}: ${_nameOfState(newValue)}');

  @override
  void didUnmountProvider(
    ProviderObserverContext context,
  ) => log.fine(() => '${context.provider}: disposed');

  static String _nameOfState(Object? state) => switch (state) {
    AsyncValue(isLoading: true) => 'loading',
    AsyncError() => 'error',
    _ => 'data',
  };
  //
}
