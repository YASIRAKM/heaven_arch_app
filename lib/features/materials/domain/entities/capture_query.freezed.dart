// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CaptureQuery {
  int get page;
  int get pageSize;
  CaptureState? get state;
  CaptureMode? get mode;
  String? get projectId;

  /// Create a copy of CaptureQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CaptureQueryCopyWith<CaptureQuery> get copyWith =>
      _$CaptureQueryCopyWithImpl<CaptureQuery>(
        this as CaptureQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CaptureQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, page, pageSize, state, mode, projectId);

  @override
  String toString() {
    return 'CaptureQuery(page: $page, pageSize: $pageSize, state: $state, mode: $mode, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class $CaptureQueryCopyWith<$Res> {
  factory $CaptureQueryCopyWith(
    CaptureQuery value,
    $Res Function(CaptureQuery) _then,
  ) = _$CaptureQueryCopyWithImpl;
  @useResult
  $Res call({
    int page,
    int pageSize,
    CaptureState? state,
    CaptureMode? mode,
    String? projectId,
  });
}

/// @nodoc
class _$CaptureQueryCopyWithImpl<$Res> implements $CaptureQueryCopyWith<$Res> {
  _$CaptureQueryCopyWithImpl(this._self, this._then);

  final CaptureQuery _self;
  final $Res Function(CaptureQuery) _then;

  /// Create a copy of CaptureQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? state = freezed,
    Object? mode = freezed,
    Object? projectId = freezed,
  }) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _self.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        state: freezed == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as CaptureState?,
        mode: freezed == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as CaptureMode?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CaptureQuery].
extension CaptureQueryPatterns on CaptureQuery {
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
    TResult Function(_CaptureQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureQuery() when $default != null:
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
    TResult Function(_CaptureQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureQuery():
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
    TResult? Function(_CaptureQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureQuery() when $default != null:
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
      int page,
      int pageSize,
      CaptureState? state,
      CaptureMode? mode,
      String? projectId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureQuery() when $default != null:
        return $default(
          _that.page,
          _that.pageSize,
          _that.state,
          _that.mode,
          _that.projectId,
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
      int page,
      int pageSize,
      CaptureState? state,
      CaptureMode? mode,
      String? projectId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureQuery():
        return $default(
          _that.page,
          _that.pageSize,
          _that.state,
          _that.mode,
          _that.projectId,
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
      int page,
      int pageSize,
      CaptureState? state,
      CaptureMode? mode,
      String? projectId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureQuery() when $default != null:
        return $default(
          _that.page,
          _that.pageSize,
          _that.state,
          _that.mode,
          _that.projectId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CaptureQuery implements CaptureQuery {
  const _CaptureQuery({
    this.page = 1,
    this.pageSize = 25,
    this.state,
    this.mode,
    this.projectId,
  });

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  final CaptureState? state;
  @override
  final CaptureMode? mode;
  @override
  final String? projectId;

  /// Create a copy of CaptureQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CaptureQueryCopyWith<_CaptureQuery> get copyWith =>
      __$CaptureQueryCopyWithImpl<_CaptureQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CaptureQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, page, pageSize, state, mode, projectId);

  @override
  String toString() {
    return 'CaptureQuery(page: $page, pageSize: $pageSize, state: $state, mode: $mode, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class _$CaptureQueryCopyWith<$Res>
    implements $CaptureQueryCopyWith<$Res> {
  factory _$CaptureQueryCopyWith(
    _CaptureQuery value,
    $Res Function(_CaptureQuery) _then,
  ) = __$CaptureQueryCopyWithImpl;
  @override
  @useResult
  $Res call({
    int page,
    int pageSize,
    CaptureState? state,
    CaptureMode? mode,
    String? projectId,
  });
}

/// @nodoc
class __$CaptureQueryCopyWithImpl<$Res>
    implements _$CaptureQueryCopyWith<$Res> {
  __$CaptureQueryCopyWithImpl(this._self, this._then);

  final _CaptureQuery _self;
  final $Res Function(_CaptureQuery) _then;

  /// Create a copy of CaptureQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? state = freezed,
    Object? mode = freezed,
    Object? projectId = freezed,
  }) {
    return _then(
      _CaptureQuery(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _self.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        state: freezed == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as CaptureState?,
        mode: freezed == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as CaptureMode?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
