import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';

/// One cashbook movement as the daybook shows it (API `CashbookEntryDto`).
@immutable
final class CashEntryViewData {
  const CashEntryViewData({
    required this.id,
    required this.date,
    required this.accountName,
    required this.direction,
    required this.amount,
    required this.description,
    required this.sourceLabel,
    required this.isReconciled,
    this.projectId,
    this.isReversed = false,
    this.isReversal = false,
  });

  final String id;

  /// Date-only (`DateTime.utc(y, m, d)`).
  final DateTime date;
  final String accountName;
  final CashDirectionView direction;

  /// Always positive; [direction] says which way it moved.
  final Decimal amount;
  final String description;

  /// Readable source, such as "Vendor payment" or "Manual entry".
  final String sourceLabel;
  final bool isReconciled;

  /// Set when the movement is linked to a project.
  final String? projectId;

  /// A later entry reverses this one.
  final bool isReversed;

  /// This entry reverses an earlier one.
  final bool isReversal;
}
