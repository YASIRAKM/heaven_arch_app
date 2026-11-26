// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_project_option_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceProjectOptionModel {
  String get id;
  String get name;
  String get status;
  String? get clientName;

  /// Create a copy of AttendanceProjectOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceProjectOptionModelCopyWith<AttendanceProjectOptionModel>
  get copyWith =>
      _$AttendanceProjectOptionModelCopyWithImpl<AttendanceProjectOptionModel>(
        this as AttendanceProjectOptionModel,
        _$identity,
      );

  /// Serializes this AttendanceProjectOptionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceProjectOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, status, clientName);

  @override
  String toString() {
    return 'AttendanceProjectOptionModel(id: $id, name: $name, status: $status, clientName: $clientName)';
  }
}

/// @nodoc
abstract mixin class $AttendanceProjectOptionModelCopyWith<$Res> {
  factory $AttendanceProjectOptionModelCopyWith(
    AttendanceProjectOptionModel value,
    $Res Function(AttendanceProjectOptionModel) _then,
  ) = _$AttendanceProjectOptionModelCopyWithImpl;
  @useResult
  $Res call({String id, String name, String status, String? clientName});
}

/// @nodoc
class _$AttendanceProjectOptionModelCopyWithImpl<$Res>
    implements $AttendanceProjectOptionModelCopyWith<$Res> {
  _$AttendanceProjectOptionModelCopyWithImpl(this._self, this._then);

  final AttendanceProjectOptionModel _self;
  final $Res Function(AttendanceProjectOptionModel) _then;

  /// Create a copy of AttendanceProjectOptionModel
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
                  as String,
        clientName: freezed == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceProjectOptionModel].
extension AttendanceProjectOptionModelPatterns on AttendanceProjectOptionModel {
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
    TResult Function(_AttendanceProjectOptionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOptionModel() when $default != null:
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
    TResult Function(_AttendanceProjectOptionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOptionModel():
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
    TResult? Function(_AttendanceProjectOptionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOptionModel() when $default != null:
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
    TResult Function(String id, String name, String status, String? clientName)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOptionModel() when $default != null:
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
    TResult Function(String id, String name, String status, String? clientName)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOptionModel():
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
      String status,
      String? clientName,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceProjectOptionModel() when $default != null:
        return $default(_that.id, _that.name, _that.status, _that.clientName);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AttendanceProjectOptionModel extends AttendanceProjectOptionModel {
  const _AttendanceProjectOptionModel({
    required this.id,
    required this.name,
    required this.status,
    required this.clientName,
  }) : super._();
  factory _AttendanceProjectOptionModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceProjectOptionModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String status;
  @override
  final String? clientName;

  /// Create a copy of AttendanceProjectOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceProjectOptionModelCopyWith<_AttendanceProjectOptionModel>
  get copyWith =>
      __$AttendanceProjectOptionModelCopyWithImpl<
        _AttendanceProjectOptionModel
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AttendanceProjectOptionModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceProjectOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, status, clientName);

  @override
  String toString() {
    return 'AttendanceProjectOptionModel(id: $id, name: $name, status: $status, clientName: $clientName)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceProjectOptionModelCopyWith<$Res>
    implements $AttendanceProjectOptionModelCopyWith<$Res> {
  factory _$AttendanceProjectOptionModelCopyWith(
    _AttendanceProjectOptionModel value,
    $Res Function(_AttendanceProjectOptionModel) _then,
  ) = __$AttendanceProjectOptionModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String status, String? clientName});
}

/// @nodoc
class __$AttendanceProjectOptionModelCopyWithImpl<$Res>
    implements _$AttendanceProjectOptionModelCopyWith<$Res> {
  __$AttendanceProjectOptionModelCopyWithImpl(this._self, this._then);

  final _AttendanceProjectOptionModel _self;
  final $Res Function(_AttendanceProjectOptionModel) _then;

  /// Create a copy of AttendanceProjectOptionModel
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
      _AttendanceProjectOptionModel(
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
                  as String,
        clientName: freezed == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
