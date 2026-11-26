// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmployeeDraft {
  String get fullName;
  DateTime get joiningDate;
  WageType get wageType;
  Decimal get dailyRate;
  Decimal get monthlySalary;
  Decimal get hourlyOtRate;
  Decimal get shiftOtRate;
  bool get isActive;
  String? get role;
  String? get phone;
  String? get email;
  String? get payeeDetails;
  String? get notes;

  /// Create a copy of EmployeeDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmployeeDraftCopyWith<EmployeeDraft> get copyWith =>
      _$EmployeeDraftCopyWithImpl<EmployeeDraft>(
        this as EmployeeDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmployeeDraft &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.joiningDate, joiningDate) ||
                other.joiningDate == joiningDate) &&
            (identical(other.wageType, wageType) ||
                other.wageType == wageType) &&
            (identical(other.dailyRate, dailyRate) ||
                other.dailyRate == dailyRate) &&
            (identical(other.monthlySalary, monthlySalary) ||
                other.monthlySalary == monthlySalary) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.payeeDetails, payeeDetails) ||
                other.payeeDetails == payeeDetails) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    fullName,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    hourlyOtRate,
    shiftOtRate,
    isActive,
    role,
    phone,
    email,
    payeeDetails,
    notes,
  );

  @override
  String toString() {
    return 'EmployeeDraft(fullName: $fullName, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, isActive: $isActive, role: $role, phone: $phone, email: $email, payeeDetails: $payeeDetails, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $EmployeeDraftCopyWith<$Res> {
  factory $EmployeeDraftCopyWith(
    EmployeeDraft value,
    $Res Function(EmployeeDraft) _then,
  ) = _$EmployeeDraftCopyWithImpl;
  @useResult
  $Res call({
    String fullName,
    DateTime joiningDate,
    WageType wageType,
    Decimal dailyRate,
    Decimal monthlySalary,
    Decimal hourlyOtRate,
    Decimal shiftOtRate,
    bool isActive,
    String? role,
    String? phone,
    String? email,
    String? payeeDetails,
    String? notes,
  });
}

