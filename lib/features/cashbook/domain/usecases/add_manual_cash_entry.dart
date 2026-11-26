import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/cashbook_rules.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

/// Input for [AddManualCashEntry]. [key] is created once per intent.
@immutable
final class AddManualCashEntryParams {
  const AddManualCashEntryParams({required this.draft, required this.key});

  final ManualCashEntryDraft draft;
  final IdempotencyKey key;

  @override
  bool operator ==(Object other) =>
      other is AddManualCashEntryParams &&
      other.draft == draft &&
      other.key == key;

  @override
  int get hashCode => Object.hash(draft, key);
}

/// `POST /cashbook/entries` (Owner, Admin; idempotent). An inactive or
/// missing account answers `NOT_FOUND`; a closed linked project answers
/// `PROJECT_CLOSED`.
final class AddManualCashEntry
    implements UseCase<CashbookEntry, AddManualCashEntryParams> {
  const AddManualCashEntry(this._repository);

  final CashbookRepository _repository;

  @override
  FutureEither<CashbookEntry> call(AddManualCashEntryParams params) async {
    final invalid = CashbookRules.manualEntry(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.addManualEntry(draft: params.draft, key: params.key);
  }
}
