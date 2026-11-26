// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_payment_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorPaymentRequestModel {
  @DateOnlyConverter()
  DateTime get paymentDate;
  @DecimalConverter()
  Decimal get amount;
  String get mode;
  String? get cashAccountId;
  String? get projectId;
  String? get reference;
  String? get notes;

  /// Create a copy of VendorPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorPaymentRequestModelCopyWith<VendorPaymentRequestModel> get copyWith =>
      _$VendorPaymentRequestModelCopyWithImpl<VendorPaymentRequestModel>(
        this as VendorPaymentRequestModel,
        _$identity,
      );

  /// Serializes this VendorPaymentRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorPaymentRequestModel &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    projectId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'VendorPaymentRequestModel(paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, projectId: $projectId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VendorPaymentRequestModelCopyWith<$Res> {
  factory $VendorPaymentRequestModelCopyWith(
    VendorPaymentRequestModel value,
    $Res Function(VendorPaymentRequestModel) _then,
  ) = _$VendorPaymentRequestModelCopyWithImpl;
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime paymentDate,
    @DecimalConverter() Decimal amount,
    String mode,
    String? cashAccountId,
    String? projectId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class _$VendorPaymentRequestModelCopyWithImpl<$Res>
    implements $VendorPaymentRequestModelCopyWith<$Res> {
  _$VendorPaymentRequestModelCopyWithImpl(this._self, this._then);

  final VendorPaymentRequestModel _self;
  final $Res Function(VendorPaymentRequestModel) _then;

  /// Create a copy of VendorPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = freezed,
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        paymentDate: null == paymentDate
            ? _self.paymentDate
            : paymentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reference: freezed == reference
            ? _self.reference
            : reference // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorPaymentRequestModel].
extension VendorPaymentRequestModelPatterns on VendorPaymentRequestModel {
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
    TResult Function(_VendorPaymentRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentRequestModel() when $default != null:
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
    TResult Function(_VendorPaymentRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentRequestModel():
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
    TResult? Function(_VendorPaymentRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentRequestModel() when $default != null:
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
      @DateOnlyConverter() DateTime paymentDate,
      @DecimalConverter() Decimal amount,
      String mode,
      String? cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentRequestModel() when $default != null:
        return $default(
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
          _that.notes,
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
      @DateOnlyConverter() DateTime paymentDate,
      @DecimalConverter() Decimal amount,
      String mode,
      String? cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentRequestModel():
        return $default(
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
          _that.notes,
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
      @DateOnlyConverter() DateTime paymentDate,
      @DecimalConverter() Decimal amount,
      String mode,
      String? cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentRequestModel() when $default != null:
        return $default(
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorPaymentRequestModel implements VendorPaymentRequestModel {
  const _VendorPaymentRequestModel({
    @DateOnlyConverter() required this.paymentDate,
    @DecimalConverter() required this.amount,
    required this.mode,
    required this.cashAccountId,
    required this.projectId,
    required this.reference,
    required this.notes,
  });
  factory _VendorPaymentRequestModel.fromJson(Map<String, dynamic> json) =>
      _$VendorPaymentRequestModelFromJson(json);

  @override
  @DateOnlyConverter()
  final DateTime paymentDate;
  @override
  @DecimalConverter()
  final Decimal amount;
  @override
  final String mode;
  @override
  final String? cashAccountId;
  @override
  final String? projectId;
  @override
  final String? reference;
  @override
  final String? notes;

  /// Create a copy of VendorPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorPaymentRequestModelCopyWith<_VendorPaymentRequestModel>
  get copyWith =>
      __$VendorPaymentRequestModelCopyWithImpl<_VendorPaymentRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$VendorPaymentRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorPaymentRequestModel &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    projectId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'VendorPaymentRequestModel(paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, projectId: $projectId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VendorPaymentRequestModelCopyWith<$Res>
    implements $VendorPaymentRequestModelCopyWith<$Res> {
  factory _$VendorPaymentRequestModelCopyWith(
    _VendorPaymentRequestModel value,
    $Res Function(_VendorPaymentRequestModel) _then,
  ) = __$VendorPaymentRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime paymentDate,
    @DecimalConverter() Decimal amount,
    String mode,
    String? cashAccountId,
    String? projectId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class __$VendorPaymentRequestModelCopyWithImpl<$Res>
    implements _$VendorPaymentRequestModelCopyWith<$Res> {
  __$VendorPaymentRequestModelCopyWithImpl(this._self, this._then);

  final _VendorPaymentRequestModel _self;
  final $Res Function(_VendorPaymentRequestModel) _then;

  /// Create a copy of VendorPaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = freezed,
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _VendorPaymentRequestModel(
        paymentDate: null == paymentDate
            ? _self.paymentDate
            : paymentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reference: freezed == reference
            ? _self.reference
            : reference // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
