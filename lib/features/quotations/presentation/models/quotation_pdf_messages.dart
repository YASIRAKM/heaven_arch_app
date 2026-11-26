/// Snackbar text after a quotation PDF download. `FileSaver` returns null
/// both when the user cancels the save dialog and, on web, when the browser
/// takes the download without reporting a path, so web says "started".
String quotationPdfSavedMessage(
  Uri? saved, {
  required String fileName,
  required bool isWeb,
}) {
  if (saved != null) return '$fileName saved.';
  return isWeb
      ? '$fileName download started in your browser.'
      : 'Save cancelled. $fileName was not saved.';
}
