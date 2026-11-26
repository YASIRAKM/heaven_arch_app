import 'package:heavens_architecture/features/people/presentation/providers/employee_counts_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_list_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'archive_employee_controller.g.dart';

/// Deactivates and archives an employee. Data `true` means the server
/// confirmed; the page then leaves the (now archived) record.
@riverpod
class ArchiveEmployeeController extends _$ArchiveEmployeeController {
  @override
  FutureOr<bool> build() => false;

  void reset() => state = const AsyncData(false);

  Future<void> archive(String employeeId) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(archiveEmployeeProvider).call(employeeId);
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      _,
    ) {
      ref
        ..invalidate(employeeListControllerProvider)
        ..invalidate(employeeCountsControllerProvider);
      state = const AsyncData(true);
    });
  }
}
