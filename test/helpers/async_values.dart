import 'package:flutter_riverpod/flutter_riverpod.dart';

// Riverpod builds "reloading with previous data" states itself and offers no
// public constructor, so tests reach for the same internal call.

/// A refresh in progress with [previous] still on screen.
AsyncValue<T> refreshingValue<T>(T previous) =>
    // ignore: invalid_use_of_internal_member, no public API builds this state.
    AsyncLoading<T>().copyWithPrevious(AsyncData<T>(previous));

/// A failed refresh with [previous] still on screen.
AsyncValue<T> failedRefreshValue<T>(T previous, Object error) {
  final failed = AsyncError<T>(error, StackTrace.empty);
  // ignore: invalid_use_of_internal_member, no public API builds this state.
  return failed.copyWithPrevious(AsyncData<T>(previous));
}
