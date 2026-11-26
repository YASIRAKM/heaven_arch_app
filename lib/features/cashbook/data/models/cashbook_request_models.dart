import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_json.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';

/// `ManualCashEntryRequest`. Every key is sent; nulls are kept.
final class ManualCashEntryRequestModel {
  const ManualCashEntryRequestModel(this._draft);

  final ManualCashEntryDraft _draft;

  Json toJson() => {
    'accountId': _draft.accountId,
    'entryDate': DateOnly.format(_draft.entryDate),
    'direction': cashbookEnumToWire(_draft.direction),
    'amount': decimalToJson(_draft.amount),
    'description': _draft.description.trim(),
    'projectId': _draft.projectId,
  };
}

/// `CashTransferRequest`. A blank description is sent as null so the
/// server writes its own "Transfer A → B".
final class CashTransferRequestModel {
  const CashTransferRequestModel(this._draft);

  final CashTransferDraft _draft;

  Json toJson() => {
    'fromAccountId': _draft.fromAccountId,
    'toAccountId': _draft.toAccountId,
    'transferDate': DateOnly.format(_draft.transferDate),
    'amount': decimalToJson(_draft.amount),
    'description': blankToNull(_draft.description),
  };
}

/// `ReconcileRequest`.
final class ReconcileRequestModel {
  const ReconcileRequestModel({
    required this.entryIds,
    required this.reconciled,
  });

  final List<String> entryIds;
  final bool reconciled;

  Json toJson() => {'entryIds': entryIds, 'reconciled': reconciled};
}
