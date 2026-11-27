import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_result.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_rules.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_flows.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_deductions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_lookup_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_runs_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_deductions_list_view.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_runs_list_view.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Text shown after a confirmed payroll write.
String payrollResultMessage(PayrollActionKind kind) => switch (kind) {
  PayrollActionKind.generated => 'Payroll draft generated.',
  PayrollActionKind.generateFoundApproved =>
    "This week's run is already approved; nothing was generated.",
  PayrollActionKind.generateFoundPaid =>
    "This week's run is already paid; nothing was generated.",
  PayrollActionKind.generateFoundNotDraft =>
    "This week's run is not a draft; nothing was generated.",
  PayrollActionKind.approved => 'Payroll run approved. No payment was made.',
  PayrollActionKind.markedPaid => 'Payment recorded in the cashbook.',
  PayrollActionKind.paymentCancelled => 'Payment cancelled.',
  PayrollActionKind.deductionCreated => 'Deduction added.',
  PayrollActionKind.deductionUpdated => 'Deduction saved.',
  PayrollActionKind.deductionDeleted => 'Deduction deleted.',
};

/// `/money/payroll`: binds the run and deduction lists to their
/// controllers. The view, status and page live in the URL query.
class PayrollPage extends ConsumerWidget {
  const PayrollPage({required this.query, this.returnContext, super.key});

  final PayrollListQuery query;
  final ReturnContext? returnContext;

  void _go(BuildContext context, PayrollListQuery next) => context.goNamed(
    AppRoutes.payrollName,
    queryParameters: {
      ...next.toQuery(),
      ...?returnContext?.toQueryParameters(),
    },
  );

  void _changeView(BuildContext context, PayrollListView view) =>
      _go(context, PayrollListQuery(view: view));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canManage = PayrollActionRules.canManage(
      ref.watch(currentUserRoleProvider),
    );
    return switch (query.view) {
      PayrollListView.runs => _RunsBinding(
        query: query,
        returnContext: returnContext,
        canManage: canManage,
        onGo: (next) => _go(context, next),
        onViewChanged: (view) => _changeView(context, view),
      ),
      PayrollListView.deductions => _DeductionsBinding(
        query: query,
        returnContext: returnContext,
        canManage: canManage,
        onGo: (next) => _go(context, next),
        onViewChanged: (view) => _changeView(context, view),
      ),
    };
  }
}

const _roleReason = 'Only an Owner or Administrator can manage payroll.';

class _RunsBinding extends ConsumerWidget {
  const _RunsBinding({
    required this.query,
    required this.returnContext,
    required this.canManage,
    required this.onGo,
    required this.onViewChanged,
  });

  final PayrollListQuery query;
  final ReturnContext? returnContext;
  final bool canManage;
  final ValueChanged<PayrollListQuery> onGo;
  final ValueChanged<PayrollListView> onViewChanged;

