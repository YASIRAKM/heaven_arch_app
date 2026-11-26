import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/update_material_bill.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bill_form_controller.g.dart';

/// Creates a draft bill, or saves an edit of a draft or reviewed bill.
/// Neither endpoint is idempotent, so a failure is never retried
/// automatically; the form keeps the input and the user submits again.
@riverpod
class BillFormController extends _$BillFormController {
  @override
  MutationState<MaterialBill> build() => const MutationState.idle();

  Future<void> submit(MaterialBillInput input, {String? billId}) async {
    if (state.isRunning) return;
    state = state.running();
    final result = billId == null
        ? await ref.read(createMaterialBillProvider).call(input)
        : await ref
              .read(updateMaterialBillProvider)
              .call(UpdateMaterialBillParams(billId: billId, input: input));
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => MutationState(failure: failure),
      (bill) => MutationState(result: bill),
    );
    if (result.isRight()) {
      ref.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();
    }
  }

  void reset() => state = const MutationState.idle();
}
