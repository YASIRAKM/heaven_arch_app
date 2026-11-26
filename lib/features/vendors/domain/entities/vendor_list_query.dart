import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

/// Filters for `GET /vendors` (`VendorListQuery`).
@immutable
final class VendorListQuery {
  const VendorListQuery({
    this.page = const PageRequest(),
    this.category,
    this.includeArchived = false,
  });

  final PageRequest page;
  final String? category;
  final bool includeArchived;

  @override
  bool operator ==(Object other) =>
      other is VendorListQuery &&
      other.page == page &&
      other.category == category &&
      other.includeArchived == includeArchived;

  @override
  int get hashCode => Object.hash(page, category, includeArchived);
}
