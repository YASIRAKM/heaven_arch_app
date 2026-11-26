// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fleet_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VehicleListQuery {
  PageRequest get page;
  VehicleStatus? get status;

  /// Create a copy of VehicleListQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleListQueryCopyWith<VehicleListQuery> get copyWith =>
      _$VehicleListQueryCopyWithImpl<VehicleListQuery>(
        this as VehicleListQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleListQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, status);

  @override
  String toString() {
    return 'VehicleListQuery(page: $page, status: $status)';
  }
}

/// @nodoc
abstract mixin class $VehicleListQueryCopyWith<$Res> {
  factory $VehicleListQueryCopyWith(
    VehicleListQuery value,
    $Res Function(VehicleListQuery) _then,
  ) = _$VehicleListQueryCopyWithImpl;
  @useResult
  $Res call({PageRequest page, VehicleStatus? status});
}

/// @nodoc
class _$VehicleListQueryCopyWithImpl<$Res>
    implements $VehicleListQueryCopyWith<$Res> {
  _$VehicleListQueryCopyWithImpl(this._self, this._then);

  final VehicleListQuery _self;
  final $Res Function(VehicleListQuery) _then;

  /// Create a copy of VehicleListQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? page = null, Object? status = freezed}) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as VehicleStatus?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VehicleListQuery].
extension VehicleListQueryPatterns on VehicleListQuery {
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
    TResult Function(_VehicleListQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleListQuery() when $default != null:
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
    TResult Function(_VehicleListQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleListQuery():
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
    TResult? Function(_VehicleListQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleListQuery() when $default != null:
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
    TResult Function(PageRequest page, VehicleStatus? status)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleListQuery() when $default != null:
        return $default(_that.page, _that.status);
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
    TResult Function(PageRequest page, VehicleStatus? status) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleListQuery():
        return $default(_that.page, _that.status);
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
    TResult? Function(PageRequest page, VehicleStatus? status)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleListQuery() when $default != null:
        return $default(_that.page, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VehicleListQuery implements VehicleListQuery {
  const _VehicleListQuery({this.page = const PageRequest(), this.status});

  @override
  @JsonKey()
  final PageRequest page;
  @override
  final VehicleStatus? status;

  /// Create a copy of VehicleListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleListQueryCopyWith<_VehicleListQuery> get copyWith =>
      __$VehicleListQueryCopyWithImpl<_VehicleListQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleListQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, status);

  @override
  String toString() {
    return 'VehicleListQuery(page: $page, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$VehicleListQueryCopyWith<$Res>
    implements $VehicleListQueryCopyWith<$Res> {
  factory _$VehicleListQueryCopyWith(
    _VehicleListQuery value,
    $Res Function(_VehicleListQuery) _then,
  ) = __$VehicleListQueryCopyWithImpl;
  @override
  @useResult
  $Res call({PageRequest page, VehicleStatus? status});
}

/// @nodoc
class __$VehicleListQueryCopyWithImpl<$Res>
    implements _$VehicleListQueryCopyWith<$Res> {
  __$VehicleListQueryCopyWithImpl(this._self, this._then);

  final _VehicleListQuery _self;
  final $Res Function(_VehicleListQuery) _then;

  /// Create a copy of VehicleListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? page = null, Object? status = freezed}) {
    return _then(
      _VehicleListQuery(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as VehicleStatus?,
      ),
    );
  }
}

/// @nodoc
mixin _$FleetPeriod {
  DateTime? get from;
  DateTime? get to;

  /// Create a copy of FleetPeriod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FleetPeriodCopyWith<FleetPeriod> get copyWith =>
      _$FleetPeriodCopyWithImpl<FleetPeriod>(this as FleetPeriod, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FleetPeriod &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(runtimeType, from, to);

  @override
  String toString() {
    return 'FleetPeriod(from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $FleetPeriodCopyWith<$Res> {
  factory $FleetPeriodCopyWith(
    FleetPeriod value,
    $Res Function(FleetPeriod) _then,
  ) = _$FleetPeriodCopyWithImpl;
  @useResult
  $Res call({DateTime? from, DateTime? to});
}

/// @nodoc
class _$FleetPeriodCopyWithImpl<$Res> implements $FleetPeriodCopyWith<$Res> {
  _$FleetPeriodCopyWithImpl(this._self, this._then);

  final FleetPeriod _self;
  final $Res Function(FleetPeriod) _then;

  /// Create a copy of FleetPeriod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? from = freezed, Object? to = freezed}) {
    return _then(
      _self.copyWith(
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [FleetPeriod].
extension FleetPeriodPatterns on FleetPeriod {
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
    TResult Function(_FleetPeriod value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetPeriod() when $default != null:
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
    TResult Function(_FleetPeriod value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetPeriod():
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
    TResult? Function(_FleetPeriod value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetPeriod() when $default != null:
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
    TResult Function(DateTime? from, DateTime? to)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetPeriod() when $default != null:
        return $default(_that.from, _that.to);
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
    TResult Function(DateTime? from, DateTime? to) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetPeriod():
        return $default(_that.from, _that.to);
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
    TResult? Function(DateTime? from, DateTime? to)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetPeriod() when $default != null:
        return $default(_that.from, _that.to);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FleetPeriod implements FleetPeriod {
  const _FleetPeriod({this.from, this.to});

  @override
  final DateTime? from;
  @override
  final DateTime? to;

  /// Create a copy of FleetPeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FleetPeriodCopyWith<_FleetPeriod> get copyWith =>
      __$FleetPeriodCopyWithImpl<_FleetPeriod>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FleetPeriod &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(runtimeType, from, to);

  @override
  String toString() {
    return 'FleetPeriod(from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$FleetPeriodCopyWith<$Res>
    implements $FleetPeriodCopyWith<$Res> {
  factory _$FleetPeriodCopyWith(
    _FleetPeriod value,
    $Res Function(_FleetPeriod) _then,
  ) = __$FleetPeriodCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime? from, DateTime? to});
}

/// @nodoc
class __$FleetPeriodCopyWithImpl<$Res> implements _$FleetPeriodCopyWith<$Res> {
  __$FleetPeriodCopyWithImpl(this._self, this._then);

  final _FleetPeriod _self;
  final $Res Function(_FleetPeriod) _then;

  /// Create a copy of FleetPeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? from = freezed, Object? to = freezed}) {
    return _then(
      _FleetPeriod(
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
mixin _$VehicleDraft {
  String get name;
  String get registrationNumber;
  VehicleOwnership get ownership;
  VehicleStatus get status;
  String? get vehicleType;
  String? get model;
  String? get operatorEmployeeId;
  String? get operatorName;
  String? get notes;

  /// Create a copy of VehicleDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleDraftCopyWith<VehicleDraft> get copyWith =>
      _$VehicleDraftCopyWithImpl<VehicleDraft>(
        this as VehicleDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.ownership, ownership) ||
                other.ownership == ownership) &&
            (identical(other.status, status) || other.status == status) &&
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
    name,
    registrationNumber,
    ownership,
    status,
    vehicleType,
    model,
    operatorEmployeeId,
    operatorName,
    notes,
  );

  @override
  String toString() {
    return 'VehicleDraft(name: $name, registrationNumber: $registrationNumber, ownership: $ownership, status: $status, vehicleType: $vehicleType, model: $model, operatorEmployeeId: $operatorEmployeeId, operatorName: $operatorName, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VehicleDraftCopyWith<$Res> {
  factory $VehicleDraftCopyWith(
    VehicleDraft value,
    $Res Function(VehicleDraft) _then,
  ) = _$VehicleDraftCopyWithImpl;
  @useResult
  $Res call({
    String name,
    String registrationNumber,
    VehicleOwnership ownership,
    VehicleStatus status,
    String? vehicleType,
    String? model,
    String? operatorEmployeeId,
    String? operatorName,
    String? notes,
  });
}

/// @nodoc
class _$VehicleDraftCopyWithImpl<$Res> implements $VehicleDraftCopyWith<$Res> {
  _$VehicleDraftCopyWithImpl(this._self, this._then);

  final VehicleDraft _self;
  final $Res Function(VehicleDraft) _then;

  /// Create a copy of VehicleDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? registrationNumber = null,
    Object? ownership = null,
    Object? status = null,
    Object? vehicleType = freezed,
    Object? model = freezed,
    Object? operatorEmployeeId = freezed,
    Object? operatorName = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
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

/// Adds pattern-matching-related methods to [VehicleDraft].
extension VehicleDraftPatterns on VehicleDraft {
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
    TResult Function(_VehicleDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleDraft() when $default != null:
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
    TResult Function(_VehicleDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleDraft():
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
    TResult? Function(_VehicleDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleDraft() when $default != null:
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
      String name,
      String registrationNumber,
      VehicleOwnership ownership,
      VehicleStatus status,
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
      case _VehicleDraft() when $default != null:
        return $default(
          _that.name,
          _that.registrationNumber,
          _that.ownership,
          _that.status,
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
      String name,
      String registrationNumber,
      VehicleOwnership ownership,
      VehicleStatus status,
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
      case _VehicleDraft():
        return $default(
          _that.name,
          _that.registrationNumber,
          _that.ownership,
          _that.status,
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
      String name,
      String registrationNumber,
      VehicleOwnership ownership,
      VehicleStatus status,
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
      case _VehicleDraft() when $default != null:
        return $default(
          _that.name,
          _that.registrationNumber,
          _that.ownership,
          _that.status,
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

class _VehicleDraft implements VehicleDraft {
  const _VehicleDraft({
    required this.name,
    required this.registrationNumber,
    required this.ownership,
    required this.status,
    this.vehicleType,
    this.model,
    this.operatorEmployeeId,
    this.operatorName,
    this.notes,
  });

  @override
  final String name;
  @override
  final String registrationNumber;
  @override
  final VehicleOwnership ownership;
  @override
  final VehicleStatus status;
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

  /// Create a copy of VehicleDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleDraftCopyWith<_VehicleDraft> get copyWith =>
      __$VehicleDraftCopyWithImpl<_VehicleDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.ownership, ownership) ||
                other.ownership == ownership) &&
            (identical(other.status, status) || other.status == status) &&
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
    name,
    registrationNumber,
    ownership,
    status,
    vehicleType,
    model,
    operatorEmployeeId,
    operatorName,
    notes,
  );

  @override
  String toString() {
    return 'VehicleDraft(name: $name, registrationNumber: $registrationNumber, ownership: $ownership, status: $status, vehicleType: $vehicleType, model: $model, operatorEmployeeId: $operatorEmployeeId, operatorName: $operatorName, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VehicleDraftCopyWith<$Res>
    implements $VehicleDraftCopyWith<$Res> {
  factory _$VehicleDraftCopyWith(
    _VehicleDraft value,
    $Res Function(_VehicleDraft) _then,
  ) = __$VehicleDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String name,
    String registrationNumber,
    VehicleOwnership ownership,
    VehicleStatus status,
    String? vehicleType,
    String? model,
    String? operatorEmployeeId,
    String? operatorName,
    String? notes,
  });
}

/// @nodoc
class __$VehicleDraftCopyWithImpl<$Res>
    implements _$VehicleDraftCopyWith<$Res> {
  __$VehicleDraftCopyWithImpl(this._self, this._then);

  final _VehicleDraft _self;
  final $Res Function(_VehicleDraft) _then;

  /// Create a copy of VehicleDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? registrationNumber = null,
    Object? ownership = null,
    Object? status = null,
    Object? vehicleType = freezed,
    Object? model = freezed,
    Object? operatorEmployeeId = freezed,
    Object? operatorName = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _VehicleDraft(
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

/// @nodoc
mixin _$VehicleTransactionDraft {
  /// Date only, `DateTime.utc(y, m, d)`.
  DateTime get transactionDate;
  VehicleTransactionDirection get direction;
  VehicleTransactionCategory get category;
  Decimal get amount;
  PaymentMode get mode;
  String? get projectId;
  String? get attachmentId;

  /// Null lets the server use the default cash account.
  String? get cashAccountId;
  String? get description;

  /// Create a copy of VehicleTransactionDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleTransactionDraftCopyWith<VehicleTransactionDraft> get copyWith =>
      _$VehicleTransactionDraftCopyWithImpl<VehicleTransactionDraft>(
        this as VehicleTransactionDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleTransactionDraft &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    transactionDate,
    direction,
    category,
    amount,
    mode,
    projectId,
    attachmentId,
    cashAccountId,
    description,
  );

  @override
  String toString() {
    return 'VehicleTransactionDraft(transactionDate: $transactionDate, direction: $direction, category: $category, amount: $amount, mode: $mode, projectId: $projectId, attachmentId: $attachmentId, cashAccountId: $cashAccountId, description: $description)';
  }
}

/// @nodoc
abstract mixin class $VehicleTransactionDraftCopyWith<$Res> {
  factory $VehicleTransactionDraftCopyWith(
    VehicleTransactionDraft value,
    $Res Function(VehicleTransactionDraft) _then,
  ) = _$VehicleTransactionDraftCopyWithImpl;
  @useResult
  $Res call({
    DateTime transactionDate,
    VehicleTransactionDirection direction,
    VehicleTransactionCategory category,
    Decimal amount,
    PaymentMode mode,
    String? projectId,
    String? attachmentId,
    String? cashAccountId,
    String? description,
  });
}

/// @nodoc
class _$VehicleTransactionDraftCopyWithImpl<$Res>
    implements $VehicleTransactionDraftCopyWith<$Res> {
  _$VehicleTransactionDraftCopyWithImpl(this._self, this._then);

  final VehicleTransactionDraft _self;
  final $Res Function(VehicleTransactionDraft) _then;

  /// Create a copy of VehicleTransactionDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionDate = null,
    Object? direction = null,
    Object? category = null,
    Object? amount = null,
    Object? mode = null,
    Object? projectId = freezed,
    Object? attachmentId = freezed,
    Object? cashAccountId = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _self.copyWith(
        transactionDate: null == transactionDate
            ? _self.transactionDate
            : transactionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDirection,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionCategory,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PaymentMode,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VehicleTransactionDraft].
extension VehicleTransactionDraftPatterns on VehicleTransactionDraft {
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
    TResult Function(_VehicleTransactionDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleTransactionDraft() when $default != null:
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
    TResult Function(_VehicleTransactionDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransactionDraft():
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
    TResult? Function(_VehicleTransactionDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransactionDraft() when $default != null:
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
      DateTime transactionDate,
      VehicleTransactionDirection direction,
      VehicleTransactionCategory category,
      Decimal amount,
      PaymentMode mode,
      String? projectId,
      String? attachmentId,
      String? cashAccountId,
      String? description,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleTransactionDraft() when $default != null:
        return $default(
          _that.transactionDate,
          _that.direction,
          _that.category,
          _that.amount,
          _that.mode,
          _that.projectId,
          _that.attachmentId,
          _that.cashAccountId,
          _that.description,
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
      DateTime transactionDate,
      VehicleTransactionDirection direction,
      VehicleTransactionCategory category,
      Decimal amount,
      PaymentMode mode,
      String? projectId,
      String? attachmentId,
      String? cashAccountId,
      String? description,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransactionDraft():
        return $default(
          _that.transactionDate,
          _that.direction,
          _that.category,
          _that.amount,
          _that.mode,
          _that.projectId,
          _that.attachmentId,
          _that.cashAccountId,
          _that.description,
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
      DateTime transactionDate,
      VehicleTransactionDirection direction,
      VehicleTransactionCategory category,
      Decimal amount,
      PaymentMode mode,
      String? projectId,
      String? attachmentId,
      String? cashAccountId,
      String? description,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransactionDraft() when $default != null:
        return $default(
          _that.transactionDate,
          _that.direction,
          _that.category,
          _that.amount,
          _that.mode,
          _that.projectId,
          _that.attachmentId,
          _that.cashAccountId,
          _that.description,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VehicleTransactionDraft implements VehicleTransactionDraft {
  const _VehicleTransactionDraft({
    required this.transactionDate,
    required this.direction,
    required this.category,
    required this.amount,
    required this.mode,
    this.projectId,
    this.attachmentId,
    this.cashAccountId,
    this.description,
  });

  /// Date only, `DateTime.utc(y, m, d)`.
  @override
  final DateTime transactionDate;
  @override
  final VehicleTransactionDirection direction;
  @override
  final VehicleTransactionCategory category;
  @override
  final Decimal amount;
  @override
  final PaymentMode mode;
  @override
  final String? projectId;
  @override
  final String? attachmentId;

  /// Null lets the server use the default cash account.
  @override
  final String? cashAccountId;
  @override
  final String? description;

  /// Create a copy of VehicleTransactionDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleTransactionDraftCopyWith<_VehicleTransactionDraft> get copyWith =>
      __$VehicleTransactionDraftCopyWithImpl<_VehicleTransactionDraft>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleTransactionDraft &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    transactionDate,
    direction,
    category,
    amount,
    mode,
    projectId,
    attachmentId,
    cashAccountId,
    description,
  );

  @override
  String toString() {
    return 'VehicleTransactionDraft(transactionDate: $transactionDate, direction: $direction, category: $category, amount: $amount, mode: $mode, projectId: $projectId, attachmentId: $attachmentId, cashAccountId: $cashAccountId, description: $description)';
  }
}

/// @nodoc
abstract mixin class _$VehicleTransactionDraftCopyWith<$Res>
    implements $VehicleTransactionDraftCopyWith<$Res> {
  factory _$VehicleTransactionDraftCopyWith(
    _VehicleTransactionDraft value,
    $Res Function(_VehicleTransactionDraft) _then,
  ) = __$VehicleTransactionDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime transactionDate,
    VehicleTransactionDirection direction,
    VehicleTransactionCategory category,
    Decimal amount,
    PaymentMode mode,
    String? projectId,
    String? attachmentId,
    String? cashAccountId,
    String? description,
  });
}

/// @nodoc
class __$VehicleTransactionDraftCopyWithImpl<$Res>
    implements _$VehicleTransactionDraftCopyWith<$Res> {
  __$VehicleTransactionDraftCopyWithImpl(this._self, this._then);

  final _VehicleTransactionDraft _self;
  final $Res Function(_VehicleTransactionDraft) _then;

  /// Create a copy of VehicleTransactionDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transactionDate = null,
    Object? direction = null,
    Object? category = null,
    Object? amount = null,
    Object? mode = null,
    Object? projectId = freezed,
    Object? attachmentId = freezed,
    Object? cashAccountId = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _VehicleTransactionDraft(
        transactionDate: null == transactionDate
            ? _self.transactionDate
            : transactionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDirection,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionCategory,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PaymentMode,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$RecordVehicleTransactionParams {
  String get vehicleId;
  VehicleTransactionDraft get draft;
  IdempotencyKey? get idempotencyKey;

  /// Create a copy of RecordVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecordVehicleTransactionParamsCopyWith<RecordVehicleTransactionParams>
  get copyWith =>
      _$RecordVehicleTransactionParamsCopyWithImpl<
        RecordVehicleTransactionParams
      >(this as RecordVehicleTransactionParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RecordVehicleTransactionParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.draft, draft) || other.draft == draft) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, vehicleId, draft, idempotencyKey);

  @override
  String toString() {
    return 'RecordVehicleTransactionParams(vehicleId: $vehicleId, draft: $draft, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class $RecordVehicleTransactionParamsCopyWith<$Res> {
  factory $RecordVehicleTransactionParamsCopyWith(
    RecordVehicleTransactionParams value,
    $Res Function(RecordVehicleTransactionParams) _then,
  ) = _$RecordVehicleTransactionParamsCopyWithImpl;
  @useResult
  $Res call({
    String vehicleId,
    VehicleTransactionDraft draft,
    IdempotencyKey? idempotencyKey,
  });

  $VehicleTransactionDraftCopyWith<$Res> get draft;
}

/// @nodoc
class _$RecordVehicleTransactionParamsCopyWithImpl<$Res>
    implements $RecordVehicleTransactionParamsCopyWith<$Res> {
  _$RecordVehicleTransactionParamsCopyWithImpl(this._self, this._then);

  final RecordVehicleTransactionParams _self;
  final $Res Function(RecordVehicleTransactionParams) _then;

  /// Create a copy of RecordVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vehicleId = null,
    Object? draft = null,
    Object? idempotencyKey = freezed,
  }) {
    return _then(
      _self.copyWith(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDraft,
        idempotencyKey: freezed == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey?,
      ),
    );
  }

  /// Create a copy of RecordVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleTransactionDraftCopyWith<$Res> get draft {
    return $VehicleTransactionDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// Adds pattern-matching-related methods to [RecordVehicleTransactionParams].
extension RecordVehicleTransactionParamsPatterns
    on RecordVehicleTransactionParams {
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
    TResult Function(_RecordVehicleTransactionParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RecordVehicleTransactionParams() when $default != null:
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
    TResult Function(_RecordVehicleTransactionParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordVehicleTransactionParams():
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
    TResult? Function(_RecordVehicleTransactionParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordVehicleTransactionParams() when $default != null:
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
      String vehicleId,
      VehicleTransactionDraft draft,
      IdempotencyKey? idempotencyKey,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RecordVehicleTransactionParams() when $default != null:
        return $default(_that.vehicleId, _that.draft, _that.idempotencyKey);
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
      String vehicleId,
      VehicleTransactionDraft draft,
      IdempotencyKey? idempotencyKey,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordVehicleTransactionParams():
        return $default(_that.vehicleId, _that.draft, _that.idempotencyKey);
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
      String vehicleId,
      VehicleTransactionDraft draft,
      IdempotencyKey? idempotencyKey,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecordVehicleTransactionParams() when $default != null:
        return $default(_that.vehicleId, _that.draft, _that.idempotencyKey);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _RecordVehicleTransactionParams
    implements RecordVehicleTransactionParams {
  const _RecordVehicleTransactionParams({
    required this.vehicleId,
    required this.draft,
    this.idempotencyKey,
  });

  @override
  final String vehicleId;
  @override
  final VehicleTransactionDraft draft;
  @override
  final IdempotencyKey? idempotencyKey;

  /// Create a copy of RecordVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RecordVehicleTransactionParamsCopyWith<_RecordVehicleTransactionParams>
  get copyWith =>
      __$RecordVehicleTransactionParamsCopyWithImpl<
        _RecordVehicleTransactionParams
      >(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RecordVehicleTransactionParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.draft, draft) || other.draft == draft) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, vehicleId, draft, idempotencyKey);

  @override
  String toString() {
    return 'RecordVehicleTransactionParams(vehicleId: $vehicleId, draft: $draft, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class _$RecordVehicleTransactionParamsCopyWith<$Res>
    implements $RecordVehicleTransactionParamsCopyWith<$Res> {
  factory _$RecordVehicleTransactionParamsCopyWith(
    _RecordVehicleTransactionParams value,
    $Res Function(_RecordVehicleTransactionParams) _then,
  ) = __$RecordVehicleTransactionParamsCopyWithImpl;
  @override
  @useResult
  $Res call({
    String vehicleId,
    VehicleTransactionDraft draft,
    IdempotencyKey? idempotencyKey,
  });

  @override
  $VehicleTransactionDraftCopyWith<$Res> get draft;
}

/// @nodoc
class __$RecordVehicleTransactionParamsCopyWithImpl<$Res>
    implements _$RecordVehicleTransactionParamsCopyWith<$Res> {
  __$RecordVehicleTransactionParamsCopyWithImpl(this._self, this._then);

  final _RecordVehicleTransactionParams _self;
  final $Res Function(_RecordVehicleTransactionParams) _then;

  /// Create a copy of RecordVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vehicleId = null,
    Object? draft = null,
    Object? idempotencyKey = freezed,
  }) {
    return _then(
      _RecordVehicleTransactionParams(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDraft,
        idempotencyKey: freezed == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey?,
      ),
    );
  }

  /// Create a copy of RecordVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleTransactionDraftCopyWith<$Res> get draft {
    return $VehicleTransactionDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// @nodoc
mixin _$CorrectVehicleTransactionParams {
  String get vehicleId;
  String get transactionId;
  VehicleTransactionDraft get draft;

  /// Create a copy of CorrectVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CorrectVehicleTransactionParamsCopyWith<CorrectVehicleTransactionParams>
  get copyWith =>
      _$CorrectVehicleTransactionParamsCopyWithImpl<
        CorrectVehicleTransactionParams
      >(this as CorrectVehicleTransactionParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CorrectVehicleTransactionParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, vehicleId, transactionId, draft);

  @override
  String toString() {
    return 'CorrectVehicleTransactionParams(vehicleId: $vehicleId, transactionId: $transactionId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class $CorrectVehicleTransactionParamsCopyWith<$Res> {
  factory $CorrectVehicleTransactionParamsCopyWith(
    CorrectVehicleTransactionParams value,
    $Res Function(CorrectVehicleTransactionParams) _then,
  ) = _$CorrectVehicleTransactionParamsCopyWithImpl;
  @useResult
  $Res call({
    String vehicleId,
    String transactionId,
    VehicleTransactionDraft draft,
  });

  $VehicleTransactionDraftCopyWith<$Res> get draft;
}

/// @nodoc
class _$CorrectVehicleTransactionParamsCopyWithImpl<$Res>
    implements $CorrectVehicleTransactionParamsCopyWith<$Res> {
  _$CorrectVehicleTransactionParamsCopyWithImpl(this._self, this._then);

  final CorrectVehicleTransactionParams _self;
  final $Res Function(CorrectVehicleTransactionParams) _then;

  /// Create a copy of CorrectVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vehicleId = null,
    Object? transactionId = null,
    Object? draft = null,
  }) {
    return _then(
      _self.copyWith(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionId: null == transactionId
            ? _self.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDraft,
      ),
    );
  }

  /// Create a copy of CorrectVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleTransactionDraftCopyWith<$Res> get draft {
    return $VehicleTransactionDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CorrectVehicleTransactionParams].
extension CorrectVehicleTransactionParamsPatterns
    on CorrectVehicleTransactionParams {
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
    TResult Function(_CorrectVehicleTransactionParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorrectVehicleTransactionParams() when $default != null:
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
    TResult Function(_CorrectVehicleTransactionParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectVehicleTransactionParams():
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
    TResult? Function(_CorrectVehicleTransactionParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectVehicleTransactionParams() when $default != null:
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
      String vehicleId,
      String transactionId,
      VehicleTransactionDraft draft,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorrectVehicleTransactionParams() when $default != null:
        return $default(_that.vehicleId, _that.transactionId, _that.draft);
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
      String vehicleId,
      String transactionId,
      VehicleTransactionDraft draft,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectVehicleTransactionParams():
        return $default(_that.vehicleId, _that.transactionId, _that.draft);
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
      String vehicleId,
      String transactionId,
      VehicleTransactionDraft draft,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectVehicleTransactionParams() when $default != null:
        return $default(_that.vehicleId, _that.transactionId, _that.draft);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CorrectVehicleTransactionParams
    implements CorrectVehicleTransactionParams {
  const _CorrectVehicleTransactionParams({
    required this.vehicleId,
    required this.transactionId,
    required this.draft,
  });

  @override
  final String vehicleId;
  @override
  final String transactionId;
  @override
  final VehicleTransactionDraft draft;

  /// Create a copy of CorrectVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CorrectVehicleTransactionParamsCopyWith<_CorrectVehicleTransactionParams>
  get copyWith =>
      __$CorrectVehicleTransactionParamsCopyWithImpl<
        _CorrectVehicleTransactionParams
      >(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CorrectVehicleTransactionParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, vehicleId, transactionId, draft);

  @override
  String toString() {
    return 'CorrectVehicleTransactionParams(vehicleId: $vehicleId, transactionId: $transactionId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class _$CorrectVehicleTransactionParamsCopyWith<$Res>
    implements $CorrectVehicleTransactionParamsCopyWith<$Res> {
  factory _$CorrectVehicleTransactionParamsCopyWith(
    _CorrectVehicleTransactionParams value,
    $Res Function(_CorrectVehicleTransactionParams) _then,
  ) = __$CorrectVehicleTransactionParamsCopyWithImpl;
  @override
  @useResult
  $Res call({
    String vehicleId,
    String transactionId,
    VehicleTransactionDraft draft,
  });

  @override
  $VehicleTransactionDraftCopyWith<$Res> get draft;
}

/// @nodoc
class __$CorrectVehicleTransactionParamsCopyWithImpl<$Res>
    implements _$CorrectVehicleTransactionParamsCopyWith<$Res> {
  __$CorrectVehicleTransactionParamsCopyWithImpl(this._self, this._then);

  final _CorrectVehicleTransactionParams _self;
  final $Res Function(_CorrectVehicleTransactionParams) _then;

  /// Create a copy of CorrectVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vehicleId = null,
    Object? transactionId = null,
    Object? draft = null,
  }) {
    return _then(
      _CorrectVehicleTransactionParams(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionId: null == transactionId
            ? _self.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDraft,
      ),
    );
  }

  /// Create a copy of CorrectVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleTransactionDraftCopyWith<$Res> get draft {
    return $VehicleTransactionDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// @nodoc
mixin _$VoidVehicleTransactionParams {
  String get vehicleId;
  String get transactionId;
  String? get reason;

  /// Create a copy of VoidVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VoidVehicleTransactionParamsCopyWith<VoidVehicleTransactionParams>
  get copyWith =>
      _$VoidVehicleTransactionParamsCopyWithImpl<VoidVehicleTransactionParams>(
        this as VoidVehicleTransactionParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VoidVehicleTransactionParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, vehicleId, transactionId, reason);

  @override
  String toString() {
    return 'VoidVehicleTransactionParams(vehicleId: $vehicleId, transactionId: $transactionId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $VoidVehicleTransactionParamsCopyWith<$Res> {
  factory $VoidVehicleTransactionParamsCopyWith(
    VoidVehicleTransactionParams value,
    $Res Function(VoidVehicleTransactionParams) _then,
  ) = _$VoidVehicleTransactionParamsCopyWithImpl;
  @useResult
  $Res call({String vehicleId, String transactionId, String? reason});
}

/// @nodoc
class _$VoidVehicleTransactionParamsCopyWithImpl<$Res>
    implements $VoidVehicleTransactionParamsCopyWith<$Res> {
  _$VoidVehicleTransactionParamsCopyWithImpl(this._self, this._then);

  final VoidVehicleTransactionParams _self;
  final $Res Function(VoidVehicleTransactionParams) _then;

  /// Create a copy of VoidVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vehicleId = null,
    Object? transactionId = null,
    Object? reason = freezed,
  }) {
    return _then(
      _self.copyWith(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionId: null == transactionId
            ? _self.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VoidVehicleTransactionParams].
extension VoidVehicleTransactionParamsPatterns on VoidVehicleTransactionParams {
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
    TResult Function(_VoidVehicleTransactionParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VoidVehicleTransactionParams() when $default != null:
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
    TResult Function(_VoidVehicleTransactionParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidVehicleTransactionParams():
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
    TResult? Function(_VoidVehicleTransactionParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidVehicleTransactionParams() when $default != null:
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
    TResult Function(String vehicleId, String transactionId, String? reason)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VoidVehicleTransactionParams() when $default != null:
        return $default(_that.vehicleId, _that.transactionId, _that.reason);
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
    TResult Function(String vehicleId, String transactionId, String? reason)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidVehicleTransactionParams():
        return $default(_that.vehicleId, _that.transactionId, _that.reason);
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
    TResult? Function(String vehicleId, String transactionId, String? reason)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidVehicleTransactionParams() when $default != null:
        return $default(_that.vehicleId, _that.transactionId, _that.reason);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VoidVehicleTransactionParams implements VoidVehicleTransactionParams {
  const _VoidVehicleTransactionParams({
    required this.vehicleId,
    required this.transactionId,
    this.reason,
  });

  @override
  final String vehicleId;
  @override
  final String transactionId;
  @override
  final String? reason;

  /// Create a copy of VoidVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VoidVehicleTransactionParamsCopyWith<_VoidVehicleTransactionParams>
  get copyWith =>
      __$VoidVehicleTransactionParamsCopyWithImpl<
        _VoidVehicleTransactionParams
      >(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VoidVehicleTransactionParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, vehicleId, transactionId, reason);

  @override
  String toString() {
    return 'VoidVehicleTransactionParams(vehicleId: $vehicleId, transactionId: $transactionId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class _$VoidVehicleTransactionParamsCopyWith<$Res>
    implements $VoidVehicleTransactionParamsCopyWith<$Res> {
  factory _$VoidVehicleTransactionParamsCopyWith(
    _VoidVehicleTransactionParams value,
    $Res Function(_VoidVehicleTransactionParams) _then,
  ) = __$VoidVehicleTransactionParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String vehicleId, String transactionId, String? reason});
}

/// @nodoc
class __$VoidVehicleTransactionParamsCopyWithImpl<$Res>
    implements _$VoidVehicleTransactionParamsCopyWith<$Res> {
  __$VoidVehicleTransactionParamsCopyWithImpl(this._self, this._then);

  final _VoidVehicleTransactionParams _self;
  final $Res Function(_VoidVehicleTransactionParams) _then;

  /// Create a copy of VoidVehicleTransactionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vehicleId = null,
    Object? transactionId = null,
    Object? reason = freezed,
  }) {
    return _then(
      _VoidVehicleTransactionParams(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionId: null == transactionId
            ? _self.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$UpdateVehicleParams {
  String get vehicleId;
  VehicleDraft get draft;

  /// Create a copy of UpdateVehicleParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateVehicleParamsCopyWith<UpdateVehicleParams> get copyWith =>
      _$UpdateVehicleParamsCopyWithImpl<UpdateVehicleParams>(
        this as UpdateVehicleParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateVehicleParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, vehicleId, draft);

  @override
  String toString() {
    return 'UpdateVehicleParams(vehicleId: $vehicleId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class $UpdateVehicleParamsCopyWith<$Res> {
  factory $UpdateVehicleParamsCopyWith(
    UpdateVehicleParams value,
    $Res Function(UpdateVehicleParams) _then,
  ) = _$UpdateVehicleParamsCopyWithImpl;
  @useResult
  $Res call({String vehicleId, VehicleDraft draft});

  $VehicleDraftCopyWith<$Res> get draft;
}

/// @nodoc
class _$UpdateVehicleParamsCopyWithImpl<$Res>
    implements $UpdateVehicleParamsCopyWith<$Res> {
  _$UpdateVehicleParamsCopyWithImpl(this._self, this._then);

  final UpdateVehicleParams _self;
  final $Res Function(UpdateVehicleParams) _then;

  /// Create a copy of UpdateVehicleParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? vehicleId = null, Object? draft = null}) {
    return _then(
      _self.copyWith(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as VehicleDraft,
      ),
    );
  }

  /// Create a copy of UpdateVehicleParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleDraftCopyWith<$Res> get draft {
    return $VehicleDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UpdateVehicleParams].
extension UpdateVehicleParamsPatterns on UpdateVehicleParams {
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
    TResult Function(_UpdateVehicleParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpdateVehicleParams() when $default != null:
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
    TResult Function(_UpdateVehicleParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateVehicleParams():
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
    TResult? Function(_UpdateVehicleParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateVehicleParams() when $default != null:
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
    TResult Function(String vehicleId, VehicleDraft draft)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpdateVehicleParams() when $default != null:
        return $default(_that.vehicleId, _that.draft);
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
    TResult Function(String vehicleId, VehicleDraft draft) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateVehicleParams():
        return $default(_that.vehicleId, _that.draft);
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
    TResult? Function(String vehicleId, VehicleDraft draft)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdateVehicleParams() when $default != null:
        return $default(_that.vehicleId, _that.draft);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UpdateVehicleParams implements UpdateVehicleParams {
  const _UpdateVehicleParams({required this.vehicleId, required this.draft});

  @override
  final String vehicleId;
  @override
  final VehicleDraft draft;

  /// Create a copy of UpdateVehicleParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateVehicleParamsCopyWith<_UpdateVehicleParams> get copyWith =>
      __$UpdateVehicleParamsCopyWithImpl<_UpdateVehicleParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpdateVehicleParams &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, vehicleId, draft);

  @override
  String toString() {
    return 'UpdateVehicleParams(vehicleId: $vehicleId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class _$UpdateVehicleParamsCopyWith<$Res>
    implements $UpdateVehicleParamsCopyWith<$Res> {
  factory _$UpdateVehicleParamsCopyWith(
    _UpdateVehicleParams value,
    $Res Function(_UpdateVehicleParams) _then,
  ) = __$UpdateVehicleParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String vehicleId, VehicleDraft draft});

  @override
  $VehicleDraftCopyWith<$Res> get draft;
}

/// @nodoc
class __$UpdateVehicleParamsCopyWithImpl<$Res>
    implements _$UpdateVehicleParamsCopyWith<$Res> {
  __$UpdateVehicleParamsCopyWithImpl(this._self, this._then);

  final _UpdateVehicleParams _self;
  final $Res Function(_UpdateVehicleParams) _then;

  /// Create a copy of UpdateVehicleParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? vehicleId = null, Object? draft = null}) {
    return _then(
      _UpdateVehicleParams(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as VehicleDraft,
      ),
    );
  }

  /// Create a copy of UpdateVehicleParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleDraftCopyWith<$Res> get draft {
    return $VehicleDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// @nodoc
mixin _$VehicleLedgerQuery {
  String get vehicleId;
  FleetPeriod get period;

  /// Create a copy of VehicleLedgerQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleLedgerQueryCopyWith<VehicleLedgerQuery> get copyWith =>
      _$VehicleLedgerQueryCopyWithImpl<VehicleLedgerQuery>(
        this as VehicleLedgerQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleLedgerQuery &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.period, period) || other.period == period));
  }

  @override
  int get hashCode => Object.hash(runtimeType, vehicleId, period);

  @override
  String toString() {
    return 'VehicleLedgerQuery(vehicleId: $vehicleId, period: $period)';
  }
}

/// @nodoc
abstract mixin class $VehicleLedgerQueryCopyWith<$Res> {
  factory $VehicleLedgerQueryCopyWith(
    VehicleLedgerQuery value,
    $Res Function(VehicleLedgerQuery) _then,
  ) = _$VehicleLedgerQueryCopyWithImpl;
  @useResult
  $Res call({String vehicleId, FleetPeriod period});

  $FleetPeriodCopyWith<$Res> get period;
}

/// @nodoc
class _$VehicleLedgerQueryCopyWithImpl<$Res>
    implements $VehicleLedgerQueryCopyWith<$Res> {
  _$VehicleLedgerQueryCopyWithImpl(this._self, this._then);

  final VehicleLedgerQuery _self;
  final $Res Function(VehicleLedgerQuery) _then;

  /// Create a copy of VehicleLedgerQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? vehicleId = null, Object? period = null}) {
    return _then(
      _self.copyWith(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        period: null == period
            ? _self.period
            : period // ignore: cast_nullable_to_non_nullable
                  as FleetPeriod,
      ),
    );
  }

  /// Create a copy of VehicleLedgerQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FleetPeriodCopyWith<$Res> get period {
    return $FleetPeriodCopyWith<$Res>(_self.period, (value) {
      return _then(_self.copyWith(period: value));
    });
  }
}

/// Adds pattern-matching-related methods to [VehicleLedgerQuery].
extension VehicleLedgerQueryPatterns on VehicleLedgerQuery {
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
    TResult Function(_VehicleLedgerQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleLedgerQuery() when $default != null:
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
    TResult Function(_VehicleLedgerQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedgerQuery():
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
    TResult? Function(_VehicleLedgerQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedgerQuery() when $default != null:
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
    TResult Function(String vehicleId, FleetPeriod period)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleLedgerQuery() when $default != null:
        return $default(_that.vehicleId, _that.period);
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
    TResult Function(String vehicleId, FleetPeriod period) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedgerQuery():
        return $default(_that.vehicleId, _that.period);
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
    TResult? Function(String vehicleId, FleetPeriod period)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedgerQuery() when $default != null:
        return $default(_that.vehicleId, _that.period);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VehicleLedgerQuery implements VehicleLedgerQuery {
  const _VehicleLedgerQuery({
    required this.vehicleId,
    this.period = const FleetPeriod(),
  });

  @override
  final String vehicleId;
  @override
  @JsonKey()
  final FleetPeriod period;

  /// Create a copy of VehicleLedgerQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleLedgerQueryCopyWith<_VehicleLedgerQuery> get copyWith =>
      __$VehicleLedgerQueryCopyWithImpl<_VehicleLedgerQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleLedgerQuery &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.period, period) || other.period == period));
  }

  @override
  int get hashCode => Object.hash(runtimeType, vehicleId, period);

  @override
  String toString() {
    return 'VehicleLedgerQuery(vehicleId: $vehicleId, period: $period)';
  }
}

/// @nodoc
abstract mixin class _$VehicleLedgerQueryCopyWith<$Res>
    implements $VehicleLedgerQueryCopyWith<$Res> {
  factory _$VehicleLedgerQueryCopyWith(
    _VehicleLedgerQuery value,
    $Res Function(_VehicleLedgerQuery) _then,
  ) = __$VehicleLedgerQueryCopyWithImpl;
  @override
  @useResult
  $Res call({String vehicleId, FleetPeriod period});

  @override
  $FleetPeriodCopyWith<$Res> get period;
}

/// @nodoc
class __$VehicleLedgerQueryCopyWithImpl<$Res>
    implements _$VehicleLedgerQueryCopyWith<$Res> {
  __$VehicleLedgerQueryCopyWithImpl(this._self, this._then);

  final _VehicleLedgerQuery _self;
  final $Res Function(_VehicleLedgerQuery) _then;

  /// Create a copy of VehicleLedgerQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? vehicleId = null, Object? period = null}) {
    return _then(
      _VehicleLedgerQuery(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        period: null == period
            ? _self.period
            : period // ignore: cast_nullable_to_non_nullable
                  as FleetPeriod,
      ),
    );
  }

  /// Create a copy of VehicleLedgerQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FleetPeriodCopyWith<$Res> get period {
    return $FleetPeriodCopyWith<$Res>(_self.period, (value) {
      return _then(_self.copyWith(period: value));
    });
  }
}
