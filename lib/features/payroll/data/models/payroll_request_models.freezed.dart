// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_request_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GeneratePayrollRequestModel {
  @DateOnlyConverter()
  DateTime get weekStart;
  List<String>? get employeeIds;
  String? get notes;

  /// Create a copy of GeneratePayrollRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GeneratePayrollRequestModelCopyWith<GeneratePayrollRequestModel>
  get copyWith =>
      _$GeneratePayrollRequestModelCopyWithImpl<GeneratePayrollRequestModel>(
        this as GeneratePayrollRequestModel,
        _$identity,
      );

  /// Serializes this GeneratePayrollRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GeneratePayrollRequestModel &&
            (identical(other.weekStart, weekStart) ||
                other.weekStart == weekStart) &&
            const DeepCollectionEquality().equals(
              other.employeeIds,
              employeeIds,
            ) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weekStart,
    const DeepCollectionEquality().hash(employeeIds),
    notes,
  );

  @override
  String toString() {
    return 'GeneratePayrollRequestModel(weekStart: $weekStart, employeeIds: $employeeIds, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $GeneratePayrollRequestModelCopyWith<$Res> {
  factory $GeneratePayrollRequestModelCopyWith(
    GeneratePayrollRequestModel value,
    $Res Function(GeneratePayrollRequestModel) _then,
  ) = _$GeneratePayrollRequestModelCopyWithImpl;
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime weekStart,
    List<String>? employeeIds,
    String? notes,
  });
}

