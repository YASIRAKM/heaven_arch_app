import 'dart:convert';

import 'package:heavens_architecture/core/error/exceptions.dart';

/// Builds a [ServerException] from an error response body shaped as
/// `{ error: { code, message, fields, traceId } }`.
///
/// Never throws: an unexpected body still yields a usable exception.
ServerException parseServerError({
  int? statusCode,
  Object? body,
  String? statusMessage,
}) {
  final decoded = _decode(body);
  final error = decoded is Map ? decoded['error'] : null;
  if (error is Map) {
    return ServerException(
      _nonEmptyString(error['message']) ??
          _nonEmptyString(statusMessage) ??
          _fallbackMessage,
      statusCode: statusCode,
      code: _nonEmptyString(error['code']),
      fields: _parseFields(error['fields']),
      traceId: _nonEmptyString(error['traceId']),
    );
  }
  final legacy = decoded is Map
      ? _nonEmptyString(decoded['message']) ?? _nonEmptyString(decoded['error'])
      : null;
  return ServerException(
    legacy ?? _nonEmptyString(statusMessage) ?? _fallbackMessage,
    statusCode: statusCode,
  );
}

const _fallbackMessage = 'Server error';

Object? _decode(Object? body) {
  if (body is! String) return body;
  try {
    return jsonDecode(body);
  } on FormatException {
    return null;
  }
}

String? _nonEmptyString(Object? value) =>
    value is String && value.trim().isNotEmpty ? value : null;

Map<String, List<String>> _parseFields(Object? raw) {
  if (raw is! Map) return const {};
  final result = <String, List<String>>{};
  for (final MapEntry(:key, :value) in raw.entries) {
    final messages = switch (value) {
      final List<Object?> list => list.whereType<String>().toList(),
      final String single => [single],
      _ => const <String>[],
    };
    if (key is String && messages.isNotEmpty) result[key] = messages;
  }
  return Map.unmodifiable(result);
}
