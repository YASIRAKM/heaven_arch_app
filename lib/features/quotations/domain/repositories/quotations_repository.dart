import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';

/// Quotations API (`/projects/{id}/quotations`, `/quotations`,
/// `/quotation-templates`) plus the project lookup the module needs.
///
/// Every status change and every total is decided by the server; each write
/// returns the quotation as the server saved it.
abstract interface class QuotationsRepository {
  /// Every version of every quotation of one project, by number then version.
  FutureEither<List<QuotationSummary>> getProjectQuotations(String projectId);

  FutureEither<Quotation> getQuotation(String quotationId);

  FutureEither<List<QuotationTemplate>> getTemplates();

  /// Projects the user may open, for choosing where a quotation belongs.
  FutureEither<Paged<QuotationProject>> searchProjects(PageRequest page);

  /// One project a quotation belongs to, with whether it is closed.
  FutureEither<QuotationProject> getProject(String projectId);

  /// Creates a Draft under [projectId].
  FutureEither<Quotation> createQuotation(
    String projectId,
    QuotationDraft draft,
  );

  /// Replaces a Draft's content. Other statuses are refused by the server.
  FutureEither<Quotation> updateQuotation(
    String quotationId,
    QuotationDraft draft,
  );

  FutureEither<Quotation> submitQuotation(String quotationId);

  /// Approves a Submitted quotation; the server posts one project credit.
  /// Idempotent: [idempotencyKey] is sent as `Idempotency-Key`.
  FutureEither<Quotation> approveQuotation(
    String quotationId, {
    required IdempotencyKey idempotencyKey,
    String? notes,
  });

  FutureEither<Quotation> rejectQuotation(String quotationId, String reason);

  /// Creates a new Draft version from a Submitted, Approved or Rejected one.
  FutureEither<Quotation> reviseQuotation(String quotationId);
}
