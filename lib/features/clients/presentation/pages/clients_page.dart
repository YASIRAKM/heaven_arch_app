import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/client_form_dialog.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_permissions.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_list_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/clients_list_view.dart';

/// `/clients`: binds the directory to its controllers. Filter, search and
/// page live in the URL ([args]), so the view survives a refresh.
class ClientsPage extends ConsumerStatefulWidget {
  const ClientsPage({this.args = const ClientsListArgs(), super.key});

  final ClientsListArgs args;

  @override
  ConsumerState<ClientsPage> createState() => _ClientsPageState();
}

class _ClientsPageState extends ConsumerState<ClientsPage> {
  static const _searchDelay = Duration(milliseconds: 350);

  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _show(ClientsListArgs args) => context.goNamed(
    AppRoutes.clientsName,
    queryParameters: args.toQueryParameters(),
  );

  void _onSearchChanged(String text) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(_searchDelay, () {
      if (!mounted) return;
      final search = text.trim();
      if (search == widget.args.search) return;
      _show(widget.args.copyWith(search: search, page: 1));
    });
  }

  void _openClient(Client client) => context.goNamed(
    AppRoutes.clientProfileName,
    pathParameters: {RouteParams.clientId: client.id},
  );

  Future<void> _addClient() async {
    final saved = await showClientFormDialog(context);
    if (saved == null || !mounted) return;
    context.showSnackBar('${saved.name} added');
    _openClient(saved);
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.args;
    final canManage = ref.watch(canManageClientsForSessionProvider);
    return ClientsListView(
      clients: ref.watch(clientsListControllerProvider(args)),
      activeClientCount: ref.watch(activeClientCountControllerProvider),
      args: args,
      onSearchChanged: _onSearchChanged,
      onFilterChanged: (filter) =>
          _show(args.copyWith(filter: filter, page: 1)),
      onPageChanged: (page) => _show(args.copyWith(page: page)),
      onClearFilters: () => _show(const ClientsListArgs()),
      onOpenClient: _openClient,
      onRetry: () {
        ref
          ..invalidate(clientsListControllerProvider(args))
          ..invalidate(activeClientCountControllerProvider);
      },
      onAddClient: canManage ? () => unawaited(_addClient()) : null,
    );
  }
}
