import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// Turns a use case result into a future for an `AsyncNotifier.build`: the
/// [Failure] becomes the provider's error, so pages can map it with
/// `failureMessage`.
Future<T> futureOf<T>(Either<Failure, T> result) =>
    result.fold(Future<T>.error, Future<T>.value);
