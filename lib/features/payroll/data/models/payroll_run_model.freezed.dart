// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_run_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollRunModel {
  String get id;
  @DateOnlyConverter()
  DateTime get weekStart;
  @DateOnlyConverter()
  DateTime get weekEnd;
  String get status;
  @DecimalConverter()
  Decimal get totalRegularPay;
  @DecimalConverter()
  Decimal get totalOtPay;
  @DecimalConverter()
  Decimal get totalAdvances;
  @DecimalConverter()
  Decimal get totalDeductions;
  @DecimalConverter()
  Decimal get totalNetPay;
  int get paymentCount;
  int get paidCount;
  @UtcDateTimeConverter()
  DateTime get generatedAtUtc;
  String? get approvedByUserId;
  @NullableUtcDateTimeConverter()
  DateTime? get approvedAtUtc;
  String? get notes;

  /// Create a copy of PayrollRunModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollRunModelCopyWith<PayrollRunModel> get copyWith =>
      _$PayrollRunModelCopyWithImpl<PayrollRunModel>(
        this as PayrollRunModel,
        _$identity,
      );

  /// Serializes this PayrollRunModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollRunModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.weekStart, weekStart) ||
                other.weekStart == weekStart) &&
            (identical(other.weekEnd, weekEnd) || other.weekEnd == weekEnd) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalRegularPay, totalRegularPay) ||
                other.totalRegularPay == totalRegularPay) &&
            (identical(other.totalOtPay, totalOtPay) ||
                other.totalOtPay == totalOtPay) &&
            (identical(other.totalAdvances, totalAdvances) ||
                other.totalAdvances == totalAdvances) &&
            (identical(other.totalDeductions, totalDeductions) ||
                other.totalDeductions == totalDeductions) &&
            (identical(other.totalNetPay, totalNetPay) ||
                other.totalNetPay == totalNetPay) &&
            (identical(other.paymentCount, paymentCount) ||
                other.paymentCount == paymentCount) &&
            (identical(other.paidCount, paidCount) ||
                other.paidCount == paidCount) &&
            (identical(other.generatedAtUtc, generatedAtUtc) ||
                other.generatedAtUtc == generatedAtUtc) &&
            (identical(other.approvedByUserId, approvedByUserId) ||
                other.approvedByUserId == approvedByUserId) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    weekStart,
    weekEnd,
    status,
    totalRegularPay,
    totalOtPay,
    totalAdvances,
    totalDeductions,
    totalNetPay,
    paymentCount,
    paidCount,
    generatedAtUtc,
    approvedByUserId,
    approvedAtUtc,
    notes,
  );

  @override
  String toString() {
    return 'PayrollRunModel(id: $id, weekStart: $weekStart, weekEnd: $weekEnd, status: $status, totalRegularPay: $totalRegularPay, totalOtPay: $totalOtPay, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNetPay: $totalNetPay, paymentCount: $paymentCount, paidCount: $paidCount, generatedAtUtc: $generatedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $PayrollRunModelCopyWith<$Res> {
  factory $PayrollRunModelCopyWith(
    PayrollRunModel value,
    $Res Function(PayrollRunModel) _then,
  ) = _$PayrollRunModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime weekStart,
    @DateOnlyConverter() DateTime weekEnd,
    String status,
    @DecimalConverter() Decimal totalRegularPay,
    @DecimalConverter() Decimal totalOtPay,
    @DecimalConverter() Decimal totalAdvances,
    @DecimalConverter() Decimal totalDeductions,
    @DecimalConverter() Decimal totalNetPay,
    int paymentCount,
    int paidCount,
    @UtcDateTimeConverter() DateTime generatedAtUtc,
    String? approvedByUserId,
    @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    String? notes,
  });
}

/// @nodoc
class _$PayrollRunModelCopyWithImpl<$Res>
    implements $PayrollRunModelCopyWith<$Res> {
  _$PayrollRunModelCopyWithImpl(this._self, this._then);

  final PayrollRunModel _self;
  final $Res Function(PayrollRunModel) _then;

  /// Create a copy of PayrollRunModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? weekStart = null,
    Object? weekEnd = null,
    Object? status = null,
    Object? totalRegularPay = null,
    Object? totalOtPay = null,
    Object? totalAdvances = null,
    Object? totalDeductions = null,
    Object? totalNetPay = null,
    Object? paymentCount = null,
    Object? paidCount = null,
    Object? generatedAtUtc = null,
    Object? approvedByUserId = freezed,
    Object? approvedAtUtc = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        weekStart: null == weekStart
            ? _self.weekStart
            : weekStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        weekEnd: null == weekEnd
            ? _self.weekEnd
            : weekEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        totalRegularPay: null == totalRegularPay
            ? _self.totalRegularPay
            : totalRegularPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalOtPay: null == totalOtPay
            ? _self.totalOtPay
            : totalOtPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalAdvances: null == totalAdvances
            ? _self.totalAdvances
            : totalAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalDeductions: null == totalDeductions
            ? _self.totalDeductions
            : totalDeductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalNetPay: null == totalNetPay
            ? _self.totalNetPay
            : totalNetPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        paymentCount: null == paymentCount
            ? _self.paymentCount
            : paymentCount // ignore: cast_nullable_to_non_nullable
                  as int,
        paidCount: null == paidCount
            ? _self.paidCount
            : paidCount // ignore: cast_nullable_to_non_nullable
                  as int,
        generatedAtUtc: null == generatedAtUtc
            ? _self.generatedAtUtc
            : generatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        approvedByUserId: freezed == approvedByUserId
            ? _self.approvedByUserId
            : approvedByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollRunModel].
