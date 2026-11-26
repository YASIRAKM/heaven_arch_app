// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_payment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollPaymentModel {
  String get id;
  String get payrollRunId;
  String get employeeId;
  String get employeeName;
  String get wageType;
  @DecimalConverter()
  Decimal get dailyRate;
  @DecimalConverter()
  Decimal get hourlyOtRate;
  @DecimalConverter()
  Decimal get shiftOtRate;
  @DecimalConverter()
  Decimal get payableUnits;
  @DecimalConverter()
  Decimal get regularPay;
  @DecimalConverter()
  Decimal get overtimeHours;
  @DecimalConverter()
  Decimal get overtimeShifts;
  @DecimalConverter()
  Decimal get otPay;
  @DecimalConverter()
  Decimal get grossPay;
  @DecimalConverter()
  Decimal get advances;
  @DecimalConverter()
  Decimal get deductions;
  @DecimalConverter()
  Decimal get netPay;
  List<String> get attendanceIds;
  List<LaborAllocationModel> get allocations;
  String get status;
  String? get payee;
  String? get calculationNotes;
  @NullableDateOnlyConverter()
  DateTime? get paidDate;
  @NullableUtcDateTimeConverter()
  DateTime? get paidAtUtc;
  String? get paymentMode;
  String? get cashAccountId;
  String? get paymentReference;
  @NullableUtcDateTimeConverter()
  DateTime? get cancelledAtUtc;
  String? get cancelReason;

  /// Create a copy of PayrollPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollPaymentModelCopyWith<PayrollPaymentModel> get copyWith =>
      _$PayrollPaymentModelCopyWithImpl<PayrollPaymentModel>(
        this as PayrollPaymentModel,
        _$identity,
      );

  /// Serializes this PayrollPaymentModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollPaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.payrollRunId, payrollRunId) ||
                other.payrollRunId == payrollRunId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.wageType, wageType) ||
                other.wageType == wageType) &&
            (identical(other.dailyRate, dailyRate) ||
                other.dailyRate == dailyRate) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.payableUnits, payableUnits) ||
                other.payableUnits == payableUnits) &&
            (identical(other.regularPay, regularPay) ||
                other.regularPay == regularPay) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.otPay, otPay) || other.otPay == otPay) &&
            (identical(other.grossPay, grossPay) ||
                other.grossPay == grossPay) &&
            (identical(other.advances, advances) ||
                other.advances == advances) &&
            (identical(other.deductions, deductions) ||
                other.deductions == deductions) &&
            (identical(other.netPay, netPay) || other.netPay == netPay) &&
            const DeepCollectionEquality().equals(
              other.attendanceIds,
              attendanceIds,
            ) &&
            const DeepCollectionEquality().equals(
              other.allocations,
              allocations,
            ) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.calculationNotes, calculationNotes) ||
                other.calculationNotes == calculationNotes) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.paidAtUtc, paidAtUtc) ||
                other.paidAtUtc == paidAtUtc) &&
            (identical(other.paymentMode, paymentMode) ||
                other.paymentMode == paymentMode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paymentReference, paymentReference) ||
                other.paymentReference == paymentReference) &&
            (identical(other.cancelledAtUtc, cancelledAtUtc) ||
                other.cancelledAtUtc == cancelledAtUtc) &&
            (identical(other.cancelReason, cancelReason) ||
                other.cancelReason == cancelReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    payrollRunId,
    employeeId,
    employeeName,
    wageType,
    dailyRate,
    hourlyOtRate,
    shiftOtRate,
    payableUnits,
    regularPay,
    overtimeHours,
    overtimeShifts,
    otPay,
    grossPay,
    advances,
    deductions,
    netPay,
    const DeepCollectionEquality().hash(attendanceIds),
    const DeepCollectionEquality().hash(allocations),
    status,
    payee,
    calculationNotes,
    paidDate,
    paidAtUtc,
    paymentMode,
    cashAccountId,
    paymentReference,
    cancelledAtUtc,
    cancelReason,
  ]);

  @override
  String toString() {
    return 'PayrollPaymentModel(id: $id, payrollRunId: $payrollRunId, employeeId: $employeeId, employeeName: $employeeName, wageType: $wageType, dailyRate: $dailyRate, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, payableUnits: $payableUnits, regularPay: $regularPay, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, otPay: $otPay, grossPay: $grossPay, advances: $advances, deductions: $deductions, netPay: $netPay, attendanceIds: $attendanceIds, allocations: $allocations, status: $status, payee: $payee, calculationNotes: $calculationNotes, paidDate: $paidDate, paidAtUtc: $paidAtUtc, paymentMode: $paymentMode, cashAccountId: $cashAccountId, paymentReference: $paymentReference, cancelledAtUtc: $cancelledAtUtc, cancelReason: $cancelReason)';
  }
}

