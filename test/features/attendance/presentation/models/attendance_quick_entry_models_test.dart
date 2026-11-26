import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_state.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/quick_entry_row_errors.dart';

void main() {
  final day = DateTime.utc(2026, 10, 29);
  const order = ['e1', 'e2', 'e3'];

  group('AttendanceQuickEntryDraft.submit', () {
    test('sends only rows with a status, in employee order', () {
      final draft = const AttendanceQuickEntryDraft(projectId: 'p1')
          .withRow(
            'e3',
            const QuickEntryRowDraft(status: AttendanceStatus.halfDay),
          )
          .withRow(
            'e1',
            const QuickEntryRowDraft(
              status: AttendanceStatus.fullDay,
              overtimeHours: '1.5',
              overtimeShifts: '1',
            ),
          )
          .withRow('e2', const QuickEntryRowDraft(overtimeHours: '2'));

      final submission = draft.submit(
        date: day,
        employeeOrder: order,
        projectRequired: false,
      );

      final records = submission.request!.records;
      expect(submission.employeeIds, ['e1', 'e3']);
      expect(records.map((r) => r.employeeId), ['e1', 'e3']);
      expect(records.first.workDate, day);
      expect(records.first.overtimeHours, Decimal.parse('1.5'));
      expect(records.first.overtimeShifts, Decimal.one);
      expect(records.last.overtimeHours, Decimal.zero);
      expect(records.every((r) => r.projectId == 'p1'), isTrue);
      expect(submission.request!.overwriteExisting, isFalse);
    });

    test('carries the overwrite choice', () {
      final draft = const AttendanceQuickEntryDraft()
          .markAll(['e1'], AttendanceStatus.fullDay)
          .withOverwrite(value: true);

      final submission = draft.submit(
        date: day,
        employeeOrder: order,
        projectRequired: false,
      );

      expect(submission.request!.overwriteExisting, isTrue);
    });

    test('asks for at least one status before any call', () {
      final submission = const AttendanceQuickEntryDraft().submit(
        date: day,
        employeeOrder: order,
        projectRequired: false,
      );

      expect(submission.request, isNull);
      expect(
        submission.errors.keys,
        [AttendanceQuickEntryDraft.recordsKey],
      );
    });

    test('a Site Supervisor must choose a project', () {
      final submission = const AttendanceQuickEntryDraft()
          .markAll(order, AttendanceStatus.fullDay)
          .submit(date: day, employeeOrder: order, projectRequired: true);

      expect(submission.request, isNull);
      expect(
        submission.errors.keys,
        contains(AttendanceQuickEntryDraft.projectKey),
      );
    });

    test('flags overtime that is not a number on its row', () {
      final submission = const AttendanceQuickEntryDraft()
          .withRow(
            'e2',
            const QuickEntryRowDraft(
              status: AttendanceStatus.fullDay,
              overtimeHours: '1..5',
            ),
          )
          .submit(date: day, employeeOrder: order, projectRequired: false);

      expect(submission.request, isNull);
      expect(
        submission.errors.keys,
        [AttendanceQuickEntryDraft.errorKey('e2', 'overtimeHours')],
      );
    });
  });

  group('AttendanceQuickEntryDraft edits', () {
    test('mark all keeps typed overtime', () {
      final draft = const AttendanceQuickEntryDraft()
          .withRow('e1', const QuickEntryRowDraft(overtimeShifts: '1'))
          .markAll(order, AttendanceStatus.fullDay);

      expect(draft.chosenCount, 3);
      expect(draft.row('e1').overtimeShifts, '1');
    });

    test('clearing empties rows but keeps project and overwrite', () {
      final draft = const AttendanceQuickEntryDraft(projectId: 'p1')
          .withOverwrite(value: true)
          .markAll(order, AttendanceStatus.leave)
          .cleared();

      expect(draft.chosenCount, 0);
      expect(draft.projectId, 'p1');
      expect(draft.overwriteExisting, isTrue);
    });
  });

  test('server row errors land on the employee sent at that index', () {
    final mapped = AttendanceQuickEntryDraft.rowErrorsFromServer(
      {
        'records[1].overtimeHours': 'Too many hours.',
        'records[0].projectId': 'Project closed.',
        'records': 'At most 500 records per bulk request.',
      },
      ['e1', 'e3'],
    );

    expect(mapped, {
      AttendanceQuickEntryDraft.errorKey('e3', 'overtimeHours'):
          'Too many hours.',
      AttendanceQuickEntryDraft.projectKey: 'Project closed.',
      'records': 'At most 500 records per bulk request.',
    });
  });

  group('AttendanceQuickEntryState', () {
    test('an edited field hides its server error until the next save', () {
      final hoursKey = AttendanceQuickEntryDraft.errorKey(
        'e1',
        'overtimeHours',
      );
      const server = {'records[0].overtimeHours': 'Too many hours.'};
      const state = AttendanceQuickEntryState(sentEmployeeIds: ['e1']);

      expect(state.errors(server), {hoursKey: 'Too many hours.'});

      final edited = state.edited(hoursKey, state.draft);

      expect(edited.errors(server), isEmpty);
    });

    test('an edited field drops its local error', () {
      final key = AttendanceQuickEntryDraft.errorKey('e1', 'overtimeShifts');
      final state = AttendanceQuickEntryState(localErrors: {key: 'Enter'});

      expect(state.edited(key, state.draft).localErrors, isEmpty);
    });
  });

  test('row errors split the known fields from the rest', () {
    final errors = QuickEntryRowErrors.of(
      {
        AttendanceQuickEntryDraft.errorKey('e1', 'overtimeHours'): 'Hours',
        AttendanceQuickEntryDraft.errorKey('e1', 'employeeId'): 'Inactive',
        AttendanceQuickEntryDraft.errorKey('e2', 'status'): 'Other row',
      },
      'e1',
    );

    expect(errors.hours, 'Hours');
    expect(errors.other, 'Inactive');
    expect(errors.status, isNull);
  });

  group('AttendanceRouteQuery views', () {
    test('matrix and quick entry round-trip through the URL', () {
      for (final view in [AttendanceView.matrix, AttendanceView.entry]) {
        final query = AttendanceRouteQuery(date: day, view: view);

        final back = AttendanceRouteQuery.fromUri(
          Uri(
            path: '/operations/attendance',
            queryParameters: query.toQueryParameters(),
          ),
          today: DateTime.utc(2000),
        );

        expect(back, query);
      }
    });

    test('the matrix covers the week; quick entry covers the day', () {
      expect(AttendanceView.matrix.coversWeek, isTrue);
      expect(AttendanceView.entry.coversWeek, isFalse);
    });
  });
}
