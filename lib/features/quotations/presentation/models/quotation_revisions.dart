import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';

/// Every version of the quotation numbered [quotationNumber], oldest first.
/// Versions share their number (`QuotationService.ReviseAsync`).
List<QuotationSummary> revisionsOf(
  List<QuotationSummary> projectQuotations,
  String quotationNumber,
) {
  final versions = [
    for (final row in projectQuotations)
      if (row.quotationNumber == quotationNumber) row,
  ]..sort((a, b) => a.version.compareTo(b.version));
  return versions;
}

/// What revising does to the source version, by its status
/// (`QuotationService.ReviseAsync`): a Submitted or Rejected source becomes
/// Superseded; an Approved source stays in force until a revision is
/// approved (`ApproveAsync` supersedes it then).
String reviseConfirmMessage(QuotationStatus sourceStatus) {
  const creates = 'Creates a new draft revision with the same phases.';
  return switch (sourceStatus) {
    QuotationStatus.submitted =>
      '$creates This submitted version is withdrawn: it becomes Superseded '
          'and can no longer be approved or rejected.',
    QuotationStatus.rejected =>
      '$creates This rejected version becomes Superseded.',
    QuotationStatus.approved =>
      '$creates This approved version stays in force, and keeps its project '
          'credit, until the new revision is approved.',
    _ => creates,
  };
}
