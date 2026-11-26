// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_bulk_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceBulkResult {
  int get created;
  int get updated;
  int get skipped;
  List<AttendanceRecord> get records;

  /// Create a copy of AttendanceBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceBulkResultCopyWith<AttendanceBulkResult> get copyWith =>
      _$AttendanceBulkResultCopyWithImpl<AttendanceBulkResult>(
        this as AttendanceBulkResult,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceBulkResult &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other.records, records));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    created,
    updated,
    skipped,
    const DeepCollectionEquality().hash(records),
  );

  @override
  String toString() {
    return 'AttendanceBulkResult(created: $created, updated: $updated, skipped: $skipped, records: $records)';
  }
}

/// @nodoc
abstract mixin class $AttendanceBulkResultCopyWith<$Res> {
  factory $AttendanceBulkResultCopyWith(
    AttendanceBulkResult value,
    $Res Function(AttendanceBulkResult) _then,
  ) = _$AttendanceBulkResultCopyWithImpl;
  @useResult
  $Res call({
    int created,
    int updated,
    int skipped,
    List<AttendanceRecord> records,
  });
}

/// @nodoc
class _$AttendanceBulkResultCopyWithImpl<$Res>
    implements $AttendanceBulkResultCopyWith<$Res> {
  _$AttendanceBulkResultCopyWithImpl(this._self, this._then);

  final AttendanceBulkResult _self;
  final $Res Function(AttendanceBulkResult) _then;

  /// Create a copy of AttendanceBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? created = null,
    Object? updated = null,
    Object? skipped = null,
    Object? records = null,
  }) {
    return _then(
      _self.copyWith(
        created: null == created
            ? _self.created
            : created // ignore: cast_nullable_to_non_nullable
                  as int,
        updated: null == updated
            ? _self.updated
            : updated // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _self.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        records: null == records
            ? _self.records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecord>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceBulkResult].
extension AttendanceBulkResultPatterns on AttendanceBulkResult {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AttendanceBulkResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkResult() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AttendanceBulkResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkResult():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AttendanceBulkResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkResult() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      int created,
      int updated,
      int skipped,
      List<AttendanceRecord> records,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkResult() when $default != null:
        return $default(
          _that.created,
          _that.updated,
          _that.skipped,
          _that.records,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      int created,
      int updated,
      int skipped,
      List<AttendanceRecord> records,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkResult():
        return $default(
          _that.created,
          _that.updated,
          _that.skipped,
          _that.records,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      int created,
      int updated,
      int skipped,
      List<AttendanceRecord> records,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkResult() when $default != null:
        return $default(
          _that.created,
          _that.updated,
          _that.skipped,
          _that.records,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceBulkResult implements AttendanceBulkResult {
  const _AttendanceBulkResult({
    required this.created,
    required this.updated,
    required this.skipped,
    required final List<AttendanceRecord> records,
  }) : _records = records;

  @override
  final int created;
  @override
  final int updated;
  @override
  final int skipped;
  final List<AttendanceRecord> _records;
  @override
  List<AttendanceRecord> get records {
    if (_records is EqualUnmodifiableListView) return _records;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_records);
  }

  /// Create a copy of AttendanceBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceBulkResultCopyWith<_AttendanceBulkResult> get copyWith =>
      __$AttendanceBulkResultCopyWithImpl<_AttendanceBulkResult>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceBulkResult &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other._records, _records));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    created,
    updated,
    skipped,
    const DeepCollectionEquality().hash(_records),
  );

  @override
  String toString() {
    return 'AttendanceBulkResult(created: $created, updated: $updated, skipped: $skipped, records: $records)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceBulkResultCopyWith<$Res>
    implements $AttendanceBulkResultCopyWith<$Res> {
  factory _$AttendanceBulkResultCopyWith(
    _AttendanceBulkResult value,
    $Res Function(_AttendanceBulkResult) _then,
  ) = __$AttendanceBulkResultCopyWithImpl;
  @override
  @useResult
  $Res call({
    int created,
    int updated,
    int skipped,
    List<AttendanceRecord> records,
  });
}

/// @nodoc
class __$AttendanceBulkResultCopyWithImpl<$Res>
    implements _$AttendanceBulkResultCopyWith<$Res> {
  __$AttendanceBulkResultCopyWithImpl(this._self, this._then);

  final _AttendanceBulkResult _self;
  final $Res Function(_AttendanceBulkResult) _then;

  /// Create a copy of AttendanceBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? created = null,
    Object? updated = null,
    Object? skipped = null,
    Object? records = null,
  }) {
    return _then(
      _AttendanceBulkResult(
        created: null == created
            ? _self.created
            : created // ignore: cast_nullable_to_non_nullable
                  as int,
        updated: null == updated
            ? _self.updated
            : updated // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _self.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        records: null == records
            ? _self._records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecord>,
      ),
    );
  }
}
