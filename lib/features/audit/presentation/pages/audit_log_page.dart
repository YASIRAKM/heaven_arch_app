import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/presentation/audit_permissions.dart';
import 'package:heavens_architecture/features/audit/presentation/models/audit_filter.dart';
import 'package:heavens_architecture/features/audit/presentation/providers/audit_log_controller.dart';
import 'package:heavens_architecture/features/audit/presentation/widgets/audit_log_view.dart';

/// The audit log route. Filters come from the URL query and every filter or
/// page change is a navigation, so a refresh or a shared link keeps them.
class AuditLogPage extends ConsumerWidget {
  const AuditLogPage({required this.filter, super.key});

  final AuditFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final refused = isAuditRefused(ref.watch(currentUserRoleProvider));
    final events = refused
        ? const AsyncLoading<Paged<AuditEvent>>()
        : ref.watch(auditLogControllerProvider(filter));

    void show(AuditFilter next) {
      // A new Uri, not `replace`: `replace(queryParameters: null)` would
      // keep the old filters when the user clears them.
      final query = next.toQuery();
      final path = GoRouterState.of(context).uri.path;
      context.go(
        Uri(
          path: path,
          queryParameters: query.isEmpty ? null : query,
        ).toString(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Audit log'),
        leading: BackButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(AppRoutes.home),
        ),
      ),
      body: SafeArea(
        child: AuditLogView(
          filter: filter,
          events: events,
          isRefused: refused,
          onApplyFilter: (next) => show(next.withPage(1)),
          onPage: (page) => show(filter.withPage(page)),
          onRetry: () => ref.invalidate(auditLogControllerProvider(filter)),
        ),
      ),
    );
  }
}
