import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_view_tabs.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/module_tab_bar.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Quick entry opened (from a shared link) by a role that cannot record
/// attendance: explains why and offers the register instead.
class AttendanceQuickEntryUnavailableView extends StatelessWidget {
  const AttendanceQuickEntryUnavailableView({
    required this.onViewChanged,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final ValueChanged<AttendanceView> onViewChanged;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final back = returnContext;
    final returnTap = onReturn;
    return ModulePageFrame(
      header: [
        const PageHeader(eyebrow: 'Operations', title: 'Attendance'),
        ModuleTabBar(
          options: attendanceViewOptions(
            // Quick entry is not one of this role's tabs.
            selected: AttendanceView.entry,
            onChanged: onViewChanged,
            canRecord: false,
          ),
          semanticLabel: 'Attendance views',
        ),
        if (back != null && returnTap != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ReturnLink(returnContext: back, onPressed: returnTap),
          ),
      ],
      body: EmptyState(
        icon: LucideIcons.lock,
        title: 'Quick entry is not available',
        message: AttendancePermissions.recordDeniedReason,
        action: OutlinedButton(
          onPressed: () => onViewChanged(AttendanceView.day),
          child: const Text('Open the daily register'),
        ),
      ),
    );
  }
}
