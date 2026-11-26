import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/create_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/update_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/vendor_rules.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/vendor_fixtures.dart';

class _MockRepository extends Mock implements VendorsRepository {}

void main() {
  group('openingEntryPosted', () {
    test('a new vendor with a zero balance posts nothing', () {
      final after = sampleVendor().copyWith(openingBalance: Decimal.zero);

      expect(openingEntryPosted(after: after), isFalse);
    });

    test('a new vendor with a balance posts an opening entry', () {
      expect(openingEntryPosted(after: sampleVendor()), isTrue);
    });

    test('an edit with the same balance and date posts nothing', () {
      expect(
        openingEntryPosted(after: sampleVendor(), before: sampleVendor()),
        isFalse,
      );
    });

    test('an edit with a new balance posts a correction', () {
      final after = sampleVendor().copyWith(
        openingBalance: Decimal.parse('6000'),
      );

      expect(openingEntryPosted(after: after, before: sampleVendor()), isTrue);
    });

    test('an edit with a new date posts a correction', () {
      final after = sampleVendor().copyWith(
        openingBalanceDate: DateTime.utc(2026, 9),
      );

      expect(openingEntryPosted(after: after, before: sampleVendor()), isTrue);
    });
  });

  group('hasUnreversibleOpeningCorrection', () {
    test('is false when only the original opening entry exists', () {
      expect(
        hasUnreversibleOpeningCorrection([
          openingEntry(),
        ], vendorId: vendorId),
        isFalse,
      );
    });

    test('is false for a statement with no opening entry', () {
      expect(
        hasUnreversibleOpeningCorrection(
          sampleLedger().entries,
          vendorId: vendorId,
        ),
        isFalse,
      );
    });

    test('is true once a corrected entry with a fresh source id is live', () {
      expect(
        hasUnreversibleOpeningCorrection(
          correctedOpeningEntries(),
          vendorId: vendorId,
        ),
        isTrue,
      );
    });

    test('ignores a corrected entry that is already reversed', () {
      expect(
        hasUnreversibleOpeningCorrection([
          openingEntry(isReversed: true),
          openingEntry(sourceId: 'other', isReversed: true),
        ], vendorId: vendorId),
        isFalse,
      );
    });

    test('compares the vendor id without regard to case', () {
      expect(
        hasUnreversibleOpeningCorrection([
          openingEntry(sourceId: vendorId.toUpperCase()),
        ], vendorId: vendorId),
        isFalse,
      );
    });
  });

  group('opening balance limits (VendorRequestValidator)', () {
    late _MockRepository repository;

    setUpAll(
      () => registerFallbackValue(
        VendorDraft(name: 'x', openingBalance: Decimal.zero),
      ),
    );

    setUp(() {
      repository = _MockRepository();
      when(
        () => repository.createVendor(any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      when(
        () => repository.updateVendor(any(), any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
    });

    VendorDraft draftWith(String balance) =>
        VendorDraft(name: 'Bright', openingBalance: Decimal.parse(balance));

    test('CreateVendor accepts the upper bound of 1,000,000,000', () async {
      final result = await CreateVendor(repository)(draftWith('1000000000'));

      expect(result.isRight(), isTrue);
    });

    test(
      'CreateVendor rejects more than 1,000,000,000 without a request',
      () async {
        final result = await CreateVendor(repository)(
          draftWith('1000000000.01'),
        );

        final failure = result.getLeft().toNullable();
        expect(failure, isA<ValidationFailure>());
        expect((failure! as ValidationFailure).fields.keys, ['openingBalance']);
        verifyNever(() => repository.createVendor(any()));
      },
    );

    test('UpdateVendor rejects a negative balance without a request', () async {
      final result = await UpdateVendor(repository)(
        UpdateVendorParams(vendorId: vendorId, draft: draftWith('-1')),
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.updateVendor(any(), any()));
    });

    test('UpdateVendor passes a valid correction through', () async {
      final draft = draftWith('6000');

      final result = await UpdateVendor(repository)(
        UpdateVendorParams(vendorId: vendorId, draft: draft),
      );

      expect(result, Right<Failure, Vendor>(sampleVendor()));
      verify(() => repository.updateVendor(vendorId, draft)).called(1);
    });
  });
}
