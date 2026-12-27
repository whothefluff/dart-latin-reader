import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../logger.dart';

/// Logs provider failures at severe level with the provider, error and stack trace.
///
/// Failures are logged even when callers catch them.
final class const ProviderFailureLogger() extends ProviderObserver {
  //
  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) => log.severe(() => '${context.provider} failed', error, stackTrace);
  //
}
