import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'vendor_statement.freezed.dart';

/// A vendor's payable ledger and bills over a period (`VendorStatementDto`).
@freezed
abstract class VendorStatement with _$VendorStatement {
  const factory VendorStatement({
    required ReportMeta meta,
    required StatementVendor vendor,
    required VendorLedger ledger,
    required List<VendorBillLine> bills,
  }) = _VendorStatement;
}

/// The vendor fields a statement shows (from `VendorDto`).
@freezed
abstract class StatementVendor with _$StatementVendor {
  const factory StatementVendor({
    required String id,
    required String name,
    required Decimal remainingPayable,
    String? contactPerson,
    String? phone,
    String? category,
    String? gstin,
  }) = _StatementVendor;
}

/// Opening payable, credits, debits, closing payable (`VendorLedgerDto`).
@freezed
abstract class VendorLedger with _$VendorLedger {
  const factory VendorLedger({
    required String vendorId,
    required String vendorName,
    required Decimal openingPayable,
    required Decimal credits,
    required Decimal debits,
    required Decimal closingPayable,
    required String signConvention,
    required List<VendorLedgerEntry> entries,
    DateTime? from,
    DateTime? to,
  }) = _VendorLedger;
}

/// One vendor ledger entry with the server's running payable.
@freezed
abstract class VendorLedgerEntry with _$VendorLedgerEntry {
  const factory VendorLedgerEntry({
    required String id,
    required DateTime entryDate,
    required LedgerDirection direction,
    required VendorLedgerKind kind,
    required Decimal amount,
    required String description,
    required String sourceType,
    required String sourceId,
    required bool isReversed,
    required Decimal runningPayable,
    String? projectId,
    String? reversesEntryId,
  }) = _VendorLedgerEntry;
}

/// A bill of any status listed on the statement for reference
/// (`VendorBillRow`).
@freezed
abstract class VendorBillLine with _$VendorBillLine {
  const factory VendorBillLine({
    required String billId,
    required String billNumber,
    required DateTime billDate,
    required ReportBillStatus status,
    required Decimal netAmount,
    required Decimal returns,
    String? projectName,
  }) = _VendorBillLine;
}