/// @nodoc
class _$GeneratePayrollRequestModelCopyWithImpl<$Res>
    implements $GeneratePayrollRequestModelCopyWith<$Res> {
  _$GeneratePayrollRequestModelCopyWithImpl(this._self, this._then);

  final GeneratePayrollRequestModel _self;
  final $Res Function(GeneratePayrollRequestModel) _then;

  /// Create a copy of GeneratePayrollRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekStart = null,
    Object? employeeIds = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        weekStart: null == weekStart
            ? _self.weekStart
            : weekStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        employeeIds: freezed == employeeIds
            ? _self.employeeIds
            : employeeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [GeneratePayrollRequestModel].
extension GeneratePayrollRequestModelPatterns on GeneratePayrollRequestModel {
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
    TResult Function(_GeneratePayrollRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollRequestModel() when $default != null:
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
    TResult Function(_GeneratePayrollRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollRequestModel():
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
    TResult? Function(_GeneratePayrollRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollRequestModel() when $default != null:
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
      @DateOnlyConverter() DateTime weekStart,
      List<String>? employeeIds,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollRequestModel() when $default != null:
        return $default(_that.weekStart, _that.employeeIds, _that.notes);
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
      @DateOnlyConverter() DateTime weekStart,
      List<String>? employeeIds,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollRequestModel():
        return $default(_that.weekStart, _that.employeeIds, _that.notes);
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
      @DateOnlyConverter() DateTime weekStart,
      List<String>? employeeIds,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollRequestModel() when $default != null:
        return $default(_that.weekStart, _that.employeeIds, _that.notes);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GeneratePayrollRequestModel implements GeneratePayrollRequestModel {
  const _GeneratePayrollRequestModel({
    @DateOnlyConverter() required this.weekStart,
    final List<String>? employeeIds,
    this.notes,
  }) : _employeeIds = employeeIds;
  factory _GeneratePayrollRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GeneratePayrollRequestModelFromJson(json);

  @override
  @DateOnlyConverter()
  final DateTime weekStart;
  final List<String>? _employeeIds;
  @override
  List<String>? get employeeIds {
    final value = _employeeIds;
    if (value == null) return null;
    if (_employeeIds is EqualUnmodifiableListView) return _employeeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? notes;

  /// Create a copy of GeneratePayrollRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GeneratePayrollRequestModelCopyWith<_GeneratePayrollRequestModel>
  get copyWith =>
      __$GeneratePayrollRequestModelCopyWithImpl<_GeneratePayrollRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$GeneratePayrollRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GeneratePayrollRequestModel &&
            (identical(other.weekStart, weekStart) ||
                other.weekStart == weekStart) &&
            const DeepCollectionEquality().equals(
              other._employeeIds,
              _employeeIds,
            ) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weekStart,
    const DeepCollectionEquality().hash(_employeeIds),
    notes,
  );

  @override
  String toString() {
    return 'GeneratePayrollRequestModel(weekStart: $weekStart, employeeIds: $employeeIds, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$GeneratePayrollRequestModelCopyWith<$Res>
    implements $GeneratePayrollRequestModelCopyWith<$Res> {
  factory _$GeneratePayrollRequestModelCopyWith(
    _GeneratePayrollRequestModel value,
    $Res Function(_GeneratePayrollRequestModel) _then,
  ) = __$GeneratePayrollRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime weekStart,
    List<String>? employeeIds,
    String? notes,
  });
}

/// @nodoc
class __$GeneratePayrollRequestModelCopyWithImpl<$Res>
    implements _$GeneratePayrollRequestModelCopyWith<$Res> {
  __$GeneratePayrollRequestModelCopyWithImpl(this._self, this._then);

  final _GeneratePayrollRequestModel _self;
  final $Res Function(_GeneratePayrollRequestModel) _then;

  /// Create a copy of GeneratePayrollRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? weekStart = null,
    Object? employeeIds = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _GeneratePayrollRequestModel(
        weekStart: null == weekStart
            ? _self.weekStart
            : weekStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        employeeIds: freezed == employeeIds
            ? _self._employeeIds
            : employeeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$MarkPaidRequestModel {
  String get mode;
  @NullableDateOnlyConverter()
  DateTime? get paidDate;
  String? get cashAccountId;
  String? get paymentReference;

  /// Create a copy of MarkPaidRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkPaidRequestModelCopyWith<MarkPaidRequestModel> get copyWith =>
      _$MarkPaidRequestModelCopyWithImpl<MarkPaidRequestModel>(
        this as MarkPaidRequestModel,
        _$identity,
      );

  /// Serializes this MarkPaidRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkPaidRequestModel &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paymentReference, paymentReference) ||
                other.paymentReference == paymentReference));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, mode, paidDate, cashAccountId, paymentReference);

  @override
  String toString() {
    return 'MarkPaidRequestModel(mode: $mode, paidDate: $paidDate, cashAccountId: $cashAccountId, paymentReference: $paymentReference)';
  }
}

/// @nodoc
abstract mixin class $MarkPaidRequestModelCopyWith<$Res> {
  factory $MarkPaidRequestModelCopyWith(
    MarkPaidRequestModel value,
    $Res Function(MarkPaidRequestModel) _then,
  ) = _$MarkPaidRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String mode,
    @NullableDateOnlyConverter() DateTime? paidDate,
    String? cashAccountId,
    String? paymentReference,
  });
}

/// @nodoc
class _$MarkPaidRequestModelCopyWithImpl<$Res>
    implements $MarkPaidRequestModelCopyWith<$Res> {
  _$MarkPaidRequestModelCopyWithImpl(this._self, this._then);

  final MarkPaidRequestModel _self;
  final $Res Function(MarkPaidRequestModel) _then;

  /// Create a copy of MarkPaidRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mode = null,
    Object? paidDate = freezed,
    Object? cashAccountId = freezed,
    Object? paymentReference = freezed,
  }) {
    return _then(
      _self.copyWith(
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        paidDate: freezed == paidDate
            ? _self.paidDate
            : paidDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentReference: freezed == paymentReference
            ? _self.paymentReference
            : paymentReference // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MarkPaidRequestModel].
extension MarkPaidRequestModelPatterns on MarkPaidRequestModel {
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
    TResult Function(_MarkPaidRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarkPaidRequestModel() when $default != null:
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
    TResult Function(_MarkPaidRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPaidRequestModel():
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
    TResult? Function(_MarkPaidRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPaidRequestModel() when $default != null:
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
      String mode,
      @NullableDateOnlyConverter() DateTime? paidDate,
      String? cashAccountId,
      String? paymentReference,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarkPaidRequestModel() when $default != null:
        return $default(
          _that.mode,
          _that.paidDate,
          _that.cashAccountId,
          _that.paymentReference,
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
      String mode,
      @NullableDateOnlyConverter() DateTime? paidDate,
      String? cashAccountId,
      String? paymentReference,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPaidRequestModel():
        return $default(
          _that.mode,
          _that.paidDate,
          _that.cashAccountId,
          _that.paymentReference,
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
      String mode,
      @NullableDateOnlyConverter() DateTime? paidDate,
      String? cashAccountId,
      String? paymentReference,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPaidRequestModel() when $default != null:
        return $default(
          _that.mode,
          _that.paidDate,
          _that.cashAccountId,
          _that.paymentReference,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MarkPaidRequestModel implements MarkPaidRequestModel {
  const _MarkPaidRequestModel({
    required this.mode,
    @NullableDateOnlyConverter() this.paidDate,
    this.cashAccountId,
    this.paymentReference,
  });
  factory _MarkPaidRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MarkPaidRequestModelFromJson(json);

  @override
  final String mode;
  @override
  @NullableDateOnlyConverter()
  final DateTime? paidDate;
  @override
  final String? cashAccountId;
  @override
  final String? paymentReference;

  /// Create a copy of MarkPaidRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MarkPaidRequestModelCopyWith<_MarkPaidRequestModel> get copyWith =>
      __$MarkPaidRequestModelCopyWithImpl<_MarkPaidRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$MarkPaidRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MarkPaidRequestModel &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paymentReference, paymentReference) ||
                other.paymentReference == paymentReference));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, mode, paidDate, cashAccountId, paymentReference);

  @override
  String toString() {
    return 'MarkPaidRequestModel(mode: $mode, paidDate: $paidDate, cashAccountId: $cashAccountId, paymentReference: $paymentReference)';
  }
}

/// @nodoc
abstract mixin class _$MarkPaidRequestModelCopyWith<$Res>
    implements $MarkPaidRequestModelCopyWith<$Res> {
  factory _$MarkPaidRequestModelCopyWith(
    _MarkPaidRequestModel value,
    $Res Function(_MarkPaidRequestModel) _then,
  ) = __$MarkPaidRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String mode,
    @NullableDateOnlyConverter() DateTime? paidDate,
    String? cashAccountId,
    String? paymentReference,
  });
}

/// @nodoc
class __$MarkPaidRequestModelCopyWithImpl<$Res>
    implements _$MarkPaidRequestModelCopyWith<$Res> {
  __$MarkPaidRequestModelCopyWithImpl(this._self, this._then);

  final _MarkPaidRequestModel _self;
  final $Res Function(_MarkPaidRequestModel) _then;

  /// Create a copy of MarkPaidRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? mode = null,
    Object? paidDate = freezed,
    Object? cashAccountId = freezed,
    Object? paymentReference = freezed,
  }) {
    return _then(
      _MarkPaidRequestModel(
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        paidDate: freezed == paidDate
            ? _self.paidDate
            : paidDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentReference: freezed == paymentReference
            ? _self.paymentReference
            : paymentReference // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$CancelPaymentRequestModel {
  String get reason;

  /// Create a copy of CancelPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelPaymentRequestModelCopyWith<CancelPaymentRequestModel> get copyWith =>
      _$CancelPaymentRequestModelCopyWithImpl<CancelPaymentRequestModel>(
        this as CancelPaymentRequestModel,
        _$identity,
      );

  /// Serializes this CancelPaymentRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelPaymentRequestModel &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, reason);

  @override
  String toString() {
    return 'CancelPaymentRequestModel(reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $CancelPaymentRequestModelCopyWith<$Res> {
  factory $CancelPaymentRequestModelCopyWith(
    CancelPaymentRequestModel value,
    $Res Function(CancelPaymentRequestModel) _then,
  ) = _$CancelPaymentRequestModelCopyWithImpl;
  @useResult
  $Res call({String reason});
}

/// @nodoc
class _$CancelPaymentRequestModelCopyWithImpl<$Res>
    implements $CancelPaymentRequestModelCopyWith<$Res> {
  _$CancelPaymentRequestModelCopyWithImpl(this._self, this._then);

  final CancelPaymentRequestModel _self;
  final $Res Function(CancelPaymentRequestModel) _then;

  /// Create a copy of CancelPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reason = null}) {
    return _then(
      _self.copyWith(
        reason: null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CancelPaymentRequestModel].
extension CancelPaymentRequestModelPatterns on CancelPaymentRequestModel {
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
    TResult Function(_CancelPaymentRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CancelPaymentRequestModel() when $default != null:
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
    TResult Function(_CancelPaymentRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPaymentRequestModel():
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
    TResult? Function(_CancelPaymentRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPaymentRequestModel() when $default != null:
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
    TResult Function(String reason)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CancelPaymentRequestModel() when $default != null:
        return $default(_that.reason);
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
    TResult Function(String reason) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPaymentRequestModel():
        return $default(_that.reason);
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
    TResult? Function(String reason)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPaymentRequestModel() when $default != null:
        return $default(_that.reason);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CancelPaymentRequestModel implements CancelPaymentRequestModel {
  const _CancelPaymentRequestModel({required this.reason});
  factory _CancelPaymentRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CancelPaymentRequestModelFromJson(json);

  @override
  final String reason;

  /// Create a copy of CancelPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CancelPaymentRequestModelCopyWith<_CancelPaymentRequestModel>
  get copyWith =>
      __$CancelPaymentRequestModelCopyWithImpl<_CancelPaymentRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$CancelPaymentRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CancelPaymentRequestModel &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, reason);

  @override
  String toString() {
    return 'CancelPaymentRequestModel(reason: $reason)';
  }
}

/// @nodoc
abstract mixin class _$CancelPaymentRequestModelCopyWith<$Res>
    implements $CancelPaymentRequestModelCopyWith<$Res> {
  factory _$CancelPaymentRequestModelCopyWith(
    _CancelPaymentRequestModel value,
    $Res Function(_CancelPaymentRequestModel) _then,
  ) = __$CancelPaymentRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({String reason});
}

/// @nodoc
class __$CancelPaymentRequestModelCopyWithImpl<$Res>
    implements _$CancelPaymentRequestModelCopyWith<$Res> {
  __$CancelPaymentRequestModelCopyWithImpl(this._self, this._then);

  final _CancelPaymentRequestModel _self;
  final $Res Function(_CancelPaymentRequestModel) _then;

  /// Create a copy of CancelPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? reason = null}) {
    return _then(
      _CancelPaymentRequestModel(
        reason: null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
mixin _$PayrollDeductionRequestModel {
  String get employeeId;
  @DateOnlyConverter()
  DateTime get deductionDate;
  @DecimalConverter()
  Decimal get amount;
  String get reason;
  bool get isApproved;

  /// Create a copy of PayrollDeductionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollDeductionRequestModelCopyWith<PayrollDeductionRequestModel>
  get copyWith =>
      _$PayrollDeductionRequestModelCopyWithImpl<PayrollDeductionRequestModel>(
        this as PayrollDeductionRequestModel,
        _$identity,
      );

  /// Serializes this PayrollDeductionRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollDeductionRequestModel &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.deductionDate, deductionDate) ||
                other.deductionDate == deductionDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.isApproved, isApproved) ||
                other.isApproved == isApproved));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    deductionDate,
    amount,
    reason,
    isApproved,
  );

  @override
  String toString() {
    return 'PayrollDeductionRequestModel(employeeId: $employeeId, deductionDate: $deductionDate, amount: $amount, reason: $reason, isApproved: $isApproved)';
  }
}

/// @nodoc
abstract mixin class $PayrollDeductionRequestModelCopyWith<$Res> {
  factory $PayrollDeductionRequestModelCopyWith(
    PayrollDeductionRequestModel value,
    $Res Function(PayrollDeductionRequestModel) _then,
  ) = _$PayrollDeductionRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String employeeId,
    @DateOnlyConverter() DateTime deductionDate,
    @DecimalConverter() Decimal amount,
    String reason,
    bool isApproved,
  });
}

/// @nodoc
class _$PayrollDeductionRequestModelCopyWithImpl<$Res>
    implements $PayrollDeductionRequestModelCopyWith<$Res> {
  _$PayrollDeductionRequestModelCopyWithImpl(this._self, this._then);

  final PayrollDeductionRequestModel _self;
  final $Res Function(PayrollDeductionRequestModel) _then;

  /// Create a copy of PayrollDeductionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeId = null,
    Object? deductionDate = null,
    Object? amount = null,
    Object? reason = null,
    Object? isApproved = null,
  }) {
    return _then(
      _self.copyWith(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        deductionDate: null == deductionDate
            ? _self.deductionDate
            : deductionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reason: null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        isApproved: null == isApproved
            ? _self.isApproved
            : isApproved // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollDeductionRequestModel].
extension PayrollDeductionRequestModelPatterns on PayrollDeductionRequestModel {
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
    TResult Function(_PayrollDeductionRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionRequestModel() when $default != null:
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
    TResult Function(_PayrollDeductionRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionRequestModel():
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
    TResult? Function(_PayrollDeductionRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionRequestModel() when $default != null:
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
      @DateOnlyConverter() DateTime deductionDate,
      @DecimalConverter() Decimal amount,
      String reason,
      bool isApproved,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionRequestModel() when $default != null:
        return $default(
          _that.employeeId,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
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
      @DateOnlyConverter() DateTime deductionDate,
      @DecimalConverter() Decimal amount,
      String reason,
      bool isApproved,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionRequestModel():
        return $default(
          _that.employeeId,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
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
      @DateOnlyConverter() DateTime deductionDate,
      @DecimalConverter() Decimal amount,
      String reason,
      bool isApproved,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionRequestModel() when $default != null:
        return $default(
          _that.employeeId,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PayrollDeductionRequestModel implements PayrollDeductionRequestModel {
  const _PayrollDeductionRequestModel({
    required this.employeeId,
    @DateOnlyConverter() required this.deductionDate,
    @DecimalConverter() required this.amount,
    required this.reason,
    required this.isApproved,
  });
  factory _PayrollDeductionRequestModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollDeductionRequestModelFromJson(json);

  @override
  final String employeeId;
  @override
  @DateOnlyConverter()
  final DateTime deductionDate;
  @override
  @DecimalConverter()
  final Decimal amount;
  @override
  final String reason;
  @override
  final bool isApproved;

  /// Create a copy of PayrollDeductionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollDeductionRequestModelCopyWith<_PayrollDeductionRequestModel>
  get copyWith =>
      __$PayrollDeductionRequestModelCopyWithImpl<
        _PayrollDeductionRequestModel
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollDeductionRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollDeductionRequestModel &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.deductionDate, deductionDate) ||
                other.deductionDate == deductionDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.isApproved, isApproved) ||
                other.isApproved == isApproved));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    deductionDate,
    amount,
    reason,
    isApproved,
  );

  @override
  String toString() {
    return 'PayrollDeductionRequestModel(employeeId: $employeeId, deductionDate: $deductionDate, amount: $amount, reason: $reason, isApproved: $isApproved)';
  }
}

/// @nodoc
abstract mixin class _$PayrollDeductionRequestModelCopyWith<$Res>
    implements $PayrollDeductionRequestModelCopyWith<$Res> {
  factory _$PayrollDeductionRequestModelCopyWith(
    _PayrollDeductionRequestModel value,
    $Res Function(_PayrollDeductionRequestModel) _then,
  ) = __$PayrollDeductionRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String employeeId,
    @DateOnlyConverter() DateTime deductionDate,
    @DecimalConverter() Decimal amount,
    String reason,
    bool isApproved,
  });
}

/// @nodoc
class __$PayrollDeductionRequestModelCopyWithImpl<$Res>
    implements _$PayrollDeductionRequestModelCopyWith<$Res> {
  __$PayrollDeductionRequestModelCopyWithImpl(this._self, this._then);

  final _PayrollDeductionRequestModel _self;
  final $Res Function(_PayrollDeductionRequestModel) _then;

  /// Create a copy of PayrollDeductionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? employeeId = null,
    Object? deductionDate = null,
    Object? amount = null,
    Object? reason = null,
    Object? isApproved = null,
  }) {
    return _then(
      _PayrollDeductionRequestModel(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        deductionDate: null == deductionDate
            ? _self.deductionDate
            : deductionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reason: null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        isApproved: null == isApproved
            ? _self.isApproved
            : isApproved // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
