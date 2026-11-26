import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_json.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';

/// Wire form of `CashAccountDto`.
final class CashAccountModel {
  const CashAccountModel(this._account);

  factory CashAccountModel.fromJson(Json json) => CashAccountModel(
    CashAccount(
      id: json.str('id'),
      name: json.str('name'),
      type: json.readEnum(
        'type',
        CashAccountType.values,
        CashAccountType.unknown,
      ),
      openingBalance: json.decimal('openingBalance'),
      openingDate: json.date('openingDate'),
      isDefault: json.boolean('isDefault'),
      isActive: json.boolean('isActive'),
      currentBalance: json.decimal('currentBalance'),
    ),
  );

  final CashAccount _account;

  Json toJson() => {
    'id': _account.id,
    'name': _account.name,
    'type': cashbookEnumToWire(_account.type),
    'openingBalance': decimalToJson(_account.openingBalance),
    'openingDate': DateOnly.format(_account.openingDate),
    'isDefault': _account.isDefault,
    'isActive': _account.isActive,
    'currentBalance': decimalToJson(_account.currentBalance),
  };

  CashAccount toEntity() => _account;
}

/// `CashAccountRequest`. The name is trimmed, as the server stores it.
final class CashAccountRequestModel {
  const CashAccountRequestModel(this._draft);

  final CashAccountDraft _draft;

  Json toJson() => {
    'name': _draft.name.trim(),
    'type': cashbookEnumToWire(_draft.type),
    'openingBalance': decimalToJson(_draft.openingBalance),
    'openingDate': DateOnly.format(_draft.openingDate),
    'isDefault': _draft.isDefault,
    'isActive': _draft.isActive,
  };
}
