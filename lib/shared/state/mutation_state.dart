import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// Progress of one write, as controllers report it to pages: idle, running,
/// failed (with the server's [failure]) or done (with the server's [result]).
/// Success is only ever the server's confirmed response.
@immutable
final class MutationState<T> {
  const MutationState({this.isRunning = false, this.failure, this.result});

  const MutationState.idle() : this();

  final bool isRunning;
  final Failure? failure;
  final T? result;

  MutationState<T> running() => MutationState<T>(isRunning: true);

  @override
  bool operator ==(Object other) =>
      other is MutationState<T> &&
      other.isRunning == isRunning &&
      other.failure == failure &&
      other.result == result;

  @override
  int get hashCode => Object.hash(isRunning, failure, result);
}

/// Turns a use case result into a future, so `AsyncValue` carries the
/// [Failure] itself as its error.
Future<T> resultToFuture<T>(Either<Failure, T> result) =>
    result.fold(Future<T>.error, Future<T>.value);
