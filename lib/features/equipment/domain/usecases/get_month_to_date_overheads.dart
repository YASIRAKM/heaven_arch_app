import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';

/// Loads month-to-date overhead spend (`GET /reports/dashboard`,
/// `overheadExpenses`). The figure is the server's; nothing is summed here.
final class GetMonthToDateOverheads
    implements UseCase<OverheadPeriodTotal, NoParams> {
  const GetMonthToDateOverheads(this._repository);

  final EquipmentReader _repository;

  @override
  FutureEither<OverheadPeriodTotal> call(NoParams params) =>
      _repository.getMonthToDateOverheads();
}
