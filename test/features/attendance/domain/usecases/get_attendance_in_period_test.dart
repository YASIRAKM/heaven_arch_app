import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_in_period.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';

void main() {
  late MockAttendanceRepository repository;
  late GetAttendanceInPeriod useCase;

  final query = AttendanceListQuery(
    from: DateTime.utc(2026, 10, 26),
    to: DateTime.utc(2026, 11),
    projectId: 'p1',
  );

  setUpAll(registerAttendanceFallbacks);

  setUp(() {
    repository = MockAttendanceRepository();
    useCase = GetAttendanceInPeriod(repository);
  });

  Paged<AttendanceRecord> page(
    int number,
    List<AttendanceRecord> items, {
    required int totalPages,
    required int totalCount,
  }) => Paged(
    items: items,
    page: number,
    pageSize: PageRequest.maxPageSize,
    totalCount: totalCount,
    totalPages: totalPages,
  );

  // Answers each page request with [items] for that page number.
  void stubPages(
    List<AttendanceRecord> Function(int page) items, {
    required int totalPages,
    required int totalCount,
  }) => when(() => repository.getAttendance(any())).thenAnswer((call) async {
    final q = call.positionalArguments.first as AttendanceListQuery;
    return Right(
      page(
        q.page,
        items(q.page),
        totalPages: totalPages,
        totalCount: totalCount,
      ),
    );
  });

  test('reads every page at the maximum size, keeping the filters', () async {
    stubPages((p) => [sampleRecord(id: 'a$p')], totalPages: 2, totalCount: 2);

    final set = (await useCase(query)).getRight().toNullable()!;

    expect(set.records.map((r) => r.id), ['a1', 'a2']);
    expect(set.isComplete, isTrue);
    final sent = verify(
      () => repository.getAttendance(captureAny()),
    ).captured.cast<AttendanceListQuery>();
    expect(sent.map((q) => q.page), [1, 2]);
    expect(sent.map((q) => q.pageSize).toSet(), {PageRequest.maxPageSize});
    expect(sent.map((q) => q.projectId).toSet(), {'p1'});
    expect(sent.map((q) => q.from).toSet(), {query.from});
  });

  test('never counts a row twice when the pages shift', () async {
    stubPages(
      (p) => p == 1
          ? [sampleRecord(), sampleRecord(id: 'a2')]
          : [sampleRecord(id: 'a2'), sampleRecord(id: 'a3')],
      totalPages: 2,
      totalCount: 3,
    );

    final set = (await useCase(query)).getRight().toNullable()!;

    expect(set.records.map((r) => r.id), ['a1', 'a2', 'a3']);
  });

  test('stops at the page cap and reports an incomplete set', () async {
    stubPages((p) => [sampleRecord(id: 'a$p')], totalPages: 50, totalCount: 50);

    final set = (await useCase(query)).getRight().toNullable()!;

    expect(set.records.length, GetAttendanceInPeriod.maxPages);
    expect(set.isComplete, isFalse);
    verify(
      () => repository.getAttendance(any()),
    ).called(GetAttendanceInPeriod.maxPages);
  });

  test('returns the repository failure unchanged', () async {
    when(
      () => repository.getAttendance(any()),
    ).thenAnswer((_) async => const Left(Failure.forbidden(message: 'No')));

    final result = await useCase(query);

    expect(
      result,
      const Left<Failure, AttendanceRecordSet>(
        Failure.forbidden(message: 'No'),
      ),
    );
  });
}
