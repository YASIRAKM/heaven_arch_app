import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_labels.dart';

/// View-defining equipment filters in the URL query, so a web refresh or a
/// shared link keeps them (`wiring.md`).
abstract final class EquipmentRouteQuery {
  static EquipmentView viewOf(Map<String, String> query) =>
      EquipmentView.fromQuery(query[EquipmentQueryKeys.view]);

  static ExpenseStatusFilter statusFilterOf(Map<String, String> query) =>
      ExpenseStatusFilter.fromQuery(query[EquipmentQueryKeys.status]);

  static Map<String, String> encode({
    EquipmentView view = EquipmentView.equipment,
    ExpenseStatusFilter filter = ExpenseStatusFilter.all,
  }) => {
    if (view != EquipmentView.equipment)
      EquipmentQueryKeys.view: view.queryValue,
    if (filter != ExpenseStatusFilter.all)
      EquipmentQueryKeys.status: filter.queryValue,
  };
}
