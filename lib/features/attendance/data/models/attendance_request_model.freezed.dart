// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceRequestModel {
  String get employeeId;
  @DateOnlyConverter()
  DateTime get workDate;
  String get status;
  String? get projectId;
  @DecimalConverter()
  Decimal get overtimeHours;
  @DecimalConverter()
  Decimal get overtimeShifts;
  String? get note;

  /// Create a copy of AttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceRequestModelCopyWith<AttendanceRequestModel> get copyWith =>
      _$AttendanceRequestModelCopyWithImpl<AttendanceRequestModel>(
        this as AttendanceRequestModel,
        _$identity,
      );

  /// Serializes this AttendanceRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceRequestModel &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.workDate, workDate) ||
                other.workDate == workDate) &&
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
    employeeId,
    workDate,
    status,
    projectId,
    overtimeHours,
    overtimeShifts,
    note,
  );

  @override
  String toString() {
    return 'AttendanceRequestModel(employeeId: $employeeId, workDate: $workDate, status: $status, projectId: $projectId, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, note: $note)';
  }
}

/// @nodoc
abstract mixin class $AttendanceRequestModelCopyWith<$Res> {
  factory $AttendanceRequestModelCopyWith(
    AttendanceRequestModel value,
    $Res Function(AttendanceRequestModel) _then,
  ) = _$AttendanceRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String employeeId,
    @DateOnlyConverter() DateTime workDate,
    String status,
    String? projectId,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    String? note,
  });
}

/// @nodoc
class _$AttendanceRequestModelCopyWithImpl<$Res>
    implements $AttendanceRequestModelCopyWith<$Res> {
  _$AttendanceRequestModelCopyWithImpl(this._self, this._then);

  final AttendanceRequestModel _self;
  final $Res Function(AttendanceRequestModel) _then;

  /// Create a copy of AttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeId = null,
    Object? workDate = null,
    Object? status = null,
    Object? projectId = freezed,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? note = freezed,
  }) {
    return _then(
      _self.copyWith(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        workDate: null == workDate
            ? _self.workDate
            : workDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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

/// Adds pattern-matching-related methods to [AttendanceRequestModel].
extension AttendanceRequestModelPatterns on AttendanceRequestModel {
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
    TResult Function(_AttendanceRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceRequestModel() when $default != null:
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
    TResult Function(_AttendanceRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRequestModel():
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
    TResult? Function(_AttendanceRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRequestModel() when $default != null:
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
      String employeeId,
      @DateOnlyConverter() DateTime workDate,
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
      case _AttendanceRequestModel() when $default != null:
        return $default(
          _that.employeeId,
          _that.workDate,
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
      String employeeId,
      @DateOnlyConverter() DateTime workDate,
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
      case _AttendanceRequestModel():
        return $default(
          _that.employeeId,
          _that.workDate,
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
      String employeeId,
      @DateOnlyConverter() DateTime workDate,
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
      case _AttendanceRequestModel() when $default != null:
        return $default(
          _that.employeeId,
          _that.workDate,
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
class _AttendanceRequestModel extends AttendanceRequestModel {
  const _AttendanceRequestModel({
    required this.employeeId,
    @DateOnlyConverter() required this.workDate,
    required this.status,
    required this.projectId,
    @DecimalConverter() required this.overtimeHours,
    @DecimalConverter() required this.overtimeShifts,
    required this.note,
  }) : super._();
  factory _AttendanceRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRequestModelFromJson(json);

  @override
  final String employeeId;
  @override
  @DateOnlyConverter()
  final DateTime workDate;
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

  /// Create a copy of AttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceRequestModelCopyWith<_AttendanceRequestModel> get copyWith =>
      __$AttendanceRequestModelCopyWithImpl<_AttendanceRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$AttendanceRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceRequestModel &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.workDate, workDate) ||
                other.workDate == workDate) &&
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
    employeeId,
    workDate,
    status,
    projectId,
    overtimeHours,
    overtimeShifts,
    note,
  );

  @override
  String toString() {
    return 'AttendanceRequestModel(employeeId: $employeeId, workDate: $workDate, status: $status, projectId: $projectId, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, note: $note)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceRequestModelCopyWith<$Res>
    implements $AttendanceRequestModelCopyWith<$Res> {
  factory _$AttendanceRequestModelCopyWith(
    _AttendanceRequestModel value,
    $Res Function(_AttendanceRequestModel) _then,
  ) = __$AttendanceRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String employeeId,
    @DateOnlyConverter() DateTime workDate,
    String status,
    String? projectId,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    String? note,
  });
}

/// @nodoc
class __$AttendanceRequestModelCopyWithImpl<$Res>
    implements _$AttendanceRequestModelCopyWith<$Res> {
  __$AttendanceRequestModelCopyWithImpl(this._self, this._then);

  final _AttendanceRequestModel _self;
  final $Res Function(_AttendanceRequestModel) _then;

  /// Create a copy of AttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? employeeId = null,
    Object? workDate = null,
    Object? status = null,
    Object? projectId = freezed,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? note = freezed,
  }) {
    return _then(
      _AttendanceRequestModel(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        workDate: null == workDate
            ? _self.workDate
            : workDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
