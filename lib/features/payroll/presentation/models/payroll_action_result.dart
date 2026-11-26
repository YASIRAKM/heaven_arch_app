import 'package:flutter/foundation.dart';

/// Which payroll write the server confirmed.
enum PayrollActionKind {
  /// Generate created or topped up a Draft run.
  generated,

  /// Generate found the week already Approved; .NET returns it unchanged.
  generateFoundApproved,

  /// Generate found the week already Paid; .NET returns it unchanged.
  generateFoundPaid,

  /// Generate returned a run in a status this app does not recognise as a
  /// draft, so it cannot claim a draft was generated.
  generateFoundNotDraft,
  approved,
  markedPaid,
  paymentCancelled,
  deductionCreated,
  deductionUpdated,
  deductionDeleted,
}

/// A confirmed payroll write, so a dialog can close and the page can say
/// what happened or navigate to the run.
@immutable
final class PayrollActionResult {
  const PayrollActionResult(this.kind, {this.runId});

  final PayrollActionKind kind;

  /// The run the write touched, when there is one.
  final String? runId;

  @override
  bool operator ==(Object other) =>
      other is PayrollActionResult &&
      other.kind == kind &&
      other.runId == runId;

  @override
  int get hashCode => Object.hash(kind, runId);
}
