import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Rejects a Submitted quotation with a reason. No ledger effect.
final class RejectQuotation
    implements UseCase<Quotation, RejectQuotationParams> {
  const RejectQuotation(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Quotation> call(RejectQuotationParams params) =>
      _repository.rejectQuotation(params.quotationId, params.reason);
}

@immutable
final class RejectQuotationParams {
  const RejectQuotationParams({
    required this.quotationId,
    required this.reason,
  });

  final String quotationId;
  final String reason;

  @override
  bool operator ==(Object other) =>
      other is RejectQuotationParams &&
      other.quotationId == quotationId &&
      other.reason == reason;

  @override
  int get hashCode => Object.hash(quotationId, reason);
}
