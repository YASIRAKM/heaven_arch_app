import 'package:flutter/foundation.dart';

/// Server counts for the materials header. "Net bills" from the prototype
/// is omitted: the API has no aggregate endpoint and summing every page is
/// not allowed (`flutter-quality.md`, paging).
@immutable
final class MaterialsMetrics {
  const MaterialsMetrics({
    required this.billsThisMonth,
    required this.drafts,
    required this.capturesToReview,
  });

  final int billsThisMonth;
  final int drafts;

  /// Null when the role cannot read captures.
  final int? capturesToReview;

  @override
  bool operator ==(Object other) =>
      other is MaterialsMetrics &&
      other.billsThisMonth == billsThisMonth &&
      other.drafts == drafts &&
      other.capturesToReview == capturesToReview;

  @override
  int get hashCode => Object.hash(billsThisMonth, drafts, capturesToReview);
}
