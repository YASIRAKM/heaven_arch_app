// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Employee {
  String get id;
  String get fullName;
  DateTime get joiningDate;
  WageType get wageType;
  Decimal get dailyRate;
  Decimal get monthlySalary;
  Decimal get effectiveDailyRate;
  Decimal get hourlyOtRate;
  Decimal get shiftOtRate;
  bool get isActive;
  Decimal get openAdvances;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;
  String? get role;
  String? get phone;
  String? get email;
  String? get payeeDetails;
  String? get notes;

  /// Create a copy of Employee
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmployeeCopyWith<Employee> get copyWith =>
      _$EmployeeCopyWithImpl<Employee>(this as Employee, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Employee &&
            (identical(other.id, id) || other.id == id) &&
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
            (identical(other.effectiveDailyRate, effectiveDailyRate) ||
                other.effectiveDailyRate == effectiveDailyRate) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.openAdvances, openAdvances) ||
                other.openAdvances == openAdvances) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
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
    id,
    fullName,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    effectiveDailyRate,
    hourlyOtRate,
    shiftOtRate,
    isActive,
    openAdvances,
    createdAtUtc,
    updatedAtUtc,
    role,
    phone,
    email,
    payeeDetails,
    notes,
  );

  @override
  String toString() {
    return 'Employee(id: $id, fullName: $fullName, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, effectiveDailyRate: $effectiveDailyRate, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, isActive: $isActive, openAdvances: $openAdvances, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, role: $role, phone: $phone, email: $email, payeeDetails: $payeeDetails, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $EmployeeCopyWith<$Res> {
  factory $EmployeeCopyWith(Employee value, $Res Function(Employee) _then) =
      _$EmployeeCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String fullName,
    DateTime joiningDate,
    WageType wageType,
    Decimal dailyRate,
    Decimal monthlySalary,
    Decimal effectiveDailyRate,
    Decimal hourlyOtRate,
    Decimal shiftOtRate,
    bool isActive,
    Decimal openAdvances,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? role,
    String? phone,
    String? email,
    String? payeeDetails,
    String? notes,
  });
}

/// @nodoc
class _$EmployeeCopyWithImpl<$Res> implements $EmployeeCopyWith<$Res> {
  _$EmployeeCopyWithImpl(this._self, this._then);

  final Employee _self;
  final $Res Function(Employee) _then;

  /// Create a copy of Employee
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? effectiveDailyRate = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? isActive = null,
    Object? openAdvances = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? payeeDetails = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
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
        effectiveDailyRate: null == effectiveDailyRate
            ? _self.effectiveDailyRate
            : effectiveDailyRate // ignore: cast_nullable_to_non_nullable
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
        openAdvances: null == openAdvances
            ? _self.openAdvances
            : openAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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

/// Adds pattern-matching-related methods to [Employee].
extension EmployeePatterns on Employee {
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
    TResult Function(_Employee value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Employee() when $default != null:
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
    TResult Function(_Employee value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Employee():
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
    TResult? Function(_Employee value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Employee() when $default != null:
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
      String fullName,
      DateTime joiningDate,
      WageType wageType,
      Decimal dailyRate,
      Decimal monthlySalary,
      Decimal effectiveDailyRate,
      Decimal hourlyOtRate,
      Decimal shiftOtRate,
      bool isActive,
      Decimal openAdvances,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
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
      case _Employee() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.effectiveDailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.isActive,
          _that.openAdvances,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String id,
      String fullName,
      DateTime joiningDate,
      WageType wageType,
      Decimal dailyRate,
      Decimal monthlySalary,
      Decimal effectiveDailyRate,
      Decimal hourlyOtRate,
      Decimal shiftOtRate,
      bool isActive,
      Decimal openAdvances,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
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
      case _Employee():
        return $default(
          _that.id,
          _that.fullName,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.effectiveDailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.isActive,
          _that.openAdvances,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String id,
      String fullName,
      DateTime joiningDate,
      WageType wageType,
      Decimal dailyRate,
      Decimal monthlySalary,
      Decimal effectiveDailyRate,
      Decimal hourlyOtRate,
      Decimal shiftOtRate,
      bool isActive,
      Decimal openAdvances,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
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
      case _Employee() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.effectiveDailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.isActive,
          _that.openAdvances,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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

class _Employee implements Employee {
  const _Employee({
    required this.id,
    required this.fullName,
    required this.joiningDate,
    required this.wageType,
    required this.dailyRate,
    required this.monthlySalary,
    required this.effectiveDailyRate,
    required this.hourlyOtRate,
    required this.shiftOtRate,
    required this.isActive,
    required this.openAdvances,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.role,
    this.phone,
    this.email,
    this.payeeDetails,
    this.notes,
  });

  @override
  final String id;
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
  final Decimal effectiveDailyRate;
  @override
  final Decimal hourlyOtRate;
  @override
  final Decimal shiftOtRate;
  @override
  final bool isActive;
  @override
  final Decimal openAdvances;
  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;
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

  /// Create a copy of Employee
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmployeeCopyWith<_Employee> get copyWith =>
      __$EmployeeCopyWithImpl<_Employee>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Employee &&
            (identical(other.id, id) || other.id == id) &&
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
            (identical(other.effectiveDailyRate, effectiveDailyRate) ||
                other.effectiveDailyRate == effectiveDailyRate) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.openAdvances, openAdvances) ||
                other.openAdvances == openAdvances) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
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
    id,
    fullName,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    effectiveDailyRate,
    hourlyOtRate,
    shiftOtRate,
    isActive,
    openAdvances,
    createdAtUtc,
    updatedAtUtc,
    role,
    phone,
    email,
    payeeDetails,
    notes,
  );

  @override
  String toString() {
    return 'Employee(id: $id, fullName: $fullName, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, effectiveDailyRate: $effectiveDailyRate, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, isActive: $isActive, openAdvances: $openAdvances, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, role: $role, phone: $phone, email: $email, payeeDetails: $payeeDetails, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$EmployeeCopyWith<$Res>
    implements $EmployeeCopyWith<$Res> {
  factory _$EmployeeCopyWith(_Employee value, $Res Function(_Employee) _then) =
      __$EmployeeCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String fullName,
    DateTime joiningDate,
    WageType wageType,
    Decimal dailyRate,
    Decimal monthlySalary,
    Decimal effectiveDailyRate,
    Decimal hourlyOtRate,
    Decimal shiftOtRate,
    bool isActive,
    Decimal openAdvances,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? role,
    String? phone,
    String? email,
    String? payeeDetails,
    String? notes,
  });
}

/// @nodoc
class __$EmployeeCopyWithImpl<$Res> implements _$EmployeeCopyWith<$Res> {
  __$EmployeeCopyWithImpl(this._self, this._then);

  final _Employee _self;
  final $Res Function(_Employee) _then;

  /// Create a copy of Employee
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? effectiveDailyRate = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? isActive = null,
    Object? openAdvances = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? payeeDetails = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _Employee(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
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
        effectiveDailyRate: null == effectiveDailyRate
            ? _self.effectiveDailyRate
            : effectiveDailyRate // ignore: cast_nullable_to_non_nullable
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
        openAdvances: null == openAdvances
            ? _self.openAdvances
            : openAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
