import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vendor_directory_controller.g.dart';

/// Search text and page of the vendor directory. The archived filter lives in
/// the URL (`?status=all`) because it defines the view.
@immutable
final class VendorDirectoryQuery {
  const VendorDirectoryQuery({this.search = '', this.page = 1});

  final String search;
  final int page;

  @override
  bool operator ==(Object other) =>
      other is VendorDirectoryQuery &&
      other.search == search &&
      other.page == page;

  @override
  int get hashCode => Object.hash(search, page);
}

@riverpod
class VendorDirectoryQueryController extends _$VendorDirectoryQueryController {
  /// Typing waits this long before a request, so each keystroke is not one.
  static const searchDebounce = Duration(milliseconds: 300);

  Timer? _debounce;

  @override
  VendorDirectoryQuery build() {
    ref.onDispose(() => _debounce?.cancel());
    return const VendorDirectoryQuery();
  }

  /// A new search starts again at page 1.
  void setSearch(String value) {
    _debounce?.cancel();
    _debounce = Timer(searchDebounce, () {
      if (!ref.mounted) return;
      final search = value.trim();
      if (search == state.search) return;
      state = VendorDirectoryQuery(search: search);
    });
  }

  void setPage(int page) {
    if (page < 1 || page == state.page) return;
    state = VendorDirectoryQuery(search: state.search, page: page);
  }
}

/// One page of the directory for the current search and page. Watches the
/// ledger revision because each row shows the server's current payable.
@Riverpod(retry: noAutoRetry)
Future<Paged<Vendor>> vendorDirectory(
  Ref ref, {
  required bool includeArchived,
}) async {
  ref.watch(ledgerRevisionProvider);
  final query = ref.watch(vendorDirectoryQueryControllerProvider);
  final result = await ref
      .watch(getVendorsProvider)
      .call(
        VendorListQuery(
          page: PageRequest(page: query.page, search: query.search),
          includeArchived: includeArchived,
        ),
      );
  return valueOrThrow(result);
}
