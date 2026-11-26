import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';

/// The quotation writes a screen can start.
enum QuotationMutation { create, update, submit, approve, reject, revise }

/// Progress of the latest quotation write: in flight ([running]), failed
/// ([failure], with the [attempted] write) or confirmed by the server
/// ([completed] with the saved [result]).
@immutable
final class QuotationMutationState {
  const QuotationMutationState({
    this.running,
    this.attempted,
    this.failure,
    this.completed,
    this.result,
  });

  final QuotationMutation? running;
  final QuotationMutation? attempted;
  final Failure? failure;
  final QuotationMutation? completed;
  final Quotation? result;

  bool get isRunning => running != null;

  /// The failure of [mutation], if that was the last write and it failed.
  Failure? failureOf(QuotationMutation mutation) =>
      attempted == mutation ? failure : null;

  @override
  bool operator ==(Object other) =>
      other is QuotationMutationState &&
      other.running == running &&
      other.attempted == attempted &&
      other.failure == failure &&
      other.completed == completed &&
      other.result == result;

  @override
  int get hashCode =>
      Object.hash(running, attempted, failure, completed, result);
}
