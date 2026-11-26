import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_async.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_form_options_controller.g.dart';

/// Active employees for the record form. Auto-disposed, so each form opens
/// with a fresh list (an employee added in People appears without a reload).
@Riverpod(retry: noAutoRetry)
class AttendanceEmployeeOptionsController
    extends _$AttendanceEmployeeOptionsController {
  @override
  Future<List<AttendanceEmployeeOption>> build() async => futureOf(
    await ref.watch(getAttendanceEmployeesProvider).call(const NoParams()),
  );
}

/// Projects that accept attendance, for the allocation field.
@Riverpod(retry: noAutoRetry)
class AttendanceProjectOptionsController
    extends _$AttendanceProjectOptionsController {
  @override
  Future<List<AttendanceProjectOption>> build() async => futureOf(
    await ref.watch(getAttendanceProjectsProvider).call(const NoParams()),
  );
}
