import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_query_keys.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/bill_editor_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/file_capture_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/voice_capture_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/file_capture_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_providers.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_query_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/capture_mode_dialog.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/materials_list_view.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/materials`. View, status and state filters come from the
/// URL; search and page from [MaterialsListQueryController]. An `editBill`
/// query (handoff from Bills review) opens the editor for that bill; a
/// `projectId` query (project workspace "Add bill") opens a new bill with
/// that project chosen.
class MaterialsPage extends ConsumerStatefulWidget {
  const MaterialsPage({required this.uri, super.key});

  final Uri uri;

  @override
  ConsumerState<MaterialsPage> createState() => _MaterialsPageState();
}

class _MaterialsPageState extends ConsumerState<MaterialsPage> {
  static const _label = 'Materials & bills';

  String? _openedEditFor;

  Map<String, String> get _query => widget.uri.queryParameters;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeOpenEditor());
  }

  @override
  void didUpdateWidget(MaterialsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.uri != widget.uri) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _maybeOpenEditor());
    }
  }

  void _maybeOpenEditor() {
    final billId = _query[MaterialsQueryKeys.editBill];
    final projectId = _query[MaterialsQueryKeys.projectId];
    final intent = billId ?? (projectId == null ? null : 'new:$projectId');
    if (!mounted || intent == null || intent == _openedEditFor) return;
    if (!MaterialsPermissions(
      ref.read(currentUserRoleProvider),
    ).canDoSiteWork) {
      return;
    }
    _openedEditFor = intent;
    unawaited(_editFromHandoff(billId: billId, projectId: projectId));
  }

  /// Opens the editor a handoff asked for, then returns to the caller (or
  /// drops the handoff keys from the URL when there is no way back).
  Future<void> _editFromHandoff({String? billId, String? projectId}) async {
    final saved = await _showEditor(
      billId: billId,
      initialProjectId: billId == null ? projectId : null,
    );
    if (!mounted) return;
    _openedEditFor = null;
    final back = ReturnContext.fromUri(widget.uri);
    if (saved != null) {
      context.showSnackBar('Bill ${saved.billNumber} saved as a draft.');
    }
    if (back != null) {
      context.go(back.path);
    } else {
      _go(
        Map.of(_query)
          ..remove(MaterialsQueryKeys.editBill)
          ..remove(MaterialsQueryKeys.projectId),
      );
    }
  }

  Future<MaterialBill?> _showEditor({
    String? billId,
    String? initialProjectId,
  }) => showRecordFormDialog<MaterialBill>(
    context: context,
    builder: (_) =>
        BillEditorHost(billId: billId, initialProjectId: initialProjectId),
  );

  Future<void> _capture() async {
    final choice = await showRecordFormDialog<_CaptureChoice>(
      context: context,
      builder: (dialogContext) => CaptureModeDialog(
        onManual: () => Navigator.of(dialogContext).pop(_CaptureChoice.manual),
        onVoice: () => Navigator.of(dialogContext).pop(_CaptureChoice.voice),
        onPhotos: () => Navigator.of(dialogContext).pop(_CaptureChoice.photos),
        onPdf: () => Navigator.of(dialogContext).pop(_CaptureChoice.pdf),
        onCancel: () => Navigator.of(dialogContext).pop(),
      ),
    );
    if (!mounted || choice == null) return;
    switch (choice) {
      case _CaptureChoice.manual:
        final saved = await _showEditor();
        if (!mounted || saved == null) return;
        context.showSnackBar(
          'Draft bill ${saved.billNumber} saved. It affects no ledger yet.',
        );
      case _CaptureChoice.voice:
        final capture = await showRecordFormDialog<Capture>(
          context: context,
          builder: (_) => const VoiceCaptureHost(),
        );
        if (!mounted || capture == null) return;
        _openCapture(capture);
      case _CaptureChoice.photos:
        await _captureFiles(FileCaptureKind.photos);
      case _CaptureChoice.pdf:
        await _captureFiles(FileCaptureKind.pdf);
    }
  }

  Future<void> _captureFiles(FileCaptureKind kind) async {
    final capture = await showRecordFormDialog<Capture>(
      context: context,
      builder: (_) => FileCaptureHost(kind: kind),
    );
    if (!mounted || capture == null) return;
    context.showSnackBar('Files uploaded. Review the suggested draft.');
    _openCapture(capture);
  }

  void _go(Map<String, String> query) => context.go(
    Uri(
      path: AppRoutes.materials,
      queryParameters: query.isEmpty ? null : query,
    ).toString(),
  );

  void _setQuery(String key, String? value) {
    final next = Map.of(_query)..remove(key);
    if (value != null) next[key] = value;
    _go(next);
  }

  ReturnContext get _returnHere =>
      ReturnContext(path: widget.uri.toString(), label: _label);

  void _openBill(MaterialBill bill) => context.goNamed(
    AppRoutes.billDetailName,
    pathParameters: {RouteParams.billId: bill.id},
    queryParameters: _returnHere.toQueryParameters(),
  );

  void _openCapture(Capture capture) => context.goNamed(
    AppRoutes.captureDetailName,
    pathParameters: {RouteParams.captureId: capture.id},
    queryParameters: _returnHere.toQueryParameters(),
  );

  @override
  Widget build(BuildContext context) {
    final permissions = MaterialsPermissions(
      ref.watch(currentUserRoleProvider),
    );
    final view = permissions.canReadCaptures
        ? MaterialsQueryParsing.view(_query[MaterialsQueryKeys.view])
        : MaterialsView.bills;
    final status = MaterialsQueryParsing.status(
      _query[MaterialsQueryKeys.status],
    );
    final captureState = MaterialsQueryParsing.captureState(
      _query[MaterialsQueryKeys.state],
    );
    final scope = view == MaterialsView.bills
        ? MaterialsScopes.bills(status)
        : MaterialsScopes.captures(captureState);
    final query = ref.watch(materialsListQueryControllerProvider(scope));
    final queryController = ref.read(
      materialsListQueryControllerProvider(scope).notifier,
    );
    final bills = view == MaterialsView.bills
        ? ref.watch(materialsBillsPageProvider(status))
        : const AsyncLoading<Paged<MaterialBill>>();
    final captures = view == MaterialsView.captures
        ? ref.watch(materialsCapturesPageProvider(captureState))
        : const AsyncLoading<Paged<Capture>>();
    return MaterialsListView(
      view: view,
      bills: bills,
      captures: captures,
      metrics: ref.watch(materialsMetricsProvider),
      billStatus: status,
      captureState: captureState,
      search: query.search,
      onViewChanged: permissions.canReadCaptures
          ? (next) => _go(
              next == MaterialsView.captures
                  ? {MaterialsQueryKeys.view: MaterialsQueryKeys.capturesView}
                  : const {},
            )
          : null,
      onBillStatusChanged: (next) =>
          _setQuery(MaterialsQueryKeys.status, next?.name),
      onCaptureStateChanged: (next) =>
          _setQuery(MaterialsQueryKeys.state, next?.name),
      onSearchChanged: queryController.setSearch,
      onPageChanged: queryController.setPage,
      onClearFilters: () {
        queryController.clear();
        _go(
          view == MaterialsView.captures
              ? {MaterialsQueryKeys.view: MaterialsQueryKeys.capturesView}
              : const {},
        );
      },
      onOpenBill: _openBill,
      onOpenCapture: _openCapture,
      onCapture: permissions.canDoSiteWork ? () => unawaited(_capture()) : null,
      onRetry: () {
        ref.invalidate(materialsMetricsProvider);
        if (view == MaterialsView.bills) {
          ref.invalidate(materialsBillsPageProvider(status));
        } else {
          ref.invalidate(materialsCapturesPageProvider(captureState));
        }
      },
    );
  }
}

enum _CaptureChoice { manual, voice, photos, pdf }
