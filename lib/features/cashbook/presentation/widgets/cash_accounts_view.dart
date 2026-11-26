import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_labels.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Cash, bank and UPI accounts with the server's current balance
/// (API `GET /cash-accounts`). Not in the prototype: every cashbook write
/// needs an account, and the API serves them under the cashbook policy.
class CashAccountsView extends StatelessWidget {
  const CashAccountsView({
    required this.views,
    required this.accounts,
    this.onAddAccount,
    this.onEditAccount,
    this.manageDisabledReason,
    this.onRetry,
    super.key,
  });

  final ModuleOptionSet<CashbookTab> views;

  /// Every account, as one page.
  final AsyncValue<Paged<CashAccountViewData>> accounts;
  final VoidCallback? onAddAccount;

  /// Null hides the row action.
  final ValueChanged<CashAccountViewData>? onEditAccount;
  final String? manageDisabledReason;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final add = ModuleAction(
      label: 'Add account',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAddAccount,
      disabledReason: manageDisabledReason,
    );
    return ModuleListScaffold<CashAccountViewData>(
      eyebrow: 'Money',
      title: 'Cashbook & daybook',
      subtitle: 'Cash, bank and UPI accounts that every cash movement uses.',
      primaryAction: add,
      views: views,
      notices: const [
        Callout(
          message:
              'Opening balances and the default account are used by every '
              'cash posting. Current balance is opening balance plus every '
              'recorded movement.',
        ),
      ],
      recordsTitle: 'Accounts',
      records: accounts,
      rowKey: (account) => account.id,
      rowActionLabel: onEditAccount == null ? null : 'Edit account',
      onRowAction: onEditAccount,
      mediumLayout: RecordsMediumLayout.table,
      onRetry: onRetry,
      columns: [
        RecordColumn(
          label: 'Account',
          width: 200,
          cell: (_, account) =>
              Text(account.name, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        RecordColumn(
          label: 'Type',
          width: 100,
          cell: (_, account) => Text(account.kind.label),
        ),
        RecordColumn(
          label: 'Opening balance',
          width: 150,
          numeric: true,
          cell: (_, account) =>
              _Money(amount: formatMoney(account.openingBalance)),
        ),
        RecordColumn(
          label: 'Opening date',
          width: 130,
          cell: (_, account) => Text(formatDate(account.openingDate)),
        ),
        RecordColumn(
          label: 'Current balance',
          width: 150,
          numeric: true,
          cell: (_, account) =>
              _Money(amount: formatMoney(account.currentBalance)),
        ),
        RecordColumn(
          label: 'Status',
          width: 150,
          cell: (_, account) {
            final badge = accountStatusBadge(
              isActive: account.isActive,
              isDefault: account.isDefault,
            );
            return StatusBadge(label: badge.label, tone: badge.tone);
          },
        ),
      ],
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No cash accounts yet',
        emptyMessage:
            'Add a cash, bank or UPI account before recording cash movements.',
        emptyAction: add,
      ),
    );
  }
}

class _Money extends StatelessWidget {
  const _Money({required this.amount});

  final String amount;

  @override
  Widget build(BuildContext context) => Text(
    amount,
    textAlign: TextAlign.right,
    style: AppTypography.amount.copyWith(color: context.colorScheme.onSurface),
  );
}
