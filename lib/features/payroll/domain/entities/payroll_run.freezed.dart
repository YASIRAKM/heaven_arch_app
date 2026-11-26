// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_run.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollRun {
  String get id;

  /// Date-only, inclusive.
  DateTime get weekStart;

  /// Date-only, inclusive.
  DateTime get weekEnd;
  PayrollRunStatus get status;
  Decimal get totalRegularPay;
  Decimal get totalOtPay;
  Decimal get totalAdvances;
  Decimal get totalDeductions;
  Decimal get totalNetPay;

  /// Payments that are not cancelled.
  int get paymentCount;
  int get paidCount;
  DateTime get generatedAtUtc;
  String? get approvedByUserId;
  DateTime? get approvedAtUtc;
  String? get notes;

  /// Create a copy of PayrollRun
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollRunCopyWith<PayrollRun> get copyWith =>
      _$PayrollRunCopyWithImpl<PayrollRun>(this as PayrollRun, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollRun &&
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
    return 'PayrollRun(id: $id, weekStart: $weekStart, weekEnd: $weekEnd, status: $status, totalRegularPay: $totalRegularPay, totalOtPay: $totalOtPay, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNetPay: $totalNetPay, paymentCount: $paymentCount, paidCount: $paidCount, generatedAtUtc: $generatedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $PayrollRunCopyWith<$Res> {
  factory $PayrollRunCopyWith(
    PayrollRun value,
    $Res Function(PayrollRun) _then,
  ) = _$PayrollRunCopyWithImpl;
  @useResult
  $Res call({
    String id,
    DateTime weekStart,
    DateTime weekEnd,
    PayrollRunStatus status,
    Decimal totalRegularPay,
    Decimal totalOtPay,
    Decimal totalAdvances,
    Decimal totalDeductions,
    Decimal totalNetPay,
    int paymentCount,
    int paidCount,
    DateTime generatedAtUtc,
    String? approvedByUserId,
    DateTime? approvedAtUtc,
    String? notes,
  });
}

/// @nodoc
class _$PayrollRunCopyWithImpl<$Res> implements $PayrollRunCopyWith<$Res> {
  _$PayrollRunCopyWithImpl(this._self, this._then);

  final PayrollRun _self;
  final $Res Function(PayrollRun) _then;

  /// Create a copy of PayrollRun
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
                  as PayrollRunStatus,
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

/// Adds pattern-matching-related methods to [PayrollRun].
extension PayrollRunPatterns on PayrollRun {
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
    TResult Function(_PayrollRun value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRun() when $default != null:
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
    TResult Function(_PayrollRun value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRun():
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
    TResult? Function(_PayrollRun value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRun() when $default != null:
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
      DateTime weekStart,
      DateTime weekEnd,
      PayrollRunStatus status,
      Decimal totalRegularPay,
      Decimal totalOtPay,
      Decimal totalAdvances,
      Decimal totalDeductions,
      Decimal totalNetPay,
      int paymentCount,
      int paidCount,
      DateTime generatedAtUtc,
      String? approvedByUserId,
      DateTime? approvedAtUtc,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRun() when $default != null:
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
      DateTime weekStart,
      DateTime weekEnd,
      PayrollRunStatus status,
      Decimal totalRegularPay,
      Decimal totalOtPay,
      Decimal totalAdvances,
      Decimal totalDeductions,
      Decimal totalNetPay,
      int paymentCount,
      int paidCount,
      DateTime generatedAtUtc,
      String? approvedByUserId,
      DateTime? approvedAtUtc,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRun():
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
      DateTime weekStart,
      DateTime weekEnd,
      PayrollRunStatus status,
      Decimal totalRegularPay,
      Decimal totalOtPay,
      Decimal totalAdvances,
      Decimal totalDeductions,
      Decimal totalNetPay,
      int paymentCount,
      int paidCount,
      DateTime generatedAtUtc,
      String? approvedByUserId,
      DateTime? approvedAtUtc,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRun() when $default != null:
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

class _PayrollRun implements PayrollRun {
  const _PayrollRun({
    required this.id,
    required this.weekStart,
    required this.weekEnd,
    required this.status,
    required this.totalRegularPay,
    required this.totalOtPay,
    required this.totalAdvances,
    required this.totalDeductions,
    required this.totalNetPay,
    required this.paymentCount,
    required this.paidCount,
    required this.generatedAtUtc,
    this.approvedByUserId,
    this.approvedAtUtc,
    this.notes,
  });

  @override
  final String id;

  /// Date-only, inclusive.
  @override
  final DateTime weekStart;

  /// Date-only, inclusive.
  @override
  final DateTime weekEnd;
  @override
  final PayrollRunStatus status;
  @override
  final Decimal totalRegularPay;
  @override
  final Decimal totalOtPay;
  @override
  final Decimal totalAdvances;
  @override
  final Decimal totalDeductions;
  @override
  final Decimal totalNetPay;

  /// Payments that are not cancelled.
  @override
  final int paymentCount;
  @override
  final int paidCount;
  @override
  final DateTime generatedAtUtc;
  @override
  final String? approvedByUserId;
  @override
  final DateTime? approvedAtUtc;
  @override
  final String? notes;

  /// Create a copy of PayrollRun
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollRunCopyWith<_PayrollRun> get copyWith =>
      __$PayrollRunCopyWithImpl<_PayrollRun>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollRun &&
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
    return 'PayrollRun(id: $id, weekStart: $weekStart, weekEnd: $weekEnd, status: $status, totalRegularPay: $totalRegularPay, totalOtPay: $totalOtPay, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNetPay: $totalNetPay, paymentCount: $paymentCount, paidCount: $paidCount, generatedAtUtc: $generatedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$PayrollRunCopyWith<$Res>
    implements $PayrollRunCopyWith<$Res> {
  factory _$PayrollRunCopyWith(
    _PayrollRun value,
    $Res Function(_PayrollRun) _then,
  ) = __$PayrollRunCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    DateTime weekStart,
    DateTime weekEnd,
    PayrollRunStatus status,
    Decimal totalRegularPay,
    Decimal totalOtPay,
    Decimal totalAdvances,
    Decimal totalDeductions,
    Decimal totalNetPay,
    int paymentCount,
    int paidCount,
    DateTime generatedAtUtc,
    String? approvedByUserId,
    DateTime? approvedAtUtc,
    String? notes,
  });
}

/// @nodoc
class __$PayrollRunCopyWithImpl<$Res> implements _$PayrollRunCopyWith<$Res> {
  __$PayrollRunCopyWithImpl(this._self, this._then);

  final _PayrollRun _self;
  final $Res Function(_PayrollRun) _then;

  /// Create a copy of PayrollRun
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
      _PayrollRun(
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
                  as PayrollRunStatus,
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
