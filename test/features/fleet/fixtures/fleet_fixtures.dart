// Payloads copied from `../HeavenArchitecture/docs/api/api-examples.json`
// (vehicle and report sections), plus entities built from them. Test-only.

import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';

const vehicleId = 'd6a30766-35b9-4b14-813d-8963c9693c8b';

Map<String, dynamic> vehicleJson() => {
  'id': vehicleId,
  'name': 'Tata 407',
  'vehicleType': 'Truck',
  'registrationNumber': 'KA1793039277',
  'model': 'Tata 407 Gold SFC',
  'ownership': 'Owned',
  'operatorEmployeeId': 'ab913b79-4a03-46b4-adb9-29f54ca66588',
  'operatorName': null,
  'status': 'Active',
  'notes': null,
  'createdAtUtc': '2026-10-26T18:27:56.8114Z',
  'updatedAtUtc': '2026-10-26T18:27:56.8114Z',
};

Map<String, dynamic> hiredVehicleJson() => {
  'id': 'a2000000-0000-4000-8000-000000000002',
  'name': 'JCB 3DX',
  'vehicleType': 'Excavator',
  'registrationNumber': 'KA05MN7788',
  'model': 'JCB 3DX Super',
  'ownership': 'Hired',
  'operatorEmployeeId': null,
  'operatorName': 'Hired operator',
  'status': 'Active',
  'notes': 'Hired monthly from Sai Earthmovers',
  'createdAtUtc': '2026-10-26T18:04:48.480057Z',
  'updatedAtUtc': '2026-10-26T18:04:48.480057Z',
};

Map<String, dynamic> incomeTransactionJson() => {
  'id': 'dddb0e40-49d7-4d1f-b351-90673b6bab05',
  'vehicleId': vehicleId,
  'transactionDate': '2026-10-20',
  'direction': 'Income',
  'category': 'Income',
  'amount': 12000,
  'projectId': null,
  'attachmentId': null,
  'cashAccountId': '44444444-4444-4444-8444-444444444442',
  'mode': 'Bank',
  'description': 'Hire to a neighbouring site',
  'status': 'Active',
  'createdAtUtc': '2026-10-26T18:27:57.1901896Z',
};

Map<String, dynamic> fuelTransactionJson() => {
  'id': '6229ad79-b724-41d4-8c04-e1e98b556008',
  'vehicleId': vehicleId,
  'transactionDate': '2026-10-20',
  'direction': 'Expense',
  'category': 'Fuel',
  'amount': 2600.0,
  'projectId': '70b27364-8028-4379-9020-30ca5a48c4ce',
  'attachmentId': null,
  'cashAccountId': '44444444-4444-4444-8444-444444444441',
  'mode': 'Cash',
  'description': 'Diesel (corrected)',
  'status': 'Active',
  'createdAtUtc': '2026-10-26T18:27:57.354277Z',
};

Map<String, dynamic> voidedTollJson() => {
  'id': '29b6deab-fd9f-4e5b-97cb-575f37d44c35',
  'vehicleId': vehicleId,
  'transactionDate': '2026-10-21',
  'direction': 'Expense',
  'category': 'Toll',
  'amount': 350.0,
  'projectId': null,
  'attachmentId': null,
  'cashAccountId': '44444444-4444-4444-8444-444444444441',
  'mode': 'Cash',
  'description': 'NH toll',
  'status': 'Voided',
  'createdAtUtc': '2026-10-26T18:27:57.585587Z',
};

Map<String, dynamic> ledgerJson() => {
  'vehicleId': vehicleId,
  'vehicleName': 'Tata 407',
  'from': '2026-10-01',
  'to': '2026-10-31',
  'income': 12000.0,
  'expenses': 2600.0,
  'margin': 9400.0,
  'expenseByCategory': [
    {'category': 'Fuel', 'amount': 2600.0, 'count': 1},
  ],
  'transactions': [voidedTollJson(), fuelTransactionJson()],
};

Map<String, dynamic> reportJson() => {
  'meta': {
    'from': '2026-10-01',
    'to': '2026-10-31',
    'timeZoneId': 'Asia/Kolkata',
    'currency': 'INR',
    'filters': <String, dynamic>{},
    'includes': ['active transactions only', 'voided transactions excluded'],
    'generatedAtUtc': '2026-10-26T18:27:59.0021136Z',
  },
  'rows': [
    {
      'vehicleId': 'a2000000-0000-4000-8000-000000000002',
      'vehicleName': 'JCB 3DX',
      'registrationNumber': 'KA05MN7788',
      'income': 18000.0,
      'expenses': {'DriverBata': 1500.0, 'Maintenance': 2200.0},
      'totalExpenses': 3700.0,
      'margin': 14300.0,
    },
    {
      'vehicleId': vehicleId,
      'vehicleName': 'Tata 407',
      'registrationNumber': 'KA1793039277',
      'income': 12000.0,
      'expenses': {'Fuel': 2600.0},
      'totalExpenses': 2600.0,
      'margin': 9400.0,
    },
  ],
  'totalIncome': 66000.0,
  'totalExpenses': 14350.0,
  'totalMargin': 51650.0,
};

Map<String, dynamic> envelope(Object? data, [Map<String, dynamic>? meta]) => {
  'data': data,
  'meta': meta ?? <String, dynamic>{},
};

