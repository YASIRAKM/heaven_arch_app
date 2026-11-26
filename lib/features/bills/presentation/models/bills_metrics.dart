import 'package:flutter/foundation.dart';

/// Server counts for the Bills review header. Money totals from the
/// prototype ("Net bills this month", "Vendor payable") are not shown: the
/// API has no aggregate endpoint and summing every page is not allowed.
@immutable
final class BillsMetrics {
  const BillsMetrics({
    required this.drafts,
    required this.reviewed,
    required this.postedThisMonth,
    this.nextDraftId,
  });

  /// Draft bills: waiting for review.
  final int drafts;

  /// Reviewed bills, not yet posted.
  final int reviewed;
  final int postedThisMonth;

  /// The first draft in the server's list order (newest bill date first),
  /// opened by "Review next bill". Null when there is none.
  final String? nextDraftId;

  @override
  bool operator ==(Object other) =>
      other is BillsMetrics &&
      other.drafts == drafts &&
      other.reviewed == reviewed &&
      other.postedThisMonth == postedThisMonth &&
      other.nextDraftId == nextDraftId;

  @override
  int get hashCode =>
      Object.hash(drafts, reviewed, postedThisMonth, nextDraftId);
}
