import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';

part 'vendor_model.freezed.dart';
part 'vendor_model.g.dart';

/// `VendorDto` on the wire.
@freezed
abstract class VendorModel with _$VendorModel {
  const factory VendorModel({
    required String id,
    required String name,
    required String? contactPerson,
    required String? phone,
    required String? email,
    required String? category,
    required String? address,
    required String? gstin,
    @DecimalConverter() required Decimal openingBalance,
    @NullableDateOnlyConverter() required DateTime? openingBalanceDate,
    required String? notes,
    required bool isArchived,
    @DecimalConverter() required Decimal remainingPayable,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    @UtcDateTimeConverter() required DateTime updatedAtUtc,
  }) = _VendorModel;

  const VendorModel._();

  factory VendorModel.fromJson(Map<String, dynamic> json) =>
      _$VendorModelFromJson(json);

  Vendor toEntity() => Vendor(
    id: id,
    name: name,
    contactPerson: contactPerson,
    phone: phone,
    email: email,
    category: category,
    address: address,
    gstin: gstin,
    openingBalance: openingBalance,
    openingBalanceDate: openingBalanceDate,
    notes: notes,
    isArchived: isArchived,
    remainingPayable: remainingPayable,
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
