import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';

part 'bulk_attendance_request_model.freezed.dart';
part 'bulk_attendance_request_model.g.dart';

/// `BulkAttendanceRequest` body for `POST /attendance/bulk`.
@freezed
abstract class BulkAttendanceRequestModel with _$BulkAttendanceRequestModel {
  const factory BulkAttendanceRequestModel({
    required List<AttendanceRequestModel> records,
    required bool overwriteExisting,
  }) = _BulkAttendanceRequestModel;

  const BulkAttendanceRequestModel._();

  factory BulkAttendanceRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BulkAttendanceRequestModelFromJson(json);

  factory BulkAttendanceRequestModel.fromRequest(
    AttendanceBulkRequest request,
  ) => BulkAttendanceRequestModel(
    records: [
      for (final entry in request.records)
        AttendanceRequestModel.fromEntry(entry),
    ],
    overwriteExisting: request.overwriteExisting,
  );
}
