import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_form_options_controller.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_mutation_controllers.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/vehicle_form.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/vehicle_transaction_form.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens the add or edit vehicle form.
Future<void> showVehicleEditor(BuildContext context, {Vehicle? existing}) =>
    showRecordFormDialog<void>(
      context: context,
      builder: (_) => VehicleEditorDialog(existing: existing),
    );

/// Opens the record or correct entry form. [vehicle] locks the vehicle when
/// opened from its detail page; [existing] makes it a correction.
Future<void> showVehicleTransactionEditor(
  BuildContext context, {
  Vehicle? vehicle,
  VehicleTransaction? existing,
}) => showRecordFormDialog<void>(
  context: context,
  builder: (_) =>
      VehicleTransactionEditorDialog(vehicle: vehicle, existing: existing),
);

/// Opens the void confirmation, which asks for the audited reason.
Future<void> showVoidVehicleTransaction(
  BuildContext context, {
  required VehicleTransaction entry,
}) => showRecordFormDialog<void>(
  context: context,
  builder: (_) => VoidVehicleTransactionDialog(entry: entry),
);

/// Asks for a period; returns null when cancelled.
Future<FleetPeriod?> pickFleetPeriod(
  BuildContext context,
  FleetPeriod current,
) async {
  final from = current.from;
  final to = current.to;
  final range = await showDateRangePicker(
    context: context,
    firstDate: DateTime(2000),
    lastDate: DateTime(2100, 12, 31),
    initialDateRange: from != null && to != null
        ? DateTimeRange(
            start: DateTime(from.year, from.month, from.day),
            end: DateTime(to.year, to.month, to.day),
          )
        : null,
    helpText: 'Choose period',
  );
  if (range == null) return null;
  return FleetPeriod(
    from: DateOnly.from(range.start),
    to: DateOnly.from(range.end),
  );
}

void _closeWith(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  Navigator.of(context).pop();
  messenger?.showSnackBar(SnackBar(content: Text(message)));
}

class VehicleEditorDialog extends ConsumerWidget {
  const VehicleEditorDialog({this.existing, super.key});

  final Vehicle? existing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehicleEditorControllerProvider);
    ref.listen(vehicleEditorControllerProvider, (previous, next) {
      if ((previous?.isLoading ?? false) && next.value != null) {
        _closeWith(context, 'Vehicle saved.');
      }
    });
    final existing = this.existing;
    return RecordFormDialog(
      title: existing == null ? 'Add vehicle' : 'Edit vehicle',
      subtitle: existing?.registrationNumber,
      fields: VehicleForm.fields,
      initialValues: VehicleForm.initialValues(existing),
      submitLabel: 'Save vehicle',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: state.error is Failure ? state.error! as Failure : null,
      onSubmit: (submission) => unawaited(
        ref
            .read(vehicleEditorControllerProvider.notifier)
            .save(
              vehicleId: existing?.id,
              draft: VehicleForm.toDraft(submission.values, existing: existing),
            ),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}

class VehicleTransactionEditorDialog extends ConsumerWidget {
  const VehicleTransactionEditorDialog({
    this.vehicle,
    this.existing,
    super.key,
  });

  final Vehicle? vehicle;
  final VehicleTransaction? existing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = ref.watch(fleetFormOptionsControllerProvider);
    final loaded = options.value;
    if (loaded == null) {
      return Dialog(
        child: SizedBox(
          height: 240,
          child: options.hasError
              ? ErrorState(
                  title: 'Could not open the form',
                  message: asyncErrorMessage(options.error),
                  retryLabel: 'Close',
                  onRetry: () => Navigator.of(context).pop(),
                )
              : const LoadingState(message: 'Loading form'),
        ),
      );
    }
    return _TransactionForm(
      form: VehicleTransactionForm(
        vehicles: loaded.vehicles,
        projects: loaded.projects,
        cashAccounts: loaded.cashAccounts,
        lockedVehicleId: vehicle?.id ?? existing?.vehicleId,
        lockedVehicleLabel: vehicle?.name ?? 'This vehicle',
        existing: existing,
      ),
      existing: existing,
    );
  }
}

class _TransactionForm extends ConsumerWidget {
  const _TransactionForm({required this.form, required this.existing});

  final VehicleTransactionForm form;
  final VehicleTransaction? existing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehicleTransactionEditorControllerProvider);
    ref.listen(vehicleTransactionEditorControllerProvider, (previous, next) {
      if ((previous?.isLoading ?? false) && next.value != null) {
        _closeWith(context, 'Entry saved.');
      }
    });
    final existing = this.existing;
    final controller = ref.read(
      vehicleTransactionEditorControllerProvider.notifier,
    );
    return RecordFormDialog(
      title: existing == null ? 'Record trip / cost' : 'Correct entry',
      note: existing == null
          ? 'Income is a cashbook inflow. A cost is a cashbook outflow and, '
                'when allocated, also debits the project.'
          : 'The earlier postings are reversed and the corrected values '
                'posted. The original stays in the audit history.',
      fields: form.fields,
      initialValues: form.initialValues(
        existing: existing,
        today: DateOnly.from(DateTime.now()),
      ),
      submitLabel: existing == null ? 'Save entry' : 'Save correction',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: state.error is Failure ? state.error! as Failure : null,
      onSubmit: (submission) {
        final vehicleId = form.vehicleIdOf(submission.values);
        if (vehicleId == null) return;
        final draft = form.toDraft(submission.values);
        if (existing == null) {
          unawaited(
            controller.record(
              vehicleId: vehicleId,
              draft: draft,
              idempotencyKey: submission.idempotencyKey,
            ),
          );
        } else {
          unawaited(
            controller.correct(
              vehicleId: vehicleId,
              transactionId: existing.id,
              draft: draft,
            ),
          );
        }
      },
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}

class VoidVehicleTransactionDialog extends ConsumerWidget {
  const VoidVehicleTransactionDialog({required this.entry, super.key});

  final VehicleTransaction entry;

  static const reason = TextAreaFieldSpec(
    key: 'reason',
    label: 'Reason',
    required: true,
    maxLength: 500,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(voidVehicleTransactionControllerProvider);
    ref.listen(voidVehicleTransactionControllerProvider, (previous, next) {
      if ((previous?.isLoading ?? false) && (next.value ?? false)) {
        _closeWith(context, 'Entry voided.');
      }
    });
    return RecordFormDialog(
      title: 'Void entry',
      subtitle:
          '${entry.category.label} · ${formatDate(entry.transactionDate)} · '
          '${formatMoney(entry.amount)}',
      note:
          "Voiding reverses this entry's cashbook posting and any project "
          'debit. The entry stays in the history marked Voided.',
      fields: const [reason],
      submitLabel: 'Void entry',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: state.error is Failure ? state.error! as Failure : null,
      onSubmit: (submission) => unawaited(
        ref
            .read(voidVehicleTransactionControllerProvider.notifier)
            .voidEntry(
              vehicleId: entry.vehicleId,
              transactionId: entry.id,
              reason: submission.values.get(reason)?.trim() ?? '',
            ),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
