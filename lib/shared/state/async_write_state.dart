import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// The failure a write controller reports, for the form's error display.
Failure? failureOf(AsyncValue<Object?> state) =>
    state is AsyncError<Object?> && state.error is Failure
    ? state.error as Failure
    : null;

/// The value a write controller confirmed in this transition: the request
/// was in flight and the server answered with a record.
T? confirmedValue<T>(AsyncValue<T?>? previous, AsyncValue<T?> next) {
  if (previous == null || !previous.isLoading) return null;
  return next is AsyncData<T?> ? next.value : null;
}
