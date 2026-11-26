// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditEvent {
  String get id;
  DateTime get atUtc;
  String get action;
  String get entityType;
  String get entityId;
  String? get actorUserId;
  String? get actorName;
  String? get beforeJson;
  String? get afterJson;
  String? get reason;
  String? get traceId;

  /// Create a copy of AuditEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuditEventCopyWith<AuditEvent> get copyWith =>
      _$AuditEventCopyWithImpl<AuditEvent>(this as AuditEvent, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuditEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.atUtc, atUtc) || other.atUtc == atUtc) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.actorUserId, actorUserId) ||
                other.actorUserId == actorUserId) &&
            (identical(other.actorName, actorName) ||
                other.actorName == actorName) &&
            (identical(other.beforeJson, beforeJson) ||
                other.beforeJson == beforeJson) &&
            (identical(other.afterJson, afterJson) ||
                other.afterJson == afterJson) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    atUtc,
    action,
    entityType,
    entityId,
    actorUserId,
    actorName,
    beforeJson,
    afterJson,
    reason,
    traceId,
  );

  @override
  String toString() {
    return 'AuditEvent(id: $id, atUtc: $atUtc, action: $action, entityType: $entityType, entityId: $entityId, actorUserId: $actorUserId, actorName: $actorName, beforeJson: $beforeJson, afterJson: $afterJson, reason: $reason, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $AuditEventCopyWith<$Res> {
  factory $AuditEventCopyWith(
    AuditEvent value,
    $Res Function(AuditEvent) _then,
  ) = _$AuditEventCopyWithImpl;
  @useResult
  $Res call({
    String id,
    DateTime atUtc,
    String action,
    String entityType,
    String entityId,
    String? actorUserId,
    String? actorName,
    String? beforeJson,
    String? afterJson,
    String? reason,
    String? traceId,
  });
}

/// @nodoc
class _$AuditEventCopyWithImpl<$Res> implements $AuditEventCopyWith<$Res> {
  _$AuditEventCopyWithImpl(this._self, this._then);

  final AuditEvent _self;
  final $Res Function(AuditEvent) _then;

  /// Create a copy of AuditEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? atUtc = null,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? actorUserId = freezed,
    Object? actorName = freezed,
    Object? beforeJson = freezed,
    Object? afterJson = freezed,
    Object? reason = freezed,
    Object? traceId = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        atUtc: null == atUtc
            ? _self.atUtc
            : atUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        action: null == action
            ? _self.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        entityType: null == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        entityId: null == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String,
        actorUserId: freezed == actorUserId
            ? _self.actorUserId
            : actorUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        actorName: freezed == actorName
            ? _self.actorName
            : actorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        beforeJson: freezed == beforeJson
            ? _self.beforeJson
            : beforeJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        afterJson: freezed == afterJson
            ? _self.afterJson
            : afterJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AuditEvent].
