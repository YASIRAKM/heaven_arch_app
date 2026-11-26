import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Display text and tone for the quotation enums. Exhaustive `switch`es, so a
/// new server value is a compile error here until it is handled.

extension QuotationStatusDisplay on QuotationStatus {
  String get label => switch (this) {
    QuotationStatus.draft => 'Draft',
    QuotationStatus.submitted => 'Submitted',
    QuotationStatus.approved => 'Approved',
    QuotationStatus.rejected => 'Rejected',
    QuotationStatus.superseded => 'Superseded',
    QuotationStatus.closed => 'Closed',
    QuotationStatus.unknown => 'Unknown status',
  };

  StatusTone get tone => switch (this) {
    QuotationStatus.draft => StatusTone.neutral,
    QuotationStatus.submitted => StatusTone.warning,
    QuotationStatus.approved => StatusTone.success,
    QuotationStatus.rejected => StatusTone.danger,
    QuotationStatus.superseded => StatusTone.info,
    QuotationStatus.closed => StatusTone.neutral,
    QuotationStatus.unknown => StatusTone.neutral,
  };
}

extension QuotationKindDisplay on QuotationKind {
  String get label => switch (this) {
    QuotationKind.initial => 'Initial quotation',
    QuotationKind.additional => 'Variation',
    QuotationKind.unknown => 'Other',
  };
}

extension QuotationPhaseKindDisplay on QuotationPhaseKind {
  String get label => switch (this) {
    QuotationPhaseKind.construction => 'Construction',
    QuotationPhaseKind.designPermission => 'Design & Permissions',
    QuotationPhaseKind.unknown => 'Other',
  };
}
