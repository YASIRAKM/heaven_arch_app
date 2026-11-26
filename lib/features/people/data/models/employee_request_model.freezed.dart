// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmployeeRequestModel {
  String get fullName;
  String? get role;
  String? get phone;
  String? get email;
  @DateOnlyConverter()
  DateTime get joiningDate;
  String get wageType;
  @DecimalConverter()
  Decimal get dailyRate;
  @DecimalConverter()
  Decimal get monthlySalary;
  @DecimalConverter()
  Decimal get hourlyOtRate;
  @DecimalConverter()
  Decimal get shiftOtRate;
  String? get payeeDetails;
  bool get isActive;
  String? get notes;

  /// Create a copy of EmployeeRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmployeeRequestModelCopyWith<EmployeeRequestModel> get copyWith =>
      _$EmployeeRequestModelCopyWithImpl<EmployeeRequestModel>(
        this as EmployeeRequestModel,
        _$identity,
      );

  /// Serializes this EmployeeRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmployeeRequestModel &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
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
            (identical(other.payeeDetails, payeeDetails) ||
                other.payeeDetails == payeeDetails) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fullName,
    role,
    phone,
    email,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    hourlyOtRate,
    shiftOtRate,
    payeeDetails,
    isActive,
    notes,
  );

  @override
  String toString() {
    return 'EmployeeRequestModel(fullName: $fullName, role: $role, phone: $phone, email: $email, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, payeeDetails: $payeeDetails, isActive: $isActive, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $EmployeeRequestModelCopyWith<$Res> {
  factory $EmployeeRequestModelCopyWith(
    EmployeeRequestModel value,
    $Res Function(EmployeeRequestModel) _then,
  ) = _$EmployeeRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String fullName,
    String? role,
    String? phone,
    String? email,
    @DateOnlyConverter() DateTime joiningDate,
    String wageType,
    @DecimalConverter() Decimal dailyRate,
    @DecimalConverter() Decimal monthlySalary,
    @DecimalConverter() Decimal hourlyOtRate,
    @DecimalConverter() Decimal shiftOtRate,
    String? payeeDetails,
    bool isActive,
    String? notes,
  });
}

