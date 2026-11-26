// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_bill_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialBillQuery {
  int get page;
  int get pageSize;
  MaterialBillStatus? get status;
  String? get projectId;
  String? get vendorId;
  DateTime? get from;
  DateTime? get to;
  String? get search;

  /// Create a copy of MaterialBillQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialBillQueryCopyWith<MaterialBillQuery> get copyWith =>
      _$MaterialBillQueryCopyWithImpl<MaterialBillQuery>(
        this as MaterialBillQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialBillQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.search, search) || other.search == search));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pageSize,
    status,
    projectId,
    vendorId,
    from,
    to,
    search,
  );

  @override
  String toString() {
    return 'MaterialBillQuery(page: $page, pageSize: $pageSize, status: $status, projectId: $projectId, vendorId: $vendorId, from: $from, to: $to, search: $search)';
  }
}

/// @nodoc
abstract mixin class $MaterialBillQueryCopyWith<$Res> {
  factory $MaterialBillQueryCopyWith(
    MaterialBillQuery value,
    $Res Function(MaterialBillQuery) _then,
  ) = _$MaterialBillQueryCopyWithImpl;
  @useResult
  $Res call({
    int page,
    int pageSize,
    MaterialBillStatus? status,
    String? projectId,
    String? vendorId,
    DateTime? from,
    DateTime? to,
    String? search,
  });
}

/// @nodoc
class _$MaterialBillQueryCopyWithImpl<$Res>
    implements $MaterialBillQueryCopyWith<$Res> {
  _$MaterialBillQueryCopyWithImpl(this._self, this._then);

  final MaterialBillQuery _self;
  final $Res Function(MaterialBillQuery) _then;

  /// Create a copy of MaterialBillQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? status = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? search = freezed,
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
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MaterialBillStatus?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        search: freezed == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialBillQuery].
extension MaterialBillQueryPatterns on MaterialBillQuery {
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
    TResult Function(_MaterialBillQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillQuery() when $default != null:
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
    TResult Function(_MaterialBillQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillQuery():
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
    TResult? Function(_MaterialBillQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillQuery() when $default != null:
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
      MaterialBillStatus? status,
      String? projectId,
      String? vendorId,
      DateTime? from,
      DateTime? to,
      String? search,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillQuery() when $default != null:
        return $default(
          _that.page,
          _that.pageSize,
          _that.status,
          _that.projectId,
          _that.vendorId,
          _that.from,
          _that.to,
          _that.search,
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
      MaterialBillStatus? status,
      String? projectId,
      String? vendorId,
      DateTime? from,
      DateTime? to,
      String? search,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillQuery():
        return $default(
          _that.page,
          _that.pageSize,
          _that.status,
          _that.projectId,
          _that.vendorId,
          _that.from,
          _that.to,
          _that.search,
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
      MaterialBillStatus? status,
      String? projectId,
      String? vendorId,
      DateTime? from,
      DateTime? to,
      String? search,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillQuery() when $default != null:
        return $default(
          _that.page,
          _that.pageSize,
          _that.status,
          _that.projectId,
          _that.vendorId,
          _that.from,
          _that.to,
          _that.search,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MaterialBillQuery implements MaterialBillQuery {
  const _MaterialBillQuery({
    this.page = 1,
    this.pageSize = 25,
    this.status,
    this.projectId,
    this.vendorId,
    this.from,
    this.to,
    this.search,
  });

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  final MaterialBillStatus? status;
  @override
  final String? projectId;
  @override
  final String? vendorId;
  @override
  final DateTime? from;
  @override
  final DateTime? to;
  @override
  final String? search;

  /// Create a copy of MaterialBillQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialBillQueryCopyWith<_MaterialBillQuery> get copyWith =>
      __$MaterialBillQueryCopyWithImpl<_MaterialBillQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialBillQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.search, search) || other.search == search));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pageSize,
    status,
    projectId,
    vendorId,
    from,
    to,
    search,
  );

  @override
  String toString() {
    return 'MaterialBillQuery(page: $page, pageSize: $pageSize, status: $status, projectId: $projectId, vendorId: $vendorId, from: $from, to: $to, search: $search)';
  }
}

/// @nodoc
abstract mixin class _$MaterialBillQueryCopyWith<$Res>
    implements $MaterialBillQueryCopyWith<$Res> {
  factory _$MaterialBillQueryCopyWith(
    _MaterialBillQuery value,
    $Res Function(_MaterialBillQuery) _then,
  ) = __$MaterialBillQueryCopyWithImpl;
  @override
  @useResult
  $Res call({
    int page,
    int pageSize,
    MaterialBillStatus? status,
    String? projectId,
    String? vendorId,
    DateTime? from,
    DateTime? to,
    String? search,
  });
}

/// @nodoc
class __$MaterialBillQueryCopyWithImpl<$Res>
    implements _$MaterialBillQueryCopyWith<$Res> {
  __$MaterialBillQueryCopyWithImpl(this._self, this._then);

  final _MaterialBillQuery _self;
  final $Res Function(_MaterialBillQuery) _then;

  /// Create a copy of MaterialBillQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? status = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? search = freezed,
  }) {
    return _then(
      _MaterialBillQuery(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _self.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MaterialBillStatus?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        search: freezed == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
