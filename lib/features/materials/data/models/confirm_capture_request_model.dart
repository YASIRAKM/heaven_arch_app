import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';

part 'confirm_capture_request_model.freezed.dart';
part 'confirm_capture_request_model.g.dart';

/// `ConfirmCaptureRequest` body.
@freezed
abstract class ConfirmCaptureRequestModel with _$ConfirmCaptureRequestModel {
  const factory ConfirmCaptureRequestModel({
    @NullableDecimalConverter() required Decimal? confirmedNetAmount,
    required String? cashAccountId,
    required bool paidFromCashAccount,
  }) = _ConfirmCaptureRequestModel;

  factory ConfirmCaptureRequestModel.fromInput(ConfirmCaptureInput input) =>
      ConfirmCaptureRequestModel(
        confirmedNetAmount: input.confirmedNetAmount,
        cashAccountId: input.cashAccountId,
        paidFromCashAccount: input.paidFromCashAccount,
      );

  factory ConfirmCaptureRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ConfirmCaptureRequestModelFromJson(json);
}
