import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_change.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/domain/validation/attendance_validator.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_display.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The record and edit attendance form. Fields follow `AttendanceRequest`
/// and `AttendanceUpdateRequest`; keys are the API field names so server
/// errors land on the right input. Overtime hours and shifts are separate
/// fields, as in the API (the prototype's single quantity plus unit has no
/// API counterpart).
@immutable
final class AttendanceFormFields {
  /// Fields for a new row. [projectRequired] is true for a Site Supervisor,
  /// whose rows must be on an assigned project.
  AttendanceFormFields.create({
    required List<AttendanceEmployeeOption> employees,
    required List<AttendanceProjectOption> projects,
    required bool projectRequired,
  }) : employee = SelectFieldSpec<String>(
         key: 'employeeId',
         label: 'Employee',
         required: true,
         options: [
           for (final e in employees)
             ModuleOption(
               value: e.id,
               label: e.role == null ? e.fullName : '${e.fullName} · ${e.role}',
             ),
         ],
       ),
       workDate = DateFieldSpec(key: 'workDate', label: 'Date', required: true),
       project = _projectSpec(projects, isRequired: projectRequired);

  /// Fields for an edit: employee and date are fixed by the API.
  AttendanceFormFields.edit({
    required AttendanceRecord record,
    required List<AttendanceProjectOption> projects,
    required bool projectRequired,
  }) : employee = SelectFieldSpec<String>(
         key: 'employeeId',
         label: 'Employee',
         readOnly: true,
         options: [
           ModuleOption(value: record.employeeId, label: record.employeeName),
         ],
         helperText: 'Employee and date cannot change.',
       ),
       workDate = DateFieldSpec(key: 'workDate', label: 'Date', readOnly: true),
       project = _projectSpec(
         [
           ...projects,
           // Keep the current allocation visible even when the project no
           // longer accepts new rows.
           if (record.projectId case final id?
               when projects.every((p) => p.id != id))
             AttendanceProjectOption(
               id: id,
               name: record.projectName ?? 'Current project',
               status: ProjectOptionStatus.unknown,
             ),
         ],
         isRequired: projectRequired,
       );

  final SelectFieldSpec<String> employee;
  final DateFieldSpec workDate;
  final SelectFieldSpec<String> project;

  static final status = SelectFieldSpec<AttendanceStatus>(
    key: 'status',
    label: 'Attendance status',
    required: true,
    options: [
      for (final s in AttendanceStatus.recordable)
        ModuleOption(value: s, label: s.label),
    ],
    helperText: 'Exactly one status per employee and day.',
  );
  static const overtimeHours = NumberFieldSpec(
    key: 'overtimeHours',
    label: 'Overtime hours',
    unit: 'hours',
    helperText: '0 to 24.',
  );
  static const overtimeShifts = NumberFieldSpec(
    key: 'overtimeShifts',
    label: 'Overtime shifts',
    unit: 'shifts',
    helperText: '0 to 3.',
  );
  static const note = TextAreaFieldSpec(
    key: 'note',
    label: 'Note',
    maxLength: AttendanceValidator.maxNote,
  );

  /// The "no project" choice. Selects cannot hold null, so an empty id
  /// stands for it and is sent as null.
  static const unassigned = '';

  List<RecordFieldSpec<Object?>> get all => [
    employee,
    workDate,
    status,
    overtimeHours,
    overtimeShifts,
    project,
    note,
  ];

  RecordFormValues initialForNew({
    required DateTime date,
    String? employeeId,
  }) {
    final known = employee.options.any((o) => o.value == employeeId);
    return const RecordFormValues.empty()
        .set(employee, known ? employeeId : null)
        .set(workDate, date)
        .set(status, AttendanceStatus.fullDay)
        .set(overtimeHours, Decimal.zero)
        .set(overtimeShifts, Decimal.zero)
        .set(project, project.required ? null : unassigned);
  }

  RecordFormValues initialFrom(AttendanceRecord record) =>
      const RecordFormValues.empty()
          .set(employee, record.employeeId)
          .set(workDate, record.workDate)
          .set(
            status,
            record.status == AttendanceStatus.unknown ? null : record.status,
          )
          .set(overtimeHours, record.overtimeHours)
          .set(overtimeShifts, record.overtimeShifts)
          .set(project, record.projectId ?? unassigned)
          .set(note, record.note);

  AttendanceEntry toEntry(RecordFormValues values) => AttendanceEntry(
    employeeId: values.get(employee) ?? '',
    // Required field: the form does not submit without it.
    workDate: values.get(workDate)!,
    status: values.get(status) ?? AttendanceStatus.unknown,
    overtimeHours: values.get(overtimeHours) ?? Decimal.zero,
    overtimeShifts: values.get(overtimeShifts) ?? Decimal.zero,
    projectId: _projectId(values),
    note: values.get(note),
  );

  AttendanceChange toChange(String attendanceId, RecordFormValues values) =>
      AttendanceChange(
        attendanceId: attendanceId,
        status: values.get(status) ?? AttendanceStatus.unknown,
        overtimeHours: values.get(overtimeHours) ?? Decimal.zero,
        overtimeShifts: values.get(overtimeShifts) ?? Decimal.zero,
        projectId: _projectId(values),
        note: values.get(note),
      );

  String? _projectId(RecordFormValues values) {
    final id = values.get(project);
    return id == null || id == unassigned ? null : id;
  }

  static SelectFieldSpec<String> _projectSpec(
    List<AttendanceProjectOption> projects, {
    required bool isRequired,
  }) => SelectFieldSpec<String>(
    key: 'projectId',
    label: 'Project allocation',
    required: isRequired,
    options: [
      if (!isRequired)
        const ModuleOption(value: unassigned, label: 'Unassigned'),
      for (final p in projects)
        ModuleOption(
          value: p.id,
          label: p.clientName == null ? p.name : '${p.name} · ${p.clientName}',
        ),
    ],
    helperText: isRequired
        ? 'Choose one of your assigned projects.'
        : 'Optional. Allocated days feed project labour once payroll is paid.',
  );
}
