import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/cashbook_rules.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

/// `GET /cashbook?from&to&accountId` (Owner, Admin): the period totals,
/// per-account figures and chronological entries. Not paged by the API.
final class GetCashbook implements UseCase<Cashbook, CashbookPeriod> {
  const GetCashbook(this._repository);

  final CashbookRepository _repository;

  @override
  FutureEither<Cashbook> call(CashbookPeriod params) async {
    final invalid = CashbookRules.period(params);
    if (invalid != null) return Left(invalid);
    return _repository.getCashbook(params);
  }
}
