// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_update_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceUpdateRequestModel {
  String get status;
  String? get projectId;
  @DecimalConverter()
  Decimal get overtimeHours;
  @DecimalConverter()
  Decimal get overtimeShifts;
  String? get note;

  /// Create a copy of AttendanceUpdateRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceUpdateRequestModelCopyWith<AttendanceUpdateRequestModel>
  get copyWith =>
      _$AttendanceUpdateRequestModelCopyWithImpl<AttendanceUpdateRequestModel>(
        this as AttendanceUpdateRequestModel,
        _$identity,
      );

  /// Serializes this AttendanceUpdateRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceUpdateRequestModel &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    projectId,
    overtimeHours,
    overtimeShifts,
    note,
  );

  @override
  String toString() {
    return 'AttendanceUpdateRequestModel(status: $status, projectId: $projectId, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, note: $note)';
  }
}

/// @nodoc
abstract mixin class $AttendanceUpdateRequestModelCopyWith<$Res> {
  factory $AttendanceUpdateRequestModelCopyWith(
    AttendanceUpdateRequestModel value,
    $Res Function(AttendanceUpdateRequestModel) _then,
  ) = _$AttendanceUpdateRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String status,
    String? projectId,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    String? note,
  });
}

/// @nodoc
class _$AttendanceUpdateRequestModelCopyWithImpl<$Res>
    implements $AttendanceUpdateRequestModelCopyWith<$Res> {
  _$AttendanceUpdateRequestModelCopyWithImpl(this._self, this._then);

  final AttendanceUpdateRequestModel _self;
  final $Res Function(AttendanceUpdateRequestModel) _then;

  /// Create a copy of AttendanceUpdateRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? projectId = freezed,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? note = freezed,
  }) {
    return _then(
      _self.copyWith(
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceUpdateRequestModel].
extension AttendanceUpdateRequestModelPatterns on AttendanceUpdateRequestModel {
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
    TResult Function(_AttendanceUpdateRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceUpdateRequestModel() when $default != null:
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
    TResult Function(_AttendanceUpdateRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceUpdateRequestModel():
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
    TResult? Function(_AttendanceUpdateRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceUpdateRequestModel() when $default != null:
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
      String status,
      String? projectId,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      String? note,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceUpdateRequestModel() when $default != null:
        return $default(
          _that.status,
          _that.projectId,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.note,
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
      String status,
      String? projectId,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      String? note,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceUpdateRequestModel():
        return $default(
          _that.status,
          _that.projectId,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.note,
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
      String status,
      String? projectId,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      String? note,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceUpdateRequestModel() when $default != null:
        return $default(
          _that.status,
          _that.projectId,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.note,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AttendanceUpdateRequestModel extends AttendanceUpdateRequestModel {
  const _AttendanceUpdateRequestModel({
    required this.status,
    required this.projectId,
    @DecimalConverter() required this.overtimeHours,
    @DecimalConverter() required this.overtimeShifts,
    required this.note,
  }) : super._();
  factory _AttendanceUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceUpdateRequestModelFromJson(json);

  @override
  final String status;
  @override
  final String? projectId;
  @override
  @DecimalConverter()
  final Decimal overtimeHours;
  @override
  @DecimalConverter()
  final Decimal overtimeShifts;
  @override
  final String? note;

  /// Create a copy of AttendanceUpdateRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceUpdateRequestModelCopyWith<_AttendanceUpdateRequestModel>
  get copyWith =>
      __$AttendanceUpdateRequestModelCopyWithImpl<
        _AttendanceUpdateRequestModel
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AttendanceUpdateRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceUpdateRequestModel &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    projectId,
    overtimeHours,
    overtimeShifts,
    note,
  );

  @override
  String toString() {
    return 'AttendanceUpdateRequestModel(status: $status, projectId: $projectId, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, note: $note)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceUpdateRequestModelCopyWith<$Res>
    implements $AttendanceUpdateRequestModelCopyWith<$Res> {
  factory _$AttendanceUpdateRequestModelCopyWith(
    _AttendanceUpdateRequestModel value,
    $Res Function(_AttendanceUpdateRequestModel) _then,
  ) = __$AttendanceUpdateRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String status,
    String? projectId,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    String? note,
  });
}

/// @nodoc
class __$AttendanceUpdateRequestModelCopyWithImpl<$Res>
    implements _$AttendanceUpdateRequestModelCopyWith<$Res> {
  __$AttendanceUpdateRequestModelCopyWithImpl(this._self, this._then);

  final _AttendanceUpdateRequestModel _self;
  final $Res Function(_AttendanceUpdateRequestModel) _then;

  /// Create a copy of AttendanceUpdateRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? projectId = freezed,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? note = freezed,
  }) {
    return _then(
      _AttendanceUpdateRequestModel(
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
