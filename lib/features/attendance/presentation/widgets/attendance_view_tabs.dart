import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The attendance sub-views, shared by the register, matrix and quick-entry
/// screens. Quick entry is listed only for roles that can record.
ModuleOptionSet<AttendanceView> attendanceViewOptions({
  required AttendanceView selected,
  required ValueChanged<AttendanceView> onChanged,
  required bool canRecord,
}) => ModuleOptionSet<AttendanceView>(
  options: [
    const ModuleOption(value: AttendanceView.day, label: 'Daily register'),
    const ModuleOption(value: AttendanceView.week, label: 'Weekly register'),
    const ModuleOption(value: AttendanceView.matrix, label: 'Weekly matrix'),
    if (canRecord)
      const ModuleOption(value: AttendanceView.entry, label: 'Quick entry'),
  ],
  selected: selected,
  onChanged: onChanged,
);
