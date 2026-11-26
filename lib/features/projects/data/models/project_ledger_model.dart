import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';

/// Wire form of `ProjectLedgerDto` (`GET /projects/{id}/ledger`).
final class ProjectLedgerModel {
  const ProjectLedgerModel(this._ledger);

  factory ProjectLedgerModel.fromJson(Json json) => ProjectLedgerModel(
    ProjectLedger(
      projectId: json.str('projectId'),
      projectName: json.str('projectName'),
      from: json.dateOrNull('from'),
      to: json.dateOrNull('to'),
      opening: json.decimal('opening'),
      credits: json.decimal('credits'),
      debits: json.decimal('debits'),
      closing: json.decimal('closing'),
      signConvention: json.str('signConvention'),
      entries: [
        for (final e in json.objects('entries'))
          ProjectLedgerEntry(
            id: e.str('id'),
            entryDate: e.date('entryDate'),
            direction: e.readEnum(
              'direction',
              LedgerDirection.values,
              LedgerDirection.unknown,
            ),
            kind: e.readEnum(
              'kind',
              ProjectLedgerKind.values,
              ProjectLedgerKind.unknown,
            ),
            amount: e.decimal('amount'),
            description: e.str('description'),
            sourceType: e.str('sourceType'),
            sourceId: e.str('sourceId'),
            reversesEntryId: e.strOrNull('reversesEntryId'),
            isReversed: e.boolean('isReversed'),
            runningBalance: e.decimal('runningBalance'),
          ),
      ],
    ),
  );

  final ProjectLedger _ledger;

  Json toJson() => {
    'projectId': _ledger.projectId,
    'projectName': _ledger.projectName,
    'from': dateToJson(_ledger.from),
    'to': dateToJson(_ledger.to),
    'opening': decimalToJson(_ledger.opening),
    'credits': decimalToJson(_ledger.credits),
    'debits': decimalToJson(_ledger.debits),
    'closing': decimalToJson(_ledger.closing),
    'signConvention': _ledger.signConvention,
    'entries': [
      for (final e in _ledger.entries)
        {
          'id': e.id,
          'entryDate': dateToJson(e.entryDate),
          'direction': enumToWire(e.direction),
          'kind': enumToWire(e.kind),
          'amount': decimalToJson(e.amount),
          'description': e.description,
          'sourceType': e.sourceType,
          'sourceId': e.sourceId,
          'reversesEntryId': e.reversesEntryId,
          'isReversed': e.isReversed,
          'runningBalance': decimalToJson(e.runningBalance),
        },
    ],
  };

  ProjectLedger toEntity() => _ledger;
}
