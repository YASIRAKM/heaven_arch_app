// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehicle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Vehicle {
  String get id;
  String get name;
  String get registrationNumber;
  VehicleOwnership get ownership;
  VehicleStatus get status;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;
  String? get vehicleType;
  String? get model;
  String? get operatorEmployeeId;
  String? get operatorName;
  String? get notes;

  /// Create a copy of Vehicle
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleCopyWith<Vehicle> get copyWith =>
      _$VehicleCopyWithImpl<Vehicle>(this as Vehicle, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Vehicle &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.ownership, ownership) ||
                other.ownership == ownership) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.operatorEmployeeId, operatorEmployeeId) ||
                other.operatorEmployeeId == operatorEmployeeId) &&
            (identical(other.operatorName, operatorName) ||
                other.operatorName == operatorName) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    registrationNumber,
    ownership,
    status,
    createdAtUtc,
    updatedAtUtc,
    vehicleType,
    model,
    operatorEmployeeId,
    operatorName,
    notes,
  );

  @override
  String toString() {
    return 'Vehicle(id: $id, name: $name, registrationNumber: $registrationNumber, ownership: $ownership, status: $status, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, vehicleType: $vehicleType, model: $model, operatorEmployeeId: $operatorEmployeeId, operatorName: $operatorName, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VehicleCopyWith<$Res> {
  factory $VehicleCopyWith(Vehicle value, $Res Function(Vehicle) _then) =
      _$VehicleCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String registrationNumber,
    VehicleOwnership ownership,
    VehicleStatus status,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? vehicleType,
    String? model,
    String? operatorEmployeeId,
    String? operatorName,
    String? notes,
  });
}

/// @nodoc
class _$VehicleCopyWithImpl<$Res> implements $VehicleCopyWith<$Res> {
  _$VehicleCopyWithImpl(this._self, this._then);

  final Vehicle _self;
  final $Res Function(Vehicle) _then;

  /// Create a copy of Vehicle
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? registrationNumber = null,
    Object? ownership = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? vehicleType = freezed,
    Object? model = freezed,
    Object? operatorEmployeeId = freezed,
    Object? operatorName = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        registrationNumber: null == registrationNumber
            ? _self.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        ownership: null == ownership
            ? _self.ownership
            : ownership // ignore: cast_nullable_to_non_nullable
                  as VehicleOwnership,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as VehicleStatus,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        vehicleType: freezed == vehicleType
            ? _self.vehicleType
            : vehicleType // ignore: cast_nullable_to_non_nullable
                  as String?,
        model: freezed == model
            ? _self.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String?,
        operatorEmployeeId: freezed == operatorEmployeeId
            ? _self.operatorEmployeeId
            : operatorEmployeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        operatorName: freezed == operatorName
            ? _self.operatorName
            : operatorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Vehicle].
extension VehiclePatterns on Vehicle {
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
    TResult Function(_Vehicle value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Vehicle() when $default != null:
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
    TResult Function(_Vehicle value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vehicle():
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
    TResult? Function(_Vehicle value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vehicle() when $default != null:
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
      String name,
      String registrationNumber,
      VehicleOwnership ownership,
      VehicleStatus status,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? vehicleType,
      String? model,
      String? operatorEmployeeId,
      String? operatorName,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Vehicle() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.registrationNumber,
          _that.ownership,
          _that.status,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.vehicleType,
          _that.model,
          _that.operatorEmployeeId,
          _that.operatorName,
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
      String name,
      String registrationNumber,
      VehicleOwnership ownership,
      VehicleStatus status,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? vehicleType,
      String? model,
      String? operatorEmployeeId,
      String? operatorName,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vehicle():
        return $default(
          _that.id,
          _that.name,
          _that.registrationNumber,
          _that.ownership,
          _that.status,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.vehicleType,
          _that.model,
          _that.operatorEmployeeId,
          _that.operatorName,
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
      String name,
      String registrationNumber,
      VehicleOwnership ownership,
      VehicleStatus status,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? vehicleType,
      String? model,
      String? operatorEmployeeId,
      String? operatorName,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vehicle() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.registrationNumber,
          _that.ownership,
          _that.status,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.vehicleType,
          _that.model,
          _that.operatorEmployeeId,
          _that.operatorName,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Vehicle implements Vehicle {
  const _Vehicle({
    required this.id,
    required this.name,
    required this.registrationNumber,
    required this.ownership,
    required this.status,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.vehicleType,
    this.model,
    this.operatorEmployeeId,
    this.operatorName,
    this.notes,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final String registrationNumber;
  @override
  final VehicleOwnership ownership;
  @override
  final VehicleStatus status;
  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;
  @override
  final String? vehicleType;
  @override
  final String? model;
  @override
  final String? operatorEmployeeId;
  @override
  final String? operatorName;
  @override
  final String? notes;

  /// Create a copy of Vehicle
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleCopyWith<_Vehicle> get copyWith =>
      __$VehicleCopyWithImpl<_Vehicle>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Vehicle &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.ownership, ownership) ||
                other.ownership == ownership) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.operatorEmployeeId, operatorEmployeeId) ||
                other.operatorEmployeeId == operatorEmployeeId) &&
            (identical(other.operatorName, operatorName) ||
                other.operatorName == operatorName) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    registrationNumber,
    ownership,
    status,
    createdAtUtc,
    updatedAtUtc,
    vehicleType,
    model,
    operatorEmployeeId,
    operatorName,
    notes,
  );

  @override
  String toString() {
    return 'Vehicle(id: $id, name: $name, registrationNumber: $registrationNumber, ownership: $ownership, status: $status, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, vehicleType: $vehicleType, model: $model, operatorEmployeeId: $operatorEmployeeId, operatorName: $operatorName, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VehicleCopyWith<$Res> implements $VehicleCopyWith<$Res> {
  factory _$VehicleCopyWith(_Vehicle value, $Res Function(_Vehicle) _then) =
      __$VehicleCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String registrationNumber,
    VehicleOwnership ownership,
    VehicleStatus status,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? vehicleType,
    String? model,
    String? operatorEmployeeId,
    String? operatorName,
    String? notes,
  });
}

/// @nodoc
class __$VehicleCopyWithImpl<$Res> implements _$VehicleCopyWith<$Res> {
  __$VehicleCopyWithImpl(this._self, this._then);

  final _Vehicle _self;
  final $Res Function(_Vehicle) _then;

  /// Create a copy of Vehicle
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? registrationNumber = null,
    Object? ownership = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? vehicleType = freezed,
    Object? model = freezed,
    Object? operatorEmployeeId = freezed,
    Object? operatorName = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _Vehicle(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        registrationNumber: null == registrationNumber
            ? _self.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        ownership: null == ownership
            ? _self.ownership
            : ownership // ignore: cast_nullable_to_non_nullable
                  as VehicleOwnership,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as VehicleStatus,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        vehicleType: freezed == vehicleType
            ? _self.vehicleType
            : vehicleType // ignore: cast_nullable_to_non_nullable
                  as String?,
        model: freezed == model
            ? _self.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String?,
        operatorEmployeeId: freezed == operatorEmployeeId
            ? _self.operatorEmployeeId
            : operatorEmployeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        operatorName: freezed == operatorName
            ? _self.operatorName
            : operatorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
