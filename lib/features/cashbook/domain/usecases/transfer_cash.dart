import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/cashbook_rules.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

/// Input for [TransferCash]. [key] is created once per intent.
@immutable
final class TransferCashParams {
  const TransferCashParams({required this.draft, required this.key});

  final CashTransferDraft draft;
  final IdempotencyKey key;

  @override
  bool operator ==(Object other) =>
      other is TransferCashParams && other.draft == draft && other.key == key;

  @override
  int get hashCode => Object.hash(draft, key);
}

/// `POST /cashbook/transfers` (Owner, Admin; idempotent): posts one outflow
/// and one inflow sharing a source id, excluded from profit and loss.
final class TransferCash
    implements UseCase<List<CashbookEntry>, TransferCashParams> {
  const TransferCash(this._repository);

  final CashbookRepository _repository;

  @override
  FutureEither<List<CashbookEntry>> call(TransferCashParams params) async {
    final invalid = CashbookRules.transfer(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.transfer(draft: params.draft, key: params.key);
  }
}
