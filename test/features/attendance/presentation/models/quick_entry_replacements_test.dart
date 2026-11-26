import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/quick_entry_replacements.dart';

import '../../fixtures/attendance_fixtures.dart';

void main() {
  const order = ['e1', 'e2', 'e3'];
  final ravi = sampleRecord();
  final imran = sampleRecord(id: 'a2', employeeId: 'e2', employeeName: 'Imran');
  final day = AttendanceRecordSet(records: [ravi, imran], totalCount: 2);

  AttendanceQuickEntryDraft chosen(List<String> ids, {bool replace = true}) =>
      const AttendanceQuickEntryDraft()
          .withOverwrite(value: replace)
          .markAll(ids, AttendanceStatus.fullDay);

  group('QuickEntryReplacements.of', () {
    test('replaces nothing when the switch is off', () {
      final r = QuickEntryReplacements.of(
        draft: chosen(order, replace: false),
        employeeOrder: order,
        dayRecords: day,
        seesEveryRow: true,
      );

      expect(r.records, isEmpty);
      expect(r.needsConfirmation, isFalse);
    });

    test('names only chosen employees who already have a row', () {
      final r = QuickEntryReplacements.of(
        draft: chosen(['e1', 'e3']),
        employeeOrder: order,
        dayRecords: day,
        seesEveryRow: true,
      );

      expect(r.records, [ravi]);
      expect(r.checkedAll, isTrue);
      expect(r.needsConfirmation, isTrue);
    });

    test('needs no confirmation when no chosen employee has a row', () {
      final r = QuickEntryReplacements.of(
        draft: chosen(['e3']),
        employeeOrder: order,
        dayRecords: day,
        seesEveryRow: true,
      );

      expect(r.needsConfirmation, isFalse);
    });

    test('asks when the day could not be read', () {
      final r = QuickEntryReplacements.of(
        draft: chosen(['e3']),
        employeeOrder: order,
        dayRecords: null,
        seesEveryRow: true,
      );

      expect(r.checkedAll, isFalse);
      expect(r.needsConfirmation, isTrue);
    });

    test('asks when the day was read only in part', () {
      final r = QuickEntryReplacements.of(
        draft: chosen(['e3']),
        employeeOrder: order,
        dayRecords: AttendanceRecordSet(records: [ravi], totalCount: 5),
        seesEveryRow: true,
      );

      expect(r.needsConfirmation, isTrue);
    });

    test('asks a role that cannot see every row', () {
      final r = QuickEntryReplacements.of(
        draft: chosen(['e3']),
        employeeOrder: order,
        dayRecords: day,
        seesEveryRow: false,
      );

      expect(r.checkedAll, isFalse);
      expect(r.needsConfirmation, isTrue);
    });
  });

  group('QuickEntryReplacements.notYetRecorded', () {
    test('leaves out employees with a row for the day', () {
      expect(QuickEntryReplacements.notYetRecorded(order, day), ['e3']);
    });

    test('keeps everyone when the day is unknown', () {
      expect(QuickEntryReplacements.notYetRecorded(order, null), order);
    });
  });
}
