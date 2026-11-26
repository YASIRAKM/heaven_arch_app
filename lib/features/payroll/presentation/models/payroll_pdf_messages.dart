/// Snackbar text after a run PDF download. `FileSaver` returns null both
/// when the user cancels the save dialog and, on web, when the browser
/// takes the download without reporting a path, so web says "started".
String payrollPdfSavedMessage(Uri? saved, {required bool isWeb}) {
  if (saved != null) return 'Payroll PDF saved.';
  return isWeb
      ? 'Payroll PDF download started in your browser.'
      : 'Save cancelled. The payroll PDF was not saved.';
}
