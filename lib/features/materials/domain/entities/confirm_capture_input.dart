import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'confirm_capture_input.freezed.dart';

/// `ConfirmCaptureRequest`. For a material bill [confirmedNetAmount] must
/// equal the server's net of the reviewed draft. The cash account fields
/// apply to expense captures only.
@freezed
abstract class ConfirmCaptureInput with _$ConfirmCaptureInput {
  const factory ConfirmCaptureInput({
    required Decimal? confirmedNetAmount,
    String? cashAccountId,
    @Default(true) bool paidFromCashAccount,
  }) = _ConfirmCaptureInput;
}
