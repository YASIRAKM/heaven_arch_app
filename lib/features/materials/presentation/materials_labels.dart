import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Text and tone for the bill status, from an exhaustive switch.
extension MaterialBillStatusLabel on MaterialBillStatus {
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

extension CaptureStateLabel on CaptureState {
  String get label => switch (this) {
    CaptureState.processing => 'Processing',
    CaptureState.needsReview => 'Needs review',
    CaptureState.confirmed => 'Confirmed',
    CaptureState.rejected => 'Rejected',
    CaptureState.failed => 'Failed',
    CaptureState.unknown => 'Unknown state',
  };

  StatusTone get tone => switch (this) {
    CaptureState.processing => StatusTone.info,
    CaptureState.needsReview => StatusTone.warning,
    CaptureState.confirmed => StatusTone.success,
    CaptureState.rejected => StatusTone.danger,
    CaptureState.failed => StatusTone.danger,
    CaptureState.unknown => StatusTone.neutral,
  };
}

extension CaptureModeLabel on CaptureMode {
  String get label => switch (this) {
    CaptureMode.manual => 'Manual entry',
    CaptureMode.image => 'Photo',
    CaptureMode.pdf => 'PDF',
    CaptureMode.voice => 'Voice note',
    CaptureMode.unknown => 'Other source',
  };
}

extension CaptureTargetLabel on CaptureTarget {
  String get label => switch (this) {
    CaptureTarget.materialBill => 'Material bill',
    CaptureTarget.expense => 'Expense',
    CaptureTarget.unknown => 'Other',
  };
}
