import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The vehicle master form (UX 4.6: name/type, registration, make/model,
/// ownership, operator, status, notes). Keys are the `VehicleRequest` field
/// names, so server field errors land on the right input; lengths are the
/// `VehicleRequestValidator` limits.
abstract final class VehicleForm {
  static const name = TextFieldSpec(
    key: 'name',
    label: 'Vehicle name',
    required: true,
    maxLength: 200,
  );
  static const registrationNumber = TextFieldSpec(
    key: 'registrationNumber',
    label: 'Registration number',
    required: true,
    maxLength: 50,
    helperText: 'Saved in capitals; must be unique.',
  );
  static const vehicleType = TextFieldSpec(
    key: 'vehicleType',
    label: 'Type',
    placeholder: 'Truck, Excavator, Tipper',
    maxLength: 100,
  );
  static const model = TextFieldSpec(
    key: 'model',
    label: 'Make / model',
    maxLength: 200,
  );
  static final ownership = SelectFieldSpec<VehicleOwnership>(
    key: 'ownership',
    label: 'Ownership',
    required: true,
    options: [
      for (final o in VehicleOwnership.values)
        if (o != VehicleOwnership.unknown)
          ModuleOption(value: o, label: o.label),
    ],
  );
  static const operatorName = TextFieldSpec(
    key: 'operatorName',
    label: 'Driver / operator',
    kind: TextFieldKind.name,
    maxLength: 200,
  );
  static final status = SelectFieldSpec<VehicleStatus>(
    key: 'status',
    label: 'Status',
    required: true,
    options: [
      for (final s in VehicleStatus.values)
        if (s != VehicleStatus.unknown) ModuleOption(value: s, label: s.label),
    ],
  );
  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: 2000,
  );

  static List<RecordFieldSpec<Object?>> get fields => [
    name,
    registrationNumber,
    vehicleType,
    model,
    ownership,
    status,
    operatorName,
    notes,
  ];

  /// Starting values: a new vehicle is Owned and Active, an edit starts
  /// from the saved record.
  static RecordFormValues initialValues(Vehicle? vehicle) {
    if (vehicle == null) {
      return const RecordFormValues.empty()
          .set(ownership, VehicleOwnership.owned)
          .set(status, VehicleStatus.active);
    }
    return const RecordFormValues.empty()
        .set(name, vehicle.name)
        .set(registrationNumber, vehicle.registrationNumber)
        .set(vehicleType, vehicle.vehicleType)
        .set(model, vehicle.model)
        .set(ownership, vehicle.ownership)
        .set(status, vehicle.status)
        .set(operatorName, vehicle.operatorName)
        .set(notes, vehicle.notes);
  }

  /// Builds the request. The operator employee link is kept from the saved
  /// record, because people cannot be picked here yet.
  static VehicleDraft toDraft(RecordFormValues values, {Vehicle? existing}) =>
      VehicleDraft(
        name: values.get(name) ?? '',
        registrationNumber: values.get(registrationNumber) ?? '',
        vehicleType: values.get(vehicleType),
        model: values.get(model),
        ownership: values.get(ownership) ?? VehicleOwnership.unknown,
        status: values.get(status) ?? VehicleStatus.unknown,
        operatorEmployeeId: existing?.operatorEmployeeId,
        operatorName: values.get(operatorName),
        notes: values.get(notes),
      );
}
