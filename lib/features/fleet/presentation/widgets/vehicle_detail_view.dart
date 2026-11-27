import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/vehicle_ledger_sections.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Vehicle detail (UX 4.6 "vehicle detail → period/category totals"): the
/// master record, the period's income, costs and margin, expenses by
/// category, and every entry with its correction and void actions.
class VehicleDetailView extends StatelessWidget {
  const VehicleDetailView({
    required this.vehicle,
    required this.ledger,
    required this.onBack,
    required this.onRetry,
    required this.onRetryLedger,
    required this.onChangePeriod,
    required this.onOpenProject,
    this.projectNames = const AsyncData({}),
    this.onRetryProjectNames,
    this.onOpenAttachment,
    this.returnContext,
    this.onReturn,
    this.onEditVehicle,
    this.onRecordEntry,
    this.onCorrectEntry,
    this.onVoidEntry,
    super.key,
  });

  final AsyncValue<Vehicle> vehicle;
  final AsyncValue<VehicleLedger> ledger;

  /// Names for allocated entries; a failure shows a notice in the entries
  /// card instead of a silent "Linked project".
  final AsyncValue<Map<String, String>> projectNames;
  final VoidCallback? onRetryProjectNames;
  final ValueChanged<String>? onOpenAttachment;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;
  final VoidCallback onBack;
  final VoidCallback onRetry;
  final VoidCallback onRetryLedger;
  final VoidCallback onChangePeriod;
  final ValueChanged<String> onOpenProject;

  /// Null when the role cannot change fleet records.
  final VoidCallback? onEditVehicle;
  final VoidCallback? onRecordEntry;
  final ValueChanged<VehicleTransaction>? onCorrectEntry;
  final ValueChanged<VehicleTransaction>? onVoidEntry;

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<Vehicle>(
      record: vehicle,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to fleet',
      builder: (context, vehicle, status) => RecordDetailLayout(
        eyebrow: 'Operations · Fleet & vehicles',
        title: vehicle.name,
        subtitle: vehicle.registrationNumber,
        status: StatusBadge(
          label: vehicle.status.label,
          tone: vehicle.status.tone,
        ),
        isRefreshing: status.isRefreshing,
        refreshError: status.error == null
            ? null
            : asyncErrorMessage(status.error),
        returnContext: returnContext,
        onReturn: onReturn,
        actions: [
          if (onEditVehicle case final edit?)
            ModuleAction(
              label: 'Edit vehicle',
              icon: LucideIcons.pencil,
              onPressed: edit,
            ),
          if (onRecordEntry case final record?)
            ModuleAction(
              label: 'Record trip / cost',
              icon: LucideIcons.plus,
              emphasis: ModuleActionEmphasis.primary,
              onPressed: record,
            ),
        ],
        sections: [
          SurfaceCard(
            title: 'Vehicle details',
            child: DetailFieldList(
              layout: DetailFieldLayout.grid,
              fields: [
                DetailField(label: 'Type', value: vehicle.vehicleType),
                DetailField(label: 'Make / model', value: vehicle.model),
                DetailField(
                  label: 'Ownership',
                  value: vehicle.ownership.label,
                ),
                DetailField(
                  label: 'Driver / operator',
                  value: vehicle.operatorName,
                ),
                DetailField(label: 'Notes', value: vehicle.notes),
              ],
            ),
          ),
          VehiclePeriodSummaryCard(
            ledger: ledger,
            onRetry: onRetryLedger,
            onChangePeriod: onChangePeriod,
          ),
          VehicleEntriesCard(
            ledger: ledger,
            projectNames: projectNames,
            onRetryProjectNames: onRetryProjectNames,
            onOpenProject: onOpenProject,
            onOpenAttachment: onOpenAttachment,
            onCorrect: onCorrectEntry,
            onVoid: onVoidEntry,
          ),
        ],
      ),
    );
  }
}
