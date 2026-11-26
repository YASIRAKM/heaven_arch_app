import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Writes to `/assets-and-expenses` are `Owner, Admin` (`ManageOperations`)
/// in `endpoints.md` section 6.6; reads are any member. Showing actions is
/// a usability aid; the API enforces it.
bool canManageEquipment(UserRole? role) =>
    role == UserRole.owner || role == UserRole.administrator;

extension AssetExpenseKindLabel on AssetExpenseKind {
  String get label => switch (this) {
    AssetExpenseKind.asset => 'Equipment',
    AssetExpenseKind.overhead => 'Overhead',
    AssetExpenseKind.siteExpense => 'Site expense',
    AssetExpenseKind.unknown => 'Unknown',
  };
}

extension ExpenseStatusLabel on ExpenseStatus {
  String get label => switch (this) {
    ExpenseStatus.active => 'Active',
    ExpenseStatus.voided => 'Voided',
    ExpenseStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    ExpenseStatus.active => StatusTone.success,
    ExpenseStatus.voided => StatusTone.danger,
    ExpenseStatus.unknown => StatusTone.neutral,
  };
}

extension ExpensePaymentModeLabel on ExpensePaymentMode {
  String get label => switch (this) {
    ExpensePaymentMode.cash => 'Cash',
    ExpensePaymentMode.bank => 'Bank',
    ExpensePaymentMode.upi => 'UPI',
    ExpensePaymentMode.cheque => 'Cheque',
    ExpensePaymentMode.unknown => 'Unknown',
  };
}

extension ExpenseSourceModeLabel on ExpenseSourceMode {
  String get label => switch (this) {
    ExpenseSourceMode.manual => 'Entered by hand',
    ExpenseSourceMode.image => 'Confirmed from a photo',
    ExpenseSourceMode.pdf => 'Confirmed from a PDF',
    ExpenseSourceMode.voice => 'Confirmed from a voice note',
    ExpenseSourceMode.unknown => 'Unknown',
  };
}

/// The module's views. React has "Equipment register" and "Overhead
/// transactions"; the API lists one kind at a time and has a third kind,
/// site expenses, so each kind gets its own view and empty state.
enum EquipmentView {
  equipment(
    'Equipment register',
    AssetExpenseKind.asset,
    'equipment',
    'Durable equipment records. No depreciation is applied.',
  ),
  overheads(
    'Overhead transactions',
    AssetExpenseKind.overhead,
    'overheads',
    'Business running costs such as rent, electricity and repairs.',
  ),
  siteExpenses(
    'Site expenses',
    AssetExpenseKind.siteExpense,
    'site-expenses',
    'Costs on a project site; each one debits its project.',
  )
  ;

  const EquipmentView(this.label, this.kind, this.queryValue, this.subtitle);

  final String label;
  final AssetExpenseKind kind;

  /// Value in the `?view=` query parameter.
  final String queryValue;
  final String subtitle;

  static EquipmentView fromQuery(String? value) =>
      values.firstWhere((v) => v.queryValue == value, orElse: () => equipment);
}

/// Status filter chips.
enum ExpenseStatusFilter {
  all('All records', null, 'all'),
  active('Active', ExpenseStatus.active, 'active'),
  voided('Voided', ExpenseStatus.voided, 'voided')
  ;

  const ExpenseStatusFilter(this.label, this.status, this.queryValue);

  final String label;
  final ExpenseStatus? status;

  /// Value in the `?status=` query parameter.
  final String queryValue;

  static ExpenseStatusFilter fromQuery(String? value) =>
      values.firstWhere((f) => f.queryValue == value, orElse: () => all);
}
