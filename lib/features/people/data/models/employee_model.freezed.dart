// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmployeeModel {
  String get id;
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
  Decimal get effectiveDailyRate;
  @DecimalConverter()
  Decimal get hourlyOtRate;
  @DecimalConverter()
  Decimal get shiftOtRate;
  String? get payeeDetails;
  bool get isActive;
  String? get notes;
  @DecimalConverter()
  Decimal get openAdvances;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  @UtcDateTimeConverter()
  DateTime get updatedAtUtc;

  /// Create a copy of EmployeeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmployeeModelCopyWith<EmployeeModel> get copyWith =>
      _$EmployeeModelCopyWithImpl<EmployeeModel>(
        this as EmployeeModel,
        _$identity,
      );

  /// Serializes this EmployeeModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmployeeModel &&
            (identical(other.id, id) || other.id == id) &&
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
            (identical(other.effectiveDailyRate, effectiveDailyRate) ||
                other.effectiveDailyRate == effectiveDailyRate) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.payeeDetails, payeeDetails) ||
                other.payeeDetails == payeeDetails) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.openAdvances, openAdvances) ||
                other.openAdvances == openAdvances) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fullName,
    role,
    phone,
    email,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    effectiveDailyRate,
    hourlyOtRate,
    shiftOtRate,
    payeeDetails,
    isActive,
    notes,
    openAdvances,
    createdAtUtc,
    updatedAtUtc,
  );

  @override
  String toString() {
    return 'EmployeeModel(id: $id, fullName: $fullName, role: $role, phone: $phone, email: $email, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, effectiveDailyRate: $effectiveDailyRate, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, payeeDetails: $payeeDetails, isActive: $isActive, notes: $notes, openAdvances: $openAdvances, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $EmployeeModelCopyWith<$Res> {
  factory $EmployeeModelCopyWith(
    EmployeeModel value,
    $Res Function(EmployeeModel) _then,
  ) = _$EmployeeModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String fullName,
    String? role,
    String? phone,
    String? email,
    @DateOnlyConverter() DateTime joiningDate,
    String wageType,
    @DecimalConverter() Decimal dailyRate,
    @DecimalConverter() Decimal monthlySalary,
    @DecimalConverter() Decimal effectiveDailyRate,
    @DecimalConverter() Decimal hourlyOtRate,
    @DecimalConverter() Decimal shiftOtRate,
    String? payeeDetails,
    bool isActive,
    String? notes,
    @DecimalConverter() Decimal openAdvances,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class _$EmployeeModelCopyWithImpl<$Res>
    implements $EmployeeModelCopyWith<$Res> {
  _$EmployeeModelCopyWithImpl(this._self, this._then);

  final EmployeeModel _self;
  final $Res Function(EmployeeModel) _then;

  /// Create a copy of EmployeeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? effectiveDailyRate = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? payeeDetails = freezed,
    Object? isActive = null,
    Object? notes = freezed,
    Object? openAdvances = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [EmployeeModel].
extension EmployeeModelPatterns on EmployeeModel {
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
    TResult Function(_EmployeeModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeModel() when $default != null:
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
    TResult Function(_EmployeeModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeModel():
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
    TResult? Function(_EmployeeModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeModel() when $default != null:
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
      String? role,
      String? phone,
      String? email,
      @DateOnlyConverter() DateTime joiningDate,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal monthlySalary,
      @DecimalConverter() Decimal effectiveDailyRate,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      String? payeeDetails,
      bool isActive,
      String? notes,
      @DecimalConverter() Decimal openAdvances,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeModel() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.role,
          _that.phone,
          _that.email,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.effectiveDailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payeeDetails,
          _that.isActive,
          _that.notes,
          _that.openAdvances,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String? role,
      String? phone,
      String? email,
      @DateOnlyConverter() DateTime joiningDate,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal monthlySalary,
      @DecimalConverter() Decimal effectiveDailyRate,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      String? payeeDetails,
      bool isActive,
      String? notes,
      @DecimalConverter() Decimal openAdvances,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeModel():
        return $default(
          _that.id,
          _that.fullName,
          _that.role,
          _that.phone,
          _that.email,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.effectiveDailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payeeDetails,
          _that.isActive,
          _that.notes,
          _that.openAdvances,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String? role,
      String? phone,
      String? email,
      @DateOnlyConverter() DateTime joiningDate,
      String wageType,
      @DecimalConverter() Decimal dailyRate,
      @DecimalConverter() Decimal monthlySalary,
      @DecimalConverter() Decimal effectiveDailyRate,
      @DecimalConverter() Decimal hourlyOtRate,
      @DecimalConverter() Decimal shiftOtRate,
      String? payeeDetails,
      bool isActive,
      String? notes,
      @DecimalConverter() Decimal openAdvances,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeModel() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.role,
          _that.phone,
          _that.email,
          _that.joiningDate,
          _that.wageType,
          _that.dailyRate,
          _that.monthlySalary,
          _that.effectiveDailyRate,
          _that.hourlyOtRate,
          _that.shiftOtRate,
          _that.payeeDetails,
          _that.isActive,
          _that.notes,
          _that.openAdvances,
          _that.createdAtUtc,
          _that.updatedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EmployeeModel extends EmployeeModel {
  const _EmployeeModel({
    required this.id,
    required this.fullName,
    required this.role,
    required this.phone,
    required this.email,
    @DateOnlyConverter() required this.joiningDate,
    required this.wageType,
    @DecimalConverter() required this.dailyRate,
    @DecimalConverter() required this.monthlySalary,
    @DecimalConverter() required this.effectiveDailyRate,
    @DecimalConverter() required this.hourlyOtRate,
    @DecimalConverter() required this.shiftOtRate,
    required this.payeeDetails,
    required this.isActive,
    required this.notes,
    @DecimalConverter() required this.openAdvances,
    @UtcDateTimeConverter() required this.createdAtUtc,
    @UtcDateTimeConverter() required this.updatedAtUtc,
  }) : super._();
  factory _EmployeeModel.fromJson(Map<String, dynamic> json) =>
      _$EmployeeModelFromJson(json);

  @override
  final String id;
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
  final Decimal effectiveDailyRate;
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
  @override
  @DecimalConverter()
  final Decimal openAdvances;
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @override
  @UtcDateTimeConverter()
  final DateTime updatedAtUtc;

  /// Create a copy of EmployeeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmployeeModelCopyWith<_EmployeeModel> get copyWith =>
      __$EmployeeModelCopyWithImpl<_EmployeeModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EmployeeModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EmployeeModel &&
            (identical(other.id, id) || other.id == id) &&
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
            (identical(other.effectiveDailyRate, effectiveDailyRate) ||
                other.effectiveDailyRate == effectiveDailyRate) &&
            (identical(other.hourlyOtRate, hourlyOtRate) ||
                other.hourlyOtRate == hourlyOtRate) &&
            (identical(other.shiftOtRate, shiftOtRate) ||
                other.shiftOtRate == shiftOtRate) &&
            (identical(other.payeeDetails, payeeDetails) ||
                other.payeeDetails == payeeDetails) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.openAdvances, openAdvances) ||
                other.openAdvances == openAdvances) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fullName,
    role,
    phone,
    email,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    effectiveDailyRate,
    hourlyOtRate,
    shiftOtRate,
    payeeDetails,
    isActive,
    notes,
    openAdvances,
    createdAtUtc,
    updatedAtUtc,
  );

  @override
  String toString() {
    return 'EmployeeModel(id: $id, fullName: $fullName, role: $role, phone: $phone, email: $email, joiningDate: $joiningDate, wageType: $wageType, dailyRate: $dailyRate, monthlySalary: $monthlySalary, effectiveDailyRate: $effectiveDailyRate, hourlyOtRate: $hourlyOtRate, shiftOtRate: $shiftOtRate, payeeDetails: $payeeDetails, isActive: $isActive, notes: $notes, openAdvances: $openAdvances, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$EmployeeModelCopyWith<$Res>
    implements $EmployeeModelCopyWith<$Res> {
  factory _$EmployeeModelCopyWith(
    _EmployeeModel value,
    $Res Function(_EmployeeModel) _then,
  ) = __$EmployeeModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String fullName,
    String? role,
    String? phone,
    String? email,
    @DateOnlyConverter() DateTime joiningDate,
    String wageType,
    @DecimalConverter() Decimal dailyRate,
    @DecimalConverter() Decimal monthlySalary,
    @DecimalConverter() Decimal effectiveDailyRate,
    @DecimalConverter() Decimal hourlyOtRate,
    @DecimalConverter() Decimal shiftOtRate,
    String? payeeDetails,
    bool isActive,
    String? notes,
    @DecimalConverter() Decimal openAdvances,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class __$EmployeeModelCopyWithImpl<$Res>
    implements _$EmployeeModelCopyWith<$Res> {
  __$EmployeeModelCopyWithImpl(this._self, this._then);

  final _EmployeeModel _self;
  final $Res Function(_EmployeeModel) _then;

  /// Create a copy of EmployeeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? joiningDate = null,
    Object? wageType = null,
    Object? dailyRate = null,
    Object? monthlySalary = null,
    Object? effectiveDailyRate = null,
    Object? hourlyOtRate = null,
    Object? shiftOtRate = null,
    Object? payeeDetails = freezed,
    Object? isActive = null,
    Object? notes = freezed,
    Object? openAdvances = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
  }) {
    return _then(
      _EmployeeModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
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
      ),
    );
  }
}
