import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Where a cross-module handoff came from, carried in the URL as
/// `returnTo` and `returnLabel` so it survives a web refresh and a deep link.
///
/// React passes the whole record in history state; here the target page gets
/// ids in its path or query and re-fetches (`flutter-quality.md`).
@immutable
final class ReturnContext {
  const ReturnContext({required this.path, required this.label});

  /// An in-app location such as `/money/bills?status=Draft`.
  final String path;

  /// The calling screen's name, read as "Back to {label}".
  final String label;

  /// Reads the return context from [uri], or null when it is missing or the
  /// path is not an in-app location. Rejecting `//host` and schemes stops a
  /// crafted link from sending the user to another site.
  static ReturnContext? fromUri(Uri uri) {
    final path = uri.queryParameters[RouteQuery.returnTo];
    if (path == null || !isInAppPath(path)) return null;
    final label = uri.queryParameters[RouteQuery.returnLabel]?.trim();
    return ReturnContext(
      path: path,
      label: label == null || label.isEmpty ? 'previous view' : label,
    );
  }

  /// True for a path that starts with one `/` and has no scheme or host.
  static bool isInAppPath(String path) {
    if (!path.startsWith('/') || path.startsWith('//')) return false;
    if (path.contains(r'\')) return false;
    final parsed = Uri.tryParse(path);
    return parsed != null && !parsed.hasScheme && !parsed.hasAuthority;
  }

  Map<String, String> toQueryParameters() => {
    RouteQuery.returnTo: path,
    RouteQuery.returnLabel: label,
  };

  @override
  bool operator ==(Object other) =>
      other is ReturnContext && other.path == path && other.label == label;

  @override
  int get hashCode => Object.hash(path, label);
}

/// Builds a handoff location: [path] (from `AppRoutes`, with ids filled in)
/// plus any context [query] the target needs and the way back.
String handoffLocation(
  String path, {
  Map<String, String> query = const {},
  ReturnContext? returnTo,
}) {
  final parameters = {...query, ...?returnTo?.toQueryParameters()};
  return Uri(
    path: path,
    queryParameters: parameters.isEmpty ? null : parameters,
  ).toString();
}

/// "Back to {label}", shown on a screen reached through a handoff.
class ReturnLink extends StatelessWidget {
  const ReturnLink({
    required this.returnContext,
    required this.onPressed,
    super.key,
  });

  final ReturnContext returnContext;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton.icon(
        onPressed: onPressed,
        icon: const Icon(LucideIcons.arrowLeft, size: 15),
        label: Text('Back to ${returnContext.label}'),
      ),
    );
  }
}
