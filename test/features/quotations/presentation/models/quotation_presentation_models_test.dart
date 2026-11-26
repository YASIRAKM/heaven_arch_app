import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_draft_mapper.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_labels.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_filter.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_metrics.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_permissions.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_revisions.dart';
import 'package:heavens_architecture/features/quotations/presentation/quotations_query.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../fixtures/quotation_fixtures.dart';

void main() {
  group('canManageQuotations (ManageOperations)', () {
    test('allows Owner and Administrator only', () {
      expect(canManageQuotations(UserRole.owner), isTrue);
      expect(canManageQuotations(UserRole.administrator), isTrue);
      expect(canManageQuotations(UserRole.siteSupervisor), isFalse);
      expect(canManageQuotations(UserRole.viewer), isFalse);
      expect(canManageQuotations(UserRole.unknown), isFalse);
      expect(canManageQuotations(null), isFalse);
    });
  });

  group('QuotationActionAvailability mirrors QuotationLifecycle', () {
    test('a draft can be edited and submitted', () {
      final a = QuotationActionAvailability.of(quotation(), canManage: true);

      expect(a.canEdit, isTrue);
      expect(a.canSubmit, isTrue);
      expect(a.canDecide, isFalse);
      expect(a.canRevise, isFalse);
    });

    test('a submitted quotation can be decided or revised', () {
      final a = QuotationActionAvailability.of(
        quotation(status: QuotationStatus.submitted),
        canManage: true,
      );

      expect(a.canDecide, isTrue);
      expect(a.canRevise, isTrue);
      expect(a.canEdit, isFalse);
    });

    test('approved and rejected can only be revised', () {
      for (final status in [
        QuotationStatus.approved,
        QuotationStatus.rejected,
      ]) {
        final a = QuotationActionAvailability.of(
          quotation(status: status),
          canManage: true,
        );
        expect(a.canRevise, isTrue);
        expect(a.canDecide || a.canEdit || a.canSubmit, isFalse);
      }
    });

    test('superseded offers nothing', () {
      final a = QuotationActionAvailability.of(
        quotation(status: QuotationStatus.superseded),
        canManage: true,
      );

      expect(a.canRevise || a.canDecide || a.canEdit || a.canSubmit, isFalse);
    });

    test('read-only roles get no actions', () {
      final a = QuotationActionAvailability.of(
        quotation(status: QuotationStatus.submitted),
        canManage: false,
      );

      expect(a.canDecide || a.canRevise, isFalse);
    });

    test('an open revision blocks revising with a reason', () {
      final a = QuotationActionAvailability.of(
        quotation(status: QuotationStatus.approved),
        canManage: true,
        versions: [
          summary(status: QuotationStatus.approved),
          summary(id: revisionId, version: 2),
        ],
      );

      expect(a.canRevise, isTrue);
      expect(a.reviseBlockedReason, isNotNull);
    });

    test('a closed project blocks edit, approve and revise, not submit or '
        'reject', () {
      final submitted = QuotationActionAvailability.of(
        quotation(status: QuotationStatus.submitted),
        canManage: true,
        projectClosed: true,
      );
      final draft = QuotationActionAvailability.of(
        quotation(),
        canManage: true,
        projectClosed: true,
      );

      expect(submitted.approveBlockedReason, quotationProjectClosedReason);
      expect(submitted.reviseBlockedReason, quotationProjectClosedReason);
      expect(submitted.canDecide, isTrue, reason: 'reject stays offered');
      expect(draft.editBlockedReason, quotationProjectClosedReason);
      expect(draft.canSubmit, isTrue);
    });

    test('an open project blocks nothing', () {
      final a = QuotationActionAvailability.of(
        quotation(status: QuotationStatus.submitted),
        canManage: true,
      );

      expect(a.approveBlockedReason, isNull);
      expect(a.editBlockedReason, isNull);
      expect(a.reviseBlockedReason, isNull);
    });
  });

  group('reviseConfirmMessage follows ReviseAsync', () {
    test('a submitted source is withdrawn as Superseded', () {
      expect(
        reviseConfirmMessage(QuotationStatus.submitted),
        contains('becomes Superseded and can no longer be approved'),
      );
    });

    test('a rejected source becomes Superseded', () {
      expect(
        reviseConfirmMessage(QuotationStatus.rejected),
        contains('This rejected version becomes Superseded.'),
      );
    });

    test('an approved source stays in force until a revision is approved', () {
      final message = reviseConfirmMessage(QuotationStatus.approved);

      expect(message, contains('stays in force'));
      expect(message, isNot(contains('Superseded')));
    });
  });

  group('list filter', () {
    final rows = [
      summary(id: 'a'),
      summary(id: 'b', status: QuotationStatus.submitted, title: 'Bathroom'),
      summary(id: 'c', status: QuotationStatus.superseded, number: 'QT-2012'),
    ];

    test('All shows every version, including superseded', () {
      expect(
        filterQuotations(rows, filter: QuotationListFilter.all),
        hasLength(3),
      );
    });

    test('status filter and search narrow the rows', () {
      expect(
        filterQuotations(rows, filter: QuotationListFilter.submitted).single.id,
        'b',
      );
      expect(
        filterQuotations(
          rows,
          filter: QuotationListFilter.all,
          search: 'qt-2012',
        ).single.id,
        'c',
      );
      expect(
        filterQuotations(
          rows,
          filter: QuotationListFilter.all,
          search: 'bath',
        ).single.id,
        'b',
      );
    });

    test('reads the URL value and falls back to all', () {
      expect(
        QuotationListFilter.fromQuery('approved'),
        QuotationListFilter.approved,
      );
      expect(
        QuotationListFilter.fromQuery('nonsense'),
        QuotationListFilter.all,
      );
      expect(QuotationListFilter.fromQuery(null), QuotationListFilter.all);
    });

    test('builds the URL query, omitting defaults', () {
      expect(
        QuotationsQuery.build(
          projectId: 'p',
          filter: QuotationListFilter.rejected,
        ),
        {'projectId': 'p', 'status': 'rejected'},
      );
      expect(
        QuotationsQuery.build(projectId: null, filter: QuotationListFilter.all),
        isEmpty,
      );
    });
  });

  test('metrics count review, drafts and approved in force', () {
    final m = QuotationListMetrics.from([
      summary(status: QuotationStatus.submitted),
      summary(),
      summary(),
      summary(status: QuotationStatus.approved),
      summary(status: QuotationStatus.superseded, total: '4560000'),
    ]);

    expect(m.awaitingReview, 1);
    expect(m.drafts, 2);
    expect(m.approvedTotal, d('4800000'));
  });

  test('revisionsOf keeps one quotation number, oldest first', () {
    final versions = revisionsOf([
      summary(id: 'v2', version: 2),
      summary(id: 'other', number: 'QT-9'),
      summary(id: 'v1'),
    ], 'QT-2043');

    expect(versions.map((v) => v.id), ['v1', 'v2']);
  });

  test('every status has a label and a tone', () {
    for (final status in QuotationStatus.values) {
      expect(status.label, isNotEmpty);
    }
    expect(QuotationStatus.approved.tone, StatusTone.success);
    expect(QuotationStatus.rejected.tone, StatusTone.danger);
  });

  test('toDraft keeps phases and amounts for editing', () {
    final d0 = quotation().toDraft();

    expect(d0.title, 'Initial');
    expect(d0.phases.single.lines.single.laborAmount, d('20000'));
  });
}
