import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/materials/presentation/capture_action_rules.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';

import '../fixtures/materials_fixtures.dart';

void main() {
  group('MaterialsPermissions', () {
    test('site work is Owner, Administrator and SiteSupervisor', () {
      expect(const MaterialsPermissions(UserRole.owner).canDoSiteWork, isTrue);
      expect(
        const MaterialsPermissions(UserRole.siteSupervisor).canDoSiteWork,
        isTrue,
      );
      expect(
        const MaterialsPermissions(UserRole.viewer).canDoSiteWork,
        isFalse,
      );
      expect(const MaterialsPermissions(null).canDoSiteWork, isFalse);
    });

    test('manage is Owner and Administrator only', () {
      expect(
        const MaterialsPermissions(UserRole.administrator).canManage,
        isTrue,
      );
      expect(
        const MaterialsPermissions(UserRole.siteSupervisor).canManage,
        isFalse,
      );
      expect(const MaterialsPermissions(UserRole.unknown).canManage, isFalse);
    });

    test('confirming captures is Owner and Administrator only', () {
      expect(
        const MaterialsPermissions(UserRole.owner).canConfirmCaptures,
        isTrue,
      );
      expect(
        const MaterialsPermissions(UserRole.administrator).canConfirmCaptures,
        isTrue,
      );
      expect(
        const MaterialsPermissions(UserRole.siteSupervisor).canConfirmCaptures,
        isFalse,
      );
      expect(const MaterialsPermissions(null).canConfirmCaptures, isFalse);
    });
  });

  group('CaptureActionRules', () {
    const owner = MaterialsPermissions(UserRole.owner);

    test('an open material bill capture can be reviewed and rejected', () {
      final rules = CaptureActionRules(capture, owner);

      expect(rules.canReview, isTrue);
      expect(rules.canReject, isTrue);
      expect(rules.canReprocess, isTrue);
    });

    test('the owner is offered confirm on an open capture', () {
      expect(CaptureActionRules(capture, owner).showConfirm, isTrue);
    });

    test('a supervisor is not offered confirm', () {
      final rules = CaptureActionRules(
        capture,
        const MaterialsPermissions(UserRole.siteSupervisor),
      );

      expect(rules.showConfirm, isFalse);
    });

    test('a confirmed capture is closed', () {
      final rules = CaptureActionRules(
        captureWith(state: 'Confirmed'),
        owner,
      );

      expect(rules.canReview, isFalse);
      expect(rules.canReject, isFalse);
      expect(rules.showConfirm, isFalse);
    });

    test('an expense capture is not edited in the bill editor', () {
      final rules = CaptureActionRules(captureWith(target: 'Expense'), owner);

      expect(rules.canReview, isFalse);
      expect(rules.canReject, isTrue);
      expect(rules.confirmBlockedReason, contains('cash account'));
    });

    test('a rejected capture cannot be confirmed', () {
      final rules = CaptureActionRules(captureWith(state: 'Rejected'), owner);

      expect(rules.showConfirm, isFalse);
    });

    test('confirm needs a saved review and a net', () {
      expect(
        CaptureActionRules(capture, owner).confirmBlockedReason,
        isNotNull,
      );
      expect(
        CaptureActionRules(
          captureWith(
            reviewedAtUtc: '2026-10-26T18:30:00Z',
            reviewedNetAmount: 118,
          ),
          owner,
        ).confirmBlockedReason,
        isNull,
      );
    });
  });

  test('the project handoff key matches the projects feature', () {
    expect(MaterialsQueryKeys.projectId, ProjectHandoffQuery.projectId);
  });
}
