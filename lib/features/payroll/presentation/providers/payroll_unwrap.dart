import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// The value of [result], or its [Failure] thrown so an `AsyncNotifier`
/// reports it as `AsyncError`. `Failure` is not an `Exception`, so it goes
/// through `Error.throwWithStackTrace` (the `only_throw_errors` lint rejects a
/// plain `throw` of it).
T unwrapPayrollResult<T>(Either<Failure, T> result) => result.fold(
  (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
  (value) => value,
);
