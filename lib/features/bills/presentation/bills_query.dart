import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';

/// Reads the `/money/bills` status filter (`BillsQueryKeys.status` in
/// `routes.dart`). Unknown values mean "all".
abstract final class BillsQueryParsing {
  static MaterialBillStatus? status(String? value) => switch (value) {
    'draft' => MaterialBillStatus.draft,
    'reviewed' => MaterialBillStatus.reviewed,
    'posted' => MaterialBillStatus.posted,
    'voided' => MaterialBillStatus.voided,
    _ => null,
  };
}
