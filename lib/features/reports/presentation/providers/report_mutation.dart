import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/error/failures.dart';

/// Progress of one write (create an export, create a share): idle, in flight,
/// confirmed by the server, or failed. Success is set only after the server
/// confirms.
@immutable
sealed class ReportMutation<T> {
  const ReportMutation();

  bool get isRunning => this is ReportMutationRunning<T>;

  /// The last failure, for the form or confirmation to show.
  Failure? get failure => switch (this) {
    ReportMutationFailed<T>(:final failure) => failure,
    _ => null,
  };
}

final class ReportMutationIdle<T> extends ReportMutation<T> {
  const ReportMutationIdle();

  @override
  bool operator ==(Object other) => other is ReportMutationIdle<T>;

  @override
  int get hashCode => (ReportMutationIdle<T>).hashCode;
}

final class ReportMutationRunning<T> extends ReportMutation<T> {
  const ReportMutationRunning();

  @override
  bool operator ==(Object other) => other is ReportMutationRunning<T>;

  @override
  int get hashCode => (ReportMutationRunning<T>).hashCode;
}

final class ReportMutationDone<T> extends ReportMutation<T> {
  const ReportMutationDone(this.value);

  final T value;

  @override
  bool operator ==(Object other) =>
      other is ReportMutationDone<T> && other.value == value;

  @override
  int get hashCode => Object.hash(ReportMutationDone<T>, value);
}

final class ReportMutationFailed<T> extends ReportMutation<T> {
  const ReportMutationFailed(this.failure);

  @override
  final Failure failure;

  @override
  bool operator ==(Object other) =>
      other is ReportMutationFailed<T> && other.failure == failure;

  @override
  int get hashCode => Object.hash(ReportMutationFailed<T>, failure);
}
