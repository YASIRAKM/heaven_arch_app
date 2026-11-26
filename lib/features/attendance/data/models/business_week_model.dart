import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_wire.dart';

part 'business_week_model.freezed.dart';
part 'business_week_model.g.dart';

/// `weekStartsOn` from `BusinessSettingsDto` (`GET /business`).
@freezed
abstract class BusinessWeekModel with _$BusinessWeekModel {
  const factory BusinessWeekModel({required String? weekStartsOn}) =
      _BusinessWeekModel;

  const BusinessWeekModel._();

  factory BusinessWeekModel.fromJson(Map<String, dynamic> json) =>
      _$BusinessWeekModelFromJson(json);

  /// `DateTime.monday`..`DateTime.sunday`.
  int get weekStartDay => AttendanceWire.weekdayFromWire(weekStartsOn);
}