/// @nodoc
abstract mixin class $PayrollPaymentModelCopyWith<$Res> {
  factory $PayrollPaymentModelCopyWith(
    PayrollPaymentModel value,
    $Res Function(PayrollPaymentModel) _then,
  ) = _$PayrollPaymentModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String payrollRunId,
    String employeeId,
    String employeeName,
    String wageType,
    @DecimalConverter() Decimal dailyRate,
    @DecimalConverter() Decimal hourlyOtRate,
    @DecimalConverter() Decimal shiftOtRate,
    @DecimalConverter() Decimal payableUnits,
    @DecimalConverter() Decimal regularPay,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    @DecimalConverter() Decimal otPay,
    @DecimalConverter() Decimal grossPay,
    @DecimalConverter() Decimal advances,
    @DecimalConverter() Decimal deductions,
    @DecimalConverter() Decimal netPay,
    List<String> attendanceIds,
    List<LaborAllocationModel> allocations,
    String status,
    String? payee,
    String? calculationNotes,
    @NullableDateOnlyConverter() DateTime? paidDate,
    @NullableUtcDateTimeConverter() DateTime? paidAtUtc,
    String? paymentMode,
    String? cashAccountId,
    String? paymentReference,
    @NullableUtcDateTimeConverter() DateTime? cancelledAtUtc,
    String? cancelReason,
  });
}

/// @nodoc
class _$PayrollPaymentModelCopyWithImpl<$Res>
    implements $PayrollPaymentModelCopyWith<$Res> {
  _$PayrollPaymentModelCopyWithImpl(this._self, this._then);

  final PayrollPaymentModel _self;
  final $Res Function(PayrollPaymentModel) _then;

  /// Create a copy of PayrollPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? payrollRunId = null,
    Object? employeeId = null,
    Object? employeeName = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? payableUnits = null,
    Object? regularPay = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? otPay = null,
    Object? grossPay = null,
    Object? advances = null,
    Object? deductions = null,
    Object? netPay = null,
    Object? attendanceIds = null,
    Object? allocations = null,
    Object? status = null,
    Object? payee = freezed,
    Object? calculationNotes = freezed,
    Object? paidDate = freezed,
    Object? paidAtUtc = freezed,
    Object? paymentMode = freezed,
    Object? cashAccountId = freezed,
    Object? paymentReference = freezed,
    Object? cancelledAtUtc = freezed,
    Object? cancelReason = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        payrollRunId: null == payrollRunId
            ? _self.payrollRunId
            : payrollRunId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        wageType: null == wageType
            ? _self.wageType
            : wageType // ignore: cast_nullable_to_non_nullable
                  as String,
        dailyRate: null == dailyRate
            ? _self.dailyRate
            : dailyRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        hourlyOtRate: null == hourlyOtRate
            ? _self.hourlyOtRate
            : hourlyOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        shiftOtRate: null == shiftOtRate
            ? _self.shiftOtRate
            : shiftOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        payableUnits: null == payableUnits
            ? _self.payableUnits
            : payableUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        regularPay: null == regularPay
            ? _self.regularPay
            : regularPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otPay: null == otPay
            ? _self.otPay
            : otPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grossPay: null == grossPay
            ? _self.grossPay
            : grossPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        advances: null == advances
            ? _self.advances
            : advances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        deductions: null == deductions
            ? _self.deductions
            : deductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netPay: null == netPay
            ? _self.netPay
            : netPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        attendanceIds: null == attendanceIds
            ? _self.attendanceIds
            : attendanceIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        allocations: null == allocations
            ? _self.allocations
            : allocations // ignore: cast_nullable_to_non_nullable
                  as List<LaborAllocationModel>,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        payee: freezed == payee
            ? _self.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String?,
        calculationNotes: freezed == calculationNotes
            ? _self.calculationNotes
            : calculationNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
        paidDate: freezed == paidDate
            ? _self.paidDate
            : paidDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        paidAtUtc: freezed == paidAtUtc
            ? _self.paidAtUtc
            : paidAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        paymentMode: freezed == paymentMode
            ? _self.paymentMode
            : paymentMode // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentReference: freezed == paymentReference
            ? _self.paymentReference
            : paymentReference // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelledAtUtc: freezed == cancelledAtUtc
            ? _self.cancelledAtUtc
            : cancelledAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelReason: freezed == cancelReason
            ? _self.cancelReason
            : cancelReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollPaymentModel].
