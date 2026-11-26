import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';

/// Which records the materials list shows.
enum MaterialsView { bills, captures }

abstract final class MaterialsQueryParsing {
  static MaterialsView view(String? value) =>
      value == MaterialsQueryKeys.capturesView
      ? MaterialsView.captures
      : MaterialsView.bills;

  static MaterialBillStatus? status(String? value) => switch (value) {
    'draft' => MaterialBillStatus.draft,
    'reviewed' => MaterialBillStatus.reviewed,
    'posted' => MaterialBillStatus.posted,
    'voided' => MaterialBillStatus.voided,
    _ => null,
  };

  static CaptureState? captureState(String? value) => switch (value) {
    'processing' => CaptureState.processing,
    'needsReview' => CaptureState.needsReview,
    'confirmed' => CaptureState.confirmed,
    'rejected' => CaptureState.rejected,
    'failed' => CaptureState.failed,
    _ => null,
  };
}
