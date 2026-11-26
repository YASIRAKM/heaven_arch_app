// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_bulk_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceBulkRequest {
  List<AttendanceEntry> get records;
  bool get overwriteExisting;

  /// Create a copy of AttendanceBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceBulkRequestCopyWith<AttendanceBulkRequest> get copyWith =>
      _$AttendanceBulkRequestCopyWithImpl<AttendanceBulkRequest>(
        this as AttendanceBulkRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceBulkRequest &&
            const DeepCollectionEquality().equals(other.records, records) &&
            (identical(other.overwriteExisting, overwriteExisting) ||
                other.overwriteExisting == overwriteExisting));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(records),
    overwriteExisting,
  );

  @override
  String toString() {
    return 'AttendanceBulkRequest(records: $records, overwriteExisting: $overwriteExisting)';
  }
}

/// @nodoc
abstract mixin class $AttendanceBulkRequestCopyWith<$Res> {
  factory $AttendanceBulkRequestCopyWith(
    AttendanceBulkRequest value,
    $Res Function(AttendanceBulkRequest) _then,
  ) = _$AttendanceBulkRequestCopyWithImpl;
  @useResult
  $Res call({List<AttendanceEntry> records, bool overwriteExisting});
}

/// @nodoc
class _$AttendanceBulkRequestCopyWithImpl<$Res>
    implements $AttendanceBulkRequestCopyWith<$Res> {
  _$AttendanceBulkRequestCopyWithImpl(this._self, this._then);

  final AttendanceBulkRequest _self;
  final $Res Function(AttendanceBulkRequest) _then;

  /// Create a copy of AttendanceBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? records = null, Object? overwriteExisting = null}) {
    return _then(
      _self.copyWith(
        records: null == records
            ? _self.records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceEntry>,
        overwriteExisting: null == overwriteExisting
            ? _self.overwriteExisting
            : overwriteExisting // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceBulkRequest].
extension AttendanceBulkRequestPatterns on AttendanceBulkRequest {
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
    TResult Function(_AttendanceBulkRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkRequest() when $default != null:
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
    TResult Function(_AttendanceBulkRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkRequest():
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
    TResult? Function(_AttendanceBulkRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkRequest() when $default != null:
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
    TResult Function(List<AttendanceEntry> records, bool overwriteExisting)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkRequest() when $default != null:
        return $default(_that.records, _that.overwriteExisting);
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
    TResult Function(List<AttendanceEntry> records, bool overwriteExisting)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkRequest():
        return $default(_that.records, _that.overwriteExisting);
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
    TResult? Function(List<AttendanceEntry> records, bool overwriteExisting)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceBulkRequest() when $default != null:
        return $default(_that.records, _that.overwriteExisting);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceBulkRequest implements AttendanceBulkRequest {
  const _AttendanceBulkRequest({
    required final List<AttendanceEntry> records,
    this.overwriteExisting = false,
  }) : _records = records;

  final List<AttendanceEntry> _records;
  @override
  List<AttendanceEntry> get records {
    if (_records is EqualUnmodifiableListView) return _records;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_records);
  }

  @override
  @JsonKey()
  final bool overwriteExisting;

  /// Create a copy of AttendanceBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceBulkRequestCopyWith<_AttendanceBulkRequest> get copyWith =>
      __$AttendanceBulkRequestCopyWithImpl<_AttendanceBulkRequest>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceBulkRequest &&
            const DeepCollectionEquality().equals(other._records, _records) &&
            (identical(other.overwriteExisting, overwriteExisting) ||
                other.overwriteExisting == overwriteExisting));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_records),
    overwriteExisting,
  );

  @override
  String toString() {
    return 'AttendanceBulkRequest(records: $records, overwriteExisting: $overwriteExisting)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceBulkRequestCopyWith<$Res>
    implements $AttendanceBulkRequestCopyWith<$Res> {
  factory _$AttendanceBulkRequestCopyWith(
    _AttendanceBulkRequest value,
    $Res Function(_AttendanceBulkRequest) _then,
  ) = __$AttendanceBulkRequestCopyWithImpl;
  @override
  @useResult
  $Res call({List<AttendanceEntry> records, bool overwriteExisting});
}

/// @nodoc
class __$AttendanceBulkRequestCopyWithImpl<$Res>
    implements _$AttendanceBulkRequestCopyWith<$Res> {
  __$AttendanceBulkRequestCopyWithImpl(this._self, this._then);

  final _AttendanceBulkRequest _self;
  final $Res Function(_AttendanceBulkRequest) _then;

  /// Create a copy of AttendanceBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? records = null, Object? overwriteExisting = null}) {
    return _then(
      _AttendanceBulkRequest(
        records: null == records
            ? _self._records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceEntry>,
        overwriteExisting: null == overwriteExisting
            ? _self.overwriteExisting
            : overwriteExisting // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