/// @nodoc
class _$EmployeeDraftCopyWithImpl<$Res>
    implements $EmployeeDraftCopyWith<$Res> {
  _$EmployeeDraftCopyWithImpl(this._self, this._then);

  final EmployeeDraft _self;
  final $Res Function(EmployeeDraft) _then;

  /// Create a copy of EmployeeDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? isActive = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? payeeDetails = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        joiningDate: null == joiningDate
            ? _self.joiningDate
            : joiningDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        wageType: null == wageType
            ? _self.wageType
            : wageType // ignore: cast_nullable_to_non_nullable
                  as WageType,
        dailyRate: null == dailyRate
            ? _self.dailyRate
            : dailyRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        monthlySalary: null == monthlySalary
            ? _self.monthlySalary
            : monthlySalary // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        hourlyOtRate: null == hourlyOtRate
            ? _self.hourlyOtRate
            : hourlyOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        shiftOtRate: null == shiftOtRate
            ? _self.shiftOtRate
            : shiftOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        payeeDetails: freezed == payeeDetails
            ? _self.payeeDetails
            : payeeDetails // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [EmployeeDraft].
extension EmployeeDraftPatterns on EmployeeDraft {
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
    TResult Function(_EmployeeDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeDraft() when $default != null:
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
    TResult Function(_EmployeeDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeDraft():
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
    TResult? Function(_EmployeeDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeDraft() when $default != null:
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
      String fullName,
      DateTime joiningDate,
      WageType wageType,
      Decimal dailyRate,
      Decimal monthlySalary,
      Decimal hourlyOtRate,
      Decimal shiftOtRate,
      bool isActive,
      String? role,
      String? phone,
      String? email,
      String? payeeDetails,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeDraft() when $default != null:
        return $default(
          _that.fullName,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.isActive,
          _that.role,
          _that.phone,
          _that.email,
          _that.payeeDetails,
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
      String fullName,
      DateTime joiningDate,
      WageType wageType,
      Decimal dailyRate,
      Decimal monthlySalary,
      Decimal hourlyOtRate,
      Decimal shiftOtRate,
      bool isActive,
      String? role,
      String? phone,
      String? email,
      String? payeeDetails,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeDraft():
        return $default(
          _that.fullName,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.isActive,
          _that.role,
          _that.phone,
          _that.email,
          _that.payeeDetails,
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
      String fullName,
      DateTime joiningDate,
      WageType wageType,
      Decimal dailyRate,
      Decimal monthlySalary,
      Decimal hourlyOtRate,
      Decimal shiftOtRate,
      bool isActive,
      String? role,
      String? phone,
      String? email,
      String? payeeDetails,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeDraft() when $default != null:
        return $default(
          _that.fullName,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.isActive,
          _that.role,
          _that.phone,
          _that.email,
          _that.payeeDetails,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EmployeeDraft implements EmployeeDraft {
  const _EmployeeDraft({
    required this.fullName,
    required this.joiningDate,
    required this.wageType,
    required this.dailyRate,
    required this.monthlySalary,
    required this.hourlyOtRate,
    required this.shiftOtRate,
    required this.isActive,
    this.role,
    this.phone,
    this.email,
    this.payeeDetails,
    this.notes,
  });

  @override
  final String fullName;
  @override
  final DateTime joiningDate;
  @override
  final WageType wageType;
  @override
  final Decimal dailyRate;
  @override
  final Decimal monthlySalary;
  @override
  final Decimal hourlyOtRate;
  @override
  final Decimal shiftOtRate;
  @override
  final bool isActive;
  @override
  final String? role;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  final String? payeeDetails;
  @override
  final String? notes;

  /// Create a copy of EmployeeDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmployeeDraftCopyWith<_EmployeeDraft> get copyWith =>
      __$EmployeeDraftCopyWithImpl<_EmployeeDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EmployeeDraft &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.joiningDate, joiningDate) ||
                other.joiningDate == joiningDate) &&
            (identical(other.wageType, wageType) ||
                other.wageType == wageType) &&
            (identical(other.dailyRate, dailyRate) ||
                other.dailyRate == dailyRate) &&
            (identical(other.monthlySalary, monthlySalary) ||
                other.monthlySalary == monthlySalary) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.payeeDetails, payeeDetails) ||
                other.payeeDetails == payeeDetails) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    fullName,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    hourlyOtRate,
    shiftOtRate,
    isActive,
    role,
    phone,
    email,
    payeeDetails,
    notes,
  );

  @override
  String toString() {
    return 'EmployeeDraft(fullName: $fullName, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, isActive: $isActive, role: $role, phone: $phone, email: $email, payeeDetails: $payeeDetails, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$EmployeeDraftCopyWith<$Res>
    implements $EmployeeDraftCopyWith<$Res> {
  factory _$EmployeeDraftCopyWith(
    _EmployeeDraft value,
    $Res Function(_EmployeeDraft) _then,
  ) = __$EmployeeDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String fullName,
    DateTime joiningDate,
    WageType wageType,
    Decimal dailyRate,
    Decimal monthlySalary,
    Decimal hourlyOtRate,
    Decimal shiftOtRate,
    bool isActive,
    String? role,
    String? phone,
    String? email,
    String? payeeDetails,
    String? notes,
  });
}

/// @nodoc
class __$EmployeeDraftCopyWithImpl<$Res>
    implements _$EmployeeDraftCopyWith<$Res> {
  __$EmployeeDraftCopyWithImpl(this._self, this._then);

  final _EmployeeDraft _self;
  final $Res Function(_EmployeeDraft) _then;

  /// Create a copy of EmployeeDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fullName = null,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? isActive = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? payeeDetails = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _EmployeeDraft(
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        joiningDate: null == joiningDate
            ? _self.joiningDate
            : joiningDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        wageType: null == wageType
            ? _self.wageType
            : wageType // ignore: cast_nullable_to_non_nullable
                  as WageType,
        dailyRate: null == dailyRate
            ? _self.dailyRate
            : dailyRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        monthlySalary: null == monthlySalary
            ? _self.monthlySalary
            : monthlySalary // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        hourlyOtRate: null == hourlyOtRate
            ? _self.hourlyOtRate
            : hourlyOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        shiftOtRate: null == shiftOtRate
            ? _self.shiftOtRate
            : shiftOtRate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        payeeDetails: freezed == payeeDetails
            ? _self.payeeDetails
            : payeeDetails // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
