import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_wire_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';

part 'vendor_cash_account_model.freezed.dart';
part 'vendor_cash_account_model.g.dart';

/// The fields of `CashAccountDto` the vendor payment form needs. Balances and
/// opening details are ignored.
@freezed
abstract class VendorCashAccountModel with _$VendorCashAccountModel {
  const factory VendorCashAccountModel({
    required String id,
    required String name,
    required String type,
    required bool isDefault,
    required bool isActive,
  }) = _VendorCashAccountModel;

  const VendorCashAccountModel._();

  factory VendorCashAccountModel.fromJson(Map<String, dynamic> json) =>
      _$VendorCashAccountModelFromJson(json);

  VendorCashAccount toEntity() => VendorCashAccount(
    id: id,
    name: name,
    type: cashAccountTypeFromWire(type),
    isDefault: isDefault,
    isActive: isActive,
  );
}
