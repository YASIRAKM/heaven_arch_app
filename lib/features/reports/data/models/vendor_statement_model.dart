import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/report_meta_model.dart';
import 'package:heavens_architecture/features/reports/data/models/wire_enum.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vendor_statement.dart';

part 'vendor_statement_model.freezed.dart';
part 'vendor_statement_model.g.dart';

/// Wire form of `VendorStatementDto`.
@freezed
abstract class VendorStatementModel with _$VendorStatementModel {
  const factory VendorStatementModel({
    required ReportMetaModel meta,
    required StatementVendorModel vendor,
    required VendorLedgerModel ledger,
    required List<VendorBillLineModel> bills,
  }) = _VendorStatementModel;

  const VendorStatementModel._();

  factory VendorStatementModel.fromJson(Map<String, dynamic> json) =>
      _$VendorStatementModelFromJson(json);

  VendorStatement toEntity() => VendorStatement(
    meta: meta.toEntity(),
    vendor: vendor.toEntity(),
    ledger: ledger.toEntity(),
    bills: [for (final bill in bills) bill.toEntity()],
  );
}

/// The `VendorDto` fields a statement needs; other keys are ignored.
@freezed
abstract class StatementVendorModel with _$StatementVendorModel {
  const factory StatementVendorModel({
    required String id,
    required String name,
    @DecimalConverter() required Decimal remainingPayable,
    String? contactPerson,
    String? phone,
    String? category,
    String? gstin,
  }) = _StatementVendorModel;

  const StatementVendorModel._();

  factory StatementVendorModel.fromJson(Map<String, dynamic> json) =>
      _$StatementVendorModelFromJson(json);

  StatementVendor toEntity() => StatementVendor(
    id: id,
    name: name,
    remainingPayable: remainingPayable,
    contactPerson: contactPerson,
    phone: phone,
    category: category,
    gstin: gstin,
  );
}

/// Wire form of `VendorLedgerDto`.
@freezed
abstract class VendorLedgerModel with _$VendorLedgerModel {
  const factory VendorLedgerModel({
    required String vendorId,
    required String vendorName,
    @DecimalConverter() required Decimal openingPayable,
    @DecimalConverter() required Decimal credits,
    @DecimalConverter() required Decimal debits,
    @DecimalConverter() required Decimal closingPayable,
    required String signConvention,
    required List<VendorLedgerEntryModel> entries,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
  }) = _VendorLedgerModel;

  const VendorLedgerModel._();

  factory VendorLedgerModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerModelFromJson(json);

  VendorLedger toEntity() => VendorLedger(
    vendorId: vendorId,
    vendorName: vendorName,
    openingPayable: openingPayable,
    credits: credits,
    debits: debits,
    closingPayable: closingPayable,
    signConvention: signConvention,
    entries: [for (final entry in entries) entry.toEntity()],
    from: from,
    to: to,
  );
}

/// Wire form of `VendorLedgerEntryDto`.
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
    required bool isReversed,
    @DecimalConverter() required Decimal runningPayable,
    String? projectId,
    String? reversesEntryId,
  }) = _VendorLedgerEntryModel;

  const VendorLedgerEntryModel._();

  factory VendorLedgerEntryModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerEntryModelFromJson(json);

  VendorLedgerEntry toEntity() => VendorLedgerEntry(
    id: id,
    entryDate: entryDate,
    direction: WireEnum.parse(
      LedgerDirection.values,
      direction,
      LedgerDirection.unknown,
    ),
    kind: WireEnum.parse(
      VendorLedgerKind.values,
      kind,
      VendorLedgerKind.unknown,
      // `return` is a Dart keyword, so the member is `returned`.
      aliases: const {'Return': VendorLedgerKind.returned},
    ),
    amount: amount,
    description: description,
    sourceType: sourceType,
    sourceId: sourceId,
    isReversed: isReversed,
    runningPayable: runningPayable,
    projectId: projectId,
    reversesEntryId: reversesEntryId,
  );
}

/// Wire form of `VendorBillRow`.
@freezed
abstract class VendorBillLineModel with _$VendorBillLineModel {
  const factory VendorBillLineModel({
    required String billId,
    required String billNumber,
    @DateOnlyConverter() required DateTime billDate,
    required String status,
    @DecimalConverter() required Decimal netAmount,
    @DecimalConverter() required Decimal returns,
    String? projectName,
  }) = _VendorBillLineModel;

  const VendorBillLineModel._();

  factory VendorBillLineModel.fromJson(Map<String, dynamic> json) =>
      _$VendorBillLineModelFromJson(json);

  VendorBillLine toEntity() => VendorBillLine(
    billId: billId,
    billNumber: billNumber,
    billDate: billDate,
    status: WireEnum.parse(
      ReportBillStatus.values,
      status,
      ReportBillStatus.unknown,
    ),
    netAmount: netAmount,
    returns: returns,
    projectName: projectName,
  );
}
