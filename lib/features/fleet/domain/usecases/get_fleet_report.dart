import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Loads fleet period totals (`GET /reports/vehicles`).
final class GetFleetReport implements UseCase<FleetReport, FleetPeriod> {
  const GetFleetReport(this._repository);

  final FleetReader _repository;

  @override
  FutureEither<FleetReport> call(FleetPeriod params) =>
      _repository.getFleetReport(params);
}
