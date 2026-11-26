import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// Standard asynchronous result type for repositories and use cases.
typedef FutureEither<T> = Future<Either<Failure, T>>;

/// Standard stream result type for repositories and use cases.
typedef StreamEither<T> = Stream<Either<Failure, T>>;

/// Shorthand for decoded JSON objects.
typedef Json = Map<String, dynamic>;