extension AuditEventPatterns on AuditEvent {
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
    TResult Function(_AuditEvent value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuditEvent() when $default != null:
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
    TResult Function(_AuditEvent value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditEvent():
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
    TResult? Function(_AuditEvent value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditEvent() when $default != null:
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
      String id,
      DateTime atUtc,
      String action,
      String entityType,
      String entityId,
      String? actorUserId,
      String? actorName,
      String? beforeJson,
      String? afterJson,
      String? reason,
      String? traceId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuditEvent() when $default != null:
        return $default(
          _that.id,
          _that.atUtc,
          _that.action,
          _that.entityType,
          _that.entityId,
          _that.actorUserId,
          _that.actorName,
          _that.beforeJson,
          _that.afterJson,
          _that.reason,
          _that.traceId,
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
      String id,
      DateTime atUtc,
      String action,
      String entityType,
      String entityId,
      String? actorUserId,
      String? actorName,
      String? beforeJson,
      String? afterJson,
      String? reason,
      String? traceId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditEvent():
        return $default(
          _that.id,
          _that.atUtc,
          _that.action,
          _that.entityType,
          _that.entityId,
          _that.actorUserId,
          _that.actorName,
          _that.beforeJson,
          _that.afterJson,
          _that.reason,
          _that.traceId,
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
      String id,
      DateTime atUtc,
      String action,
      String entityType,
      String entityId,
      String? actorUserId,
      String? actorName,
      String? beforeJson,
      String? afterJson,
      String? reason,
      String? traceId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditEvent() when $default != null:
        return $default(
          _that.id,
          _that.atUtc,
          _that.action,
          _that.entityType,
          _that.entityId,
          _that.actorUserId,
          _that.actorName,
          _that.beforeJson,
          _that.afterJson,
          _that.reason,
          _that.traceId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AuditEvent implements AuditEvent {
  const _AuditEvent({
    required this.id,
    required this.atUtc,
    required this.action,
    required this.entityType,
    required this.entityId,
    this.actorUserId,
    this.actorName,
    this.beforeJson,
    this.afterJson,
    this.reason,
    this.traceId,
  });

  @override
  final String id;
  @override
  final DateTime atUtc;
  @override
  final String action;
  @override
  final String entityType;
  @override
  final String entityId;
  @override
  final String? actorUserId;
  @override
  final String? actorName;
  @override
  final String? beforeJson;
  @override
  final String? afterJson;
  @override
  final String? reason;
  @override
  final String? traceId;

  /// Create a copy of AuditEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuditEventCopyWith<_AuditEvent> get copyWith =>
      __$AuditEventCopyWithImpl<_AuditEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuditEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.atUtc, atUtc) || other.atUtc == atUtc) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.actorUserId, actorUserId) ||
                other.actorUserId == actorUserId) &&
            (identical(other.actorName, actorName) ||
                other.actorName == actorName) &&
            (identical(other.beforeJson, beforeJson) ||
                other.beforeJson == beforeJson) &&
            (identical(other.afterJson, afterJson) ||
                other.afterJson == afterJson) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    atUtc,
    action,
    entityType,
    entityId,
    actorUserId,
    actorName,
    beforeJson,
    afterJson,
    reason,
    traceId,
  );

  @override
  String toString() {
    return 'AuditEvent(id: $id, atUtc: $atUtc, action: $action, entityType: $entityType, entityId: $entityId, actorUserId: $actorUserId, actorName: $actorName, beforeJson: $beforeJson, afterJson: $afterJson, reason: $reason, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class _$AuditEventCopyWith<$Res>
    implements $AuditEventCopyWith<$Res> {
  factory _$AuditEventCopyWith(
    _AuditEvent value,
    $Res Function(_AuditEvent) _then,
  ) = __$AuditEventCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    DateTime atUtc,
    String action,
    String entityType,
    String entityId,
    String? actorUserId,
    String? actorName,
    String? beforeJson,
    String? afterJson,
    String? reason,
    String? traceId,
  });
}

/// @nodoc
class __$AuditEventCopyWithImpl<$Res> implements _$AuditEventCopyWith<$Res> {
  __$AuditEventCopyWithImpl(this._self, this._then);

  final _AuditEvent _self;
  final $Res Function(_AuditEvent) _then;

  /// Create a copy of AuditEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? atUtc = null,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? actorUserId = freezed,
    Object? actorName = freezed,
    Object? beforeJson = freezed,
    Object? afterJson = freezed,
    Object? reason = freezed,
    Object? traceId = freezed,
  }) {
    return _then(
      _AuditEvent(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        atUtc: null == atUtc
            ? _self.atUtc
            : atUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        action: null == action
            ? _self.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        entityType: null == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        entityId: null == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String,
        actorUserId: freezed == actorUserId
            ? _self.actorUserId
            : actorUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        actorName: freezed == actorName
            ? _self.actorName
            : actorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        beforeJson: freezed == beforeJson
            ? _self.beforeJson
            : beforeJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        afterJson: freezed == afterJson
            ? _self.afterJson
            : afterJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
