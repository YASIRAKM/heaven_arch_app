import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_ledger_entry_model.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';

part 'vendor_ledger_model.freezed.dart';
part 'vendor_ledger_model.g.dart';

/// `VendorLedgerDto` on the wire.
@freezed
abstract class VendorLedgerModel with _$VendorLedgerModel {
  const factory VendorLedgerModel({
    required String vendorId,
    required String vendorName,
    @NullableDateOnlyConverter() required DateTime? from,
    @NullableDateOnlyConverter() required DateTime? to,
    @DecimalConverter() required Decimal openingPayable,
    @DecimalConverter() required Decimal credits,
    @DecimalConverter() required Decimal debits,
    @DecimalConverter() required Decimal closingPayable,
    required String signConvention,
    required List<VendorLedgerEntryModel> entries,
  }) = _VendorLedgerModel;

  const VendorLedgerModel._();

  factory VendorLedgerModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerModelFromJson(json);

  VendorLedger toEntity() => VendorLedger(
    vendorId: vendorId,
    vendorName: vendorName,
    from: from,
    to: to,
    openingPayable: openingPayable,
    credits: credits,
    debits: debits,
    closingPayable: closingPayable,
    signConvention: signConvention,
    entries: [for (final entry in entries) entry.toEntity()],
  );
}
