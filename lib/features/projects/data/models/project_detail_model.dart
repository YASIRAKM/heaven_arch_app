import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/data/models/project_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

/// Wire form of `ProjectDetailDto` (`GET /projects/{id}`).
final class ProjectDetailModel {
  const ProjectDetailModel(this._detail);

  factory ProjectDetailModel.fromJson(Json json) {
    final balance = json.object('balance');
    return ProjectDetailModel(
      ProjectDetail(
        project: ProjectModel.fromJson(json.object('project')).toEntity(),
        balance: ProjectBalance(
          credits: balance.decimal('credits'),
          debits: balance.decimal('debits'),
          balance: balance.decimal('balance'),
          approvedContractValue: balance.decimal('approvedContractValue'),
          advancesReceived: balance.decimal('advancesReceived'),
        ),
        attachments: [
          for (final item in json.objects('attachments'))
            ProjectAttachmentModel.fromJson(item).toEntity(),
        ],
        assignedUserIds: json.strings('assignedUserIds'),
      ),
    );
  }

  final ProjectDetail _detail;

  Json toJson() {
    final b = _detail.balance;
    return {
      'project': ProjectModel(_detail.project).toJson(),
      'balance': {
        'credits': decimalToJson(b.credits),
        'debits': decimalToJson(b.debits),
        'balance': decimalToJson(b.balance),
        'approvedContractValue': decimalToJson(b.approvedContractValue),
        'advancesReceived': decimalToJson(b.advancesReceived),
      },
      'attachments': [
        for (final a in _detail.attachments) ProjectAttachmentModel(a).toJson(),
      ],
      'assignedUserIds': _detail.assignedUserIds,
    };
  }

  ProjectDetail toEntity() => _detail;
}

/// Wire form of `ProjectAttachmentDto` with its `AttachmentDto` file.
final class ProjectAttachmentModel {
  const ProjectAttachmentModel(this._attachment);

  factory ProjectAttachmentModel.fromJson(Json json) {
    final file = json.object('file');
    return ProjectAttachmentModel(
      ProjectAttachment(
        id: json.str('id'),
        type: json.readEnum(
          'type',
          ProjectAttachmentType.values,
          ProjectAttachmentType.unknown,
        ),
        title: json.strOrNull('title'),
        file: ProjectFile(
          id: file.str('id'),
          originalFileName: file.str('originalFileName'),
          contentType: file.str('contentType'),
          sizeBytes: file.integer('sizeBytes'),
          pageCount: file.integerOrNull('pageCount'),
          url: file.str('url'),
          createdAtUtc: file.utc('createdAtUtc'),
        ),
      ),
    );
  }

  final ProjectAttachment _attachment;

  Json toJson() => {
    'id': _attachment.id,
    'type': enumToWire(_attachment.type),
    'title': _attachment.title,
    'file': {
      'id': _attachment.file.id,
      'originalFileName': _attachment.file.originalFileName,
      'contentType': _attachment.file.contentType,
      'sizeBytes': _attachment.file.sizeBytes,
      'pageCount': _attachment.file.pageCount,
      'url': _attachment.file.url,
      'createdAtUtc': _attachment.file.createdAtUtc.toUtc().toIso8601String(),
    },
  };

  ProjectAttachment toEntity() => _attachment;
}
