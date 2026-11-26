import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';

/// Reads the business's audit trail (`GET /audit`, Owner and Administrator
/// only on the server). The trail is append-only, so there is no writer.
// ignore: one_member_abstracts, the API has a single audit read.
abstract interface class AuditRepository {
  /// Newest first, as the server orders it.
  FutureEither<Paged<AuditEvent>> getAuditEvents(AuditQuery query);
}
