// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_history_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecordHistoryQuery {
  String get entityType;
  String get entityId;
  PageRequest get page;

  /// Create a copy of RecordHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecordHistoryQueryCopyWith<RecordHistoryQuery> get copyWith =>
      _$RecordHistoryQueryCopyWithImpl<RecordHistoryQuery>(
        this as RecordHistoryQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RecordHistoryQuery &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.page, page) || other.page == page));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entityType, entityId, page);

  @override
  String toString() {
    return 'RecordHistoryQuery(entityType: $entityType, entityId: $entityId, page: $page)';
  }
}

/// @nodoc
abstract mixin class $RecordHistoryQueryCopyWith<$Res> {
  factory $RecordHistoryQueryCopyWith(
    RecordHistoryQuery value,
    $Res Function(RecordHistoryQuery) _then,
  ) = _$RecordHistoryQueryCopyWithImpl;
  @useResult
  $Res call({String entityType, String entityId, PageRequest page});
}

/// @nodoc
class _$RecordHistoryQueryCopyWithImpl<$Res>
    implements $RecordHistoryQueryCopyWith<$Res> {
  _$RecordHistoryQueryCopyWithImpl(this._self, this._then);

  final RecordHistoryQuery _self;
  final $Res Function(RecordHistoryQuery) _then;

  /// Create a copy of RecordHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entityType = null,
    Object? entityId = null,
    Object? page = null,
  }) {
    return _then(
      _self.copyWith(
        entityType: null == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        entityId: null == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [RecordHistoryQuery].
extension RecordHistoryQueryPatterns on RecordHistoryQuery {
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
    TResult Function(_RecordHistoryQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RecordHistoryQuery() when $default != null:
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
    TResult Function(_RecordHistoryQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordHistoryQuery():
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
    TResult? Function(_RecordHistoryQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordHistoryQuery() when $default != null:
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
    TResult Function(String entityType, String entityId, PageRequest page)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RecordHistoryQuery() when $default != null:
        return $default(_that.entityType, _that.entityId, _that.page);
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
    TResult Function(String entityType, String entityId, PageRequest page)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordHistoryQuery():
        return $default(_that.entityType, _that.entityId, _that.page);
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
    TResult? Function(String entityType, String entityId, PageRequest page)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordHistoryQuery() when $default != null:
        return $default(_that.entityType, _that.entityId, _that.page);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _RecordHistoryQuery implements RecordHistoryQuery {
  const _RecordHistoryQuery({
    required this.entityType,
    required this.entityId,
    this.page = const PageRequest(),
  });

  @override
  final String entityType;
  @override
  final String entityId;
  @override
  @JsonKey()
  final PageRequest page;

  /// Create a copy of RecordHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RecordHistoryQueryCopyWith<_RecordHistoryQuery> get copyWith =>
      __$RecordHistoryQueryCopyWithImpl<_RecordHistoryQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RecordHistoryQuery &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.page, page) || other.page == page));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entityType, entityId, page);

  @override
  String toString() {
    return 'RecordHistoryQuery(entityType: $entityType, entityId: $entityId, page: $page)';
  }
}

/// @nodoc
abstract mixin class _$RecordHistoryQueryCopyWith<$Res>
    implements $RecordHistoryQueryCopyWith<$Res> {
  factory _$RecordHistoryQueryCopyWith(
    _RecordHistoryQuery value,
    $Res Function(_RecordHistoryQuery) _then,
  ) = __$RecordHistoryQueryCopyWithImpl;
  @override
  @useResult
  $Res call({String entityType, String entityId, PageRequest page});
}

/// @nodoc
class __$RecordHistoryQueryCopyWithImpl<$Res>
    implements _$RecordHistoryQueryCopyWith<$Res> {
  __$RecordHistoryQueryCopyWithImpl(this._self, this._then);

  final _RecordHistoryQuery _self;
  final $Res Function(_RecordHistoryQuery) _then;

  /// Create a copy of RecordHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entityType = null,
    Object? entityId = null,
    Object? page = null,
  }) {
    return _then(
      _RecordHistoryQuery(
        entityType: null == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        entityId: null == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
      ),
    );
  }
}
