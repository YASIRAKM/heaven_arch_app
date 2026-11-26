// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_record_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceRecordSet {
  List<AttendanceRecord> get records;
  int get totalCount;

  /// Create a copy of AttendanceRecordSet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceRecordSetCopyWith<AttendanceRecordSet> get copyWith =>
      _$AttendanceRecordSetCopyWithImpl<AttendanceRecordSet>(
        this as AttendanceRecordSet,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceRecordSet &&
            const DeepCollectionEquality().equals(other.records, records) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(records),
    totalCount,
  );

  @override
  String toString() {
    return 'AttendanceRecordSet(records: $records, totalCount: $totalCount)';
  }
}

/// @nodoc
abstract mixin class $AttendanceRecordSetCopyWith<$Res> {
  factory $AttendanceRecordSetCopyWith(
    AttendanceRecordSet value,
    $Res Function(AttendanceRecordSet) _then,
  ) = _$AttendanceRecordSetCopyWithImpl;
  @useResult
  $Res call({List<AttendanceRecord> records, int totalCount});
}

/// @nodoc
class _$AttendanceRecordSetCopyWithImpl<$Res>
    implements $AttendanceRecordSetCopyWith<$Res> {
  _$AttendanceRecordSetCopyWithImpl(this._self, this._then);

  final AttendanceRecordSet _self;
  final $Res Function(AttendanceRecordSet) _then;

  /// Create a copy of AttendanceRecordSet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? records = null, Object? totalCount = null}) {
    return _then(
      _self.copyWith(
        records: null == records
            ? _self.records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecord>,
        totalCount: null == totalCount
            ? _self.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceRecordSet].
extension AttendanceRecordSetPatterns on AttendanceRecordSet {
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
    TResult Function(_AttendanceRecordSet value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecordSet() when $default != null:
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
    TResult Function(_AttendanceRecordSet value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecordSet():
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
    TResult? Function(_AttendanceRecordSet value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecordSet() when $default != null:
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
    TResult Function(List<AttendanceRecord> records, int totalCount)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecordSet() when $default != null:
        return $default(_that.records, _that.totalCount);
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
    TResult Function(List<AttendanceRecord> records, int totalCount) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecordSet():
        return $default(_that.records, _that.totalCount);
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
    TResult? Function(List<AttendanceRecord> records, int totalCount)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecordSet() when $default != null:
        return $default(_that.records, _that.totalCount);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceRecordSet extends AttendanceRecordSet {
  const _AttendanceRecordSet({
    required final List<AttendanceRecord> records,
    required this.totalCount,
  }) : _records = records,
       super._();

  final List<AttendanceRecord> _records;
  @override
  List<AttendanceRecord> get records {
    if (_records is EqualUnmodifiableListView) return _records;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_records);
  }

  @override
  final int totalCount;

  /// Create a copy of AttendanceRecordSet
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceRecordSetCopyWith<_AttendanceRecordSet> get copyWith =>
      __$AttendanceRecordSetCopyWithImpl<_AttendanceRecordSet>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceRecordSet &&
            const DeepCollectionEquality().equals(other._records, _records) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_records),
    totalCount,
  );

  @override
  String toString() {
    return 'AttendanceRecordSet(records: $records, totalCount: $totalCount)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceRecordSetCopyWith<$Res>
    implements $AttendanceRecordSetCopyWith<$Res> {
  factory _$AttendanceRecordSetCopyWith(
    _AttendanceRecordSet value,
    $Res Function(_AttendanceRecordSet) _then,
  ) = __$AttendanceRecordSetCopyWithImpl;
  @override
  @useResult
  $Res call({List<AttendanceRecord> records, int totalCount});
}

/// @nodoc
class __$AttendanceRecordSetCopyWithImpl<$Res>
    implements _$AttendanceRecordSetCopyWith<$Res> {
  __$AttendanceRecordSetCopyWithImpl(this._self, this._then);

  final _AttendanceRecordSet _self;
  final $Res Function(_AttendanceRecordSet) _then;

  /// Create a copy of AttendanceRecordSet
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? records = null, Object? totalCount = null}) {
    return _then(
      _AttendanceRecordSet(
        records: null == records
            ? _self._records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecord>,
        totalCount: null == totalCount
            ? _self.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
