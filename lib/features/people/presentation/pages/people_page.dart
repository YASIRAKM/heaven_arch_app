import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_permissions.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_route_query.dart';
import 'package:heavens_architecture/features/people/presentation/pages/employee_form_dialog.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_counts_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_list_controller.dart';
import 'package:heavens_architecture/features/people/presentation/widgets/people_list_view.dart';

/// `/operations/people`: binds the directory to its controllers. The view
/// state ([query]) comes from the URL and every change goes back into it.
class PeoplePage extends ConsumerStatefulWidget {
  const PeoplePage({required this.query, super.key});

  final PeopleRouteQuery query;

  @override
  ConsumerState<PeoplePage> createState() => _PeoplePageState();
}

class _PeoplePageState extends ConsumerState<PeoplePage> {
  static const _searchDelay = Duration(milliseconds: 350);

  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _go(PeopleRouteQuery query) => context.goNamed(
    AppRoutes.peopleName,
    queryParameters: query.toQueryParameters(),
  );

  // Waits for a pause in typing so each keystroke is not a request.
  void _onSearchChanged(String text) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(_searchDelay, () {
      if (!mounted || text.trim() == widget.query.search) return;
      _go(widget.query.withSearch(text));
    });
  }

  void _open(Employee employee) => context.goNamed(
    AppRoutes.employeeDetailName,
    pathParameters: {RouteParams.employeeId: employee.id},
  );

  Future<void> _add() async {
    final saved = await showEmployeeFormDialog(context, ref);
    if (saved != null && mounted) {
      context.showSnackBar('${saved.fullName} added to the directory.');
    }
  }

  void _retry() {
    ref
      ..invalidate(
        employeeListControllerProvider(widget.query.toListQuery()),
      )
      ..invalidate(employeeCountsControllerProvider);
  }

  @override
  Widget build(BuildContext context) {
    final query = widget.query;
    final records = ref.watch(
      employeeListControllerProvider(query.toListQuery()),
    );
    final counts = ref.watch(employeeCountsControllerProvider);
    final canManage = PeoplePermissions.canManage(
      ref.watch(currentUserRoleProvider),
    );
    return PeopleListView(
      records: records,
      counts: counts,
      query: query,
      onSearchChanged: _onSearchChanged,
      onFilterChanged: (filter) => _go(query.withFilter(filter)),
      onPageChanged: (page) => _go(query.withPage(page)),
      onOpen: _open,
      onRetry: _retry,
      onAdd: canManage ? () => unawaited(_add()) : null,
    );
  }
}
