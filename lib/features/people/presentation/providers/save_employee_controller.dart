import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';
import 'package:heavens_architecture/features/people/domain/entities/update_employee_params.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_counts_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_detail_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_list_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'save_employee_controller.g.dart';

/// Creates or edits an employee. `null` data means idle; data holds the
/// employee the server saved; an error holds the `Failure` for the form.
@riverpod
class SaveEmployeeController extends _$SaveEmployeeController {
  @override
  FutureOr<Employee?> build() => null;

  /// Clears a previous result before a form opens.
  void reset() => state = const AsyncData(null);

  Future<void> create(EmployeeDraft draft) =>
      _run(() => ref.read(createEmployeeProvider).call(draft));

  Future<void> edit(String employeeId, EmployeeDraft draft) => _run(
    () => ref
        .read(updateEmployeeProvider)
        .call(UpdateEmployeeParams(employeeId: employeeId, draft: draft)),
  );

  Future<void> _run(FutureEither<Employee> Function() action) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await action();
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      employee,
    ) {
      // Directory rows, metrics and this employee's page show saved values.
      ref
        ..invalidate(employeeListControllerProvider)
        ..invalidate(employeeCountsControllerProvider)
        ..invalidate(employeeDetailControllerProvider(employee.id));
      state = AsyncData(employee);
    });
  }
}
