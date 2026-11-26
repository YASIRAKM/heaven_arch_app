import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';

/// The values of a record form. Stored by field key, but read and written
/// through the field's spec, so each value keeps its type:
/// `values.get(amountSpec)` is a `Decimal?`.
@immutable
final class RecordFormValues {
  const RecordFormValues._(this._values);

  const RecordFormValues.empty() : _values = const {};

  final Map<String, Object?> _values;

  V? get<V>(RecordFieldSpec<V> spec) => _values[spec.key] as V?;

  /// A copy with [value] for [spec]. A null value removes it.
  RecordFormValues set<V>(RecordFieldSpec<V> spec, V? value) {
    final next = Map<String, Object?>.of(_values);
    if (value == null) {
      next.remove(spec.key);
    } else {
      next[spec.key] = value;
    }
    return RecordFormValues._(Map.unmodifiable(next));
  }

  bool has(RecordFieldSpec<Object?> spec) => _values[spec.key] != null;

  @override
  bool operator ==(Object other) =>
      other is RecordFormValues && mapEquals(other._values, _values);

  @override
  int get hashCode => Object.hashAllUnordered(
    _values.entries.map((e) => Object.hash(e.key, e.value)),
  );

  @override
  String toString() => 'RecordFormValues($_values)';
}

/// What a record form hands to its page on submit: the typed values and the
/// key for this intent's `Idempotency-Key` header.
@immutable
final class RecordFormSubmission {
  const RecordFormSubmission({
    required this.values,
    required this.idempotencyKey,
  });

  final RecordFormValues values;
  final IdempotencyKey idempotencyKey;
}
