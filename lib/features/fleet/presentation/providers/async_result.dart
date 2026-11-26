import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// Turns a use case result into a future for an `AsyncNotifier.build`: a
/// failure becomes the error of the `AsyncValue`, and stays a [Failure] so
/// the shared failure mapper can show it.
Future<T> fleetResult<T>(Either<Failure, T> result) => result.fold(
  (failure) => Future<T>.error(failure, StackTrace.current),
  Future<T>.value,
);
