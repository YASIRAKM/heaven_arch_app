// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_list_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmployeeListQuery {
  String? get search;
  bool? get isActive;
  int get page;
  int get pageSize;

  /// Create a copy of EmployeeListQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmployeeListQueryCopyWith<EmployeeListQuery> get copyWith =>
      _$EmployeeListQueryCopyWithImpl<EmployeeListQuery>(
        this as EmployeeListQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmployeeListQuery &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, search, isActive, page, pageSize);

  @override
  String toString() {
    return 'EmployeeListQuery(search: $search, isActive: $isActive, page: $page, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class $EmployeeListQueryCopyWith<$Res> {
  factory $EmployeeListQueryCopyWith(
    EmployeeListQuery value,
    $Res Function(EmployeeListQuery) _then,
  ) = _$EmployeeListQueryCopyWithImpl;
  @useResult
  $Res call({String? search, bool? isActive, int page, int pageSize});
}

/// @nodoc
class _$EmployeeListQueryCopyWithImpl<$Res>
    implements $EmployeeListQueryCopyWith<$Res> {
  _$EmployeeListQueryCopyWithImpl(this._self, this._then);

  final EmployeeListQuery _self;
  final $Res Function(EmployeeListQuery) _then;

  /// Create a copy of EmployeeListQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? search = freezed,
    Object? isActive = freezed,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _self.copyWith(
        search: freezed == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: freezed == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool?,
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

/// Adds pattern-matching-related methods to [EmployeeListQuery].
extension EmployeeListQueryPatterns on EmployeeListQuery {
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
    TResult Function(_EmployeeListQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeListQuery() when $default != null:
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
    TResult Function(_EmployeeListQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeListQuery():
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
    TResult? Function(_EmployeeListQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeListQuery() when $default != null:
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
    TResult Function(String? search, bool? isActive, int page, int pageSize)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeListQuery() when $default != null:
        return $default(
          _that.search,
          _that.isActive,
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
    TResult Function(String? search, bool? isActive, int page, int pageSize)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeListQuery():
        return $default(
          _that.search,
          _that.isActive,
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
    TResult? Function(String? search, bool? isActive, int page, int pageSize)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeListQuery() when $default != null:
        return $default(
          _that.search,
          _that.isActive,
          _that.page,
          _that.pageSize,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EmployeeListQuery implements EmployeeListQuery {
  const _EmployeeListQuery({
    this.search,
    this.isActive,
    this.page = 1,
    this.pageSize = PageRequest.defaultPageSize,
  });

  @override
  final String? search;
  @override
  final bool? isActive;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;

  /// Create a copy of EmployeeListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmployeeListQueryCopyWith<_EmployeeListQuery> get copyWith =>
      __$EmployeeListQueryCopyWithImpl<_EmployeeListQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EmployeeListQuery &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, search, isActive, page, pageSize);

  @override
  String toString() {
    return 'EmployeeListQuery(search: $search, isActive: $isActive, page: $page, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class _$EmployeeListQueryCopyWith<$Res>
    implements $EmployeeListQueryCopyWith<$Res> {
  factory _$EmployeeListQueryCopyWith(
    _EmployeeListQuery value,
    $Res Function(_EmployeeListQuery) _then,
  ) = __$EmployeeListQueryCopyWithImpl;
  @override
  @useResult
  $Res call({String? search, bool? isActive, int page, int pageSize});
}

/// @nodoc
class __$EmployeeListQueryCopyWithImpl<$Res>
    implements _$EmployeeListQueryCopyWith<$Res> {
  __$EmployeeListQueryCopyWithImpl(this._self, this._then);

  final _EmployeeListQuery _self;
  final $Res Function(_EmployeeListQuery) _then;

  /// Create a copy of EmployeeListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? search = freezed,
    Object? isActive = freezed,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _EmployeeListQuery(
        search: freezed == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: freezed == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool?,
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