/// @nodoc
class _$EmployeeRequestModelCopyWithImpl<$Res>
    implements $EmployeeRequestModelCopyWith<$Res> {
  _$EmployeeRequestModelCopyWithImpl(this._self, this._then);

  final EmployeeRequestModel _self;
  final $Res Function(EmployeeRequestModel) _then;

  /// Create a copy of EmployeeRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? payeeDetails = freezed,
    Object? isActive = null,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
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
        joiningDate: null == joiningDate
            ? _self.joiningDate
            : joiningDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        wageType: null == wageType
            ? _self.wageType
            : wageType // ignore: cast_nullable_to_non_nullable
                  as String,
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
        payeeDetails: freezed == payeeDetails
            ? _self.payeeDetails
            : payeeDetails // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [EmployeeRequestModel].
extension EmployeeRequestModelPatterns on EmployeeRequestModel {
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
    TResult Function(_EmployeeRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeRequestModel() when $default != null:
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
    TResult Function(_EmployeeRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeRequestModel():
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
    TResult? Function(_EmployeeRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeRequestModel() when $default != null:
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
      String? role,
      String? phone,
      String? email,
      @DateOnlyConverter() DateTime joiningDate,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal monthlySalary,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      String? payeeDetails,
      bool isActive,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeRequestModel() when $default != null:
        return $default(
          _that.fullName,
          _that.role,
          _that.phone,
          _that.email,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payeeDetails,
          _that.isActive,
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
      String? role,
      String? phone,
      String? email,
      @DateOnlyConverter() DateTime joiningDate,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal monthlySalary,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      String? payeeDetails,
      bool isActive,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeRequestModel():
        return $default(
          _that.fullName,
          _that.role,
          _that.phone,
          _that.email,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payeeDetails,
          _that.isActive,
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
      String? role,
      String? phone,
      String? email,
      @DateOnlyConverter() DateTime joiningDate,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal monthlySalary,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      String? payeeDetails,
      bool isActive,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeRequestModel() when $default != null:
        return $default(
          _that.fullName,
          _that.role,
          _that.phone,
          _that.email,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payeeDetails,
          _that.isActive,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EmployeeRequestModel extends EmployeeRequestModel {
  const _EmployeeRequestModel({
    required this.fullName,
    required this.role,
    required this.phone,
    required this.email,
    @DateOnlyConverter() required this.joiningDate,
    required this.wageType,
    @DecimalConverter() required this.dailyRate,
    @DecimalConverter() required this.monthlySalary,
    @DecimalConverter() required this.hourlyOtRate,
    @DecimalConverter() required this.shiftOtRate,
    required this.payeeDetails,
    required this.isActive,
    required this.notes,
  }) : super._();
  factory _EmployeeRequestModel.fromJson(Map<String, dynamic> json) =>
      _$EmployeeRequestModelFromJson(json);

  @override
  final String fullName;
  @override
  final String? role;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  @DateOnlyConverter()
  final DateTime joiningDate;
  @override
  final String wageType;
  @override
  @DecimalConverter()
  final Decimal dailyRate;
  @override
  @DecimalConverter()
  final Decimal monthlySalary;
  @override
  @DecimalConverter()
  final Decimal hourlyOtRate;
  @override
  @DecimalConverter()
  final Decimal shiftOtRate;
  @override
  final String? payeeDetails;
  @override
  final bool isActive;
  @override
  final String? notes;

  /// Create a copy of EmployeeRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmployeeRequestModelCopyWith<_EmployeeRequestModel> get copyWith =>
      __$EmployeeRequestModelCopyWithImpl<_EmployeeRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$EmployeeRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EmployeeRequestModel &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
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
            (identical(other.payeeDetails, payeeDetails) ||
                other.payeeDetails == payeeDetails) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fullName,
    role,
    phone,
    email,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    hourlyOtRate,
    shiftOtRate,
    payeeDetails,
    isActive,
    notes,
  );

  @override
  String toString() {
    return 'EmployeeRequestModel(fullName: $fullName, role: $role, phone: $phone, email: $email, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, payeeDetails: $payeeDetails, isActive: $isActive, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$EmployeeRequestModelCopyWith<$Res>
    implements $EmployeeRequestModelCopyWith<$Res> {
  factory _$EmployeeRequestModelCopyWith(
    _EmployeeRequestModel value,
    $Res Function(_EmployeeRequestModel) _then,
  ) = __$EmployeeRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String fullName,
    String? role,
    String? phone,
    String? email,
    @DateOnlyConverter() DateTime joiningDate,
    String wageType,
    @DecimalConverter() Decimal dailyRate,
    @DecimalConverter() Decimal monthlySalary,
    @DecimalConverter() Decimal hourlyOtRate,
    @DecimalConverter() Decimal shiftOtRate,
    String? payeeDetails,
    bool isActive,
    String? notes,
  });
}

/// @nodoc
class __$EmployeeRequestModelCopyWithImpl<$Res>
    implements _$EmployeeRequestModelCopyWith<$Res> {
  __$EmployeeRequestModelCopyWithImpl(this._self, this._then);

  final _EmployeeRequestModel _self;
  final $Res Function(_EmployeeRequestModel) _then;

  /// Create a copy of EmployeeRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fullName = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? payeeDetails = freezed,
    Object? isActive = null,
    Object? notes = freezed,
  }) {
    return _then(
      _EmployeeRequestModel(
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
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
        joiningDate: null == joiningDate
            ? _self.joiningDate
            : joiningDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        wageType: null == wageType
            ? _self.wageType
            : wageType // ignore: cast_nullable_to_non_nullable
                  as String,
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
        payeeDetails: freezed == payeeDetails
            ? _self.payeeDetails
            : payeeDetails // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
