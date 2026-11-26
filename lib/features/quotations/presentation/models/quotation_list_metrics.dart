import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';

/// Summary figures of one project's quotations (`modules.ts` metrics),
/// counted from the server's list. [approvedTotal] adds the grand totals of
/// versions in Approved status, which are the ones in force: the server
/// marks an earlier approved version Superseded when a revision is approved.
@immutable
final class QuotationListMetrics {
  const QuotationListMetrics({
    required this.awaitingReview,
    required this.drafts,
    required this.approvedTotal,
  });

  factory QuotationListMetrics.from(List<QuotationSummary> rows) {
    var submitted = 0;
    var drafts = 0;
    var approved = Decimal.zero;
    for (final row in rows) {
      switch (row.status) {
        case QuotationStatus.submitted:
          submitted++;
        case QuotationStatus.draft:
          drafts++;
        case QuotationStatus.approved:
          approved += row.grandTotal;
        case QuotationStatus.rejected ||
            QuotationStatus.superseded ||
            QuotationStatus.closed ||
            QuotationStatus.unknown:
          break;
      }
    }
    return QuotationListMetrics(
      awaitingReview: submitted,
      drafts: drafts,
      approvedTotal: approved,
    );
  }

  final int awaitingReview;
  final int drafts;
  final Decimal approvedTotal;

  @override
  bool operator ==(Object other) =>
      other is QuotationListMetrics &&
      other.awaitingReview == awaitingReview &&
      other.drafts == drafts &&
      other.approvedTotal == approvedTotal;

  @override
  int get hashCode => Object.hash(awaitingReview, drafts, approvedTotal);
}
