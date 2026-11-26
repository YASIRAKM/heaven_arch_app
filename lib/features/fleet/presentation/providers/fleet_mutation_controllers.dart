import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_form_options_controller.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_list_controllers.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_providers.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/vehicle_detail_controllers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fleet_mutation_controllers.g.dart';

/// Everything that shows vehicle data or totals. Entry writes also move the
/// cashbook and, for allocated costs, the project ledger; those screens
/// belong to other features and watch the core ledger revision bumped here.
void _invalidateFleet(Ref ref, {String? vehicleId}) {
  ref
    ..invalidate(vehicleListControllerProvider)
    ..invalidate(activeVehicleCountControllerProvider)
    ..invalidate(fleetReportControllerProvider)
    ..invalidate(vehicleLedgerControllerProvider)
    ..invalidate(fleetFormOptionsControllerProvider);
  ref.read(ledgerRevisionProvider.notifier).bump();
  if (vehicleId != null) {
    ref.invalidate(vehicleDetailControllerProvider(vehicleId));
  }
}

/// Adds or updates a vehicle. Data holds the saved vehicle once the server
/// confirms; null means nothing has been saved in this session yet.
@riverpod
class VehicleEditorController extends _$VehicleEditorController {
  @override
  AsyncValue<Vehicle?> build() => const AsyncData(null);

  Future<void> save({required VehicleDraft draft, String? vehicleId}) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = vehicleId == null
        ? await ref.read(createVehicleProvider).call(draft)
        : await ref
              .read(updateVehicleProvider)
              .call(UpdateVehicleParams(vehicleId: vehicleId, draft: draft));
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      vehicle,
    ) {
      _invalidateFleet(ref, vehicleId: vehicle.id);
      return AsyncData(vehicle);
    });
  }
}

/// Records a new entry (idempotent) or corrects an existing one.
@riverpod
class VehicleTransactionEditorController
    extends _$VehicleTransactionEditorController {
  @override
  AsyncValue<VehicleTransaction?> build() => const AsyncData(null);

  Future<void> record({
    required String vehicleId,
    required VehicleTransactionDraft draft,
    required IdempotencyKey idempotencyKey,
  }) => _run(
    vehicleId,
    () => ref
        .read(recordVehicleTransactionProvider)
        .call(
          RecordVehicleTransactionParams(
            vehicleId: vehicleId,
            draft: draft,
            idempotencyKey: idempotencyKey,
          ),
        ),
  );

  Future<void> correct({
    required String vehicleId,
    required String transactionId,
    required VehicleTransactionDraft draft,
  }) => _run(
    vehicleId,
    () => ref
        .read(correctVehicleTransactionProvider)
        .call(
          CorrectVehicleTransactionParams(
            vehicleId: vehicleId,
            transactionId: transactionId,
            draft: draft,
          ),
        ),
  );

  Future<void> _run(
    String vehicleId,
    FutureEither<VehicleTransaction> Function() call,
  ) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await call();
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      transaction,
    ) {
      _invalidateFleet(ref, vehicleId: vehicleId);
      return AsyncData(transaction);
    });
  }
}

/// Voids an entry with a reason. Data is true once the server confirms.
@riverpod
class VoidVehicleTransactionController
    extends _$VoidVehicleTransactionController {
  @override
  AsyncValue<bool> build() => const AsyncData(false);

  Future<void> voidEntry({
    required String vehicleId,
    required String transactionId,
    required String reason,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref
        .read(voidVehicleTransactionProvider)
        .call(
          VoidVehicleTransactionParams(
            vehicleId: vehicleId,
            transactionId: transactionId,
            reason: reason,
          ),
        );
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      _,
    ) {
      _invalidateFleet(ref, vehicleId: vehicleId);
      return const AsyncData(true);
    });
  }
}
