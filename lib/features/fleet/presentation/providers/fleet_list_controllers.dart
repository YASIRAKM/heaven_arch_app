import 'dart:async';

import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/async_result.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fleet_list_controllers.g.dart';

/// Search text and page position for the register, per status filter. The
/// status filter itself lives in the URL (`?status=`), so it is the family
/// argument rather than state.
@riverpod
class VehicleListQueryController extends _$VehicleListQueryController {
  static const debounce = Duration(milliseconds: 300);

  Timer? _timer;

  @override
  PageRequest build(VehicleStatus? status) {
    ref.onDispose(() => _timer?.cancel());
    return const PageRequest();
  }

  /// Applies [text] after a short pause, back on the first page.
  void search(String text) {
    _timer?.cancel();
    _timer = Timer(debounce, () {
      if (!ref.mounted) return;
      final trimmed = text.trim();
      if (trimmed == (state.search ?? '')) return;
      state = PageRequest(
        pageSize: state.pageSize,
        search: trimmed.isEmpty ? null : trimmed,
      );
    });
  }

  void goToPage(int page) => state = PageRequest(
    page: page,
    pageSize: state.pageSize,
    search: state.search,
  );

  void clearSearch() {
    _timer?.cancel();
    state = PageRequest(pageSize: state.pageSize);
  }
}

/// The vehicle register page (`GET /vehicles`). Rebuilds when the query
/// changes, keeping the previous rows visible while it reloads.
@Riverpod(retry: noAutoRetry)
class VehicleListController extends _$VehicleListController {
  @override
  Future<Paged<Vehicle>> build(VehicleStatus? status) async {
    ref.watch(ledgerRevisionProvider);
    final page = ref.watch(vehicleListQueryControllerProvider(status));
    final result = await ref
        .watch(getVehiclesProvider)
        .call(VehicleListQuery(page: page, status: status));
    return fleetResult(result);
  }
}

/// Count of active vehicles for the register's first metric.
@Riverpod(retry: noAutoRetry)
class ActiveVehicleCountController extends _$ActiveVehicleCountController {
  @override
  Future<int> build() async {
    ref.watch(ledgerRevisionProvider);
    final result = await ref
        .watch(getVehiclesProvider)
        .call(
          const VehicleListQuery(
            page: PageRequest(pageSize: 1),
            status: VehicleStatus.active,
          ),
        );
    return fleetResult(result.map((page) => page.totalCount));
  }
}

/// Fleet income, costs and margin for a period (`GET /reports/vehicles`).
@Riverpod(retry: noAutoRetry)
class FleetReportController extends _$FleetReportController {
  @override
  Future<FleetReport> build(FleetPeriod period) async {
    ref.watch(ledgerRevisionProvider);
    final result = await ref.watch(getFleetReportProvider).call(period);
    return fleetResult(result);
  }
}
