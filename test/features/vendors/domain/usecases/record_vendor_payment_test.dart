import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/record_vendor_payment.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRepository extends Mock implements VendorsRepository {}

void main() {
  late _MockRepository repository;
  late RecordVendorPayment useCase;
  final key = IdempotencyKey('key-1');

  setUpAll(() {
    registerFallbackValue(samplePaymentDraft());
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  setUp(() {
    repository = _MockRepository();
    useCase = RecordVendorPayment(repository);
  });

  RecordVendorPaymentParams params({
    Decimal? amount,
    PaymentMode mode = PaymentMode.upi,
    String? reference = 'UPI-1',
    String? notes,
  }) => RecordVendorPaymentParams(
    vendorId: vendorId,
    draft: samplePaymentDraft(
      amount: amount,
      mode: mode,
      reference: reference,
      notes: notes,
    ),
    key: key,
  );

  Map<String, List<String>> fieldsOf(Either<Failure, VendorPayment> result) =>
      (result.getLeft().toNullable()! as ValidationFailure).fields;

  test('delegates vendor, draft and key and returns the payment', () async {
    final request = params();
    when(
      () => repository.recordVendorPayment(any(), any(), any()),
    ).thenAnswer((_) async => Right(samplePayment()));

    final result = await useCase(request);

    expect(result, Right<Failure, VendorPayment>(samplePayment()));
    verify(
      () => repository.recordVendorPayment(vendorId, request.draft, key),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const closed = Failure.invalidState(
      message: 'Project is closed.',
      code: 'PROJECT_CLOSED',
    );
    when(
      () => repository.recordVendorPayment(any(), any(), any()),
    ).thenAnswer((_) async => const Left(closed));

    final result = await useCase(params());

    expect(result, const Left<Failure, VendorPayment>(closed));
  });

  test('rejects a zero amount without a request', () async {
    final result = await useCase(params(amount: Decimal.zero));

    expect(fieldsOf(result).keys, ['amount']);
    verifyNever(() => repository.recordVendorPayment(any(), any(), any()));
  });

  test('rejects an unknown mode without a request', () async {
    final result = await useCase(params(mode: PaymentMode.unknown));

    expect(fieldsOf(result).keys, ['mode']);
    verifyNever(() => repository.recordVendorPayment(any(), any(), any()));
  });

  test('rejects a reference over 200 and notes over 1000 characters', () async {
    final result = await useCase(
      params(reference: 'r' * 201, notes: 'n' * 1001),
    );

    expect(fieldsOf(result).keys, containsAll(['reference', 'notes']));
  });

  test('accepts a reference of exactly 200 characters', () async {
    when(
      () => repository.recordVendorPayment(any(), any(), any()),
    ).thenAnswer((_) async => Right(samplePayment()));

    final result = await useCase(params(reference: 'r' * 200));

    expect(result.isRight(), isTrue);
  });
}
