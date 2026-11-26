import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// Returns the value, or rethrows the [Failure] so it lands in `AsyncError`
/// where the shared failure mapping renders it.
T valueOrThrow<T>(Either<Failure, T> result) => result.getOrElse(
  (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
);
