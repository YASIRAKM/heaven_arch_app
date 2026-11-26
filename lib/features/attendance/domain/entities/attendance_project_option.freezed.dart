// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_project_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceProjectOption {
  String get id;
  String get name;
  ProjectOptionStatus get status;
  String? get clientName;

  /// Create a copy of AttendanceProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceProjectOptionCopyWith<AttendanceProjectOption> get copyWith =>
      _$AttendanceProjectOptionCopyWithImpl<AttendanceProjectOption>(
        this as AttendanceProjectOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceProjectOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, status, clientName);

  @override
  String toString() {
    return 'AttendanceProjectOption(id: $id, name: $name, status: $status, clientName: $clientName)';
  }
}

/// @nodoc
abstract mixin class $AttendanceProjectOptionCopyWith<$Res> {
  factory $AttendanceProjectOptionCopyWith(
    AttendanceProjectOption value,
    $Res Function(AttendanceProjectOption) _then,
  ) = _$AttendanceProjectOptionCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    ProjectOptionStatus status,
    String? clientName,
  });
}

/// @nodoc
class _$AttendanceProjectOptionCopyWithImpl<$Res>
    implements $AttendanceProjectOptionCopyWith<$Res> {
  _$AttendanceProjectOptionCopyWithImpl(this._self, this._then);

  final AttendanceProjectOption _self;
  final $Res Function(AttendanceProjectOption) _then;

  /// Create a copy of AttendanceProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? status = null,
    Object? clientName = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectOptionStatus,
        clientName: freezed == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceProjectOption].
extension AttendanceProjectOptionPatterns on AttendanceProjectOption {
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
    TResult Function(_AttendanceProjectOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOption() when $default != null:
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
    TResult Function(_AttendanceProjectOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOption():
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
    TResult? Function(_AttendanceProjectOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOption() when $default != null:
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
      String name,
      ProjectOptionStatus status,
      String? clientName,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOption() when $default != null:
        return $default(_that.id, _that.name, _that.status, _that.clientName);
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
      String name,
      ProjectOptionStatus status,
      String? clientName,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOption():
        return $default(_that.id, _that.name, _that.status, _that.clientName);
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
      String name,
      ProjectOptionStatus status,
      String? clientName,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOption() when $default != null:
        return $default(_that.id, _that.name, _that.status, _that.clientName);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceProjectOption extends AttendanceProjectOption {
  const _AttendanceProjectOption({
    required this.id,
    required this.name,
    required this.status,
    this.clientName,
  }) : super._();

  @override
  final String id;
  @override
  final String name;
  @override
  final ProjectOptionStatus status;
  @override
  final String? clientName;

  /// Create a copy of AttendanceProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceProjectOptionCopyWith<_AttendanceProjectOption> get copyWith =>
      __$AttendanceProjectOptionCopyWithImpl<_AttendanceProjectOption>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceProjectOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, status, clientName);

  @override
  String toString() {
    return 'AttendanceProjectOption(id: $id, name: $name, status: $status, clientName: $clientName)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceProjectOptionCopyWith<$Res>
    implements $AttendanceProjectOptionCopyWith<$Res> {
  factory _$AttendanceProjectOptionCopyWith(
    _AttendanceProjectOption value,
    $Res Function(_AttendanceProjectOption) _then,
  ) = __$AttendanceProjectOptionCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    ProjectOptionStatus status,
    String? clientName,
  });
}

/// @nodoc
class __$AttendanceProjectOptionCopyWithImpl<$Res>
    implements _$AttendanceProjectOptionCopyWith<$Res> {
  __$AttendanceProjectOptionCopyWithImpl(this._self, this._then);

  final _AttendanceProjectOption _self;
  final $Res Function(_AttendanceProjectOption) _then;

  /// Create a copy of AttendanceProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? status = null,
    Object? clientName = freezed,
  }) {
    return _then(
      _AttendanceProjectOption(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectOptionStatus,
        clientName: freezed == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
