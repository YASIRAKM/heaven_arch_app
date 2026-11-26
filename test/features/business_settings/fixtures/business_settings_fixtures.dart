import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';

/// `GET /api/v1/business` in `api-examples.json` (numbers as `0.5`, `0.0`
/// and `26.0`).
Json settingsJson() => {
  'id': '22222222-2222-4222-8222-222222222222',
  'name': 'Heaven Architecture',
  'currency': 'INR',
  'timeZoneId': 'Asia/Kolkata',
  'address': 'Bengaluru',
  'phone': null,
  'email': 'owner@heavenarchitecture.local',
  'weekStartsOn': 'Monday',
  'halfDayUnits': 0.5,
  'leaveUnits': 0.0,
  'monthlyToDailyDivisor': 26.0,
  'quotationNumberPrefix': 'QT',
  'nextQuotationSequence': 8,
  'settlementNumberPrefix': 'ST',
  'nextSettlementSequence': 4,
};

final settings = BusinessSettings(
  id: '22222222-2222-4222-8222-222222222222',
  name: 'Heaven Architecture',
  currency: 'INR',
  timeZoneId: 'Asia/Kolkata',
  address: 'Bengaluru',
  email: 'owner@heavenarchitecture.local',
  weekStartsOn: WeekDay.monday,
  halfDayUnits: Decimal.parse('0.5'),
  leaveUnits: Decimal.zero,
  monthlyToDailyDivisor: Decimal.fromInt(26),
  quotationNumberPrefix: 'QT',
  nextQuotationSequence: 8,
  settlementNumberPrefix: 'ST',
  nextSettlementSequence: 4,
);

final draft = BusinessSettingsDraft.from(settings);

/// The first member of `GET /api/v1/business/members`.
Json ownerJson() => {
  'userId': '11111111-1111-4111-8111-111111111111',
  'fullName': 'Heaven Architecture Owner',
  'email': 'owner@heavenarchitecture.local',
  'phone': null,
  'role': 'Owner',
  'isActive': true,
  'lastLoginAtUtc': '2026-10-26T18:27:43.032668Z',
};

/// `POST /api/v1/business/members` response.
Json supervisorJson() => {
  'userId': '519d5b1e-0a6a-4352-a020-6271d8f6368c',
  'fullName': 'Postman Supervisor',
  'email': 'supervisor+1793039265@test.local',
  'phone': null,
  'role': 'SiteSupervisor',
  'isActive': true,
  'lastLoginAtUtc': null,
};

final owner = BusinessMember(
  userId: '11111111-1111-4111-8111-111111111111',
  fullName: 'Heaven Architecture Owner',
  email: 'owner@heavenarchitecture.local',
  role: UserRole.owner,
  isActive: true,
  lastLoginAtUtc: DateTime.parse('2026-10-26T18:27:43.032668Z'),
);

const supervisor = BusinessMember(
  userId: '519d5b1e-0a6a-4352-a020-6271d8f6368c',
  fullName: 'Postman Supervisor',
  email: 'supervisor+1793039265@test.local',
  role: UserRole.siteSupervisor,
  isActive: true,
);

const newSupervisor = NewMember(
  email: 'supervisor+1793039265@test.local',
  fullName: 'Postman Supervisor',
  role: UserRole.siteSupervisor,
);
