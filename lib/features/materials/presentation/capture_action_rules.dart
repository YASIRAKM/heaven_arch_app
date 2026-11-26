import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';

/// Which capture actions to offer, from `CaptureService`'s state checks and
/// the endpoint roles. The server re-checks every one of them.
final class CaptureActionRules {
  const CaptureActionRules(this.capture, this.permissions);

  final Capture capture;
  final MaterialsPermissions permissions;

  bool get _open => switch (capture.state) {
    CaptureState.processing ||
    CaptureState.needsReview ||
    CaptureState.failed => true,
    CaptureState.confirmed ||
    CaptureState.rejected ||
    CaptureState.unknown => false,
  };

  /// `PUT /captures/{id}/review`: not for confirmed or rejected captures.
  /// Only material bill drafts are edited here.
  bool get canReview =>
      permissions.canDoSiteWork &&
      _open &&
      capture.target == CaptureTarget.materialBill;

  /// `POST /captures/{id}/reject`.
  bool get canReject => permissions.canDoSiteWork && _open;

  /// `POST /captures/{id}/reprocess`.
  bool get canReprocess => permissions.canDoSiteWork && _open;

  /// Shown at all: Owner or Administrator on a capture that is neither
  /// confirmed nor rejected (`CaptureService.ConfirmAsync`).
  bool get showConfirm => permissions.canConfirmCaptures && _open;

  /// Why confirm is disabled, or null when it can be tried. The server
  /// re-checks the review and the draft's vendor, number, date and lines.
  String? get confirmBlockedReason {
    if (capture.target != CaptureTarget.materialBill) {
      // Confirming an expense needs a cash account choice, and which module
      // confirms expense captures is an open question (tracker B6).
      return 'Expense captures are confirmed with a cash account choice, '
          'which this screen does not ask for.';
    }
    if (capture.reviewedAtUtc == null) {
      return 'Save a review of the draft before confirming it.';
    }
    if (capture.reviewedNetAmount == null) {
      return 'The reviewed draft has no calculable net yet. Add its lines.';
    }
    return null;
  }
}
