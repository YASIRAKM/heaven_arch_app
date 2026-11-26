import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

final class AttachMaterialBillFilesParams {
  const AttachMaterialBillFilesParams({
    required this.billId,
    required this.files,
  });

  final String billId;
  final List<CaptureFile> files;
}

/// Attaches bill photos or PDFs to a bill.
final class AttachMaterialBillFiles
    implements UseCase<MaterialBill, AttachMaterialBillFilesParams> {
  const AttachMaterialBillFiles(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(AttachMaterialBillFilesParams params) =>
      repository.addAttachments(params.billId, params.files);
}