extension PayrollPaymentModelPatterns on PayrollPaymentModel {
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
    TResult Function(_PayrollPaymentModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollPaymentModel() when $default != null:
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
    TResult Function(_PayrollPaymentModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollPaymentModel():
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
    TResult? Function(_PayrollPaymentModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollPaymentModel() when $default != null:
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
      String payrollRunId,
      String employeeId,
      String employeeName,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      @DecimalConverter() Decimal payableUnits,
      @DecimalConverter() Decimal regularPay,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal otPay,
      @DecimalConverter() Decimal grossPay,
      @DecimalConverter() Decimal advances,
      @DecimalConverter() Decimal deductions,
      @DecimalConverter() Decimal netPay,
      List<String> attendanceIds,
      List<LaborAllocationModel> allocations,
      String status,
      String? payee,
      String? calculationNotes,
      @NullableDateOnlyConverter() DateTime? paidDate,
      @NullableUtcDateTimeConverter() DateTime? paidAtUtc,
      String? paymentMode,
      String? cashAccountId,
      String? paymentReference,
      @NullableUtcDateTimeConverter() DateTime? cancelledAtUtc,
      String? cancelReason,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollPaymentModel() when $default != null:
        return $default(
          _that.id,
          _that.payrollRunId,
          _that.employeeId,
          _that.employeeName,
          _that.wageType,
          _that.dailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payableUnits,
          _that.regularPay,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.otPay,
          _that.grossPay,
          _that.advances,
          _that.deductions,
          _that.netPay,
          _that.attendanceIds,
          _that.allocations,
          _that.status,
          _that.payee,
          _that.calculationNotes,
          _that.paidDate,
          _that.paidAtUtc,
          _that.paymentMode,
          _that.cashAccountId,
          _that.paymentReference,
          _that.cancelledAtUtc,
          _that.cancelReason,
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
      String payrollRunId,
      String employeeId,
      String employeeName,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      @DecimalConverter() Decimal payableUnits,
      @DecimalConverter() Decimal regularPay,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal otPay,
      @DecimalConverter() Decimal grossPay,
      @DecimalConverter() Decimal advances,
      @DecimalConverter() Decimal deductions,
      @DecimalConverter() Decimal netPay,
      List<String> attendanceIds,
      List<LaborAllocationModel> allocations,
      String status,
      String? payee,
      String? calculationNotes,
      @NullableDateOnlyConverter() DateTime? paidDate,
      @NullableUtcDateTimeConverter() DateTime? paidAtUtc,
      String? paymentMode,
      String? cashAccountId,
      String? paymentReference,
      @NullableUtcDateTimeConverter() DateTime? cancelledAtUtc,
      String? cancelReason,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollPaymentModel():
        return $default(
          _that.id,
          _that.payrollRunId,
          _that.employeeId,
          _that.employeeName,
          _that.wageType,
          _that.dailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payableUnits,
          _that.regularPay,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.otPay,
          _that.grossPay,
          _that.advances,
          _that.deductions,
          _that.netPay,
          _that.attendanceIds,
          _that.allocations,
          _that.status,
          _that.payee,
          _that.calculationNotes,
          _that.paidDate,
          _that.paidAtUtc,
          _that.paymentMode,
          _that.cashAccountId,
          _that.paymentReference,
          _that.cancelledAtUtc,
          _that.cancelReason,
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
      String payrollRunId,
      String employeeId,
      String employeeName,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      @DecimalConverter() Decimal payableUnits,
      @DecimalConverter() Decimal regularPay,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal otPay,
      @DecimalConverter() Decimal grossPay,
      @DecimalConverter() Decimal advances,
      @DecimalConverter() Decimal deductions,
      @DecimalConverter() Decimal netPay,
      List<String> attendanceIds,
      List<LaborAllocationModel> allocations,
      String status,
      String? payee,
      String? calculationNotes,
      @NullableDateOnlyConverter() DateTime? paidDate,
      @NullableUtcDateTimeConverter() DateTime? paidAtUtc,
      String? paymentMode,
      String? cashAccountId,
      String? paymentReference,
      @NullableUtcDateTimeConverter() DateTime? cancelledAtUtc,
      String? cancelReason,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollPaymentModel() when $default != null:
        return $default(
          _that.id,
          _that.payrollRunId,
          _that.employeeId,
          _that.employeeName,
          _that.wageType,
          _that.dailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payableUnits,
          _that.regularPay,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.otPay,
          _that.grossPay,
          _that.advances,
          _that.deductions,
          _that.netPay,
          _that.attendanceIds,
          _that.allocations,
          _that.status,
          _that.payee,
          _that.calculationNotes,
          _that.paidDate,
          _that.paidAtUtc,
          _that.paymentMode,
          _that.cashAccountId,
          _that.paymentReference,
          _that.cancelledAtUtc,
          _that.cancelReason,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PayrollPaymentModel extends PayrollPaymentModel {
  const _PayrollPaymentModel({
    required this.id,
    required this.payrollRunId,
    required this.employeeId,
    required this.employeeName,
    required this.wageType,
    @DecimalConverter() required this.dailyRate,
    @DecimalConverter() required this.hourlyOtRate,
    @DecimalConverter() required this.shiftOtRate,
    @DecimalConverter() required this.payableUnits,
    @DecimalConverter() required this.regularPay,
    @DecimalConverter() required this.overtimeHours,
    @DecimalConverter() required this.overtimeShifts,
    @DecimalConverter() required this.otPay,
    @DecimalConverter() required this.grossPay,
    @DecimalConverter() required this.advances,
    @DecimalConverter() required this.deductions,
    @DecimalConverter() required this.netPay,
    required final List<String> attendanceIds,
    required final List<LaborAllocationModel> allocations,
    required this.status,
    this.payee,
    this.calculationNotes,
    @NullableDateOnlyConverter() this.paidDate,
    @NullableUtcDateTimeConverter() this.paidAtUtc,
    this.paymentMode,
    this.cashAccountId,
    this.paymentReference,
    @NullableUtcDateTimeConverter() this.cancelledAtUtc,
    this.cancelReason,
  }) : _attendanceIds = attendanceIds,
       _allocations = allocations,
       super._();
  factory _PayrollPaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollPaymentModelFromJson(json);

  @override
  final String id;
  @override
  final String payrollRunId;
  @override
  final String employeeId;
  @override
  final String employeeName;
  @override
  final String wageType;
  @override
  @DecimalConverter()
  final Decimal dailyRate;
  @override
  @DecimalConverter()
  final Decimal hourlyOtRate;
  @override
  @DecimalConverter()
  final Decimal shiftOtRate;
  @override
  @DecimalConverter()
  final Decimal payableUnits;
  @override
  @DecimalConverter()
  final Decimal regularPay;
  @override
  @DecimalConverter()
  final Decimal overtimeHours;
  @override
  @DecimalConverter()
  final Decimal overtimeShifts;
  @override
  @DecimalConverter()
  final Decimal otPay;
  @override
  @DecimalConverter()
  final Decimal grossPay;
  @override
  @DecimalConverter()
  final Decimal advances;
  @override
  @DecimalConverter()
  final Decimal deductions;
  @override
  @DecimalConverter()
  final Decimal netPay;
  final List<String> _attendanceIds;
  @override
  List<String> get attendanceIds {
    if (_attendanceIds is EqualUnmodifiableListView) return _attendanceIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attendanceIds);
  }

  final List<LaborAllocationModel> _allocations;
  @override
  List<LaborAllocationModel> get allocations {
    if (_allocations is EqualUnmodifiableListView) return _allocations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allocations);
  }

  @override
  final String status;
  @override
  final String? payee;
  @override
  final String? calculationNotes;
  @override
  @NullableDateOnlyConverter()
  final DateTime? paidDate;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? paidAtUtc;
  @override
  final String? paymentMode;
  @override
  final String? cashAccountId;
  @override
  final String? paymentReference;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? cancelledAtUtc;
  @override
  final String? cancelReason;

  /// Create a copy of PayrollPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollPaymentModelCopyWith<_PayrollPaymentModel> get copyWith =>
      __$PayrollPaymentModelCopyWithImpl<_PayrollPaymentModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollPaymentModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollPaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.payrollRunId, payrollRunId) ||
                other.payrollRunId == payrollRunId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.wageType, wageType) ||
                other.wageType == wageType) &&
            (identical(other.dailyRate, dailyRate) ||
                other.dailyRate == dailyRate) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.payableUnits, payableUnits) ||
                other.payableUnits == payableUnits) &&
            (identical(other.regularPay, regularPay) ||
                other.regularPay == regularPay) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.otPay, otPay) || other.otPay == otPay) &&
            (identical(other.grossPay, grossPay) ||
                other.grossPay == grossPay) &&
            (identical(other.advances, advances) ||
                other.advances == advances) &&
            (identical(other.deductions, deductions) ||
                other.deductions == deductions) &&
            (identical(other.netPay, netPay) || other.netPay == netPay) &&
            const DeepCollectionEquality().equals(
              other._attendanceIds,
              _attendanceIds,
            ) &&
            const DeepCollectionEquality().equals(
              other._allocations,
              _allocations,
            ) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.calculationNotes, calculationNotes) ||
                other.calculationNotes == calculationNotes) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.paidAtUtc, paidAtUtc) ||
                other.paidAtUtc == paidAtUtc) &&
            (identical(other.paymentMode, paymentMode) ||
                other.paymentMode == paymentMode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paymentReference, paymentReference) ||
                other.paymentReference == paymentReference) &&
            (identical(other.cancelledAtUtc, cancelledAtUtc) ||
                other.cancelledAtUtc == cancelledAtUtc) &&
            (identical(other.cancelReason, cancelReason) ||
                other.cancelReason == cancelReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    payrollRunId,
    employeeId,
    employeeName,
    wageType,
    dailyRate,
    hourlyOtRate,
    shiftOtRate,
    payableUnits,
    regularPay,
    overtimeHours,
    overtimeShifts,
    otPay,
    grossPay,
    advances,
    deductions,
    netPay,
    const DeepCollectionEquality().hash(_attendanceIds),
    const DeepCollectionEquality().hash(_allocations),
    status,
    payee,
    calculationNotes,
    paidDate,
    paidAtUtc,
    paymentMode,
    cashAccountId,
    paymentReference,
    cancelledAtUtc,
    cancelReason,
  ]);

  @override
  String toString() {
    return 'PayrollPaymentModel(id: $id, payrollRunId: $payrollRunId, employeeId: $employeeId, employeeName: $employeeName, wageType: $wageType, dailyRate: $dailyRate, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, payableUnits: $payableUnits, regularPay: $regularPay, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, otPay: $otPay, grossPay: $grossPay, advances: $advances, deductions: $deductions, netPay: $netPay, attendanceIds: $attendanceIds, allocations: $allocations, status: $status, payee: $payee, calculationNotes: $calculationNotes, paidDate: $paidDate, paidAtUtc: $paidAtUtc, paymentMode: $paymentMode, cashAccountId: $cashAccountId, paymentReference: $paymentReference, cancelledAtUtc: $cancelledAtUtc, cancelReason: $cancelReason)';
  }
}

