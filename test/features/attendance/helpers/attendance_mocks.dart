import 'package:heavens_architecture/features/attendance/data/datasources/attendance_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/data/datasources/attendance_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_update_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_lookup_repository.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/attendance_fixtures.dart';

class MockAttendanceRepository extends Mock implements AttendanceRepository {}

class MockAttendanceLookupRepository extends Mock
    implements AttendanceLookupRepository {}

class MockAttendanceRemoteDataSource extends Mock
    implements AttendanceRemoteDataSource {}

class MockAttendanceLookupRemoteDataSource extends Mock
    implements AttendanceLookupRemoteDataSource {}

/// Fallbacks for `any()` on the feature's parameter types.
void registerAttendanceFallbacks() {
  registerFallbackValue(const AttendanceListQuery());
  registerFallbackValue(sampleEntry());
  registerFallbackValue(sampleChange());
  registerFallbackValue(AttendanceBulkRequest(records: [sampleEntry()]));
  registerFallbackValue(AttendanceRequestModel.fromEntry(sampleEntry()));
  registerFallbackValue(
    AttendanceUpdateRequestModel.fromChange(sampleChange()),
  );
  registerFallbackValue(
    BulkAttendanceRequestModel.fromRequest(
      AttendanceBulkRequest(records: [sampleEntry()]),
    ),
  );
}