Map<String, dynamic> pagedEnvelope(List<Object?> items) => {
  'data': items,
  'meta': {
    'page': 1,
    'pageSize': 25,
    'totalCount': items.length,
    'totalPages': 1,
  },
};

Decimal d(String value) => Decimal.parse(value);

final tata = Vehicle(
  id: vehicleId,
  name: 'Tata 407',
  vehicleType: 'Truck',
  registrationNumber: 'KA1793039277',
  model: 'Tata 407 Gold SFC',
  ownership: VehicleOwnership.owned,
  operatorEmployeeId: 'ab913b79-4a03-46b4-adb9-29f54ca66588',
  status: VehicleStatus.active,
  createdAtUtc: DateTime.utc(2026, 10, 26, 18, 27, 56, 811, 400),
  updatedAtUtc: DateTime.utc(2026, 10, 26, 18, 27, 56, 811, 400),
);

final jcb = Vehicle(
  id: 'a2000000-0000-4000-8000-000000000002',
  name: 'JCB 3DX',
  vehicleType: 'Excavator',
  registrationNumber: 'KA05MN7788',
  model: 'JCB 3DX Super',
  ownership: VehicleOwnership.hired,
  operatorName: 'Hired operator',
  status: VehicleStatus.active,
  createdAtUtc: DateTime.utc(2026, 10, 26),
  updatedAtUtc: DateTime.utc(2026, 10, 26),
);

Paged<Vehicle> vehiclePage([List<Vehicle>? items]) {
  final list = items ?? [tata, jcb];
  return Paged(
    items: list,
    page: 1,
    pageSize: 25,
    totalCount: list.length,
    totalPages: 1,
  );
}

final fuelEntry = VehicleTransaction(
  id: '6229ad79-b724-41d4-8c04-e1e98b556008',
  vehicleId: vehicleId,
  transactionDate: DateTime.utc(2026, 10, 20),
  direction: VehicleTransactionDirection.expense,
  category: VehicleTransactionCategory.fuel,
  amount: d('2600'),
  projectId: '70b27364-8028-4379-9020-30ca5a48c4ce',
  cashAccountId: '44444444-4444-4444-8444-444444444441',
  mode: PaymentMode.cash,
  description: 'Diesel (corrected)',
  status: RecordStatus.active,
  createdAtUtc: DateTime.utc(2026, 10, 26),
);

final voidedToll = VehicleTransaction(
  id: '29b6deab-fd9f-4e5b-97cb-575f37d44c35',
  vehicleId: vehicleId,
  transactionDate: DateTime.utc(2026, 10, 21),
  direction: VehicleTransactionDirection.expense,
  category: VehicleTransactionCategory.toll,
  amount: d('350'),
  cashAccountId: '44444444-4444-4444-8444-444444444441',
  mode: PaymentMode.cash,
  description: 'NH toll',
  status: RecordStatus.voided,
  createdAtUtc: DateTime.utc(2026, 10, 26),
);

final tataLedger = VehicleLedger(
  vehicleId: vehicleId,
  vehicleName: 'Tata 407',
  from: DateTime.utc(2026, 10),
  to: DateTime.utc(2026, 10, 31),
  income: d('12000'),
  expenses: d('2600'),
  margin: d('9400'),
  expenseByCategory: [
    CategoryAmount(
      category: VehicleTransactionCategory.fuel,
      amount: d('2600'),
      count: 1,
    ),
  ],
  transactions: [voidedToll, fuelEntry],
);

final fleetReport = FleetReport(
  from: DateTime.utc(2026, 10),
  to: DateTime.utc(2026, 10, 31),
  rows: [
    FleetReportRow(
      vehicleId: vehicleId,
      vehicleName: 'Tata 407',
      registrationNumber: 'KA1793039277',
      income: d('12000'),
      totalExpenses: d('2600'),
      margin: d('9400'),
    ),
  ],
  totalIncome: d('66000'),
  totalExpenses: d('14350'),
  totalMargin: d('51650'),
);

final expenseDraft = VehicleTransactionDraft(
  transactionDate: DateTime.utc(2026, 10, 20),
  direction: VehicleTransactionDirection.expense,
  category: VehicleTransactionCategory.fuel,
  amount: d('2600'),
  mode: PaymentMode.cash,
  projectId: '70b27364-8028-4379-9020-30ca5a48c4ce',
  cashAccountId: '44444444-4444-4444-8444-444444444441',
  description: 'Diesel (corrected)',
);

const vehicleDraft = VehicleDraft(
  name: 'Tata 407',
  vehicleType: 'Truck',
  registrationNumber: 'KA1793039277',
  model: 'Tata 407 Gold SFC',
  ownership: VehicleOwnership.owned,
  operatorEmployeeId: 'ab913b79-4a03-46b4-adb9-29f54ca66588',
  status: VehicleStatus.active,
);

const projectOption = FleetLookupOption(
  id: '70b27364-8028-4379-9020-30ca5a48c4ce',
  name: 'Villa - Whitefield',
  detail: 'Mr. Rahul Sharma',
);

const cashOption = FleetLookupOption(
  id: '44444444-4444-4444-8444-444444444441',
  name: 'Cash in hand',
  detail: 'Cash',
);
