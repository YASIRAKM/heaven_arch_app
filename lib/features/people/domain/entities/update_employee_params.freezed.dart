// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_employee_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateEmployeeParams {
  String get employeeId;
  EmployeeDraft get draft;

  /// Create a copy of UpdateEmployeeParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateEmployeeParamsCopyWith<UpdateEmployeeParams> get copyWith =>
      _$UpdateEmployeeParamsCopyWithImpl<UpdateEmployeeParams>(
        this as UpdateEmployeeParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateEmployeeParams &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, employeeId, draft);

  @override
  String toString() {
    return 'UpdateEmployeeParams(employeeId: $employeeId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class $UpdateEmployeeParamsCopyWith<$Res> {
  factory $UpdateEmployeeParamsCopyWith(
    UpdateEmployeeParams value,
    $Res Function(UpdateEmployeeParams) _then,
  ) = _$UpdateEmployeeParamsCopyWithImpl;
  @useResult
  $Res call({String employeeId, EmployeeDraft draft});

  $EmployeeDraftCopyWith<$Res> get draft;
}

/// @nodoc
class _$UpdateEmployeeParamsCopyWithImpl<$Res>
    implements $UpdateEmployeeParamsCopyWith<$Res> {
  _$UpdateEmployeeParamsCopyWithImpl(this._self, this._then);

  final UpdateEmployeeParams _self;
  final $Res Function(UpdateEmployeeParams) _then;

  /// Create a copy of UpdateEmployeeParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? employeeId = null, Object? draft = null}) {
    return _then(
      _self.copyWith(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as EmployeeDraft,
      ),
    );
  }

  /// Create a copy of UpdateEmployeeParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EmployeeDraftCopyWith<$Res> get draft {
    return $EmployeeDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UpdateEmployeeParams].
extension UpdateEmployeeParamsPatterns on UpdateEmployeeParams {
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
    TResult Function(_UpdateEmployeeParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpdateEmployeeParams() when $default != null:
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
    TResult Function(_UpdateEmployeeParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateEmployeeParams():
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
    TResult? Function(_UpdateEmployeeParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateEmployeeParams() when $default != null:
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
    TResult Function(String employeeId, EmployeeDraft draft)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpdateEmployeeParams() when $default != null:
        return $default(_that.employeeId, _that.draft);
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
    TResult Function(String employeeId, EmployeeDraft draft) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateEmployeeParams():
        return $default(_that.employeeId, _that.draft);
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
    TResult? Function(String employeeId, EmployeeDraft draft)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateEmployeeParams() when $default != null:
        return $default(_that.employeeId, _that.draft);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UpdateEmployeeParams implements UpdateEmployeeParams {
  const _UpdateEmployeeParams({required this.employeeId, required this.draft});

  @override
  final String employeeId;
  @override
  final EmployeeDraft draft;

  /// Create a copy of UpdateEmployeeParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateEmployeeParamsCopyWith<_UpdateEmployeeParams> get copyWith =>
      __$UpdateEmployeeParamsCopyWithImpl<_UpdateEmployeeParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpdateEmployeeParams &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, employeeId, draft);

  @override
  String toString() {
    return 'UpdateEmployeeParams(employeeId: $employeeId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class _$UpdateEmployeeParamsCopyWith<$Res>
    implements $UpdateEmployeeParamsCopyWith<$Res> {
  factory _$UpdateEmployeeParamsCopyWith(
    _UpdateEmployeeParams value,
    $Res Function(_UpdateEmployeeParams) _then,
  ) = __$UpdateEmployeeParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String employeeId, EmployeeDraft draft});

  @override
  $EmployeeDraftCopyWith<$Res> get draft;
}

/// @nodoc
class __$UpdateEmployeeParamsCopyWithImpl<$Res>
    implements _$UpdateEmployeeParamsCopyWith<$Res> {
  __$UpdateEmployeeParamsCopyWithImpl(this._self, this._then);

  final _UpdateEmployeeParams _self;
  final $Res Function(_UpdateEmployeeParams) _then;

  /// Create a copy of UpdateEmployeeParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? employeeId = null, Object? draft = null}) {
    return _then(
      _UpdateEmployeeParams(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as EmployeeDraft,
      ),
    );
  }

  /// Create a copy of UpdateEmployeeParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EmployeeDraftCopyWith<$Res> get draft {
    return $EmployeeDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}
