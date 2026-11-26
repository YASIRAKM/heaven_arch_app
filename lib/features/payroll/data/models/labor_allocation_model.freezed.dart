// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'labor_allocation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LaborAllocationModel {
  @DecimalConverter()
  Decimal get units;
  @DecimalConverter()
  Decimal get overtimeHours;
  @DecimalConverter()
  Decimal get overtimeShifts;
  @DecimalConverter()
  Decimal get amount;
  String? get projectId;

  /// Create a copy of LaborAllocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LaborAllocationModelCopyWith<LaborAllocationModel> get copyWith =>
      _$LaborAllocationModelCopyWithImpl<LaborAllocationModel>(
        this as LaborAllocationModel,
        _$identity,
      );

  /// Serializes this LaborAllocationModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LaborAllocationModel &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    units,
    overtimeHours,
    overtimeShifts,
    amount,
    projectId,
  );

  @override
  String toString() {
    return 'LaborAllocationModel(units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, amount: $amount, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class $LaborAllocationModelCopyWith<$Res> {
  factory $LaborAllocationModelCopyWith(
    LaborAllocationModel value,
    $Res Function(LaborAllocationModel) _then,
  ) = _$LaborAllocationModelCopyWithImpl;
  @useResult
  $Res call({
    @DecimalConverter() Decimal units,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    @DecimalConverter() Decimal amount,
    String? projectId,
  });
}

/// @nodoc
class _$LaborAllocationModelCopyWithImpl<$Res>
    implements $LaborAllocationModelCopyWith<$Res> {
  _$LaborAllocationModelCopyWithImpl(this._self, this._then);

  final LaborAllocationModel _self;
  final $Res Function(LaborAllocationModel) _then;

  /// Create a copy of LaborAllocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? units = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? amount = null,
    Object? projectId = freezed,
  }) {
    return _then(
      _self.copyWith(
        units: null == units
            ? _self.units
            : units // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LaborAllocationModel].
extension LaborAllocationModelPatterns on LaborAllocationModel {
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
    TResult Function(_LaborAllocationModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LaborAllocationModel() when $default != null:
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
    TResult Function(_LaborAllocationModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocationModel():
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
    TResult? Function(_LaborAllocationModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocationModel() when $default != null:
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
      @DecimalConverter() Decimal units,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal amount,
      String? projectId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LaborAllocationModel() when $default != null:
        return $default(
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.amount,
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
      @DecimalConverter() Decimal units,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal amount,
      String? projectId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocationModel():
        return $default(
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.amount,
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
      @DecimalConverter() Decimal units,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal amount,
      String? projectId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocationModel() when $default != null:
        return $default(
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.amount,
          _that.projectId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LaborAllocationModel extends LaborAllocationModel {
  const _LaborAllocationModel({
    @DecimalConverter() required this.units,
    @DecimalConverter() required this.overtimeHours,
    @DecimalConverter() required this.overtimeShifts,
    @DecimalConverter() required this.amount,
    this.projectId,
  }) : super._();
  factory _LaborAllocationModel.fromJson(Map<String, dynamic> json) =>
      _$LaborAllocationModelFromJson(json);

  @override
  @DecimalConverter()
  final Decimal units;
  @override
  @DecimalConverter()
  final Decimal overtimeHours;
  @override
  @DecimalConverter()
  final Decimal overtimeShifts;
  @override
  @DecimalConverter()
  final Decimal amount;
  @override
  final String? projectId;

  /// Create a copy of LaborAllocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LaborAllocationModelCopyWith<_LaborAllocationModel> get copyWith =>
      __$LaborAllocationModelCopyWithImpl<_LaborAllocationModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$LaborAllocationModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LaborAllocationModel &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    units,
    overtimeHours,
    overtimeShifts,
    amount,
    projectId,
  );

  @override
  String toString() {
    return 'LaborAllocationModel(units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, amount: $amount, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class _$LaborAllocationModelCopyWith<$Res>
    implements $LaborAllocationModelCopyWith<$Res> {
  factory _$LaborAllocationModelCopyWith(
    _LaborAllocationModel value,
    $Res Function(_LaborAllocationModel) _then,
  ) = __$LaborAllocationModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @DecimalConverter() Decimal units,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    @DecimalConverter() Decimal amount,
    String? projectId,
  });
}

/// @nodoc
class __$LaborAllocationModelCopyWithImpl<$Res>
    implements _$LaborAllocationModelCopyWith<$Res> {
  __$LaborAllocationModelCopyWithImpl(this._self, this._then);

  final _LaborAllocationModel _self;
  final $Res Function(_LaborAllocationModel) _then;

  /// Create a copy of LaborAllocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? units = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? amount = null,
    Object? projectId = freezed,
  }) {
    return _then(
      _LaborAllocationModel(
        units: null == units
            ? _self.units
            : units // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
