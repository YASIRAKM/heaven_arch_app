import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/attendance/data/datasources/attendance_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/data/datasources/attendance_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/data/repositories/attendance_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_lookup_repository.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/count_attendance_by_status.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/find_existing_attendance.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_employees.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_in_period.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_projects.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_week_start_day.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/record_attendance.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/record_attendance_bulk.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/update_attendance.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_providers.g.dart';

// Composition root of the attendance feature: data sources -> repositories
// -> use cases. Only this file names concrete data classes.

@riverpod
AttendanceRemoteDataSource attendanceRemoteDataSource(Ref ref) =>
    AttendanceRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
AttendanceLookupRemoteDataSource attendanceLookupRemoteDataSource(Ref ref) =>
    AttendanceLookupRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
AttendanceRepository attendanceRepository(Ref ref) => AttendanceRepositoryImpl(
  remote: ref.watch(attendanceRemoteDataSourceProvider),
);

@riverpod
AttendanceLookupRepository attendanceLookupRepository(Ref ref) =>
    AttendanceLookupRepositoryImpl(
      remote: ref.watch(attendanceLookupRemoteDataSourceProvider),
    );

@riverpod
GetAttendance getAttendance(Ref ref) =>
    GetAttendance(ref.watch(attendanceRepositoryProvider));

@riverpod
GetAttendanceInPeriod getAttendanceInPeriod(Ref ref) =>
    GetAttendanceInPeriod(ref.watch(attendanceRepositoryProvider));

@riverpod
GetAttendanceRecord getAttendanceRecord(Ref ref) =>
    GetAttendanceRecord(ref.watch(attendanceRepositoryProvider));

@riverpod
RecordAttendance recordAttendance(Ref ref) =>
    RecordAttendance(ref.watch(attendanceRepositoryProvider));

@riverpod
UpdateAttendance updateAttendance(Ref ref) =>
    UpdateAttendance(ref.watch(attendanceRepositoryProvider));

@riverpod
RecordAttendanceBulk recordAttendanceBulk(Ref ref) =>
    RecordAttendanceBulk(ref.watch(attendanceRepositoryProvider));

@riverpod
CountAttendanceByStatus countAttendanceByStatus(Ref ref) =>
    CountAttendanceByStatus(ref.watch(attendanceRepositoryProvider));

@riverpod
FindExistingAttendance findExistingAttendance(Ref ref) =>
    FindExistingAttendance(ref.watch(attendanceRepositoryProvider));

@riverpod
GetAttendanceEmployees getAttendanceEmployees(Ref ref) =>
    GetAttendanceEmployees(ref.watch(attendanceLookupRepositoryProvider));

@riverpod
GetAttendanceProjects getAttendanceProjects(Ref ref) =>
    GetAttendanceProjects(ref.watch(attendanceLookupRepositoryProvider));

@riverpod
GetWeekStartDay getWeekStartDay(Ref ref) =>
    GetWeekStartDay(ref.watch(attendanceLookupRepositoryProvider));
