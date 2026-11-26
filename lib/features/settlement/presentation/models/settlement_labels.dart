import 'package:heavens_architecture/features/settlement/presentation/models/settlement_direction_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_filter.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_status_view.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

// Display text and tone for the settlement enums. Every `switch` is
// exhaustive, so a new value is a compile error here until it is handled.

extension SettlementStatusViewLabel on SettlementStatusView {
  String get label => switch (this) {
    SettlementStatusView.draft => 'Draft',
    SettlementStatusView.finalized => 'Finalized',
    SettlementStatusView.superseded => 'Superseded',
    SettlementStatusView.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    SettlementStatusView.draft => StatusTone.warning,
    SettlementStatusView.finalized => StatusTone.success,
    SettlementStatusView.superseded => StatusTone.neutral,
    SettlementStatusView.unknown => StatusTone.neutral,
  };
}

extension SettlementDirectionViewLabel on SettlementDirectionView {
  /// How the net amount reads beside its figure.
  String get label => switch (this) {
    SettlementDirectionView.receivable => 'Receivable from client',
    SettlementDirectionView.payable => 'Payable to client',
    SettlementDirectionView.settled => 'Settled',
    SettlementDirectionView.unknown => 'Unknown direction',
  };
}

extension SettlementProjectStatusViewLabel on SettlementProjectStatusView {
  String get label => switch (this) {
    SettlementProjectStatusView.planned => 'Planned',
    SettlementProjectStatusView.active => 'Active',
    SettlementProjectStatusView.onHold => 'On hold',
    SettlementProjectStatusView.closed => 'Closed',
    SettlementProjectStatusView.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    SettlementProjectStatusView.planned => StatusTone.info,
    SettlementProjectStatusView.active => StatusTone.success,
    SettlementProjectStatusView.onHold => StatusTone.warning,
    SettlementProjectStatusView.closed => StatusTone.neutral,
    SettlementProjectStatusView.unknown => StatusTone.neutral,
  };
}

extension SettlementProjectFilterLabel on SettlementProjectFilter {
  String get label => switch (this) {
    SettlementProjectFilter.all => 'All projects',
    SettlementProjectFilter.planned => 'Planned',
    SettlementProjectFilter.active => 'Active',
    SettlementProjectFilter.onHold => 'On hold',
    SettlementProjectFilter.closed => 'Closed',
  };
}
