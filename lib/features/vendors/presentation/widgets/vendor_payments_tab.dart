import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Actual payments made to the vendor, each a cash outflow.
class VendorPaymentsTab extends StatelessWidget {
  const VendorPaymentsTab({
    required this.payments,
    required this.onRetry,
    required this.onOpenProject,
    this.onOpenCashbook,
    super.key,
  });

  final AsyncValue<List<VendorPayment>> payments;
  final VoidCallback onRetry;
  final ValueChanged<String> onOpenProject;
  final ValueChanged<VendorPayment>? onOpenCashbook;

  @override
  Widget build(BuildContext context) {
    return AsyncValueView<List<VendorPayment>>(
      value: payments,
      onRetry: onRetry,
      loadingMessage: 'Loading payments',
      errorTitle: 'Could not load payments',
      data: (context, payments, status) {
        final error = status.error;
        final header = [
          if (status.isRefreshing)
            const LinearProgressIndicator(
              minHeight: 2,
              semanticsLabel: 'Refreshing',
            ),
          if (error != null)
            Callout(
              message: asyncErrorMessage(error),
              tone: CalloutTone.danger,
            ),
          if (payments.isEmpty)
            const EmptyState(
              icon: LucideIcons.wallet,
              title: 'No payments recorded yet',
              message:
                  'Payments to this vendor appear here, each with its cash '
                  'outflow.',
            ),
        ];
        final gap = ModulePageSpacing.gap(context.screenSizeClass);
        return ListView.builder(
          primary: true,
          padding: EdgeInsets.only(top: gap, bottom: gap),
          itemCount: header.length + payments.length,
          itemBuilder: (context, index) {
            if (index < header.length) {
              return Padding(
                padding: EdgeInsets.only(bottom: gap),
                child: header[index],
              );
            }
            final payment = payments[index - header.length];
            return Padding(
              key: ValueKey(payment.id),
              padding: const EdgeInsets.only(bottom: 8),
              child: _PaymentTile(
                payment: payment,
                onOpenProject: onOpenProject,
                onOpenCashbook: onOpenCashbook,
              ),
            );
          },
        );
      },
    );
  }
}

class _PaymentTile extends StatelessWidget {
  const _PaymentTile({
    required this.payment,
    required this.onOpenProject,
    this.onOpenCashbook,
  });

  final VendorPayment payment;
  final ValueChanged<String> onOpenProject;
  final ValueChanged<VendorPayment>? onOpenCashbook;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final projectId = payment.projectId;
    final reference = payment.reference;
    final notes = payment.notes;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  formatMoney(payment.amount),
                  style: AppTypography.amount,
                ),
                StatusBadge(
                  label: payment.status.label,
                  tone: payment.status.tone,
                ),
              ],
            ),
            Text(
              '${formatDate(payment.paymentDate)} · ${payment.mode.label}',
              style: muted,
            ),
            if (reference != null && reference.isNotEmpty)
              Text('Reference: $reference'),
            if (notes != null && notes.isNotEmpty) Text(notes, style: muted),
            if (projectId != null || onOpenCashbook != null)
              Wrap(
                spacing: 4,
                children: [
                  if (projectId != null)
                    TextButton(
                      onPressed: () => onOpenProject(projectId),
                      child: const Text('Open project'),
                    ),
                  if (onOpenCashbook case final openCashbook?)
                    TextButton(
                      onPressed: () => openCashbook(payment),
                      child: const Text('View in cashbook'),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
