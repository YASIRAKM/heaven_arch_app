import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

/// Wire form of `ProjectDto`. Parsing and serialising stay in the data
/// layer; the entity never sees JSON.
final class ProjectModel {
  const ProjectModel(this._project);

  factory ProjectModel.fromJson(Json json) => ProjectModel(
    Project(
      id: json.str('id'),
      clientId: json.str('clientId'),
      clientName: json.str('clientName'),
      name: json.str('name'),
      category: json.readEnum(
        'category',
        ProjectCategory.values,
        ProjectCategory.unknown,
      ),
      siteAddress: json.strOrNull('siteAddress'),
      place: json.strOrNull('place'),
      groundFloorSqft: json.decimal('groundFloorSqft'),
      firstFloorSqft: json.decimal('firstFloorSqft'),
      totalSqft: json.decimal('totalSqft'),
      totalSqftOverridden: json.boolean('totalSqftOverridden'),
      designerName: json.strOrNull('designerName'),
      contractorName: json.strOrNull('contractorName'),
      status: json.readEnum(
        'status',
        ProjectStatus.values,
        ProjectStatus.unknown,
      ),
      startDate: json.dateOrNull('startDate'),
      endDate: json.dateOrNull('endDate'),
      notes: json.strOrNull('notes'),
      closedAtUtc: json.utcOrNull('closedAtUtc'),
      isArchived: json.boolean('isArchived'),
      createdAtUtc: json.utc('createdAtUtc'),
      updatedAtUtc: json.utc('updatedAtUtc'),
    ),
  );

  final Project _project;

  Json toJson() => {
    'id': _project.id,
    'clientId': _project.clientId,
    'clientName': _project.clientName,
    'name': _project.name,
    'category': enumToWire(_project.category),
    'siteAddress': _project.siteAddress,
    'place': _project.place,
    'groundFloorSqft': _num(_project.groundFloorSqft),
    'firstFloorSqft': _num(_project.firstFloorSqft),
    'totalSqft': _num(_project.totalSqft),
    'totalSqftOverridden': _project.totalSqftOverridden,
    'designerName': _project.designerName,
    'contractorName': _project.contractorName,
    'status': enumToWire(_project.status),
    'startDate': dateToJson(_project.startDate),
    'endDate': dateToJson(_project.endDate),
    'notes': _project.notes,
    'closedAtUtc': _project.closedAtUtc?.toUtc().toIso8601String(),
    'isArchived': _project.isArchived,
    'createdAtUtc': _project.createdAtUtc.toUtc().toIso8601String(),
    'updatedAtUtc': _project.updatedAtUtc.toUtc().toIso8601String(),
  };

  Project toEntity() => _project;

  static num _num(Decimal value) => decimalToJson(value);
}
