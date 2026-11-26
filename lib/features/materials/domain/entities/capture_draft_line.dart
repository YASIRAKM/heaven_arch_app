import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'capture_draft_line.freezed.dart';

/// `CaptureDraftLine`: one editable line of a capture draft.
@freezed
abstract class CaptureDraftLine with _$CaptureDraftLine {
  const factory CaptureDraftLine({
    required String itemName,
    required Decimal quantity,
    required String unit,
    required Decimal rate,
    required bool isReturn,
  }) = _CaptureDraftLine;
}
