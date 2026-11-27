import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_controllers.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'equipment_form_options_controller.g.dart';

/// Choices for the equipment and overhead forms.
@immutable
final class EquipmentFormOptions {
  const EquipmentFormOptions({
    required this.projects,
    required this.vehicles,
    required this.vendors,
    required this.cashAccounts,
  });

  final List<EquipmentLookupOption> projects;
  final List<EquipmentLookupOption> vehicles;
  final List<EquipmentLookupOption> vendors;
  final List<EquipmentLookupOption> cashAccounts;
}

/// Loads every form choice. Vehicles and cash accounts are Owner and
/// Administrator reads, so this is loaded only when a manager opens a form.
@Riverpod(retry: noAutoRetry)
class EquipmentFormOptionsController extends _$EquipmentFormOptionsController {
  @override
  Future<EquipmentFormOptions> build() async {
    ref
      ..watch(ledgerRevisionProvider)
      ..watch(dataRevisionProvider(DataTopic.projects));
    const none = NoParams();
    final projects = ref.watch(getEquipmentProjectOptionsProvider).call(none);
    final vehicles = ref.watch(getEquipmentVehicleOptionsProvider).call(none);
    final vendors = ref.watch(getEquipmentVendorOptionsProvider).call(none);
    final accounts = ref
        .watch(getEquipmentCashAccountOptionsProvider)
        .call(none);
    return EquipmentFormOptions(
      projects: await equipmentResult(await projects),
      vehicles: await equipmentResult(await vehicles),
      vendors: await equipmentResult(await vendors),
      cashAccounts: await equipmentResult(await accounts),
    );
  }
}
