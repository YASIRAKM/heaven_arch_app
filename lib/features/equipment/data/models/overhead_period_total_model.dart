import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/data/models/equipment_wire.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';

/// Reads the overhead figure and its range from `DashboardDto`
/// (`GET /reports/dashboard`). The rest of the dashboard belongs to the
/// reports feature and is ignored here.
abstract final class OverheadPeriodTotalModel {
  static OverheadPeriodTotal fromJson(Json json) {
    final meta = json['meta'];
    if (meta is! Json) {
      throw const ServerException('Unexpected response from the server.');
    }
    return OverheadPeriodTotal(
      from: EquipmentWire.dateOnly(meta, 'from'),
      to: EquipmentWire.dateOnly(meta, 'to'),
      amount: EquipmentWire.decimal(json, 'overheadExpenses'),
    );
  }
}
