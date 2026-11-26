import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';

/// `ProjectRequest`, the body of `POST /clients/{id}/projects` and
/// `PUT /projects/{id}`. Every key is sent, with nulls kept, as the API
/// expects. Text is trimmed and blank text sent as null; the server trims
/// again.
final class ProjectRequestModel {
  const ProjectRequestModel(this._draft);

  final ProjectDraft _draft;

  Json toJson() => {
    'name': _draft.name.trim(),
    'category': enumToWire(_draft.category),
    'siteAddress': _blankToNull(_draft.siteAddress),
    'place': _blankToNull(_draft.place),
    'groundFloorSqft': decimalToJson(_draft.groundFloorSqft),
    'firstFloorSqft': decimalToJson(_draft.firstFloorSqft),
    'totalSqftOverride': decimalToJsonOrNull(_draft.totalSqftOverride),
    'designerName': _blankToNull(_draft.designerName),
    'contractorName': _blankToNull(_draft.contractorName),
    'status': enumToWire(_draft.status),
    'startDate': dateToJson(_draft.startDate),
    'endDate': dateToJson(_draft.endDate),
    'notes': _blankToNull(_draft.notes),
  };

  static String? _blankToNull(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