extension PayrollRunModelPatterns on PayrollRunModel {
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
    TResult Function(_PayrollRunModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunModel() when $default != null:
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
    TResult Function(_PayrollRunModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunModel():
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
    TResult? Function(_PayrollRunModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunModel() when $default != null:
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
      @DateOnlyConverter() DateTime weekStart,
      @DateOnlyConverter() DateTime weekEnd,
      String status,
      @DecimalConverter() Decimal totalRegularPay,
      @DecimalConverter() Decimal totalOtPay,
      @DecimalConverter() Decimal totalAdvances,
      @DecimalConverter() Decimal totalDeductions,
      @DecimalConverter() Decimal totalNetPay,
      int paymentCount,
      int paidCount,
      @UtcDateTimeConverter() DateTime generatedAtUtc,
      String? approvedByUserId,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunModel() when $default != null:
        return $default(
          _that.id,
          _that.weekStart,
          _that.weekEnd,
          _that.status,
          _that.totalRegularPay,
          _that.totalOtPay,
          _that.totalAdvances,
          _that.totalDeductions,
          _that.totalNetPay,
          _that.paymentCount,
          _that.paidCount,
          _that.generatedAtUtc,
          _that.approvedByUserId,
          _that.approvedAtUtc,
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
      String id,
      @DateOnlyConverter() DateTime weekStart,
      @DateOnlyConverter() DateTime weekEnd,
      String status,
      @DecimalConverter() Decimal totalRegularPay,
      @DecimalConverter() Decimal totalOtPay,
      @DecimalConverter() Decimal totalAdvances,
      @DecimalConverter() Decimal totalDeductions,
      @DecimalConverter() Decimal totalNetPay,
      int paymentCount,
      int paidCount,
      @UtcDateTimeConverter() DateTime generatedAtUtc,
      String? approvedByUserId,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunModel():
        return $default(
          _that.id,
          _that.weekStart,
          _that.weekEnd,
          _that.status,
          _that.totalRegularPay,
          _that.totalOtPay,
          _that.totalAdvances,
          _that.totalDeductions,
          _that.totalNetPay,
          _that.paymentCount,
          _that.paidCount,
          _that.generatedAtUtc,
          _that.approvedByUserId,
          _that.approvedAtUtc,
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
      String id,
      @DateOnlyConverter() DateTime weekStart,
      @DateOnlyConverter() DateTime weekEnd,
      String status,
      @DecimalConverter() Decimal totalRegularPay,
      @DecimalConverter() Decimal totalOtPay,
      @DecimalConverter() Decimal totalAdvances,
      @DecimalConverter() Decimal totalDeductions,
      @DecimalConverter() Decimal totalNetPay,
      int paymentCount,
      int paidCount,
      @UtcDateTimeConverter() DateTime generatedAtUtc,
      String? approvedByUserId,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunModel() when $default != null:
        return $default(
          _that.id,
          _that.weekStart,
          _that.weekEnd,
          _that.status,
          _that.totalRegularPay,
          _that.totalOtPay,
          _that.totalAdvances,
          _that.totalDeductions,
          _that.totalNetPay,
          _that.paymentCount,
          _that.paidCount,
          _that.generatedAtUtc,
          _that.approvedByUserId,
          _that.approvedAtUtc,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PayrollRunModel extends PayrollRunModel {
  const _PayrollRunModel({
    required this.id,
    @DateOnlyConverter() required this.weekStart,
    @DateOnlyConverter() required this.weekEnd,
    required this.status,
    @DecimalConverter() required this.totalRegularPay,
    @DecimalConverter() required this.totalOtPay,
    @DecimalConverter() required this.totalAdvances,
    @DecimalConverter() required this.totalDeductions,
    @DecimalConverter() required this.totalNetPay,
    required this.paymentCount,
    required this.paidCount,
    @UtcDateTimeConverter() required this.generatedAtUtc,
    this.approvedByUserId,
    @NullableUtcDateTimeConverter() this.approvedAtUtc,
    this.notes,
  }) : super._();
  factory _PayrollRunModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollRunModelFromJson(json);

  @override
  final String id;
  @override
  @DateOnlyConverter()
  final DateTime weekStart;
  @override
  @DateOnlyConverter()
  final DateTime weekEnd;
  @override
  final String status;
  @override
  @DecimalConverter()
  final Decimal totalRegularPay;
  @override
  @DecimalConverter()
  final Decimal totalOtPay;
  @override
  @DecimalConverter()
  final Decimal totalAdvances;
  @override
  @DecimalConverter()
  final Decimal totalDeductions;
  @override
  @DecimalConverter()
  final Decimal totalNetPay;
  @override
  final int paymentCount;
  @override
  final int paidCount;
  @override
  @UtcDateTimeConverter()
  final DateTime generatedAtUtc;
  @override
  final String? approvedByUserId;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? approvedAtUtc;
  @override
  final String? notes;

  /// Create a copy of PayrollRunModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollRunModelCopyWith<_PayrollRunModel> get copyWith =>
      __$PayrollRunModelCopyWithImpl<_PayrollRunModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollRunModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollRunModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.weekStart, weekStart) ||
                other.weekStart == weekStart) &&
            (identical(other.weekEnd, weekEnd) || other.weekEnd == weekEnd) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalRegularPay, totalRegularPay) ||
                other.totalRegularPay == totalRegularPay) &&
            (identical(other.totalOtPay, totalOtPay) ||
                other.totalOtPay == totalOtPay) &&
            (identical(other.totalAdvances, totalAdvances) ||
                other.totalAdvances == totalAdvances) &&
            (identical(other.totalDeductions, totalDeductions) ||
                other.totalDeductions == totalDeductions) &&
            (identical(other.totalNetPay, totalNetPay) ||
                other.totalNetPay == totalNetPay) &&
            (identical(other.paymentCount, paymentCount) ||
                other.paymentCount == paymentCount) &&
            (identical(other.paidCount, paidCount) ||
                other.paidCount == paidCount) &&
            (identical(other.generatedAtUtc, generatedAtUtc) ||
                other.generatedAtUtc == generatedAtUtc) &&
            (identical(other.approvedByUserId, approvedByUserId) ||
                other.approvedByUserId == approvedByUserId) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    weekStart,
    weekEnd,
    status,
    totalRegularPay,
    totalOtPay,
    totalAdvances,
    totalDeductions,
    totalNetPay,
    paymentCount,
    paidCount,
    generatedAtUtc,
    approvedByUserId,
    approvedAtUtc,
    notes,
  );

  @override
  String toString() {
    return 'PayrollRunModel(id: $id, weekStart: $weekStart, weekEnd: $weekEnd, status: $status, totalRegularPay: $totalRegularPay, totalOtPay: $totalOtPay, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNetPay: $totalNetPay, paymentCount: $paymentCount, paidCount: $paidCount, generatedAtUtc: $generatedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$PayrollRunModelCopyWith<$Res>
    implements $PayrollRunModelCopyWith<$Res> {
  factory _$PayrollRunModelCopyWith(
    _PayrollRunModel value,
    $Res Function(_PayrollRunModel) _then,
  ) = __$PayrollRunModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime weekStart,
    @DateOnlyConverter() DateTime weekEnd,
    String status,
    @DecimalConverter() Decimal totalRegularPay,
    @DecimalConverter() Decimal totalOtPay,
    @DecimalConverter() Decimal totalAdvances,
    @DecimalConverter() Decimal totalDeductions,
    @DecimalConverter() Decimal totalNetPay,
    int paymentCount,
    int paidCount,
    @UtcDateTimeConverter() DateTime generatedAtUtc,
    String? approvedByUserId,
    @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    String? notes,
  });
}

/// @nodoc
class __$PayrollRunModelCopyWithImpl<$Res>
    implements _$PayrollRunModelCopyWith<$Res> {
  __$PayrollRunModelCopyWithImpl(this._self, this._then);

  final _PayrollRunModel _self;
  final $Res Function(_PayrollRunModel) _then;

  /// Create a copy of PayrollRunModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? weekStart = null,
    Object? weekEnd = null,
    Object? status = null,
    Object? totalRegularPay = null,
    Object? totalOtPay = null,
    Object? totalAdvances = null,
    Object? totalDeductions = null,
    Object? totalNetPay = null,
    Object? paymentCount = null,
    Object? paidCount = null,
    Object? generatedAtUtc = null,
    Object? approvedByUserId = freezed,
    Object? approvedAtUtc = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _PayrollRunModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        weekStart: null == weekStart
            ? _self.weekStart
            : weekStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        weekEnd: null == weekEnd
            ? _self.weekEnd
            : weekEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        totalRegularPay: null == totalRegularPay
            ? _self.totalRegularPay
            : totalRegularPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalOtPay: null == totalOtPay
            ? _self.totalOtPay
            : totalOtPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalAdvances: null == totalAdvances
            ? _self.totalAdvances
            : totalAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalDeductions: null == totalDeductions
            ? _self.totalDeductions
            : totalDeductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalNetPay: null == totalNetPay
            ? _self.totalNetPay
            : totalNetPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        paymentCount: null == paymentCount
            ? _self.paymentCount
            : paymentCount // ignore: cast_nullable_to_non_nullable
                  as int,
        paidCount: null == paidCount
            ? _self.paidCount
            : paidCount // ignore: cast_nullable_to_non_nullable
                  as int,
        generatedAtUtc: null == generatedAtUtc
            ? _self.generatedAtUtc
            : generatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        approvedByUserId: freezed == approvedByUserId
            ? _self.approvedByUserId
            : approvedByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
