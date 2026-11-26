import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/presentation/forms/payroll_form_specs.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_rules.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../payroll_test_data.dart';

void main() {
  group('PayrollListQuery', () {
    test('reads view, status, page and handoff week from the URL', () {
      final query = PayrollListQuery.fromQuery(const {
        'view': 'deductions',
        'status': 'approved',
        'page': '3',
        'week': '2026-10-28',
      });

      expect(query.view, PayrollListView.deductions);
      expect(query.filter, PayrollRunFilter.approved);
      expect(query.page, 3);
      expect(query.handoffWeek, DateTime.utc(2026, 10, 28));
    });

    test('falls back to defaults for values it does not recognise', () {
      final query = PayrollListQuery.fromQuery(const {
        'view': 'matrix',
        'status': 'awaiting',
        'page': '-2',
        'week': '28/10/2026',
      });

      expect(query, const PayrollListQuery());
    });

    test('round-trips through the URL and leaves defaults out', () {
      final query = PayrollListQuery(
        filter: PayrollRunFilter.draft,
        page: 2,
        handoffWeek: DateTime.utc(2026, 10, 28),
      );

      expect(query.toQuery(), {
        'status': 'draft',
        'page': '2',
        'week': '2026-10-28',
      });
      expect(PayrollListQuery.fromQuery(query.toQuery()), query);
      expect(const PayrollListQuery().toQuery(), isEmpty);
    });

    test('copyWith keeps the handoff week', () {
      final query = PayrollListQuery(handoffWeek: DateTime.utc(2026, 10, 28));

      expect(
        query.copyWith(page: 4).handoffWeek,
        DateTime.utc(2026, 10, 28),
      );
    });

    test('maps each filter chip to an API status', () {
      expect(PayrollRunFilter.all.status, isNull);
      expect(PayrollRunFilter.draft.status, PayrollRunStatus.draft);
      expect(PayrollRunFilter.approved.status, PayrollRunStatus.approved);
      expect(PayrollRunFilter.paid.status, PayrollRunStatus.paid);
      expect(PayrollRunFilter.cancelled.status, PayrollRunStatus.cancelled);
    });
  });

  group('PayrollActionRules', () {
    test('only Owner and Administrator manage payroll', () {
      expect(PayrollActionRules.canManage(UserRole.owner), isTrue);
      expect(PayrollActionRules.canManage(UserRole.administrator), isTrue);
      expect(PayrollActionRules.canManage(UserRole.siteSupervisor), isFalse);
      expect(PayrollActionRules.canManage(UserRole.viewer), isFalse);
      expect(PayrollActionRules.canManage(UserRole.unknown), isFalse);
      expect(PayrollActionRules.canManage(null), isFalse);
    });

    test('a draft run with a pending line can be approved', () {
      expect(PayrollActionRules.canApprove(runDetail()), isTrue);
    });

    test('an approved run cannot be approved again', () {
      expect(
        PayrollActionRules.canApprove(runDetail(status: 'Approved')),
        isFalse,
      );
    });

    test('a draft run whose lines are all cancelled cannot be approved', () {
      final detail = runDetail();
      final cancelled = detail.copyWith(
        payments: [
          detail.payments.first.copyWith(
            status: PayrollPaymentStatus.cancelled,
          ),
        ],
      );

      expect(PayrollActionRules.canApprove(cancelled), isFalse);
    });

    test('missing employees can be added only to a draft', () {
      expect(
        PayrollActionRules.canAddMissingEmployees(runDetail().run),
        isTrue,
      );
      expect(
        PayrollActionRules.canAddMissingEmployees(
          runDetail(status: 'Paid').run,
        ),
        isFalse,
      );
    });

    test('a pending line is paid only once the run is approved', () {
      final draft = runDetail();
      final approved = runDetail(status: 'Approved');

      expect(
        PayrollActionRules.canMarkPaid(draft.run, draft.payments.first),
        isFalse,
      );
      expect(
        PayrollActionRules.canMarkPaid(approved.run, approved.payments.first),
        isTrue,
      );
    });

    test('only a pending line can be cancelled', () {
      final line = runDetail().payments.first;

      expect(PayrollActionRules.canCancel(line), isTrue);
      expect(
        PayrollActionRules.canCancel(
          line.copyWith(status: PayrollPaymentStatus.paid),
        ),
        isFalse,
      );
    });

    test('an applied deduction cannot be changed', () {
      expect(PayrollActionRules.canChangeDeduction(deduction()), isTrue);
      expect(
        PayrollActionRules.canChangeDeduction(
          deduction(appliedToPaymentId: 'p1'),
        ),
        isFalse,
      );
    });
  });

  group('labels', () {
    test('every run status has text and a tone', () {
      expect(PayrollRunStatus.approved.label, 'Approved · unpaid');
      expect(PayrollRunStatus.paid.tone, StatusTone.success);
      expect(PayrollRunStatus.unknown.label, 'Unknown status');
    });

    test('overtime reads hours and shifts, or a dash', () {
      expect(
        PayrollFormat.overtime(Decimal.parse('2.5'), Decimal.one),
        '2.5 h · 1 shift',
      );
      expect(
        PayrollFormat.overtime(Decimal.zero, Decimal.fromInt(2)),
        '2 shifts',
      );
      expect(PayrollFormat.overtime(Decimal.zero, Decimal.zero), '—');
    });
  });

  group('PayrollFormSpecs.week', () {
    test('offers twelve resolved weeks, newest first', () {
      final spec = PayrollFormSpecs.week(
        startsOn: PayrollWeekDay.monday,
        today: DateTime.utc(2026, 10, 29),
      );

      expect(spec.options, hasLength(PayrollFormSpecs.weekChoices));
      expect(spec.options.first.value, DateTime.utc(2026, 10, 26));
      expect(spec.options.first.label, endsWith('current week'));
      expect(spec.options[1].value, DateTime.utc(2026, 10, 19));
      expect(spec.helperText, contains('Monday'));
    });

    test('adds a handed-over week outside the recent range', () {
      final spec = PayrollFormSpecs.week(
        startsOn: PayrollWeekDay.sunday,
        today: DateTime.utc(2026, 10, 29),
        include: DateTime.utc(2025, 3, 5),
      );

      expect(spec.options.last.value, DateTime.utc(2025, 3, 2));
    });

    test('offers no week for an unrecognised convention', () {
      final spec = PayrollFormSpecs.week(
        startsOn: PayrollWeekDay.unknown,
        today: DateTime.utc(2026, 10, 29),
      );

      expect(spec.options, isEmpty);
    });
  });

  test('the cash account select lists active accounts only', () {
    final spec = PayrollFormSpecs.cashAccount(const [
      PayrollCashAccount(
        id: 'a1',
        name: 'Cash in hand',
        isDefault: true,
        isActive: true,
      ),
      PayrollCashAccount(
        id: 'a2',
        name: 'Old bank',
        isDefault: false,
        isActive: false,
      ),
    ]);

    expect(spec.options.map((o) => o.value), ['a1']);
    expect(spec.options.single.label, 'Cash in hand · default');
  });
}
