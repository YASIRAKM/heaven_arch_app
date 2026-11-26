import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/quotations/data/datasources/quotations_remote_data_source.dart';
import 'package:heavens_architecture/features/quotations/data/repositories/quotation_file_repository_impl.dart';
import 'package:heavens_architecture/features/quotations/data/repositories/quotations_repository_impl.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotation_file_repository.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/approve_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/create_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/download_quotation_pdf.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/get_project_quotations.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/get_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/get_quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/get_quotation_templates.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/reject_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/revise_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/search_quotation_projects.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/submit_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/update_quotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quotations_providers.g.dart';

// Composition root of the quotations feature: data source → repository →
// use cases. The only place that names the concrete data classes.

@riverpod
QuotationsRemoteDataSource quotationsRemoteDataSource(Ref ref) =>
    QuotationsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
QuotationsRepository quotationsRepository(Ref ref) =>
    QuotationsRepositoryImpl(ref.watch(quotationsRemoteDataSourceProvider));

@riverpod
GetProjectQuotations getProjectQuotations(Ref ref) =>
    GetProjectQuotations(ref.watch(quotationsRepositoryProvider));

@riverpod
GetQuotation getQuotation(Ref ref) =>
    GetQuotation(ref.watch(quotationsRepositoryProvider));

@riverpod
GetQuotationTemplates getQuotationTemplates(Ref ref) =>
    GetQuotationTemplates(ref.watch(quotationsRepositoryProvider));

@riverpod
SearchQuotationProjects searchQuotationProjects(Ref ref) =>
    SearchQuotationProjects(ref.watch(quotationsRepositoryProvider));

@riverpod
GetQuotationProject getQuotationProject(Ref ref) =>
    GetQuotationProject(ref.watch(quotationsRepositoryProvider));

@riverpod
CreateQuotation createQuotation(Ref ref) =>
    CreateQuotation(ref.watch(quotationsRepositoryProvider));

@riverpod
UpdateQuotation updateQuotation(Ref ref) =>
    UpdateQuotation(ref.watch(quotationsRepositoryProvider));

@riverpod
SubmitQuotation submitQuotation(Ref ref) =>
    SubmitQuotation(ref.watch(quotationsRepositoryProvider));

@riverpod
ApproveQuotation approveQuotation(Ref ref) =>
    ApproveQuotation(ref.watch(quotationsRepositoryProvider));

@riverpod
RejectQuotation rejectQuotation(Ref ref) =>
    RejectQuotation(ref.watch(quotationsRepositoryProvider));

@riverpod
ReviseQuotation reviseQuotation(Ref ref) =>
    ReviseQuotation(ref.watch(quotationsRepositoryProvider));

/// The quotation PDF saved on the device through the shared F14 downloader.
@riverpod
QuotationFileRepository quotationFileRepository(Ref ref) =>
    QuotationFileRepositoryImpl(ref.watch(fileDownloaderProvider));

@riverpod
DownloadQuotationPdf downloadQuotationPdf(Ref ref) =>
    DownloadQuotationPdf(ref.watch(quotationFileRepositoryProvider));
