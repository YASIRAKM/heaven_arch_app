import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';

/// View-defining fleet filters in the URL query, so a web refresh or a
/// shared link keeps them (`wiring.md`).
abstract final class FleetRouteQuery {
  static FleetPeriod period(Map<String, String> query) => FleetPeriod(
    from: _date(query[FleetQueryKeys.from]),
    to: _date(query[FleetQueryKeys.to]),
  );

  static VehicleStatusFilter statusFilter(Map<String, String> query) =>
      VehicleStatusFilter.fromQuery(query[FleetQueryKeys.status]);

  static Map<String, String> encode({
    VehicleStatusFilter filter = VehicleStatusFilter.all,
    FleetPeriod period = const FleetPeriod(),
  }) {
    final periodFrom = period.from;
    final periodTo = period.to;
    return {
      if (filter != VehicleStatusFilter.all)
        FleetQueryKeys.status: filter.queryValue,
      if (periodFrom != null) FleetQueryKeys.from: DateOnly.format(periodFrom),
      if (periodTo != null) FleetQueryKeys.to: DateOnly.format(periodTo),
    };
  }

  static DateTime? _date(String? value) {
    if (value == null) return null;
    try {
      return DateOnly.parse(value);
    } on FormatException {
      return null;
    }
  }
}
