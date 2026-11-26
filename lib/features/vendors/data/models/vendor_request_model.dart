import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';

part 'vendor_request_model.freezed.dart';
part 'vendor_request_model.g.dart';

/// `VendorRequest` on the wire (create and update).
@freezed
abstract class VendorRequestModel with _$VendorRequestModel {
  const factory VendorRequestModel({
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
  }) = _VendorRequestModel;

  factory VendorRequestModel.fromDraft(VendorDraft draft) => VendorRequestModel(
    name: draft.name,
    contactPerson: draft.contactPerson,
    phone: draft.phone,
    email: draft.email,
    category: draft.category,
    address: draft.address,
    gstin: draft.gstin,
    openingBalance: draft.openingBalance,
    openingBalanceDate: draft.openingBalanceDate,
    notes: draft.notes,
  );

  factory VendorRequestModel.fromJson(Map<String, dynamic> json) =>
      _$VendorRequestModelFromJson(json);
}
