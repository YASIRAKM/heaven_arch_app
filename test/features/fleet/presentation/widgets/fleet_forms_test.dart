import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/vehicle_form.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/vehicle_transaction_form.dart';

import '../../fixtures/fleet_fixtures.dart';

void main() {
  group('VehicleForm', () {
    test('a new vehicle starts Owned and Active', () {
      final values = VehicleForm.initialValues(null);

      expect(values.get(VehicleForm.ownership), VehicleOwnership.owned);
      expect(values.get(VehicleForm.status), VehicleStatus.active);
    });

    test('an edit keeps the operator employee link from the record', () {
      final values = VehicleForm.initialValues(tata);

      final draft = VehicleForm.toDraft(values, existing: tata);

      expect(draft.name, 'Tata 407');
      expect(draft.registrationNumber, 'KA1793039277');
      expect(draft.operatorEmployeeId, tata.operatorEmployeeId);
    });
  });

  group('VehicleTransactionForm', () {
    VehicleTransactionForm form({
      String? lockedVehicleId,
      bool correcting = false,
    }) => VehicleTransactionForm(
      vehicles: const [
        FleetLookupOption(id: vehicleId, name: 'Tata 407'),
      ],
      projects: const [projectOption],
      cashAccounts: const [cashOption],
      lockedVehicleId: lockedVehicleId,
      existing: correcting ? fuelEntry.copyWith(attachmentId: 'file-1') : null,
    );

    test('a new entry starts as a cash vehicle cost for today', () {
      final f = form(lockedVehicleId: vehicleId);
      final today = DateTime.utc(2026, 11, 12);

      final values = f.initialValues(today: today);

      expect(f.vehicleIdOf(values), vehicleId);
      expect(
        values.get(VehicleTransactionForm.direction),
        VehicleTransactionDirection.expense,
      );
      expect(values.get(VehicleTransactionForm.mode), PaymentMode.cash);
      expect(values.get(VehicleTransactionForm.date), today);
    });

    test('a locked vehicle is read only', () {
      expect(form(lockedVehicleId: vehicleId).vehicle.readOnly, isTrue);
      expect(form().vehicle.readOnly, isFalse);
    });

    test('a correction keeps the saved attachment', () {
      final f = form(correcting: true);
      final values = f.initialValues(existing: f.existing);

      final draft = f.toDraft(values);

      expect(draft.attachmentId, 'file-1');
      expect(draft.amount, fuelEntry.amount);
      expect(draft.projectId, fuelEntry.projectId);
      expect(draft.category, VehicleTransactionCategory.fuel);
    });

    test('a new entry sends no attachment', () {
      final f = form();

      final draft = f.toDraft(f.initialValues(today: DateTime.utc(2026)));

      expect(draft.attachmentId, isNull);
    });

    test('keeps a saved project that is outside the loaded options', () {
      final f = VehicleTransactionForm(
        vehicles: const [],
        projects: const [],
        cashAccounts: const [],
        existing: fuelEntry,
      );

      expect(
        f.project.options.map((o) => o.value),
        contains(fuelEntry.projectId),
      );
      expect(
        f.cashAccount.options.map((o) => o.value),
        contains(fuelEntry.cashAccountId),
      );
    });
  });
}
