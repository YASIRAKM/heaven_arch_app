// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_list_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceListQuery {
  DateTime? get from;
  DateTime? get to;
  String? get employeeId;
  String? get projectId;
  AttendanceStatus? get status;
  int get page;
  int get pageSize;

  /// Create a copy of AttendanceListQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceListQueryCopyWith<AttendanceListQuery> get copyWith =>
      _$AttendanceListQueryCopyWithImpl<AttendanceListQuery>(
        this as AttendanceListQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceListQuery &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    employeeId,
    projectId,
    status,
    page,
    pageSize,
  );

  @override
  String toString() {
    return 'AttendanceListQuery(from: $from, to: $to, employeeId: $employeeId, projectId: $projectId, status: $status, page: $page, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class $AttendanceListQueryCopyWith<$Res> {
  factory $AttendanceListQueryCopyWith(
    AttendanceListQuery value,
    $Res Function(AttendanceListQuery) _then,
  ) = _$AttendanceListQueryCopyWithImpl;
  @useResult
  $Res call({
    DateTime? from,
    DateTime? to,
    String? employeeId,
    String? projectId,
    AttendanceStatus? status,
    int page,
    int pageSize,
  });
}

/// @nodoc
class _$AttendanceListQueryCopyWithImpl<$Res>
    implements $AttendanceListQueryCopyWith<$Res> {
  _$AttendanceListQueryCopyWithImpl(this._self, this._then);

  final AttendanceListQuery _self;
  final $Res Function(AttendanceListQuery) _then;

  /// Create a copy of AttendanceListQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = freezed,
    Object? to = freezed,
    Object? employeeId = freezed,
    Object? projectId = freezed,
    Object? status = freezed,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _self.copyWith(
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus?,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _self.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceListQuery].
extension AttendanceListQueryPatterns on AttendanceListQuery {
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
    TResult Function(_AttendanceListQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceListQuery() when $default != null:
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
    TResult Function(_AttendanceListQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceListQuery():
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
    TResult? Function(_AttendanceListQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceListQuery() when $default != null:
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
      DateTime? from,
      DateTime? to,
      String? employeeId,
      String? projectId,
      AttendanceStatus? status,
      int page,
      int pageSize,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceListQuery() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.employeeId,
          _that.projectId,
          _that.status,
          _that.page,
          _that.pageSize,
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
      DateTime? from,
      DateTime? to,
      String? employeeId,
      String? projectId,
      AttendanceStatus? status,
      int page,
      int pageSize,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceListQuery():
        return $default(
          _that.from,
          _that.to,
          _that.employeeId,
          _that.projectId,
          _that.status,
          _that.page,
          _that.pageSize,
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
      DateTime? from,
      DateTime? to,
      String? employeeId,
      String? projectId,
      AttendanceStatus? status,
      int page,
      int pageSize,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceListQuery() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.employeeId,
          _that.projectId,
          _that.status,
          _that.page,
          _that.pageSize,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceListQuery implements AttendanceListQuery {
  const _AttendanceListQuery({
    this.from,
    this.to,
    this.employeeId,
    this.projectId,
    this.status,
    this.page = 1,
    this.pageSize = PageRequest.defaultPageSize,
  });

  @override
  final DateTime? from;
  @override
  final DateTime? to;
  @override
  final String? employeeId;
  @override
  final String? projectId;
  @override
  final AttendanceStatus? status;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;

  /// Create a copy of AttendanceListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceListQueryCopyWith<_AttendanceListQuery> get copyWith =>
      __$AttendanceListQueryCopyWithImpl<_AttendanceListQuery>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceListQuery &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    employeeId,
    projectId,
    status,
    page,
    pageSize,
  );

  @override
  String toString() {
    return 'AttendanceListQuery(from: $from, to: $to, employeeId: $employeeId, projectId: $projectId, status: $status, page: $page, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceListQueryCopyWith<$Res>
    implements $AttendanceListQueryCopyWith<$Res> {
  factory _$AttendanceListQueryCopyWith(
    _AttendanceListQuery value,
    $Res Function(_AttendanceListQuery) _then,
  ) = __$AttendanceListQueryCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime? from,
    DateTime? to,
    String? employeeId,
    String? projectId,
    AttendanceStatus? status,
    int page,
    int pageSize,
  });
}

/// @nodoc
class __$AttendanceListQueryCopyWithImpl<$Res>
    implements _$AttendanceListQueryCopyWith<$Res> {
  __$AttendanceListQueryCopyWithImpl(this._self, this._then);

  final _AttendanceListQuery _self;
  final $Res Function(_AttendanceListQuery) _then;

  /// Create a copy of AttendanceListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? from = freezed,
    Object? to = freezed,
    Object? employeeId = freezed,
    Object? projectId = freezed,
    Object? status = freezed,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _AttendanceListQuery(
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus?,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _self.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
