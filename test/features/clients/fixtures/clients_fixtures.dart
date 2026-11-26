import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';

// Payloads copied from ../HeavenArchitecture/docs/api/api-examples.json.

Map<String, dynamic> clientJson({
  String id = '0ce9ccac-ffbe-4184-867e-3062504162d9',
  String name = 'Mr. Rahul Sharma',
  bool isArchived = false,
  int projectCount = 0,
}) => {
  'id': id,
  'name': name,
  'place': 'Whitefield, Bengaluru',
  'phone': '9880011223',
  'email': 'rahul.sharma@example.com',
  'notes': 'Postman run 1793039266',
  'isArchived': isArchived,
  'projectCount': projectCount,
  'createdAtUtc': '2026-10-26T18:27:45.6682605Z',
  'updatedAtUtc': '2026-10-26T18:27:45.6682605Z',
};

Map<String, dynamic> envelope(Object? data, {Map<String, dynamic>? meta}) => {
  'data': data,
  'meta': meta ?? <String, dynamic>{},
};

Map<String, dynamic> pagedEnvelope(List<Object?> items, {int totalPages = 1}) =>
    {
      'data': items,
      'meta': {
        'page': 1,
        'pageSize': 25,
        'totalCount': items.length,
        'totalPages': totalPages,
      },
    };

Client sampleClient({
  String id = 'c1',
  String name = 'Northstar Homes',
  bool isArchived = false,
  int projectCount = 1,
  String? phone = '+91 98765 01234',
  String? email = 'aarav@northstarhomes.in',
  String? place = 'Bengaluru',
  String? notes = 'Prefers a weekly progress and cost summary.',
}) => Client(
  id: id,
  name: name,
  place: place,
  phone: phone,
  email: email,
  notes: notes,
  isArchived: isArchived,
  projectCount: projectCount,
  createdAtUtc: DateTime.utc(2026, 10, 26),
  updatedAtUtc: DateTime.utc(2026, 10, 26),
);

Project sampleProject({
  String id = 'p1',
  String name = 'Greenfield Residence',
  ProjectStatus status = ProjectStatus.active,
}) => Project(
  id: id,
  clientId: 'c1',
  clientName: 'Northstar Homes',
  name: name,
  category: ProjectCategory.newBuilding,
  siteAddress: 'Whitefield, Bengaluru',
  place: 'Whitefield',
  groundFloorSqft: Decimal.parse('1800'),
  firstFloorSqft: Decimal.parse('1440'),
  totalSqft: Decimal.parse('3240'),
  totalSqftOverridden: false,
  status: status,
  isArchived: false,
  createdAtUtc: DateTime.utc(2026, 10, 26),
  updatedAtUtc: DateTime.utc(2026, 10, 26),
);

Paged<T> pageOf<T>(List<T> items, {int page = 1, int totalPages = 1}) =>
    Paged<T>(
      items: items,
      page: page,
      pageSize: 25,
      totalCount: items.length,
      totalPages: totalPages,
    );

const sampleInput = ClientInput(
  name: 'Northstar Homes',
  phone: '+91 98765 01234',
  email: 'aarav@northstarhomes.in',
);

final sampleProjectDraft = ProjectDraft(
  name: 'Greenfield Residence',
  category: ProjectCategory.newBuilding,
  status: ProjectStatus.active,
  groundFloorSqft: Decimal.parse('1250.5'),
  firstFloorSqft: Decimal.parse('980.25'),
  startDate: DateTime.utc(2026, 10),
);
