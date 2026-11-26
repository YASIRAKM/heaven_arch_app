import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_wire_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_entry.dart';

part 'vendor_ledger_entry_model.freezed.dart';
part 'vendor_ledger_entry_model.g.dart';

/// `VendorLedgerEntryDto` on the wire. Enums stay strings until [toEntity].
@freezed
abstract class VendorLedgerEntryModel with _$VendorLedgerEntryModel {
  const factory VendorLedgerEntryModel({
    required String id,
    @DateOnlyConverter() required DateTime entryDate,
    required String direction,
    required String kind,
    @DecimalConverter() required Decimal amount,
    required String description,
    required String sourceType,
    required String sourceId,
    required String? projectId,
    required String? reversesEntryId,
    required bool isReversed,
    @DecimalConverter() required Decimal runningPayable,
  }) = _VendorLedgerEntryModel;

  const VendorLedgerEntryModel._();

  factory VendorLedgerEntryModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerEntryModelFromJson(json);

  VendorLedgerEntry toEntity() => VendorLedgerEntry(
    id: id,
    entryDate: entryDate,
    direction: ledgerDirectionFromWire(direction),
    kind: vendorLedgerKindFromWire(kind),
    amount: amount,
    description: description,
    sourceType: sourceType,
    sourceId: sourceId,
    projectId: projectId,
    reversesEntryId: reversesEntryId,
    isReversed: isReversed,
    runningPayable: runningPayable,
  );
}