/// @nodoc
abstract mixin class _$PayrollPaymentModelCopyWith<$Res>
    implements $PayrollPaymentModelCopyWith<$Res> {
  factory _$PayrollPaymentModelCopyWith(
    _PayrollPaymentModel value,
    $Res Function(_PayrollPaymentModel) _then,
  ) = __$PayrollPaymentModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String payrollRunId,
    String employeeId,
    String employeeName,
    String wageType,
    @DecimalConverter() Decimal dailyRate,
    @DecimalConverter() Decimal hourlyOtRate,
    @DecimalConverter() Decimal shiftOtRate,
    @DecimalConverter() Decimal payableUnits,
    @DecimalConverter() Decimal regularPay,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    @DecimalConverter() Decimal otPay,
    @DecimalConverter() Decimal grossPay,
    @DecimalConverter() Decimal advances,
    @DecimalConverter() Decimal deductions,
    @DecimalConverter() Decimal netPay,
    List<String> attendanceIds,
    List<LaborAllocationModel> allocations,
    String status,
    String? payee,
    String? calculationNotes,
    @NullableDateOnlyConverter() DateTime? paidDate,
    @NullableUtcDateTimeConverter() DateTime? paidAtUtc,
    String? paymentMode,
    String? cashAccountId,
    String? paymentReference,
    @NullableUtcDateTimeConverter() DateTime? cancelledAtUtc,
    String? cancelReason,
  });
}

