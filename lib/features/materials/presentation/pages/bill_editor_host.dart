import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/models/bill_editor_values.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/bill_form_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_providers.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_dialog.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/editor_pending_dialog.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';

/// Vendor and project choices for a bill form, or the reason they could
/// not be loaded. Shared by the editor hosts.
final class BillLookups {
  const BillLookups({
    required this.vendors,
    required this.projects,
    required this.isLoading,
    this.error,
  });

  factory BillLookups.watch(WidgetRef ref) {
    final vendors = ref.watch(materialVendorOptionsProvider);
    final projects = ref.watch(materialProjectOptionsProvider);
    final error = vendors.hasError
        ? 'Vendors could not be loaded: ${asyncErrorMessage(vendors.error)}'
        : projects.hasError
        ? 'Projects could not be loaded: '
              '${asyncErrorMessage(projects.error)}'
        : null;
    return BillLookups(
      vendors: vendors.value ?? const [],
      projects: projects.value ?? const [],
      isLoading: error == null && (!vendors.hasValue || !projects.hasValue),
      error: error,
    );
  }

  final List<VendorOption> vendors;
  final List<ProjectOption> projects;
  final bool isLoading;
  final String? error;
}

/// Opens the bill editor for a new draft, or for [billId] when editing.
/// Pops with the saved bill once the server confirms it.
class BillEditorHost extends ConsumerWidget {
  const BillEditorHost({this.billId, this.initialProjectId, super.key});

  final String? billId;

  /// Preselected project for a new bill (project workspace handoff).
  final String? initialProjectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(billFormControllerProvider, (previous, next) {
      final saved = next.result;
      if (saved != null && previous?.result == null) {
        Navigator.of(context).pop<MaterialBill>(saved);
      }
    });
    final lookups = BillLookups.watch(ref);
    final billId = this.billId;
    void close() => Navigator.of(context).pop();
    if (lookups.isLoading) {
      return EditorPendingDialog(
        title: 'Bill',
        message: 'Loading choices',
        onClose: close,
      );
    }
    if (billId == null) {
      return _Editor(lookups: lookups, initialProjectId: initialProjectId);
    }
    final bill = ref.watch(materialBillForEditProvider(billId));
    return switch (bill) {
      AsyncValue(:final value?) => _editorFor(value, lookups, close),
      AsyncValue(:final error?) => EditorPendingDialog(
        title: 'Bill',
        message: asyncErrorMessage(error),
        onClose: close,
        isError: true,
      ),
      _ => EditorPendingDialog(
        title: 'Bill',
        message: 'Loading the bill',
        onClose: close,
      ),
    };
  }

  static Widget _editorFor(
    MaterialBill bill,
    BillLookups lookups,
    VoidCallback close,
  ) => switch (bill.status) {
    MaterialBillStatus.draft ||
    MaterialBillStatus.reviewed => _Editor(lookups: lookups, bill: bill),
    MaterialBillStatus.posted ||
    MaterialBillStatus.voided ||
    MaterialBillStatus.unknown => EditorPendingDialog(
      title: 'Bill',
      message:
          'Only draft or reviewed bills can be edited. A posted bill is '
          'corrected by a return or a void.',
      onClose: close,
      isError: true,
    ),
  };
}

class _Editor extends ConsumerWidget {
  const _Editor({required this.lookups, this.bill, this.initialProjectId});

  final BillLookups lookups;
  final MaterialBill? bill;
  final String? initialProjectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(billFormControllerProvider);
    final bill = this.bill;
    return BillEditorDialog(
      title: bill == null ? 'Capture bill · manual entry' : 'Edit bill',
      subtitle: bill == null
          ? 'Saved as a draft. Drafts do not affect any ledger.'
          : 'Saving sends the bill back to Draft for a fresh review.',
      submitLabel: bill == null ? 'Save draft' : 'Save changes',
      mode: BillEditorMode.bill,
      requireProject: MaterialsPermissions(
        ref.watch(currentUserRoleProvider),
      ).mustLinkProject,
      initial: bill == null
          ? BillEditorValues(projectId: initialProjectId)
          : BillEditorValues.fromBill(bill),
      vendors: lookups.vendors,
      projects: lookups.projects,
      lookupError: lookups.error,
      isSubmitting: state.isRunning,
      failure: state.failure,
      onCancel: () => Navigator.of(context).pop(),
      onSubmit: (values) {
        final input = values.toBillInput();
        if (input == null) return;
        unawaited(
          ref
              .read(billFormControllerProvider.notifier)
              .submit(input, billId: bill?.id),
        );
      },
    );
  }
}
