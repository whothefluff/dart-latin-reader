// Riverpod has no public API for a provider's dependencies
// ignore_for_file: implementation_imports, invalid_use_of_internal_member

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderBase;
import 'package:flutter_riverpod/src/internals.dart'
    show $FutureModifier, $ProviderBaseImpl, ContainerReadElement, ProviderElement;

/// Leaves a failed provider to a manual retry.
///
/// Riverpod's own retries keep a failure out of the log and off the screen for 38 seconds.
Duration? neverRetry(int retryCount, Object error) => null;

extension CacheForExtension on Ref {
  /// Keeps the provider alive for [duration].
  void cacheFor(Duration duration) {
    // Immediately prevent the state from getting destroyed.
    final link = keepAlive();
    // After duration has elapsed, we re-enable automatic disposal.
    final timer = Timer(duration, link.close);
    // When the provider is recomputed (such as with ref.watch),
    // we cancel the pending timer.
    onDispose(timer.cancel);
  }

  //
}

extension RetryFailuresExtension on ProviderContainer {
  /// Reads [provider], retrying any failures in it or its dependencies.
  ///
  /// Reuses retries already in progress.
  Future<T> readRetryingFailures<T>($FutureModifier<T> provider) {
    retryFailures(provider);
    return read(provider.future);
  }

  /// Retries any failures in [provider] or its dependencies.
  ///
  /// Reuses retries already in progress.
  void retryFailures(ProviderBase<Object?> provider) {
    _elementHereOrInAParentContainer(provider)
        .expand((element) => _dependencyTreeOf(element, {}))
        .map((element) => element.origin)
        .whereType<ProviderBase<AsyncValue<Object?>>>()
        .where((dependency) {
          final state = read(dependency);
          return state.hasError && !state.isLoading; // a retry keeps the error while it loads
        })
        .toSet()
        .forEach(invalidate);
  }

  /// Returns the element of [provider], if it has one.
  Iterable<ProviderElement> _elementHereOrInAParentContainer(ProviderBase<Object?> provider) => [
    if (read(provider.exists)) readProviderElement(provider as $ProviderBaseImpl<Object?>),
  ];

  /// [element] and all its dependencies, each included once.
  Set<ProviderElement> _dependencyTreeOf(
    ProviderElement element,
    Set<ProviderElement> visited,
  ) {
    if (visited.add(element)) {
      element.visitAncestors((dependency) => _dependencyTreeOf(dependency, visited));
    }
    return visited;
  }

  //
}
