import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Approves a Submitted quotation. The server posts exactly one project
/// credit and supersedes the previously approved version.
final class ApproveQuotation
    implements UseCase<Quotation, ApproveQuotationParams> {
  const ApproveQuotation(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Quotation> call(ApproveQuotationParams params) =>
      _repository.approveQuotation(
        params.quotationId,
        idempotencyKey: params.idempotencyKey,
        notes: params.notes,
      );
}

/// One approval intent. Reuse [idempotencyKey] when retrying the same notes.
@immutable
final class ApproveQuotationParams {
  const ApproveQuotationParams({
    required this.quotationId,
    required this.idempotencyKey,
    this.notes,
  });

  final String quotationId;
  final IdempotencyKey idempotencyKey;
  final String? notes;

  @override
  bool operator ==(Object other) =>
      other is ApproveQuotationParams &&
      other.quotationId == quotationId &&
      other.idempotencyKey == idempotencyKey &&
      other.notes == notes;

  @override
  int get hashCode => Object.hash(quotationId, idempotencyKey, notes);
}
