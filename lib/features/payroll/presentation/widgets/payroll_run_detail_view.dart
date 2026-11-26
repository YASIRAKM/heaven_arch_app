import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_amount_text.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_flow_steps.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One run: its totals, lifecycle and employee payment lines (UX §4.12
/// "employee calculation/review → approval → full payment").
///
/// Callbacks are null when the action does not apply; the Page decides that
/// from the run state and the role.
class PayrollRunDetailView extends StatelessWidget {
  const PayrollRunDetailView({
    required this.detail,
    required this.onRetry,
    required this.onBack,
    required this.onReviewLine,
    this.onApprove,
    this.onAddMissingEmployees,
    this.onExportPdf,
    this.onDownloadPdf,
    this.isDownloadingPdf = false,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final AsyncValue<PayrollRunDetail> detail;
  final VoidCallback onRetry;

  /// Back to the payroll list, offered when the run is missing or hidden.
  final VoidCallback onBack;
  final ValueChanged<PayrollPayment> onReviewLine;
  final VoidCallback? onApprove;
  final VoidCallback? onAddMissingEmployees;

  /// Creates a signed link to the run PDF (wage slips) and shows it.
  final VoidCallback? onExportPdf;

  /// Downloads the run PDF and saves it on the device.
  final VoidCallback? onDownloadPdf;

  /// True while a download is in flight; the button is then disabled.
  final bool isDownloadingPdf;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    return AsyncValueView<PayrollRunDetail>(
      value: detail,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to payroll',
      loadingMessage: 'Loading payroll run',
      data: (context, detail, status) => _Body(
        view: this,
        detail: detail,
        status: status,
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.view, required this.detail, required this.status});

  final PayrollRunDetailView view;
  final PayrollRunDetail detail;
  final RefreshStatus status;

  @override
  Widget build(BuildContext context) {
    final run = detail.run;
    final back = view.returnContext;
    final onReturn = view.onReturn;
    final error = status.error;
    final approve = view.onApprove;
    final addMissing = view.onAddMissingEmployees;
    final exportPdf = view.onExportPdf;
    final downloadPdf = view.onDownloadPdf;
    return ModulePageFrame(
      header: [
        if (status.isRefreshing)
          const LinearProgressIndicator(
            minHeight: 2,
            semanticsLabel: 'Refreshing',
          ),
        if (back != null && onReturn != null)
          ReturnLink(returnContext: back, onPressed: onReturn),
        if (error != null)
          Callout(message: asyncErrorMessage(error), tone: CalloutTone.danger),
        PageHeader(
          eyebrow: 'Weekly payroll',
          title: PayrollFormat.week(run.weekStart, run.weekEnd),
          subtitle: _subtitle(run),
          actions: [
            if (downloadPdf != null)
              ModuleActionButton(
                action: ModuleAction(
                  label: view.isDownloadingPdf
                      ? 'Downloading PDF…'
                      : 'Download PDF',
                  icon: LucideIcons.fileDown,
                  onPressed: view.isDownloadingPdf ? null : downloadPdf,
                ),
              ),
            if (exportPdf != null)
              ModuleActionButton(
                action: ModuleAction(
                  label: 'PDF link',
                  icon: LucideIcons.link,
                  onPressed: exportPdf,
                ),
              ),
            if (addMissing != null)
              ModuleActionButton(
                action: ModuleAction(
                  label: 'Add missing employees',
                  icon: LucideIcons.refreshCw,
                  onPressed: addMissing,
                ),
              ),
            if (approve != null)
              ModuleActionButton(
                action: ModuleAction(
                  label: 'Approve run',
                  icon: LucideIcons.check,
                  emphasis: ModuleActionEmphasis.primary,
                  onPressed: approve,
                ),
              ),
          ],
        ),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            StatusBadge(label: run.status.label, tone: run.status.tone),
            PayrollFlowSteps(status: run.status),
          ],
        ),
        MetricGrid(metrics: _metrics(run)),
        Callout(message: _statusNotice(run.status)),
        if (run.notes case final notes? when notes.trim().isNotEmpty)
          Callout(message: 'Notes: $notes'),
      ],
      body: ModuleRecordsCard<PayrollPayment>(
        title: 'Employee lines',
        records: AsyncData(
          Paged(
            items: detail.payments,
            page: 1,
            pageSize: detail.payments.length,
            totalCount: detail.payments.length,
            totalPages: 1,
          ),
        ),
        columns: _columns,
        rowKey: (p) => p.id,
        rowActionLabel: 'Review line',
        onRowAction: view.onReviewLine,
        mediumLayout: RecordsMediumLayout.table,
        emptyCopy: const ModuleEmptyCopy(
          emptyTitle: 'No employee lines',
          emptyMessage:
              'No employee had attendance, open advances or approved '
              'deductions in this week. Record attendance in Operations, '
              'then add missing employees while the run is a draft.',
        ),
      ),
    );
  }

  static String _subtitle(PayrollRun run) {
    final generated = 'Generated ${formatDateTime(run.generatedAtUtc)}';
    final approvedAt = run.approvedAtUtc;
    return approvedAt == null
        ? generated
        : '$generated · approved ${formatDateTime(approvedAt)}';
  }

  static String _statusNotice(PayrollRunStatus status) => switch (status) {
    PayrollRunStatus.draft =>
      'Draft: nothing is posted to the cashbook or projects yet. Correct '
          'attendance in Operations; to recalculate one employee, cancel '
          'their line and add missing employees again.',
    PayrollRunStatus.approved =>
      'Approved, not paid. Mark each line paid to record its cashbook '
          'outflow and project labour debit.',
    PayrollRunStatus.paid =>
      'Paid. This snapshot is locked; wage changes never recalculate it. '
          'Correct a paid line with a deduction in a later week.',
    PayrollRunStatus.cancelled =>
      'Cancelled: every line was cancelled. Nothing was posted.',
    PayrollRunStatus.unknown =>
      'This run has a status this app version does not recognise.',
  };

  static List<MetricData> _metrics(PayrollRun run) => [
    MetricData(
      label: 'Regular pay',
      value: formatMoneyCompact(run.totalRegularPay),
      icon: LucideIcons.calculator,
    ),
    MetricData(
      label: 'Overtime pay',
      value: formatMoneyCompact(run.totalOtPay),
      icon: LucideIcons.calendarDays,
    ),
    MetricData(
      label: 'Advances / deductions',
      value: formatMoneyCompact(
        -(run.totalAdvances + run.totalDeductions),
      ),
      note: 'Recovered in this run',
      icon: LucideIcons.circleMinus,
    ),
    MetricData(
      label: 'Net pay',
      value: formatMoneyCompact(run.totalNetPay),
      note: '${run.paidCount} of ${run.paymentCount} lines paid',
      icon: LucideIcons.walletCards,
      tone: run.status == PayrollRunStatus.paid
          ? MetricTone.positive
          : MetricTone.neutral,
    ),
  ];

  static final _columns = <RecordColumn<PayrollPayment>>[
    RecordColumn(
      label: 'Employee',
      width: 220,
      cell: (_, p) => Text(p.employeeName),
    ),
    RecordColumn(
      label: 'Attendance units',
      width: 130,
      numeric: true,
      cell: (_, p) => Text(PayrollFormat.units(p.payableUnits)),
    ),
    RecordColumn(
      label: 'Overtime',
      width: 130,
      cell: (_, p) =>
          Text(PayrollFormat.overtime(p.overtimeHours, p.overtimeShifts)),
    ),
    RecordColumn(
      label: 'Gross pay',
      width: 120,
      numeric: true,
      cell: (_, p) => PayrollAmountText(p.grossPay),
    ),
    RecordColumn(
      label: 'Advances / deductions',
      width: 160,
      numeric: true,
      cell: (_, p) =>
          PayrollAmountText(p.advances + p.deductions, negate: true),
    ),
    RecordColumn(
      label: 'Net pay',
      width: 120,
      numeric: true,
      cell: (_, p) => PayrollAmountText(p.netPay, emphasize: true),
    ),
    RecordColumn(
      label: 'Status',
      width: 120,
      cell: (_, p) => StatusBadge(label: p.status.label, tone: p.status.tone),
    ),
  ];
}
