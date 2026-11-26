import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/expense_kind.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';

/// PascalCase wire values of the API enums used by this feature. Models keep
/// the raw string; these map it, falling back to `unknown` so a new server
/// value cannot crash an older app.
abstract final class MaterialsWireEnums {
  static const Map<String, MaterialBillStatus> _billStatus = {
    'Draft': MaterialBillStatus.draft,
    'Reviewed': MaterialBillStatus.reviewed,
    'Posted': MaterialBillStatus.posted,
    'Voided': MaterialBillStatus.voided,
  };

  static const Map<String, CaptureMode> _captureMode = {
    'Manual': CaptureMode.manual,
    'Image': CaptureMode.image,
    'Pdf': CaptureMode.pdf,
    'Voice': CaptureMode.voice,
  };

  static const Map<String, CaptureTarget> _captureTarget = {
    'MaterialBill': CaptureTarget.materialBill,
    'Expense': CaptureTarget.expense,
  };

  static const Map<String, CaptureState> _captureState = {
    'Processing': CaptureState.processing,
    'NeedsReview': CaptureState.needsReview,
    'Confirmed': CaptureState.confirmed,
    'Rejected': CaptureState.rejected,
    'Failed': CaptureState.failed,
  };

  static const Map<String, ExpenseKind> _expenseKind = {
    'Asset': ExpenseKind.asset,
    'Overhead': ExpenseKind.overhead,
    'SiteExpense': ExpenseKind.siteExpense,
  };

  static MaterialBillStatus billStatus(String? value) =>
      _billStatus[value] ?? MaterialBillStatus.unknown;

  static CaptureMode captureMode(String? value) =>
      _captureMode[value] ?? CaptureMode.unknown;

  static CaptureTarget captureTarget(String? value) =>
      _captureTarget[value] ?? CaptureTarget.unknown;

  static CaptureState captureState(String? value) =>
      _captureState[value] ?? CaptureState.unknown;

  static ExpenseKind? expenseKind(String? value) =>
      value == null ? null : (_expenseKind[value] ?? ExpenseKind.unknown);

  /// Wire value to send, or null for `unknown` (never sent).
  static String? billStatusToWire(MaterialBillStatus value) =>
      _keyOf(_billStatus, value);

  static String? captureModeToWire(CaptureMode value) =>
      _keyOf(_captureMode, value);

  static String? captureTargetToWire(CaptureTarget value) =>
      _keyOf(_captureTarget, value);

  static String? captureStateToWire(CaptureState value) =>
      _keyOf(_captureState, value);

  static String? expenseKindToWire(ExpenseKind? value) =>
      value == null ? null : _keyOf(_expenseKind, value);

  static String? _keyOf<V>(Map<String, V> map, V value) {
    for (final MapEntry(:key, value: v) in map.entries) {
      if (v == value) return key;
    }
    return null;
  }
}
