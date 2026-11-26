import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_labels.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_accounts_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cashbook_daybook_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The cashbook module screen: the Daybook or the Accounts view, chosen by
/// [tab]. Both Views get the same switcher so the user can move between them.
class CashbookView extends StatelessWidget {
  const CashbookView({
    required this.tab,
    required this.onTabChanged,
    required this.daybook,
    required this.accounts,
    super.key,
  });

  final CashbookTab tab;
  final ValueChanged<CashbookTab> onTabChanged;

  /// Builds the daybook with the shared switcher.
  final CashbookDaybookView Function(ModuleOptionSet<CashbookTab> views)
  daybook;

  /// Builds the accounts view with the shared switcher.
  final CashAccountsView Function(ModuleOptionSet<CashbookTab> views) accounts;

  @override
  Widget build(BuildContext context) {
    final views = ModuleOptionSet<CashbookTab>(
      options: [
        for (final value in CashbookTab.values)
          ModuleOption(value: value, label: value.label),
      ],
      selected: tab,
      onChanged: onTabChanged,
    );
    return switch (tab) {
      CashbookTab.daybook => daybook(views),
      CashbookTab.accounts => accounts(views),
    };
  }
}
