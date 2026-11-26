/// Fixed copy shared by the reports screens. The header text is the React
/// module's (`modules.ts` `reports`); the callout and export note state the
/// API's rules (`endpoints.md` §5, `ExportLimits`) instead of the prototype's
/// demo disclaimer.
abstract final class ReportsCopy {
  static const eyebrow = 'Money';
  static const title = 'Reports & exports';
  static const subtitle =
      'Read-only reporting catalogue with clear period and source context.';

  static const readOnlyCallout =
      'Reports are read-only. They never approve, post, pay, settle or '
      'reopen. Each preview states its period, time zone, filters and what it '
      'includes or excludes.';

  static const exportNote =
      'Exports do not change any record. The file is kept for 24 hours.';

  static const linkNote =
      'Download links expire 30 minutes after they are issued. Use "Get link" '
      'in Export history for a fresh one.';

  static const previewEyebrow = 'Report preview · read only';
}
