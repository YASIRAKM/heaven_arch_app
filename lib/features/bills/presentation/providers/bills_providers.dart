import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/attach_material_bill_files.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_material_bills.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/post_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/record_material_return.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/review_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/void_material_bill.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bills_providers.g.dart';

// Bills review runs the materials feature's bill use cases (the same
// `/material-bills` API). architecture.md allows another feature's domain
// only, so this feature depends on the `MaterialBillRepository` interface
// and the composition root binds it to the materials implementation
// (`lib/app/di/feature_bindings.dart`) (F15).

/// The material bill repository as Bills sees it. Bound in
/// `featureBindings`; tests override it with a fake.
@riverpod
MaterialBillRepository billsMaterialBillRepository(Ref ref) =>
    throw UnimplementedError(
      'billsMaterialBillRepositoryProvider is bound in featureBindings',
    );

@riverpod
GetMaterialBills getMaterialBills(Ref ref) =>
    GetMaterialBills(ref.watch(billsMaterialBillRepositoryProvider));

@riverpod
GetMaterialBill getMaterialBill(Ref ref) =>
    GetMaterialBill(ref.watch(billsMaterialBillRepositoryProvider));

@riverpod
ReviewMaterialBill reviewMaterialBill(Ref ref) =>
    ReviewMaterialBill(ref.watch(billsMaterialBillRepositoryProvider));

@riverpod
VoidMaterialBill voidMaterialBill(Ref ref) =>
    VoidMaterialBill(ref.watch(billsMaterialBillRepositoryProvider));

@riverpod
PostMaterialBill postMaterialBill(Ref ref) =>
    PostMaterialBill(ref.watch(billsMaterialBillRepositoryProvider));

@riverpod
RecordMaterialReturn recordMaterialReturn(Ref ref) =>
    RecordMaterialReturn(ref.watch(billsMaterialBillRepositoryProvider));

@riverpod
AttachMaterialBillFiles attachMaterialBillFiles(Ref ref) =>
    AttachMaterialBillFiles(ref.watch(billsMaterialBillRepositoryProvider));
