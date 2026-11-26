import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Text and tone for a bill's status, from an exhaustive switch.
extension BillStatusLabel on MaterialBillStatus {
  String get label => switch (this) {
    MaterialBillStatus.draft => 'Draft',
    MaterialBillStatus.reviewed => 'Reviewed',
    MaterialBillStatus.posted => 'Posted',
    MaterialBillStatus.voided => 'Voided',
    MaterialBillStatus.unknown => 'Unknown status',
  };

  StatusTone get tone => switch (this) {
    MaterialBillStatus.draft => StatusTone.neutral,
    MaterialBillStatus.reviewed => StatusTone.warning,
    MaterialBillStatus.posted => StatusTone.success,
    MaterialBillStatus.voided => StatusTone.danger,
    MaterialBillStatus.unknown => StatusTone.neutral,
  };
}

/// How the bill was entered.
extension BillSourceLabel on CaptureMode {
  String get sourceLabel => switch (this) {
    CaptureMode.manual => 'Manual entry',
    CaptureMode.image => 'Photo',
    CaptureMode.pdf => 'PDF',
    CaptureMode.voice => 'Voice note',
    CaptureMode.unknown => 'Other source',
  };
}
