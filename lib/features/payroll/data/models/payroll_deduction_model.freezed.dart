// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_deduction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollDeductionModel {
  String get id;
  String get employeeId;
  String get employeeName;
  @DateOnlyConverter()
  DateTime get deductionDate;
  @DecimalConverter()
  Decimal get amount;
  String get reason;
  bool get isApproved;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  String? get appliedToPaymentId;

  /// Create a copy of PayrollDeductionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollDeductionModelCopyWith<PayrollDeductionModel> get copyWith =>
      _$PayrollDeductionModelCopyWithImpl<PayrollDeductionModel>(
        this as PayrollDeductionModel,
        _$identity,
      );

  /// Serializes this PayrollDeductionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollDeductionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.deductionDate, deductionDate) ||
                other.deductionDate == deductionDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.isApproved, isApproved) ||
                other.isApproved == isApproved) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.appliedToPaymentId, appliedToPaymentId) ||
                other.appliedToPaymentId == appliedToPaymentId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeId,
    employeeName,
    deductionDate,
    amount,
    reason,
    isApproved,
    createdAtUtc,
    appliedToPaymentId,
  );

  @override
  String toString() {
    return 'PayrollDeductionModel(id: $id, employeeId: $employeeId, employeeName: $employeeName, deductionDate: $deductionDate, amount: $amount, reason: $reason, isApproved: $isApproved, createdAtUtc: $createdAtUtc, appliedToPaymentId: $appliedToPaymentId)';
  }
}

/// @nodoc
abstract mixin class $PayrollDeductionModelCopyWith<$Res> {
  factory $PayrollDeductionModelCopyWith(
    PayrollDeductionModel value,
    $Res Function(PayrollDeductionModel) _then,
  ) = _$PayrollDeductionModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String employeeId,
    String employeeName,
    @DateOnlyConverter() DateTime deductionDate,
    @DecimalConverter() Decimal amount,
    String reason,
    bool isApproved,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    String? appliedToPaymentId,
  });
}

/// @nodoc
class _$PayrollDeductionModelCopyWithImpl<$Res>
    implements $PayrollDeductionModelCopyWith<$Res> {
  _$PayrollDeductionModelCopyWithImpl(this._self, this._then);

  final PayrollDeductionModel _self;
  final $Res Function(PayrollDeductionModel) _then;

  /// Create a copy of PayrollDeductionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? employeeName = null,
    Object? deductionDate = null,
    Object? amount = null,
    Object? reason = null,
    Object? isApproved = null,
    Object? createdAtUtc = null,
    Object? appliedToPaymentId = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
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
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        appliedToPaymentId: freezed == appliedToPaymentId
            ? _self.appliedToPaymentId
            : appliedToPaymentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollDeductionModel].
extension PayrollDeductionModelPatterns on PayrollDeductionModel {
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
    TResult Function(_PayrollDeductionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionModel() when $default != null:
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
    TResult Function(_PayrollDeductionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionModel():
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
    TResult? Function(_PayrollDeductionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionModel() when $default != null:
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
      String employeeId,
      String employeeName,
      @DateOnlyConverter() DateTime deductionDate,
      @DecimalConverter() Decimal amount,
      String reason,
      bool isApproved,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? appliedToPaymentId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionModel() when $default != null:
        return $default(
          _that.id,
          _that.employeeId,
          _that.employeeName,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
          _that.createdAtUtc,
          _that.appliedToPaymentId,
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
      String employeeId,
      String employeeName,
      @DateOnlyConverter() DateTime deductionDate,
      @DecimalConverter() Decimal amount,
      String reason,
      bool isApproved,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? appliedToPaymentId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionModel():
        return $default(
          _that.id,
          _that.employeeId,
          _that.employeeName,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
          _that.createdAtUtc,
          _that.appliedToPaymentId,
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
      String employeeId,
      String employeeName,
      @DateOnlyConverter() DateTime deductionDate,
      @DecimalConverter() Decimal amount,
      String reason,
      bool isApproved,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? appliedToPaymentId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionModel() when $default != null:
        return $default(
          _that.id,
          _that.employeeId,
          _that.employeeName,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
          _that.createdAtUtc,
          _that.appliedToPaymentId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PayrollDeductionModel extends PayrollDeductionModel {
  const _PayrollDeductionModel({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    @DateOnlyConverter() required this.deductionDate,
    @DecimalConverter() required this.amount,
    required this.reason,
    required this.isApproved,
    @UtcDateTimeConverter() required this.createdAtUtc,
    this.appliedToPaymentId,
  }) : super._();
  factory _PayrollDeductionModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollDeductionModelFromJson(json);

  @override
  final String id;
  @override
  final String employeeId;
  @override
  final String employeeName;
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
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @override
  final String? appliedToPaymentId;

  /// Create a copy of PayrollDeductionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollDeductionModelCopyWith<_PayrollDeductionModel> get copyWith =>
      __$PayrollDeductionModelCopyWithImpl<_PayrollDeductionModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollDeductionModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollDeductionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.deductionDate, deductionDate) ||
                other.deductionDate == deductionDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.isApproved, isApproved) ||
                other.isApproved == isApproved) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.appliedToPaymentId, appliedToPaymentId) ||
                other.appliedToPaymentId == appliedToPaymentId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeId,
    employeeName,
    deductionDate,
    amount,
    reason,
    isApproved,
    createdAtUtc,
    appliedToPaymentId,
  );

  @override
  String toString() {
    return 'PayrollDeductionModel(id: $id, employeeId: $employeeId, employeeName: $employeeName, deductionDate: $deductionDate, amount: $amount, reason: $reason, isApproved: $isApproved, createdAtUtc: $createdAtUtc, appliedToPaymentId: $appliedToPaymentId)';
  }
}

/// @nodoc
abstract mixin class _$PayrollDeductionModelCopyWith<$Res>
    implements $PayrollDeductionModelCopyWith<$Res> {
  factory _$PayrollDeductionModelCopyWith(
    _PayrollDeductionModel value,
    $Res Function(_PayrollDeductionModel) _then,
  ) = __$PayrollDeductionModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String employeeId,
    String employeeName,
    @DateOnlyConverter() DateTime deductionDate,
    @DecimalConverter() Decimal amount,
    String reason,
    bool isApproved,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    String? appliedToPaymentId,
  });
}

/// @nodoc
class __$PayrollDeductionModelCopyWithImpl<$Res>
    implements _$PayrollDeductionModelCopyWith<$Res> {
  __$PayrollDeductionModelCopyWithImpl(this._self, this._then);

  final _PayrollDeductionModel _self;
  final $Res Function(_PayrollDeductionModel) _then;

  /// Create a copy of PayrollDeductionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? employeeName = null,
    Object? deductionDate = null,
    Object? amount = null,
    Object? reason = null,
    Object? isApproved = null,
    Object? createdAtUtc = null,
    Object? appliedToPaymentId = freezed,
  }) {
    return _then(
      _PayrollDeductionModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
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
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        appliedToPaymentId: freezed == appliedToPaymentId
            ? _self.appliedToPaymentId
            : appliedToPaymentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
