import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_draft_model.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_model.dart';
import 'package:heavens_architecture/features/materials/data/models/confirm_capture_request_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_request_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_return_request_model.dart';
import 'package:heavens_architecture/features/materials/data/models/vendor_option_model.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';

import '../../fixtures/materials_fixtures.dart';

Map<String, dynamic> _roundTrip(Object model) =>
    jsonDecode(jsonEncode(model)) as Map<String, dynamic>;

void main() {
  group('MaterialBillModel', () {
    test('reads the API example into an entity with exact decimals', () {
      final entity = MaterialBillModel.fromJson(billJson()).toEntity();

      expect(entity.id, billId);
      expect(entity.status, MaterialBillStatus.draft);
      expect(entity.captureMode, CaptureMode.manual);
      expect(entity.billDate, DateTime.utc(2026, 10, 12));
      expect(entity.grossAmount, Decimal.parse('5398.5'));
      expect(entity.rounding, Decimal.parse('-0.5'));
      expect(entity.netAmount, Decimal.parse('5398'));
      expect(entity.netAfterReturns, Decimal.parse('5398'));
      expect(entity.lines, hasLength(3));
      expect(entity.lines[1].rate, Decimal.parse('49.85'));
      expect(entity.lines[2].amount, Decimal.zero);
      expect(entity.createdAtUtc.isUtc, isTrue);
    });

    test('maps an unknown status to unknown instead of failing', () {
      final entity = MaterialBillModel.fromJson(
        billJson(status: 'Archived'),
      ).toEntity();

      expect(entity.status, MaterialBillStatus.unknown);
    });

    test('survives a JSON round trip', () {
      final model = MaterialBillModel.fromJson(billJson());

      expect(MaterialBillModel.fromJson(_roundTrip(model)), model);
    });
  });

  group('CaptureModel', () {
    test('reads the API example with both drafts and attachments', () {
      final entity = CaptureModel.fromJson(captureJson()).toEntity();

      expect(entity.id, captureId);
      expect(entity.mode, CaptureMode.image);
      expect(entity.target, CaptureTarget.materialBill);
      expect(entity.state, CaptureState.needsReview);
      expect(entity.reviewed!.freight, Decimal.zero);
      expect(entity.reviewed!.lines, isEmpty);
      expect(entity.reviewedNetAmount, isNull);
      expect(entity.attachments.single.originalFileName, 'receipt.png');
    });

    test('maps unknown mode, target and state to unknown', () {
      final json = captureJson()
        ..['mode'] = 'Fax'
        ..['target'] = 'Asset'
        ..['state'] = 'Queued';

      final entity = CaptureModel.fromJson(json).toEntity();

      expect(entity.mode, CaptureMode.unknown);
      expect(entity.target, CaptureTarget.unknown);
      expect(entity.state, CaptureState.unknown);
    });

    test('survives a JSON round trip', () {
      final model = CaptureModel.fromJson(captureJson(reviewedNetAmount: 118));

      expect(CaptureModel.fromJson(_roundTrip(model)), model);
    });
  });

  test('CaptureDraftModel sends a date-only date and number charges', () {
    final draft = CaptureDraftModel.fromJson(draftJson()).toEntity().copyWith(
      date: DateTime.utc(2026, 10, 12),
      billNumber: 'W-1',
    );

    final json = CaptureDraftModel.fromEntity(draft).toJson();

    expect(json['date'], '2026-10-12');
    expect(json['billNumber'], 'W-1');
    expect(json['freight'], 0);
    expect(json['expenseKind'], isNull);
  });

  test('MaterialBillRequestModel matches MaterialBillRequest', () {
    final json = _roundTrip(MaterialBillRequestModel.fromInput(billInput));

    expect(json, {
      'projectId': projectId,
      'vendorId': vendorId,
      'billNumber': 'W-1793039272',
      'billDate': '2026-10-12',
      'category': 'Electrical',
      'siteReference': null,
      'freight': 0,
      'loading': 0,
      'otherCharges': 0,
      'otherAdjustment': 0,
      'rounding': -0.5,
      'notes': null,
      'lines': [
        {
          'itemName': '2.5 sq mm FR wire',
          'quantity': 2,
          'unit': 'ROL',
          'rate': 2450,
          'isReturn': false,
          'sortOrder': 1,
        },
      ],
    });
  });

  test('MaterialBillRequestModel sends blank text as null', () {
    final input = billInput.copyWith(category: '  ', notes: '');

    final json = MaterialBillRequestModel.fromInput(input).toJson();

    expect(json['category'], isNull);
    expect(json['notes'], isNull);
  });

  test('MaterialReturnRequestModel matches MaterialReturnRequest', () {
    final json = _roundTrip(MaterialReturnRequestModel.fromInput(returnInput));

    expect(json, {
      'returnDate': '2026-10-20',
      'reason': 'Damaged roll',
      'lines': [
        {
          'itemName': '2.5 sq mm FR wire',
          'quantity': 1,
          'unit': 'ROL',
          'rate': 2450,
        },
      ],
    });
  });

  test('ConfirmCaptureRequestModel matches ConfirmCaptureRequest', () {
    final json = ConfirmCaptureRequestModel.fromInput(
      ConfirmCaptureInput(confirmedNetAmount: Decimal.parse('5398.00')),
    ).toJson();

    expect(json, {
      'confirmedNetAmount': 5398,
      'cashAccountId': null,
      'paidFromCashAccount': true,
    });
  });

  test('VendorOptionModel ignores the rest of VendorDto', () {
    final entity = VendorOptionModel.fromJson({
      'id': vendorId,
      'name': 'Bright Electricals',
      'phone': '9876543210',
      'isArchived': true,
    }).toEntity();

    expect(entity.isArchived, isTrue);
    expect(entity.name, 'Bright Electricals');
  });
}