/// @nodoc
class __$PayrollPaymentModelCopyWithImpl<$Res>
    implements _$PayrollPaymentModelCopyWith<$Res> {
  __$PayrollPaymentModelCopyWithImpl(this._self, this._then);

  final _PayrollPaymentModel _self;
  final $Res Function(_PayrollPaymentModel) _then;

  /// Create a copy of PayrollPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? payrollRunId = null,
    Object? employeeId = null,
    Object? employeeName = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? payableUnits = null,
    Object? regularPay = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? otPay = null,
    Object? grossPay = null,
    Object? advances = null,
    Object? deductions = null,
    Object? netPay = null,
    Object? attendanceIds = null,
    Object? allocations = null,
    Object? status = null,
    Object? payee = freezed,
    Object? calculationNotes = freezed,
    Object? paidDate = freezed,
    Object? paidAtUtc = freezed,
    Object? paymentMode = freezed,
    Object? cashAccountId = freezed,
    Object? paymentReference = freezed,
    Object? cancelledAtUtc = freezed,
    Object? cancelReason = freezed,
  }) {
    return _then(
      _PayrollPaymentModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        payrollRunId: null == payrollRunId
            ? _self.payrollRunId
            : payrollRunId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        wageType: null == wageType
            ? _self.wageType
            : wageType // ignore: cast_nullable_to_non_nullable
                  as String,
        dailyRate: null == dailyRate
            ? _self.dailyRate
            : dailyRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        hourlyOtRate: null == hourlyOtRate
            ? _self.hourlyOtRate
            : hourlyOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        shiftOtRate: null == shiftOtRate
            ? _self.shiftOtRate
            : shiftOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        payableUnits: null == payableUnits
            ? _self.payableUnits
            : payableUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        regularPay: null == regularPay
            ? _self.regularPay
            : regularPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otPay: null == otPay
            ? _self.otPay
            : otPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grossPay: null == grossPay
            ? _self.grossPay
            : grossPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        advances: null == advances
            ? _self.advances
            : advances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        deductions: null == deductions
            ? _self.deductions
            : deductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netPay: null == netPay
            ? _self.netPay
            : netPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        attendanceIds: null == attendanceIds
            ? _self._attendanceIds
            : attendanceIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        allocations: null == allocations
            ? _self._allocations
            : allocations // ignore: cast_nullable_to_non_nullable
                  as List<LaborAllocationModel>,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        payee: freezed == payee
            ? _self.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String?,
        calculationNotes: freezed == calculationNotes
            ? _self.calculationNotes
            : calculationNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
        paidDate: freezed == paidDate
            ? _self.paidDate
            : paidDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        paidAtUtc: freezed == paidAtUtc
            ? _self.paidAtUtc
            : paidAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        paymentMode: freezed == paymentMode
            ? _self.paymentMode
            : paymentMode // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentReference: freezed == paymentReference
            ? _self.paymentReference
            : paymentReference // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelledAtUtc: freezed == cancelledAtUtc
            ? _self.cancelledAtUtc
            : cancelledAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelReason: freezed == cancelReason
            ? _self.cancelReason
            : cancelReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
