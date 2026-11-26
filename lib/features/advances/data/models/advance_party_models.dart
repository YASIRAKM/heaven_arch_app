import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';

/// The fields of `ProjectDto` the receipt flow needs.
final class AdvanceProjectModel {
  const AdvanceProjectModel(this._project);

  factory AdvanceProjectModel.fromJson(Json json) => AdvanceProjectModel(
    AdvanceProject(
      id: json.str('id'),
      name: json.str('name'),
      clientId: json.str('clientId'),
      clientName: json.str('clientName'),
      status: json.readEnum(
        'status',
        AdvanceProjectStatus.values,
        AdvanceProjectStatus.unknown,
      ),
    ),
  );

  final AdvanceProject _project;

  Json toJson() => {
    'id': _project.id,
    'name': _project.name,
    'clientId': _project.clientId,
    'clientName': _project.clientName,
    'status': enumToWire(_project.status),
  };

  AdvanceProject toEntity() => _project;
}

/// `ProjectDetailDto` reduced to the project and its advance balance.
final class AdvanceProjectSummaryModel {
  const AdvanceProjectSummaryModel(this._summary);

  factory AdvanceProjectSummaryModel.fromJson(Json json) {
    final balance = json.object('balance');
    return AdvanceProjectSummaryModel(
      AdvanceProjectSummary(
        project: AdvanceProjectModel.fromJson(
          json.object('project'),
        ).toEntity(),
        advancesReceived: balance.decimal('advancesReceived'),
        balance: balance.decimal('balance'),
      ),
    );
  }

  final AdvanceProjectSummary _summary;

  Json toJson() => {
    'project': AdvanceProjectModel(_summary.project).toJson(),
    'balance': {
      'advancesReceived': decimalToJson(_summary.advancesReceived),
      'balance': decimalToJson(_summary.balance),
    },
  };

  AdvanceProjectSummary toEntity() => _summary;
}

/// The fields of `EmployeeDto` the advance flow needs.
final class AdvanceEmployeeModel {
  const AdvanceEmployeeModel(this._employee);

  factory AdvanceEmployeeModel.fromJson(Json json) => AdvanceEmployeeModel(
    AdvanceEmployee(
      id: json.str('id'),
      fullName: json.str('fullName'),
      role: json.strOrNull('role'),
      isActive: json.boolean('isActive'),
      openAdvances: json.decimal('openAdvances'),
    ),
  );

  final AdvanceEmployee _employee;

  Json toJson() => {
    'id': _employee.id,
    'fullName': _employee.fullName,
    'role': _employee.role,
    'isActive': _employee.isActive,
    'openAdvances': decimalToJson(_employee.openAdvances),
  };

  AdvanceEmployee toEntity() => _employee;
}

/// The fields of `CashAccountDto` the forms need.
final class CashAccountOptionModel {
  const CashAccountOptionModel(this._account);

  factory CashAccountOptionModel.fromJson(Json json) => CashAccountOptionModel(
    CashAccountOption(
      id: json.str('id'),
      name: json.str('name'),
      type: json.readEnum(
        'type',
        CashAccountType.values,
        CashAccountType.unknown,
      ),
      isDefault: json.boolean('isDefault'),
      isActive: json.boolean('isActive'),
    ),
  );

  final CashAccountOption _account;

  Json toJson() => {
    'id': _account.id,
    'name': _account.name,
    'type': enumToWire(_account.type),
    'isDefault': _account.isDefault,
    'isActive': _account.isActive,
  };

  CashAccountOption toEntity() => _account;
}
