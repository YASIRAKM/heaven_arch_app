import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/materials/data/datasources/capture_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/data/datasources/material_bill_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/data/datasources/material_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/data/repositories/capture_repository_impl.dart';
import 'package:heavens_architecture/features/materials/data/repositories/material_bill_repository_impl.dart';
import 'package:heavens_architecture/features/materials/data/repositories/material_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_lookup_repository.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/attach_material_bill_files.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/capture_images.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/capture_pdfs.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/capture_voice.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/confirm_capture.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/create_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_capture.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_captures.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_material_bills.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_project_options.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_vendor_options.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/post_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/record_material_return.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/reject_capture.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/reprocess_capture.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/review_capture.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/review_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/update_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/void_material_bill.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'materials_providers.g.dart';

// Composition root for the material bill and capture logic. It sits in
// `di/` rather than `presentation/` because the bills feature also uses
// these use cases (see docs/features/materials/02-logic.md, "Shared logic").

@riverpod
MaterialBillRemoteDataSource materialBillRemoteDataSource(Ref ref) =>
    MaterialBillRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
CaptureRemoteDataSource captureRemoteDataSource(Ref ref) =>
    CaptureRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
MaterialLookupRemoteDataSource materialLookupRemoteDataSource(Ref ref) =>
    MaterialLookupRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
MaterialBillRepository materialBillRepository(Ref ref) =>
    MaterialBillRepositoryImpl(ref.watch(materialBillRemoteDataSourceProvider));

@riverpod
CaptureRepository captureRepository(Ref ref) =>
    CaptureRepositoryImpl(ref.watch(captureRemoteDataSourceProvider));

@riverpod
MaterialLookupRepository materialLookupRepository(Ref ref) =>
    MaterialLookupRepositoryImpl(
      ref.watch(materialLookupRemoteDataSourceProvider),
    );

@riverpod
GetMaterialBills getMaterialBills(Ref ref) =>
    GetMaterialBills(ref.watch(materialBillRepositoryProvider));

@riverpod
GetMaterialBill getMaterialBill(Ref ref) =>
    GetMaterialBill(ref.watch(materialBillRepositoryProvider));

@riverpod
CreateMaterialBill createMaterialBill(Ref ref) =>
    CreateMaterialBill(ref.watch(materialBillRepositoryProvider));

@riverpod
UpdateMaterialBill updateMaterialBill(Ref ref) =>
    UpdateMaterialBill(ref.watch(materialBillRepositoryProvider));

@riverpod
ReviewMaterialBill reviewMaterialBill(Ref ref) =>
    ReviewMaterialBill(ref.watch(materialBillRepositoryProvider));

@riverpod
PostMaterialBill postMaterialBill(Ref ref) =>
    PostMaterialBill(ref.watch(materialBillRepositoryProvider));

@riverpod
VoidMaterialBill voidMaterialBill(Ref ref) =>
    VoidMaterialBill(ref.watch(materialBillRepositoryProvider));

@riverpod
RecordMaterialReturn recordMaterialReturn(Ref ref) =>
    RecordMaterialReturn(ref.watch(materialBillRepositoryProvider));

@riverpod
AttachMaterialBillFiles attachMaterialBillFiles(Ref ref) =>
    AttachMaterialBillFiles(ref.watch(materialBillRepositoryProvider));

@riverpod
GetCaptures getCaptures(Ref ref) =>
    GetCaptures(ref.watch(captureRepositoryProvider));

@riverpod
GetCapture getCapture(Ref ref) =>
    GetCapture(ref.watch(captureRepositoryProvider));

@riverpod
CaptureImages captureImages(Ref ref) =>
    CaptureImages(ref.watch(captureRepositoryProvider));

@riverpod
CapturePdfs capturePdfs(Ref ref) =>
    CapturePdfs(ref.watch(captureRepositoryProvider));

@riverpod
CaptureVoice captureVoice(Ref ref) =>
    CaptureVoice(ref.watch(captureRepositoryProvider));

@riverpod
ReviewCapture reviewCapture(Ref ref) =>
    ReviewCapture(ref.watch(captureRepositoryProvider));

@riverpod
ConfirmCapture confirmCapture(Ref ref) =>
    ConfirmCapture(ref.watch(captureRepositoryProvider));

@riverpod
RejectCapture rejectCapture(Ref ref) =>
    RejectCapture(ref.watch(captureRepositoryProvider));

@riverpod
ReprocessCapture reprocessCapture(Ref ref) =>
    ReprocessCapture(ref.watch(captureRepositoryProvider));

@riverpod
GetVendorOptions getVendorOptions(Ref ref) =>
    GetVendorOptions(ref.watch(materialLookupRepositoryProvider));

@riverpod
GetProjectOptions getProjectOptions(Ref ref) =>
    GetProjectOptions(ref.watch(materialLookupRepositoryProvider));