  Future<void> _generate(
    BuildContext context,
    WidgetRef ref,
    PayrollWeekDay startsOn,
  ) async {
    final employees = ref.read(payrollEmployeeOptionsProvider).value ?? [];
    final result = await PayrollFlows.generate(
      context,
      ref,
      startsOn: startsOn,
      employees: employees,
      suggestedWeek: query.handoffWeek,
    );
    final runId = result?.runId;
    if (result == null || runId == null || !context.mounted) return;
    context
      ..showSnackBar(payrollResultMessage(result.kind))
      ..goNamed(
        AppRoutes.payrollRunDetailName,
        pathParameters: {RouteParams.runId: runId},
        queryParameters: {
          ...?returnContext?.toQueryParameters(),
        },
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final runsQuery = PayrollRunsQuery(filter: query.filter, page: query.page);
    final runs = ref.watch(payrollRunsControllerProvider(runsQuery));
    final convention = canManage
        ? ref.watch(payrollWeekConventionProvider)
        : null;
    final employees = canManage
        ? ref.watch(payrollEmployeeOptionsProvider)
        : null;
    final lookupError = switch ((convention, employees)) {
      (AsyncError(:final error), _) ||
      (_, AsyncError(:final error)) => asyncErrorMessage(error),
      _ => null,
    };
    final startsOn = convention?.value;
    final ready = startsOn != null && employees?.value != null;
    final String? disabledReason;
    if (!canManage) {
      disabledReason = _roleReason;
    } else if (lookupError != null) {
      disabledReason = 'Payroll settings could not be loaded.';
    } else if (!ready) {
      disabledReason = 'Loading payroll settings…';
    } else if (startsOn == PayrollWeekDay.unknown) {
      disabledReason =
          'The business week setting is not recognised by this app version.';
    } else {
      disabledReason = null;
    }
    final back = returnContext;
    return PayrollRunsListView(
      runs: runs,
      filter: query.filter,
      handoffWeek: query.handoffWeek,
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onViewChanged: onViewChanged,
      onFilterChanged: (filter) =>
          onGo(query.copyWith(filter: filter, page: 1)),
      onPageChanged: (page) => onGo(query.copyWith(page: page)),
      onOpenRun: (run) => context.goNamed(
        AppRoutes.payrollRunDetailName,
        pathParameters: {RouteParams.runId: run.id},
        queryParameters: {
          ...?back?.toQueryParameters(),
        },
      ),
      onRetry: () => ref.invalidate(payrollRunsControllerProvider(runsQuery)),
      onGenerate: disabledReason == null && startsOn != null
          ? () => unawaited(_generate(context, ref, startsOn))
          : null,
      generateDisabledReason: disabledReason,
      lookupError: lookupError,
      onReloadLookups: lookupError == null
          ? null
          : () => ref
              ..invalidate(payrollWeekConventionProvider)
              ..invalidate(payrollEmployeeOptionsProvider),
    );
  }
}

class _DeductionsBinding extends ConsumerWidget {
  const _DeductionsBinding({
    required this.query,
    required this.returnContext,
    required this.canManage,
    required this.onGo,
    required this.onViewChanged,
  });

  final PayrollListQuery query;
  final ReturnContext? returnContext;
  final bool canManage;
  final ValueChanged<PayrollListQuery> onGo;
  final ValueChanged<PayrollListView> onViewChanged;

  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    PayrollDeduction deduction,
  ) async {
    final selection = await PayrollFlows.reviewDeduction(
      context,
      deduction: deduction,
      canChange: canManage && PayrollActionRules.canChangeDeduction(deduction),
    );
    if (selection == null) return;
    if (!context.mounted) return;
    final pending = switch (selection.choice) {
      PayrollLineChoice.edit => PayrollFlows.deductionForm(
        context,
        ref,
        existing: deduction,
      ),
      PayrollLineChoice.delete => PayrollFlows.deleteDeduction(
        context,
        ref,
        deduction,
      ),
      _ => null,
    };
    if (pending == null) return;
    final result = await pending;
    if (!context.mounted) return;
    _report(context, result);
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final result = await PayrollFlows.deductionForm(context, ref);
    if (context.mounted) _report(context, result);
  }

  static void _report(BuildContext context, PayrollActionResult? result) {
    if (result == null || !context.mounted) return;
    context.showSnackBar(payrollResultMessage(result.kind));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deductions = ref.watch(
      payrollDeductionsControllerProvider(query.page),
    );
    final back = returnContext;
    return PayrollDeductionsListView(
      deductions: deductions,
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onViewChanged: onViewChanged,
      onPageChanged: (page) => onGo(query.copyWith(page: page)),
      onOpenDeduction: (d) => unawaited(_open(context, ref, d)),
      onRetry: () =>
          ref.invalidate(payrollDeductionsControllerProvider(query.page)),
      onAdd: canManage ? () => unawaited(_add(context, ref)) : null,
      addDisabledReason: canManage ? null : _roleReason,
    );
  }
}
