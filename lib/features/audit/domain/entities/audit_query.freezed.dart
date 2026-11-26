// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditQuery {
  PageRequest get page;
  String? get entityType;
  String? get entityId;
  String? get action;
  DateTime? get fromUtc;
  DateTime? get toUtc;

  /// Create a copy of AuditQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuditQueryCopyWith<AuditQuery> get copyWith =>
      _$AuditQueryCopyWithImpl<AuditQuery>(this as AuditQuery, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuditQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.fromUtc, fromUtc) || other.fromUtc == fromUtc) &&
            (identical(other.toUtc, toUtc) || other.toUtc == toUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    entityType,
    entityId,
    action,
    fromUtc,
    toUtc,
  );

  @override
  String toString() {
    return 'AuditQuery(page: $page, entityType: $entityType, entityId: $entityId, action: $action, fromUtc: $fromUtc, toUtc: $toUtc)';
  }
}

/// @nodoc
abstract mixin class $AuditQueryCopyWith<$Res> {
  factory $AuditQueryCopyWith(
    AuditQuery value,
    $Res Function(AuditQuery) _then,
  ) = _$AuditQueryCopyWithImpl;
  @useResult
  $Res call({
    PageRequest page,
    String? entityType,
    String? entityId,
    String? action,
    DateTime? fromUtc,
    DateTime? toUtc,
  });
}

/// @nodoc
class _$AuditQueryCopyWithImpl<$Res> implements $AuditQueryCopyWith<$Res> {
  _$AuditQueryCopyWithImpl(this._self, this._then);

  final AuditQuery _self;
  final $Res Function(AuditQuery) _then;

  /// Create a copy of AuditQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? entityType = freezed,
    Object? entityId = freezed,
    Object? action = freezed,
    Object? fromUtc = freezed,
    Object? toUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        entityType: freezed == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String?,
        entityId: freezed == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _self.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        fromUtc: freezed == fromUtc
            ? _self.fromUtc
            : fromUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        toUtc: freezed == toUtc
            ? _self.toUtc
            : toUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AuditQuery].
extension AuditQueryPatterns on AuditQuery {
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
    TResult Function(_AuditQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuditQuery() when $default != null:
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
    TResult Function(_AuditQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditQuery():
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
    TResult? Function(_AuditQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditQuery() when $default != null:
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
      PageRequest page,
      String? entityType,
      String? entityId,
      String? action,
      DateTime? fromUtc,
      DateTime? toUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuditQuery() when $default != null:
        return $default(
          _that.page,
          _that.entityType,
          _that.entityId,
          _that.action,
          _that.fromUtc,
          _that.toUtc,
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
      PageRequest page,
      String? entityType,
      String? entityId,
      String? action,
      DateTime? fromUtc,
      DateTime? toUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditQuery():
        return $default(
          _that.page,
          _that.entityType,
          _that.entityId,
          _that.action,
          _that.fromUtc,
          _that.toUtc,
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
      PageRequest page,
      String? entityType,
      String? entityId,
      String? action,
      DateTime? fromUtc,
      DateTime? toUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditQuery() when $default != null:
        return $default(
          _that.page,
          _that.entityType,
          _that.entityId,
          _that.action,
          _that.fromUtc,
          _that.toUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AuditQuery implements AuditQuery {
  const _AuditQuery({
    this.page = const PageRequest(),
    this.entityType,
    this.entityId,
    this.action,
    this.fromUtc,
    this.toUtc,
  });

  @override
  @JsonKey()
  final PageRequest page;
  @override
  final String? entityType;
  @override
  final String? entityId;
  @override
  final String? action;
  @override
  final DateTime? fromUtc;
  @override
  final DateTime? toUtc;

  /// Create a copy of AuditQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuditQueryCopyWith<_AuditQuery> get copyWith =>
      __$AuditQueryCopyWithImpl<_AuditQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuditQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.fromUtc, fromUtc) || other.fromUtc == fromUtc) &&
            (identical(other.toUtc, toUtc) || other.toUtc == toUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    entityType,
    entityId,
    action,
    fromUtc,
    toUtc,
  );

  @override
  String toString() {
    return 'AuditQuery(page: $page, entityType: $entityType, entityId: $entityId, action: $action, fromUtc: $fromUtc, toUtc: $toUtc)';
  }
}

/// @nodoc
abstract mixin class _$AuditQueryCopyWith<$Res>
    implements $AuditQueryCopyWith<$Res> {
  factory _$AuditQueryCopyWith(
    _AuditQuery value,
    $Res Function(_AuditQuery) _then,
  ) = __$AuditQueryCopyWithImpl;
  @override
  @useResult
  $Res call({
    PageRequest page,
    String? entityType,
    String? entityId,
    String? action,
    DateTime? fromUtc,
    DateTime? toUtc,
  });
}

/// @nodoc
class __$AuditQueryCopyWithImpl<$Res> implements _$AuditQueryCopyWith<$Res> {
  __$AuditQueryCopyWithImpl(this._self, this._then);

  final _AuditQuery _self;
  final $Res Function(_AuditQuery) _then;

  /// Create a copy of AuditQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? entityType = freezed,
    Object? entityId = freezed,
    Object? action = freezed,
    Object? fromUtc = freezed,
    Object? toUtc = freezed,
  }) {
    return _then(
      _AuditQuery(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        entityType: freezed == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String?,
        entityId: freezed == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _self.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        fromUtc: freezed == fromUtc
            ? _self.fromUtc
            : fromUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        toUtc: freezed == toUtc
            ? _self.toUtc
            : toUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}
