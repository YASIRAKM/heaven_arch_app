import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_json.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';

/// Wire form of `CashbookEntryDto`.
final class CashbookEntryModel {
  const CashbookEntryModel(this._entry);

  factory CashbookEntryModel.fromJson(Json json) => CashbookEntryModel(
    CashbookEntry(
      id: json.str('id'),
      entryDate: json.date('entryDate'),
      accountId: json.str('accountId'),
      accountName: json.str('accountName'),
      direction: json.readEnum(
        'direction',
        CashDirection.values,
        CashDirection.unknown,
      ),
      amount: json.decimal('amount'),
      description: json.str('description'),
      sourceType: json.str('sourceType'),
      sourceId: json.str('sourceId'),
      projectId: json.strOrNull('projectId'),
      reconciliationState: json.readEnum(
        'reconciliationState',
        ReconciliationState.values,
        ReconciliationState.unknown,
      ),
      reversesEntryId: json.strOrNull('reversesEntryId'),
      isReversed: json.boolean('isReversed'),
    ),
  );

  final CashbookEntry _entry;

  Json toJson() => {
    'id': _entry.id,
    'entryDate': DateOnly.format(_entry.entryDate),
    'accountId': _entry.accountId,
    'accountName': _entry.accountName,
    'direction': cashbookEnumToWire(_entry.direction),
    'amount': decimalToJson(_entry.amount),
    'description': _entry.description,
    'sourceType': _entry.sourceType,
    'sourceId': _entry.sourceId,
    'projectId': _entry.projectId,
    'reconciliationState': cashbookEnumToWire(_entry.reconciliationState),
    'reversesEntryId': _entry.reversesEntryId,
    'isReversed': _entry.isReversed,
  };

  CashbookEntry toEntity() => _entry;
}

/// Wire form of `CashbookAccountSummaryDto`.
final class CashbookAccountSummaryModel {
  const CashbookAccountSummaryModel(this._summary);

  factory CashbookAccountSummaryModel.fromJson(Json json) =>
      CashbookAccountSummaryModel(
        CashbookAccountSummary(
          accountId: json.str('accountId'),
          name: json.str('name'),
          type: json.readEnum(
            'type',
            CashAccountType.values,
            CashAccountType.unknown,
          ),
          opening: json.decimal('opening'),
          inflows: json.decimal('inflows'),
          outflows: json.decimal('outflows'),
          closing: json.decimal('closing'),
        ),
      );

  final CashbookAccountSummary _summary;

  Json toJson() => {
    'accountId': _summary.accountId,
    'name': _summary.name,
    'type': cashbookEnumToWire(_summary.type),
    'opening': decimalToJson(_summary.opening),
    'inflows': decimalToJson(_summary.inflows),
    'outflows': decimalToJson(_summary.outflows),
    'closing': decimalToJson(_summary.closing),
  };

  CashbookAccountSummary toEntity() => _summary;
}

/// Wire form of `CashbookDto`.
final class CashbookModel {
  const CashbookModel(this._cashbook);

  factory CashbookModel.fromJson(Json json) => CashbookModel(
    Cashbook(
      from: json.date('from'),
      to: json.date('to'),
      accountId: json.strOrNull('accountId'),
      opening: json.decimal('opening'),
      inflows: json.decimal('inflows'),
      outflows: json.decimal('outflows'),
      closing: json.decimal('closing'),
      rule: json.str('rule'),
      accounts: [
        for (final a in json.objects('accounts'))
          CashbookAccountSummaryModel.fromJson(a).toEntity(),
      ],
      entries: [
        for (final e in json.objects('entries'))
          CashbookEntryModel.fromJson(e).toEntity(),
      ],
    ),
  );

  final Cashbook _cashbook;

  Json toJson() => {
    'from': DateOnly.format(_cashbook.from),
    'to': DateOnly.format(_cashbook.to),
    'accountId': _cashbook.accountId,
    'opening': decimalToJson(_cashbook.opening),
    'inflows': decimalToJson(_cashbook.inflows),
    'outflows': decimalToJson(_cashbook.outflows),
    'closing': decimalToJson(_cashbook.closing),
    'rule': _cashbook.rule,
    'accounts': [
      for (final a in _cashbook.accounts)
        CashbookAccountSummaryModel(a).toJson(),
    ],
    'entries': [
      for (final e in _cashbook.entries) CashbookEntryModel(e).toJson(),
    ],
  };

  Cashbook toEntity() => _cashbook;
}
