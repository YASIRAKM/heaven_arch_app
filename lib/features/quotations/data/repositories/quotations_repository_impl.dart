import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/data/datasources/quotations_remote_data_source.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_request_model.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

final class QuotationsRepositoryImpl implements QuotationsRepository {
  const QuotationsRepositoryImpl(this._remote);

  final QuotationsRemoteDataSource _remote;

  @override
  FutureEither<List<QuotationSummary>> getProjectQuotations(
    String projectId,
  ) => guard(() async {
    final models = await _remote.getProjectQuotations(projectId);
    return [for (final model in models) model.toEntity()];
  });

  @override
  FutureEither<Quotation> getQuotation(String quotationId) =>
      guard(() async => (await _remote.getQuotation(quotationId)).toEntity());

  @override
  FutureEither<List<QuotationTemplate>> getTemplates() => guard(() async {
    final models = await _remote.getTemplates();
    return [for (final model in models) model.toEntity()];
  });

  @override
  FutureEither<Paged<QuotationProject>> searchProjects(PageRequest page) =>
      guard(() async {
        final models = await _remote.searchProjects(page);
        return models.map((model) => model.toEntity());
      });

  @override
  FutureEither<QuotationProject> getProject(String projectId) =>
      guard(() async => (await _remote.getProject(projectId)).toEntity());

  @override
  FutureEither<Quotation> createQuotation(
    String projectId,
    QuotationDraft draft,
  ) => guard(
    () async => (await _remote.createQuotation(
      projectId,
      QuotationRequestModel.fromDraft(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Quotation> updateQuotation(
    String quotationId,
    QuotationDraft draft,
  ) => guard(
    () async => (await _remote.updateQuotation(
      quotationId,
      QuotationRequestModel.fromDraft(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Quotation> submitQuotation(String quotationId) => guard(
    () async => (await _remote.submitQuotation(quotationId)).toEntity(),
  );

  @override
  FutureEither<Quotation> approveQuotation(
    String quotationId, {
    required IdempotencyKey idempotencyKey,
    String? notes,
  }) => guard(
    () async => (await _remote.approveQuotation(
      quotationId,
      idempotencyKey: idempotencyKey,
      notes: notes,
    )).toEntity(),
  );

  @override
  FutureEither<Quotation> rejectQuotation(String quotationId, String reason) =>
      guard(
        () async =>
            (await _remote.rejectQuotation(quotationId, reason)).toEntity(),
      );

  @override
  FutureEither<Quotation> reviseQuotation(String quotationId) => guard(
    () async => (await _remote.reviseQuotation(quotationId)).toEntity(),
  );
}
