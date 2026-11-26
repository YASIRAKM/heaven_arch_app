import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/vendors/presentation/pages/vendor_dialogs.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_access.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_directory_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_directory_view.dart';

/// `/money/vendors`. The archived filter comes from the URL so it survives a
/// web refresh; search and page live in the query controller.
class VendorDirectoryPage extends ConsumerWidget {
  const VendorDirectoryPage({required this.filter, super.key});

  final VendorDirectoryFilter filter;

  /// Reads the filter from the route's query.
  static VendorDirectoryFilter filterFrom(Uri uri) =>
      uri.queryParameters[VendorRouteQuery.status] == VendorRouteQuery.statusAll
      ? VendorDirectoryFilter.includingArchived
      : VendorDirectoryFilter.active;

  bool get _includeArchived =>
      filter == VendorDirectoryFilter.includingArchived;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(vendorDirectoryQueryControllerProvider);
    final records = ref.watch(
      vendorDirectoryProvider(includeArchived: _includeArchived),
    );
    final canManage = ref.watch(canManageVendorsProvider);
    return VendorDirectoryView(
      records: records,
      filter: filter,
      search: query.search,
      onSearchChanged: (value) => ref
          .read(vendorDirectoryQueryControllerProvider.notifier)
          .setSearch(value),
      onPageChanged: (page) => ref
          .read(vendorDirectoryQueryControllerProvider.notifier)
          .setPage(page),
      onFilterChanged: (next) {
        if (next == filter) return;
        ref.read(vendorDirectoryQueryControllerProvider.notifier).setPage(1);
        context.goNamed(
          AppRoutes.vendorsName,
          queryParameters: next == VendorDirectoryFilter.includingArchived
              ? const {VendorRouteQuery.status: VendorRouteQuery.statusAll}
              : const {},
        );
      },
      onRetry: () => ref.invalidate(
        vendorDirectoryProvider(includeArchived: _includeArchived),
      ),
      onOpenVendor: (vendor) => context.goNamed(
        AppRoutes.vendorDetailName,
        pathParameters: {RouteParams.vendorId: vendor.id},
      ),
      onAddVendor: canManage ? () => _addVendor(context, ref) : null,
    );
  }

  Future<void> _addVendor(BuildContext context, WidgetRef ref) async {
    final vendor = await showVendorEditorDialog(context, ref);
    if (vendor == null || !context.mounted) return;
    context
      ..showSnackBar('Vendor ${vendor.name} added.')
      ..goNamed(
        AppRoutes.vendorDetailName,
        pathParameters: {RouteParams.vendorId: vendor.id},
      );
  }
}
