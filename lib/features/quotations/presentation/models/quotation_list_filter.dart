import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';

/// Status filters of the quotations list (`modules.ts` `filters`). "All"
/// also shows superseded and closed versions.
enum QuotationListFilter {
  all('All quotations'),
  draft('Draft'),
  submitted('Submitted'),
  approved('Approved'),
  rejected('Rejected')
  ;

  const QuotationListFilter(this.label);

  final String label;

  /// Reads the `status` URL query value; anything else is [all].
  static QuotationListFilter fromQuery(String? value) => values.firstWhere(
    (f) => f.name == value,
    orElse: () => QuotationListFilter.all,
  );

  bool matches(QuotationStatus status) => switch (this) {
    QuotationListFilter.all => true,
    QuotationListFilter.draft => status == QuotationStatus.draft,
    QuotationListFilter.submitted => status == QuotationStatus.submitted,
    QuotationListFilter.approved => status == QuotationStatus.approved,
    QuotationListFilter.rejected => status == QuotationStatus.rejected,
  };
}

/// The rows a list shows for [filter] and free-text [search] (number or
/// title, case-insensitive). The project list is unpaged, so this runs here.
List<QuotationSummary> filterQuotations(
  List<QuotationSummary> rows, {
  required QuotationListFilter filter,
  String search = '',
}) {
  final terms = search.trim().toLowerCase();
  return [
    for (final row in rows)
      if (filter.matches(row.status) &&
          (terms.isEmpty ||
              row.quotationNumber.toLowerCase().contains(terms) ||
              row.title.toLowerCase().contains(terms)))
        row,
  ];
}
