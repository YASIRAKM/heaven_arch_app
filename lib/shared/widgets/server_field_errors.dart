import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Holds server field errors for a form, keyed by API field name.
///
/// A forced error also fails `Form.validate()`, so each one has to clear when
/// the user edits that field, or the form could never be submitted again.
mixin ServerFieldErrors<T extends StatefulWidget> on State<T> {
  Map<String, String> _errors = const {};

  String? fieldError(String field) => _errors[field];

  void initFieldErrors(Map<String, String> errors) => _errors = Map.of(errors);

  /// Call from `didUpdateWidget`. Refreshing when a submit ends lets the same
  /// error reappear after the user edited it away and tried again.
  void syncFieldErrors({
    required Map<String, String> previous,
    required Map<String, String> current,
    required bool submitFinished,
  }) {
    if (submitFinished || !mapEquals(previous, current)) {
      _errors = Map.of(current);
    }
  }

  void clearFieldError(String field) {
    if (!_errors.containsKey(field)) return;
    setState(() => _errors = Map.of(_errors)..remove(field));
  }
}
