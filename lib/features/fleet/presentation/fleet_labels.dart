import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Every `/vehicles` endpoint is `Owner, Admin` (`ManageOperations`) in
/// `endpoints.md` section 6.6. Showing actions is a usability aid; the API
/// enforces it.
bool canManageFleet(UserRole? role) =>
    role == UserRole.owner || role == UserRole.administrator;

extension VehicleStatusLabel on VehicleStatus {
  String get label => switch (this) {
    VehicleStatus.active => 'Active',
    VehicleStatus.inactive => 'Inactive',
    VehicleStatus.sold => 'Sold',
    VehicleStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    VehicleStatus.active => StatusTone.success,
    VehicleStatus.inactive => StatusTone.warning,
    VehicleStatus.sold => StatusTone.neutral,
    VehicleStatus.unknown => StatusTone.neutral,
  };
}

extension VehicleOwnershipLabel on VehicleOwnership {
  String get label => switch (this) {
    VehicleOwnership.owned => 'Owned',
    VehicleOwnership.leased => 'Leased',
    VehicleOwnership.hired => 'Hired',
    VehicleOwnership.unknown => 'Unknown',
  };
}

extension VehicleDirectionLabel on VehicleTransactionDirection {
  String get label => switch (this) {
    VehicleTransactionDirection.income => 'Income (trip or rental)',
    VehicleTransactionDirection.expense => 'Vehicle cost',
    VehicleTransactionDirection.unknown => 'Unknown',
  };
}

extension VehicleCategoryLabel on VehicleTransactionCategory {
  String get label => switch (this) {
    VehicleTransactionCategory.income => 'Income',
    VehicleTransactionCategory.fuel => 'Fuel',
    VehicleTransactionCategory.driverBata => 'Driver bata',
    VehicleTransactionCategory.maintenance => 'Maintenance',
    VehicleTransactionCategory.parts => 'Spare parts',
    VehicleTransactionCategory.insurance => 'Insurance',
    VehicleTransactionCategory.permitFitness => 'Permit & fitness',
    VehicleTransactionCategory.toll => 'Toll',
    VehicleTransactionCategory.other => 'Other',
    VehicleTransactionCategory.unknown => 'Unknown',
  };
}

extension PaymentModeLabel on PaymentMode {
  String get label => switch (this) {
    PaymentMode.cash => 'Cash',
    PaymentMode.bank => 'Bank',
    PaymentMode.upi => 'UPI',
    PaymentMode.cheque => 'Cheque',
    PaymentMode.unknown => 'Unknown',
  };
}

extension RecordStatusLabel on RecordStatus {
  String get label => switch (this) {
    RecordStatus.active => 'Active',
    RecordStatus.voided => 'Voided',
    RecordStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    RecordStatus.active => StatusTone.success,
    RecordStatus.voided => StatusTone.danger,
    RecordStatus.unknown => StatusTone.neutral,
  };
}

/// Register filter chips (React `filters`, plus Sold, which the API has).
enum VehicleStatusFilter {
  all('All vehicles', null, 'all'),
  active('Active', VehicleStatus.active, 'active'),
  inactive('Inactive', VehicleStatus.inactive, 'inactive'),
  sold('Sold', VehicleStatus.sold, 'sold')
  ;

  const VehicleStatusFilter(this.label, this.status, this.queryValue);

  final String label;
  final VehicleStatus? status;

  /// Value in the `?status=` query parameter.
  final String queryValue;

  static VehicleStatusFilter fromQuery(String? value) =>
      values.firstWhere((f) => f.queryValue == value, orElse: () => all);
}
