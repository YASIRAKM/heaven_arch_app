import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';

/// A project as the settlement module lists it (from API `ProjectDto`).
@immutable
final class SettlementProjectViewData {
  const SettlementProjectViewData({
    required this.id,
    required this.name,
    required this.clientName,
    required this.status,
    this.place,
  });

  final String id;
  final String name;
  final String clientName;
  final SettlementProjectStatusView status;
  final String? place;

  bool get isClosed => status == SettlementProjectStatusView.closed;
}
