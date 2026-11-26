// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'labor_allocation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LaborAllocation {
  Decimal get units;
  Decimal get overtimeHours;
  Decimal get overtimeShifts;
  Decimal get amount;
  String? get projectId;

  /// Create a copy of LaborAllocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LaborAllocationCopyWith<LaborAllocation> get copyWith =>
      _$LaborAllocationCopyWithImpl<LaborAllocation>(
        this as LaborAllocation,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LaborAllocation &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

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
    return 'LaborAllocation(units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, amount: $amount, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class $LaborAllocationCopyWith<$Res> {
  factory $LaborAllocationCopyWith(
    LaborAllocation value,
    $Res Function(LaborAllocation) _then,
  ) = _$LaborAllocationCopyWithImpl;
  @useResult
  $Res call({
    Decimal units,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    Decimal amount,
    String? projectId,
  });
}

/// @nodoc
class _$LaborAllocationCopyWithImpl<$Res>
    implements $LaborAllocationCopyWith<$Res> {
  _$LaborAllocationCopyWithImpl(this._self, this._then);

  final LaborAllocation _self;
  final $Res Function(LaborAllocation) _then;

  /// Create a copy of LaborAllocation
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

/// Adds pattern-matching-related methods to [LaborAllocation].
extension LaborAllocationPatterns on LaborAllocation {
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
    TResult Function(_LaborAllocation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LaborAllocation() when $default != null:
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
    TResult Function(_LaborAllocation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocation():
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
    TResult? Function(_LaborAllocation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocation() when $default != null:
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
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      Decimal amount,
      String? projectId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LaborAllocation() when $default != null:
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
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      Decimal amount,
      String? projectId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocation():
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
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      Decimal amount,
      String? projectId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LaborAllocation() when $default != null:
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

class _LaborAllocation implements LaborAllocation {
  const _LaborAllocation({
    required this.units,
    required this.overtimeHours,
    required this.overtimeShifts,
    required this.amount,
    this.projectId,
  });

  @override
  final Decimal units;
  @override
  final Decimal overtimeHours;
  @override
  final Decimal overtimeShifts;
  @override
  final Decimal amount;
  @override
  final String? projectId;

  /// Create a copy of LaborAllocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LaborAllocationCopyWith<_LaborAllocation> get copyWith =>
      __$LaborAllocationCopyWithImpl<_LaborAllocation>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LaborAllocation &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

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
    return 'LaborAllocation(units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, amount: $amount, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class _$LaborAllocationCopyWith<$Res>
    implements $LaborAllocationCopyWith<$Res> {
  factory _$LaborAllocationCopyWith(
    _LaborAllocation value,
    $Res Function(_LaborAllocation) _then,
  ) = __$LaborAllocationCopyWithImpl;
  @override
  @useResult
  $Res call({
    Decimal units,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    Decimal amount,
    String? projectId,
  });
}

/// @nodoc
class __$LaborAllocationCopyWithImpl<$Res>
    implements _$LaborAllocationCopyWith<$Res> {
  __$LaborAllocationCopyWithImpl(this._self, this._then);

  final _LaborAllocation _self;
  final $Res Function(_LaborAllocation) _then;

  /// Create a copy of LaborAllocation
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
      _LaborAllocation(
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
