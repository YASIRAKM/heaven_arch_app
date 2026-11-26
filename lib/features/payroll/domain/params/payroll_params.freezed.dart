// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListPayrollRunsParams {
  PageRequest get page;
  DateTime? get from;
  DateTime? get to;
  PayrollRunStatus? get status;

  /// Create a copy of ListPayrollRunsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListPayrollRunsParamsCopyWith<ListPayrollRunsParams> get copyWith =>
      _$ListPayrollRunsParamsCopyWithImpl<ListPayrollRunsParams>(
        this as ListPayrollRunsParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListPayrollRunsParams &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, from, to, status);

  @override
  String toString() {
    return 'ListPayrollRunsParams(page: $page, from: $from, to: $to, status: $status)';
  }
}

/// @nodoc
abstract mixin class $ListPayrollRunsParamsCopyWith<$Res> {
  factory $ListPayrollRunsParamsCopyWith(
    ListPayrollRunsParams value,
    $Res Function(ListPayrollRunsParams) _then,
  ) = _$ListPayrollRunsParamsCopyWithImpl;
  @useResult
  $Res call({
    PageRequest page,
    DateTime? from,
    DateTime? to,
    PayrollRunStatus? status,
  });
}

/// @nodoc
class _$ListPayrollRunsParamsCopyWithImpl<$Res>
    implements $ListPayrollRunsParamsCopyWith<$Res> {
  _$ListPayrollRunsParamsCopyWithImpl(this._self, this._then);

  final ListPayrollRunsParams _self;
  final $Res Function(ListPayrollRunsParams) _then;

  /// Create a copy of ListPayrollRunsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as PayrollRunStatus?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ListPayrollRunsParams].
extension ListPayrollRunsParamsPatterns on ListPayrollRunsParams {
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
    TResult Function(_ListPayrollRunsParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPayrollRunsParams() when $default != null:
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
    TResult Function(_ListPayrollRunsParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollRunsParams():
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
    TResult? Function(_ListPayrollRunsParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollRunsParams() when $default != null:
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
      PageRequest page,
      DateTime? from,
      DateTime? to,
      PayrollRunStatus? status,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPayrollRunsParams() when $default != null:
        return $default(_that.page, _that.from, _that.to, _that.status);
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
      PageRequest page,
      DateTime? from,
      DateTime? to,
      PayrollRunStatus? status,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollRunsParams():
        return $default(_that.page, _that.from, _that.to, _that.status);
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
      PageRequest page,
      DateTime? from,
      DateTime? to,
      PayrollRunStatus? status,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollRunsParams() when $default != null:
        return $default(_that.page, _that.from, _that.to, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ListPayrollRunsParams implements ListPayrollRunsParams {
  const _ListPayrollRunsParams({
    this.page = const PageRequest(),
    this.from,
    this.to,
    this.status,
  });

  @override
  @JsonKey()
  final PageRequest page;
  @override
  final DateTime? from;
  @override
  final DateTime? to;
  @override
  final PayrollRunStatus? status;

  /// Create a copy of ListPayrollRunsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ListPayrollRunsParamsCopyWith<_ListPayrollRunsParams> get copyWith =>
      __$ListPayrollRunsParamsCopyWithImpl<_ListPayrollRunsParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ListPayrollRunsParams &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, from, to, status);

  @override
  String toString() {
    return 'ListPayrollRunsParams(page: $page, from: $from, to: $to, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$ListPayrollRunsParamsCopyWith<$Res>
    implements $ListPayrollRunsParamsCopyWith<$Res> {
  factory _$ListPayrollRunsParamsCopyWith(
    _ListPayrollRunsParams value,
    $Res Function(_ListPayrollRunsParams) _then,
  ) = __$ListPayrollRunsParamsCopyWithImpl;
  @override
  @useResult
  $Res call({
    PageRequest page,
    DateTime? from,
    DateTime? to,
    PayrollRunStatus? status,
  });
}

/// @nodoc
class __$ListPayrollRunsParamsCopyWithImpl<$Res>
    implements _$ListPayrollRunsParamsCopyWith<$Res> {
  __$ListPayrollRunsParamsCopyWithImpl(this._self, this._then);

  final _ListPayrollRunsParams _self;
  final $Res Function(_ListPayrollRunsParams) _then;

  /// Create a copy of ListPayrollRunsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _ListPayrollRunsParams(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as PayrollRunStatus?,
      ),
    );
  }
}

/// @nodoc
mixin _$GeneratePayrollParams {
  DateTime get weekStart;
  IdempotencyKey get idempotencyKey;
  List<String>? get employeeIds;
  String? get notes;

  /// Create a copy of GeneratePayrollParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GeneratePayrollParamsCopyWith<GeneratePayrollParams> get copyWith =>
      _$GeneratePayrollParamsCopyWithImpl<GeneratePayrollParams>(
        this as GeneratePayrollParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GeneratePayrollParams &&
            (identical(other.weekStart, weekStart) ||
                other.weekStart == weekStart) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey) &&
            const DeepCollectionEquality().equals(
              other.employeeIds,
              employeeIds,
            ) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    weekStart,
    idempotencyKey,
    const DeepCollectionEquality().hash(employeeIds),
    notes,
  );

  @override
  String toString() {
    return 'GeneratePayrollParams(weekStart: $weekStart, idempotencyKey: $idempotencyKey, employeeIds: $employeeIds, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $GeneratePayrollParamsCopyWith<$Res> {
  factory $GeneratePayrollParamsCopyWith(
    GeneratePayrollParams value,
    $Res Function(GeneratePayrollParams) _then,
  ) = _$GeneratePayrollParamsCopyWithImpl;
  @useResult
  $Res call({
    DateTime weekStart,
    IdempotencyKey idempotencyKey,
    List<String>? employeeIds,
    String? notes,
  });
}

/// @nodoc
class _$GeneratePayrollParamsCopyWithImpl<$Res>
    implements $GeneratePayrollParamsCopyWith<$Res> {
  _$GeneratePayrollParamsCopyWithImpl(this._self, this._then);

  final GeneratePayrollParams _self;
  final $Res Function(GeneratePayrollParams) _then;

  /// Create a copy of GeneratePayrollParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekStart = null,
    Object? idempotencyKey = null,
    Object? employeeIds = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        weekStart: null == weekStart
            ? _self.weekStart
            : weekStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
        employeeIds: freezed == employeeIds
            ? _self.employeeIds
            : employeeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [GeneratePayrollParams].
extension GeneratePayrollParamsPatterns on GeneratePayrollParams {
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
    TResult Function(_GeneratePayrollParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollParams() when $default != null:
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
    TResult Function(_GeneratePayrollParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollParams():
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
    TResult? Function(_GeneratePayrollParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollParams() when $default != null:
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
      DateTime weekStart,
      IdempotencyKey idempotencyKey,
      List<String>? employeeIds,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollParams() when $default != null:
        return $default(
          _that.weekStart,
          _that.idempotencyKey,
          _that.employeeIds,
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
      DateTime weekStart,
      IdempotencyKey idempotencyKey,
      List<String>? employeeIds,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollParams():
        return $default(
          _that.weekStart,
          _that.idempotencyKey,
          _that.employeeIds,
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
      DateTime weekStart,
      IdempotencyKey idempotencyKey,
      List<String>? employeeIds,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneratePayrollParams() when $default != null:
        return $default(
          _that.weekStart,
          _that.idempotencyKey,
          _that.employeeIds,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GeneratePayrollParams implements GeneratePayrollParams {
  const _GeneratePayrollParams({
    required this.weekStart,
    required this.idempotencyKey,
    final List<String>? employeeIds,
    this.notes,
  }) : _employeeIds = employeeIds;

  @override
  final DateTime weekStart;
  @override
  final IdempotencyKey idempotencyKey;
  final List<String>? _employeeIds;
  @override
  List<String>? get employeeIds {
    final value = _employeeIds;
    if (value == null) return null;
    if (_employeeIds is EqualUnmodifiableListView) return _employeeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? notes;

  /// Create a copy of GeneratePayrollParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GeneratePayrollParamsCopyWith<_GeneratePayrollParams> get copyWith =>
      __$GeneratePayrollParamsCopyWithImpl<_GeneratePayrollParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GeneratePayrollParams &&
            (identical(other.weekStart, weekStart) ||
                other.weekStart == weekStart) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey) &&
            const DeepCollectionEquality().equals(
              other._employeeIds,
              _employeeIds,
            ) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    weekStart,
    idempotencyKey,
    const DeepCollectionEquality().hash(_employeeIds),
    notes,
  );

  @override
  String toString() {
    return 'GeneratePayrollParams(weekStart: $weekStart, idempotencyKey: $idempotencyKey, employeeIds: $employeeIds, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$GeneratePayrollParamsCopyWith<$Res>
    implements $GeneratePayrollParamsCopyWith<$Res> {
  factory _$GeneratePayrollParamsCopyWith(
    _GeneratePayrollParams value,
    $Res Function(_GeneratePayrollParams) _then,
  ) = __$GeneratePayrollParamsCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime weekStart,
    IdempotencyKey idempotencyKey,
    List<String>? employeeIds,
    String? notes,
  });
}

/// @nodoc
class __$GeneratePayrollParamsCopyWithImpl<$Res>
    implements _$GeneratePayrollParamsCopyWith<$Res> {
  __$GeneratePayrollParamsCopyWithImpl(this._self, this._then);

  final _GeneratePayrollParams _self;
  final $Res Function(_GeneratePayrollParams) _then;

  /// Create a copy of GeneratePayrollParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? weekStart = null,
    Object? idempotencyKey = null,
    Object? employeeIds = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _GeneratePayrollParams(
        weekStart: null == weekStart
            ? _self.weekStart
            : weekStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
        employeeIds: freezed == employeeIds
            ? _self._employeeIds
            : employeeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$ApprovePayrollRunParams {
  String get runId;
  IdempotencyKey get idempotencyKey;

  /// Create a copy of ApprovePayrollRunParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApprovePayrollRunParamsCopyWith<ApprovePayrollRunParams> get copyWith =>
      _$ApprovePayrollRunParamsCopyWithImpl<ApprovePayrollRunParams>(
        this as ApprovePayrollRunParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApprovePayrollRunParams &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode => Object.hash(runtimeType, runId, idempotencyKey);

  @override
  String toString() {
    return 'ApprovePayrollRunParams(runId: $runId, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class $ApprovePayrollRunParamsCopyWith<$Res> {
  factory $ApprovePayrollRunParamsCopyWith(
    ApprovePayrollRunParams value,
    $Res Function(ApprovePayrollRunParams) _then,
  ) = _$ApprovePayrollRunParamsCopyWithImpl;
  @useResult
  $Res call({String runId, IdempotencyKey idempotencyKey});
}

/// @nodoc
class _$ApprovePayrollRunParamsCopyWithImpl<$Res>
    implements $ApprovePayrollRunParamsCopyWith<$Res> {
  _$ApprovePayrollRunParamsCopyWithImpl(this._self, this._then);

  final ApprovePayrollRunParams _self;
  final $Res Function(ApprovePayrollRunParams) _then;

  /// Create a copy of ApprovePayrollRunParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? runId = null, Object? idempotencyKey = null}) {
    return _then(
      _self.copyWith(
        runId: null == runId
            ? _self.runId
            : runId // ignore: cast_nullable_to_non_nullable
                  as String,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ApprovePayrollRunParams].
extension ApprovePayrollRunParamsPatterns on ApprovePayrollRunParams {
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
    TResult Function(_ApprovePayrollRunParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ApprovePayrollRunParams() when $default != null:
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
    TResult Function(_ApprovePayrollRunParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApprovePayrollRunParams():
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
    TResult? Function(_ApprovePayrollRunParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApprovePayrollRunParams() when $default != null:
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
    TResult Function(String runId, IdempotencyKey idempotencyKey)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ApprovePayrollRunParams() when $default != null:
        return $default(_that.runId, _that.idempotencyKey);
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
    TResult Function(String runId, IdempotencyKey idempotencyKey) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApprovePayrollRunParams():
        return $default(_that.runId, _that.idempotencyKey);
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
    TResult? Function(String runId, IdempotencyKey idempotencyKey)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApprovePayrollRunParams() when $default != null:
        return $default(_that.runId, _that.idempotencyKey);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ApprovePayrollRunParams implements ApprovePayrollRunParams {
  const _ApprovePayrollRunParams({
    required this.runId,
    required this.idempotencyKey,
  });

  @override
  final String runId;
  @override
  final IdempotencyKey idempotencyKey;

  /// Create a copy of ApprovePayrollRunParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ApprovePayrollRunParamsCopyWith<_ApprovePayrollRunParams> get copyWith =>
      __$ApprovePayrollRunParamsCopyWithImpl<_ApprovePayrollRunParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ApprovePayrollRunParams &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode => Object.hash(runtimeType, runId, idempotencyKey);

  @override
  String toString() {
    return 'ApprovePayrollRunParams(runId: $runId, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class _$ApprovePayrollRunParamsCopyWith<$Res>
    implements $ApprovePayrollRunParamsCopyWith<$Res> {
  factory _$ApprovePayrollRunParamsCopyWith(
    _ApprovePayrollRunParams value,
    $Res Function(_ApprovePayrollRunParams) _then,
  ) = __$ApprovePayrollRunParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String runId, IdempotencyKey idempotencyKey});
}

/// @nodoc
class __$ApprovePayrollRunParamsCopyWithImpl<$Res>
    implements _$ApprovePayrollRunParamsCopyWith<$Res> {
  __$ApprovePayrollRunParamsCopyWithImpl(this._self, this._then);

  final _ApprovePayrollRunParams _self;
  final $Res Function(_ApprovePayrollRunParams) _then;

  /// Create a copy of ApprovePayrollRunParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? runId = null, Object? idempotencyKey = null}) {
    return _then(
      _ApprovePayrollRunParams(
        runId: null == runId
            ? _self.runId
            : runId // ignore: cast_nullable_to_non_nullable
                  as String,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
      ),
    );
  }
}

/// @nodoc
mixin _$MarkPayrollPaymentPaidParams {
  String get paymentId;
  PayrollPaymentMode get mode;
  IdempotencyKey get idempotencyKey;
  DateTime? get paidDate;
  String? get cashAccountId;
  String? get paymentReference;

  /// Create a copy of MarkPayrollPaymentPaidParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkPayrollPaymentPaidParamsCopyWith<MarkPayrollPaymentPaidParams>
  get copyWith =>
      _$MarkPayrollPaymentPaidParamsCopyWithImpl<MarkPayrollPaymentPaidParams>(
        this as MarkPayrollPaymentPaidParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkPayrollPaymentPaidParams &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paymentReference, paymentReference) ||
                other.paymentReference == paymentReference));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    paymentId,
    mode,
    idempotencyKey,
    paidDate,
    cashAccountId,
    paymentReference,
  );

  @override
  String toString() {
    return 'MarkPayrollPaymentPaidParams(paymentId: $paymentId, mode: $mode, idempotencyKey: $idempotencyKey, paidDate: $paidDate, cashAccountId: $cashAccountId, paymentReference: $paymentReference)';
  }
}

/// @nodoc
abstract mixin class $MarkPayrollPaymentPaidParamsCopyWith<$Res> {
  factory $MarkPayrollPaymentPaidParamsCopyWith(
    MarkPayrollPaymentPaidParams value,
    $Res Function(MarkPayrollPaymentPaidParams) _then,
  ) = _$MarkPayrollPaymentPaidParamsCopyWithImpl;
  @useResult
  $Res call({
    String paymentId,
    PayrollPaymentMode mode,
    IdempotencyKey idempotencyKey,
    DateTime? paidDate,
    String? cashAccountId,
    String? paymentReference,
  });
}

/// @nodoc
class _$MarkPayrollPaymentPaidParamsCopyWithImpl<$Res>
    implements $MarkPayrollPaymentPaidParamsCopyWith<$Res> {
  _$MarkPayrollPaymentPaidParamsCopyWithImpl(this._self, this._then);

  final MarkPayrollPaymentPaidParams _self;
  final $Res Function(MarkPayrollPaymentPaidParams) _then;

  /// Create a copy of MarkPayrollPaymentPaidParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentId = null,
    Object? mode = null,
    Object? idempotencyKey = null,
    Object? paidDate = freezed,
    Object? cashAccountId = freezed,
    Object? paymentReference = freezed,
  }) {
    return _then(
      _self.copyWith(
        paymentId: null == paymentId
            ? _self.paymentId
            : paymentId // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PayrollPaymentMode,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
        paidDate: freezed == paidDate
            ? _self.paidDate
            : paidDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentReference: freezed == paymentReference
            ? _self.paymentReference
            : paymentReference // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MarkPayrollPaymentPaidParams].
extension MarkPayrollPaymentPaidParamsPatterns on MarkPayrollPaymentPaidParams {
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
    TResult Function(_MarkPayrollPaymentPaidParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarkPayrollPaymentPaidParams() when $default != null:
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
    TResult Function(_MarkPayrollPaymentPaidParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPayrollPaymentPaidParams():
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
    TResult? Function(_MarkPayrollPaymentPaidParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPayrollPaymentPaidParams() when $default != null:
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
      String paymentId,
      PayrollPaymentMode mode,
      IdempotencyKey idempotencyKey,
      DateTime? paidDate,
      String? cashAccountId,
      String? paymentReference,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarkPayrollPaymentPaidParams() when $default != null:
        return $default(
          _that.paymentId,
          _that.mode,
          _that.idempotencyKey,
          _that.paidDate,
          _that.cashAccountId,
          _that.paymentReference,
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
      String paymentId,
      PayrollPaymentMode mode,
      IdempotencyKey idempotencyKey,
      DateTime? paidDate,
      String? cashAccountId,
      String? paymentReference,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPayrollPaymentPaidParams():
        return $default(
          _that.paymentId,
          _that.mode,
          _that.idempotencyKey,
          _that.paidDate,
          _that.cashAccountId,
          _that.paymentReference,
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
      String paymentId,
      PayrollPaymentMode mode,
      IdempotencyKey idempotencyKey,
      DateTime? paidDate,
      String? cashAccountId,
      String? paymentReference,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarkPayrollPaymentPaidParams() when $default != null:
        return $default(
          _that.paymentId,
          _that.mode,
          _that.idempotencyKey,
          _that.paidDate,
          _that.cashAccountId,
          _that.paymentReference,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MarkPayrollPaymentPaidParams implements MarkPayrollPaymentPaidParams {
  const _MarkPayrollPaymentPaidParams({
    required this.paymentId,
    required this.mode,
    required this.idempotencyKey,
    this.paidDate,
    this.cashAccountId,
    this.paymentReference,
  });

  @override
  final String paymentId;
  @override
  final PayrollPaymentMode mode;
  @override
  final IdempotencyKey idempotencyKey;
  @override
  final DateTime? paidDate;
  @override
  final String? cashAccountId;
  @override
  final String? paymentReference;

  /// Create a copy of MarkPayrollPaymentPaidParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MarkPayrollPaymentPaidParamsCopyWith<_MarkPayrollPaymentPaidParams>
  get copyWith =>
      __$MarkPayrollPaymentPaidParamsCopyWithImpl<
        _MarkPayrollPaymentPaidParams
      >(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MarkPayrollPaymentPaidParams &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paymentReference, paymentReference) ||
                other.paymentReference == paymentReference));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    paymentId,
    mode,
    idempotencyKey,
    paidDate,
    cashAccountId,
    paymentReference,
  );

  @override
  String toString() {
    return 'MarkPayrollPaymentPaidParams(paymentId: $paymentId, mode: $mode, idempotencyKey: $idempotencyKey, paidDate: $paidDate, cashAccountId: $cashAccountId, paymentReference: $paymentReference)';
  }
}

/// @nodoc
abstract mixin class _$MarkPayrollPaymentPaidParamsCopyWith<$Res>
    implements $MarkPayrollPaymentPaidParamsCopyWith<$Res> {
  factory _$MarkPayrollPaymentPaidParamsCopyWith(
    _MarkPayrollPaymentPaidParams value,
    $Res Function(_MarkPayrollPaymentPaidParams) _then,
  ) = __$MarkPayrollPaymentPaidParamsCopyWithImpl;
  @override
  @useResult
  $Res call({
    String paymentId,
    PayrollPaymentMode mode,
    IdempotencyKey idempotencyKey,
    DateTime? paidDate,
    String? cashAccountId,
    String? paymentReference,
  });
}

/// @nodoc
class __$MarkPayrollPaymentPaidParamsCopyWithImpl<$Res>
    implements _$MarkPayrollPaymentPaidParamsCopyWith<$Res> {
  __$MarkPayrollPaymentPaidParamsCopyWithImpl(this._self, this._then);

  final _MarkPayrollPaymentPaidParams _self;
  final $Res Function(_MarkPayrollPaymentPaidParams) _then;

  /// Create a copy of MarkPayrollPaymentPaidParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
    Object? mode = null,
    Object? idempotencyKey = null,
    Object? paidDate = freezed,
    Object? cashAccountId = freezed,
    Object? paymentReference = freezed,
  }) {
    return _then(
      _MarkPayrollPaymentPaidParams(
        paymentId: null == paymentId
            ? _self.paymentId
            : paymentId // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PayrollPaymentMode,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
        paidDate: freezed == paidDate
            ? _self.paidDate
            : paidDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentReference: freezed == paymentReference
            ? _self.paymentReference
            : paymentReference // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$CancelPayrollPaymentParams {
  String get paymentId;
  String get reason;

  /// Create a copy of CancelPayrollPaymentParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelPayrollPaymentParamsCopyWith<CancelPayrollPaymentParams>
  get copyWith =>
      _$CancelPayrollPaymentParamsCopyWithImpl<CancelPayrollPaymentParams>(
        this as CancelPayrollPaymentParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelPayrollPaymentParams &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId, reason);

  @override
  String toString() {
    return 'CancelPayrollPaymentParams(paymentId: $paymentId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $CancelPayrollPaymentParamsCopyWith<$Res> {
  factory $CancelPayrollPaymentParamsCopyWith(
    CancelPayrollPaymentParams value,
    $Res Function(CancelPayrollPaymentParams) _then,
  ) = _$CancelPayrollPaymentParamsCopyWithImpl;
  @useResult
  $Res call({String paymentId, String reason});
}

/// @nodoc
class _$CancelPayrollPaymentParamsCopyWithImpl<$Res>
    implements $CancelPayrollPaymentParamsCopyWith<$Res> {
  _$CancelPayrollPaymentParamsCopyWithImpl(this._self, this._then);

  final CancelPayrollPaymentParams _self;
  final $Res Function(CancelPayrollPaymentParams) _then;

  /// Create a copy of CancelPayrollPaymentParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? paymentId = null, Object? reason = null}) {
    return _then(
      _self.copyWith(
        paymentId: null == paymentId
            ? _self.paymentId
            : paymentId // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CancelPayrollPaymentParams].
extension CancelPayrollPaymentParamsPatterns on CancelPayrollPaymentParams {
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
    TResult Function(_CancelPayrollPaymentParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CancelPayrollPaymentParams() when $default != null:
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
    TResult Function(_CancelPayrollPaymentParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPayrollPaymentParams():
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
    TResult? Function(_CancelPayrollPaymentParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPayrollPaymentParams() when $default != null:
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
    TResult Function(String paymentId, String reason)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CancelPayrollPaymentParams() when $default != null:
        return $default(_that.paymentId, _that.reason);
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
    TResult Function(String paymentId, String reason) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPayrollPaymentParams():
        return $default(_that.paymentId, _that.reason);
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
    TResult? Function(String paymentId, String reason)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelPayrollPaymentParams() when $default != null:
        return $default(_that.paymentId, _that.reason);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CancelPayrollPaymentParams implements CancelPayrollPaymentParams {
  const _CancelPayrollPaymentParams({
    required this.paymentId,
    required this.reason,
  });

  @override
  final String paymentId;
  @override
  final String reason;

  /// Create a copy of CancelPayrollPaymentParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CancelPayrollPaymentParamsCopyWith<_CancelPayrollPaymentParams>
  get copyWith =>
      __$CancelPayrollPaymentParamsCopyWithImpl<_CancelPayrollPaymentParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CancelPayrollPaymentParams &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId, reason);

  @override
  String toString() {
    return 'CancelPayrollPaymentParams(paymentId: $paymentId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class _$CancelPayrollPaymentParamsCopyWith<$Res>
    implements $CancelPayrollPaymentParamsCopyWith<$Res> {
  factory _$CancelPayrollPaymentParamsCopyWith(
    _CancelPayrollPaymentParams value,
    $Res Function(_CancelPayrollPaymentParams) _then,
  ) = __$CancelPayrollPaymentParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String paymentId, String reason});
}

/// @nodoc
class __$CancelPayrollPaymentParamsCopyWithImpl<$Res>
    implements _$CancelPayrollPaymentParamsCopyWith<$Res> {
  __$CancelPayrollPaymentParamsCopyWithImpl(this._self, this._then);

  final _CancelPayrollPaymentParams _self;
  final $Res Function(_CancelPayrollPaymentParams) _then;

  /// Create a copy of CancelPayrollPaymentParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? paymentId = null, Object? reason = null}) {
    return _then(
      _CancelPayrollPaymentParams(
        paymentId: null == paymentId
            ? _self.paymentId
            : paymentId // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
mixin _$ListPayrollDeductionsParams {
  PageRequest get page;
  String? get employeeId;
  DateTime? get from;
  DateTime? get to;

  /// Create a copy of ListPayrollDeductionsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListPayrollDeductionsParamsCopyWith<ListPayrollDeductionsParams>
  get copyWith =>
      _$ListPayrollDeductionsParamsCopyWithImpl<ListPayrollDeductionsParams>(
        this as ListPayrollDeductionsParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListPayrollDeductionsParams &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, employeeId, from, to);

  @override
  String toString() {
    return 'ListPayrollDeductionsParams(page: $page, employeeId: $employeeId, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $ListPayrollDeductionsParamsCopyWith<$Res> {
  factory $ListPayrollDeductionsParamsCopyWith(
    ListPayrollDeductionsParams value,
    $Res Function(ListPayrollDeductionsParams) _then,
  ) = _$ListPayrollDeductionsParamsCopyWithImpl;
  @useResult
  $Res call({
    PageRequest page,
    String? employeeId,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class _$ListPayrollDeductionsParamsCopyWithImpl<$Res>
    implements $ListPayrollDeductionsParamsCopyWith<$Res> {
  _$ListPayrollDeductionsParamsCopyWithImpl(this._self, this._then);

  final ListPayrollDeductionsParams _self;
  final $Res Function(ListPayrollDeductionsParams) _then;

  /// Create a copy of ListPayrollDeductionsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? employeeId = freezed,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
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

/// Adds pattern-matching-related methods to [ListPayrollDeductionsParams].
extension ListPayrollDeductionsParamsPatterns on ListPayrollDeductionsParams {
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
    TResult Function(_ListPayrollDeductionsParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPayrollDeductionsParams() when $default != null:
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
    TResult Function(_ListPayrollDeductionsParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollDeductionsParams():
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
    TResult? Function(_ListPayrollDeductionsParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollDeductionsParams() when $default != null:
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
      PageRequest page,
      String? employeeId,
      DateTime? from,
      DateTime? to,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPayrollDeductionsParams() when $default != null:
        return $default(_that.page, _that.employeeId, _that.from, _that.to);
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
      PageRequest page,
      String? employeeId,
      DateTime? from,
      DateTime? to,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollDeductionsParams():
        return $default(_that.page, _that.employeeId, _that.from, _that.to);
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
      PageRequest page,
      String? employeeId,
      DateTime? from,
      DateTime? to,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPayrollDeductionsParams() when $default != null:
        return $default(_that.page, _that.employeeId, _that.from, _that.to);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ListPayrollDeductionsParams implements ListPayrollDeductionsParams {
  const _ListPayrollDeductionsParams({
    this.page = const PageRequest(),
    this.employeeId,
    this.from,
    this.to,
  });

  @override
  @JsonKey()
  final PageRequest page;
  @override
  final String? employeeId;
  @override
  final DateTime? from;
  @override
  final DateTime? to;

  /// Create a copy of ListPayrollDeductionsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ListPayrollDeductionsParamsCopyWith<_ListPayrollDeductionsParams>
  get copyWith =>
      __$ListPayrollDeductionsParamsCopyWithImpl<_ListPayrollDeductionsParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ListPayrollDeductionsParams &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, employeeId, from, to);

  @override
  String toString() {
    return 'ListPayrollDeductionsParams(page: $page, employeeId: $employeeId, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$ListPayrollDeductionsParamsCopyWith<$Res>
    implements $ListPayrollDeductionsParamsCopyWith<$Res> {
  factory _$ListPayrollDeductionsParamsCopyWith(
    _ListPayrollDeductionsParams value,
    $Res Function(_ListPayrollDeductionsParams) _then,
  ) = __$ListPayrollDeductionsParamsCopyWithImpl;
  @override
  @useResult
  $Res call({
    PageRequest page,
    String? employeeId,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class __$ListPayrollDeductionsParamsCopyWithImpl<$Res>
    implements _$ListPayrollDeductionsParamsCopyWith<$Res> {
  __$ListPayrollDeductionsParamsCopyWithImpl(this._self, this._then);

  final _ListPayrollDeductionsParams _self;
  final $Res Function(_ListPayrollDeductionsParams) _then;

  /// Create a copy of ListPayrollDeductionsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? employeeId = freezed,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _ListPayrollDeductionsParams(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
mixin _$PayrollDeductionInput {
  String get employeeId;
  DateTime get deductionDate;
  Decimal get amount;
  String get reason;
  bool get isApproved;

  /// Create a copy of PayrollDeductionInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollDeductionInputCopyWith<PayrollDeductionInput> get copyWith =>
      _$PayrollDeductionInputCopyWithImpl<PayrollDeductionInput>(
        this as PayrollDeductionInput,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollDeductionInput &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.deductionDate, deductionDate) ||
                other.deductionDate == deductionDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.isApproved, isApproved) ||
                other.isApproved == isApproved));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    deductionDate,
    amount,
    reason,
    isApproved,
  );

  @override
  String toString() {
    return 'PayrollDeductionInput(employeeId: $employeeId, deductionDate: $deductionDate, amount: $amount, reason: $reason, isApproved: $isApproved)';
  }
}

/// @nodoc
abstract mixin class $PayrollDeductionInputCopyWith<$Res> {
  factory $PayrollDeductionInputCopyWith(
    PayrollDeductionInput value,
    $Res Function(PayrollDeductionInput) _then,
  ) = _$PayrollDeductionInputCopyWithImpl;
  @useResult
  $Res call({
    String employeeId,
    DateTime deductionDate,
    Decimal amount,
    String reason,
    bool isApproved,
  });
}

/// @nodoc
class _$PayrollDeductionInputCopyWithImpl<$Res>
    implements $PayrollDeductionInputCopyWith<$Res> {
  _$PayrollDeductionInputCopyWithImpl(this._self, this._then);

  final PayrollDeductionInput _self;
  final $Res Function(PayrollDeductionInput) _then;

  /// Create a copy of PayrollDeductionInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeId = null,
    Object? deductionDate = null,
    Object? amount = null,
    Object? reason = null,
    Object? isApproved = null,
  }) {
    return _then(
      _self.copyWith(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollDeductionInput].
extension PayrollDeductionInputPatterns on PayrollDeductionInput {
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
    TResult Function(_PayrollDeductionInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionInput() when $default != null:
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
    TResult Function(_PayrollDeductionInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionInput():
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
    TResult? Function(_PayrollDeductionInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionInput() when $default != null:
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
      String employeeId,
      DateTime deductionDate,
      Decimal amount,
      String reason,
      bool isApproved,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionInput() when $default != null:
        return $default(
          _that.employeeId,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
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
      String employeeId,
      DateTime deductionDate,
      Decimal amount,
      String reason,
      bool isApproved,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionInput():
        return $default(
          _that.employeeId,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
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
      String employeeId,
      DateTime deductionDate,
      Decimal amount,
      String reason,
      bool isApproved,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollDeductionInput() when $default != null:
        return $default(
          _that.employeeId,
          _that.deductionDate,
          _that.amount,
          _that.reason,
          _that.isApproved,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PayrollDeductionInput implements PayrollDeductionInput {
  const _PayrollDeductionInput({
    required this.employeeId,
    required this.deductionDate,
    required this.amount,
    required this.reason,
    required this.isApproved,
  });

  @override
  final String employeeId;
  @override
  final DateTime deductionDate;
  @override
  final Decimal amount;
  @override
  final String reason;
  @override
  final bool isApproved;

  /// Create a copy of PayrollDeductionInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollDeductionInputCopyWith<_PayrollDeductionInput> get copyWith =>
      __$PayrollDeductionInputCopyWithImpl<_PayrollDeductionInput>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollDeductionInput &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.deductionDate, deductionDate) ||
                other.deductionDate == deductionDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.isApproved, isApproved) ||
                other.isApproved == isApproved));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    deductionDate,
    amount,
    reason,
    isApproved,
  );

  @override
  String toString() {
    return 'PayrollDeductionInput(employeeId: $employeeId, deductionDate: $deductionDate, amount: $amount, reason: $reason, isApproved: $isApproved)';
  }
}

/// @nodoc
abstract mixin class _$PayrollDeductionInputCopyWith<$Res>
    implements $PayrollDeductionInputCopyWith<$Res> {
  factory _$PayrollDeductionInputCopyWith(
    _PayrollDeductionInput value,
    $Res Function(_PayrollDeductionInput) _then,
  ) = __$PayrollDeductionInputCopyWithImpl;
  @override
  @useResult
  $Res call({
    String employeeId,
    DateTime deductionDate,
    Decimal amount,
    String reason,
    bool isApproved,
  });
}

/// @nodoc
class __$PayrollDeductionInputCopyWithImpl<$Res>
    implements _$PayrollDeductionInputCopyWith<$Res> {
  __$PayrollDeductionInputCopyWithImpl(this._self, this._then);

  final _PayrollDeductionInput _self;
  final $Res Function(_PayrollDeductionInput) _then;

  /// Create a copy of PayrollDeductionInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? employeeId = null,
    Object? deductionDate = null,
    Object? amount = null,
    Object? reason = null,
    Object? isApproved = null,
  }) {
    return _then(
      _PayrollDeductionInput(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}

/// @nodoc
mixin _$UpdatePayrollDeductionParams {
  String get deductionId;
  PayrollDeductionInput get input;

  /// Create a copy of UpdatePayrollDeductionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePayrollDeductionParamsCopyWith<UpdatePayrollDeductionParams>
  get copyWith =>
      _$UpdatePayrollDeductionParamsCopyWithImpl<UpdatePayrollDeductionParams>(
        this as UpdatePayrollDeductionParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePayrollDeductionParams &&
            (identical(other.deductionId, deductionId) ||
                other.deductionId == deductionId) &&
            (identical(other.input, input) || other.input == input));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deductionId, input);

  @override
  String toString() {
    return 'UpdatePayrollDeductionParams(deductionId: $deductionId, input: $input)';
  }
}

/// @nodoc
abstract mixin class $UpdatePayrollDeductionParamsCopyWith<$Res> {
  factory $UpdatePayrollDeductionParamsCopyWith(
    UpdatePayrollDeductionParams value,
    $Res Function(UpdatePayrollDeductionParams) _then,
  ) = _$UpdatePayrollDeductionParamsCopyWithImpl;
  @useResult
  $Res call({String deductionId, PayrollDeductionInput input});

  $PayrollDeductionInputCopyWith<$Res> get input;
}

/// @nodoc
class _$UpdatePayrollDeductionParamsCopyWithImpl<$Res>
    implements $UpdatePayrollDeductionParamsCopyWith<$Res> {
  _$UpdatePayrollDeductionParamsCopyWithImpl(this._self, this._then);

  final UpdatePayrollDeductionParams _self;
  final $Res Function(UpdatePayrollDeductionParams) _then;

  /// Create a copy of UpdatePayrollDeductionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deductionId = null, Object? input = null}) {
    return _then(
      _self.copyWith(
        deductionId: null == deductionId
            ? _self.deductionId
            : deductionId // ignore: cast_nullable_to_non_nullable
                  as String,
        input: null == input
            ? _self.input
            : input // ignore: cast_nullable_to_non_nullable
                  as PayrollDeductionInput,
      ),
    );
  }

  /// Create a copy of UpdatePayrollDeductionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PayrollDeductionInputCopyWith<$Res> get input {
    return $PayrollDeductionInputCopyWith<$Res>(_self.input, (value) {
      return _then(_self.copyWith(input: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UpdatePayrollDeductionParams].
extension UpdatePayrollDeductionParamsPatterns on UpdatePayrollDeductionParams {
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
    TResult Function(_UpdatePayrollDeductionParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpdatePayrollDeductionParams() when $default != null:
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
    TResult Function(_UpdatePayrollDeductionParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdatePayrollDeductionParams():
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
    TResult? Function(_UpdatePayrollDeductionParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdatePayrollDeductionParams() when $default != null:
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
    TResult Function(String deductionId, PayrollDeductionInput input)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpdatePayrollDeductionParams() when $default != null:
        return $default(_that.deductionId, _that.input);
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
    TResult Function(String deductionId, PayrollDeductionInput input) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdatePayrollDeductionParams():
        return $default(_that.deductionId, _that.input);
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
    TResult? Function(String deductionId, PayrollDeductionInput input)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpdatePayrollDeductionParams() when $default != null:
        return $default(_that.deductionId, _that.input);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UpdatePayrollDeductionParams implements UpdatePayrollDeductionParams {
  const _UpdatePayrollDeductionParams({
    required this.deductionId,
    required this.input,
  });

  @override
  final String deductionId;
  @override
  final PayrollDeductionInput input;

  /// Create a copy of UpdatePayrollDeductionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdatePayrollDeductionParamsCopyWith<_UpdatePayrollDeductionParams>
  get copyWith =>
      __$UpdatePayrollDeductionParamsCopyWithImpl<
        _UpdatePayrollDeductionParams
      >(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpdatePayrollDeductionParams &&
            (identical(other.deductionId, deductionId) ||
                other.deductionId == deductionId) &&
            (identical(other.input, input) || other.input == input));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deductionId, input);

  @override
  String toString() {
    return 'UpdatePayrollDeductionParams(deductionId: $deductionId, input: $input)';
  }
}

/// @nodoc
abstract mixin class _$UpdatePayrollDeductionParamsCopyWith<$Res>
    implements $UpdatePayrollDeductionParamsCopyWith<$Res> {
  factory _$UpdatePayrollDeductionParamsCopyWith(
    _UpdatePayrollDeductionParams value,
    $Res Function(_UpdatePayrollDeductionParams) _then,
  ) = __$UpdatePayrollDeductionParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String deductionId, PayrollDeductionInput input});

  @override
  $PayrollDeductionInputCopyWith<$Res> get input;
}

/// @nodoc
class __$UpdatePayrollDeductionParamsCopyWithImpl<$Res>
    implements _$UpdatePayrollDeductionParamsCopyWith<$Res> {
  __$UpdatePayrollDeductionParamsCopyWithImpl(this._self, this._then);

  final _UpdatePayrollDeductionParams _self;
  final $Res Function(_UpdatePayrollDeductionParams) _then;

  /// Create a copy of UpdatePayrollDeductionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? deductionId = null, Object? input = null}) {
    return _then(
      _UpdatePayrollDeductionParams(
        deductionId: null == deductionId
            ? _self.deductionId
            : deductionId // ignore: cast_nullable_to_non_nullable
                  as String,
        input: null == input
            ? _self.input
            : input // ignore: cast_nullable_to_non_nullable
                  as PayrollDeductionInput,
      ),
    );
  }

  /// Create a copy of UpdatePayrollDeductionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PayrollDeductionInputCopyWith<$Res> get input {
    return $PayrollDeductionInputCopyWith<$Res>(_self.input, (value) {
      return _then(_self.copyWith(input: value));
    });
  }
}

/// @nodoc
mixin _$ExportPayrollRunPdfParams {
  String get runId;
  IdempotencyKey get idempotencyKey;

  /// Create a copy of ExportPayrollRunPdfParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExportPayrollRunPdfParamsCopyWith<ExportPayrollRunPdfParams> get copyWith =>
      _$ExportPayrollRunPdfParamsCopyWithImpl<ExportPayrollRunPdfParams>(
        this as ExportPayrollRunPdfParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ExportPayrollRunPdfParams &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode => Object.hash(runtimeType, runId, idempotencyKey);

  @override
  String toString() {
    return 'ExportPayrollRunPdfParams(runId: $runId, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class $ExportPayrollRunPdfParamsCopyWith<$Res> {
  factory $ExportPayrollRunPdfParamsCopyWith(
    ExportPayrollRunPdfParams value,
    $Res Function(ExportPayrollRunPdfParams) _then,
  ) = _$ExportPayrollRunPdfParamsCopyWithImpl;
  @useResult
  $Res call({String runId, IdempotencyKey idempotencyKey});
}

/// @nodoc
class _$ExportPayrollRunPdfParamsCopyWithImpl<$Res>
    implements $ExportPayrollRunPdfParamsCopyWith<$Res> {
  _$ExportPayrollRunPdfParamsCopyWithImpl(this._self, this._then);

  final ExportPayrollRunPdfParams _self;
  final $Res Function(ExportPayrollRunPdfParams) _then;

  /// Create a copy of ExportPayrollRunPdfParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? runId = null, Object? idempotencyKey = null}) {
    return _then(
      _self.copyWith(
        runId: null == runId
            ? _self.runId
            : runId // ignore: cast_nullable_to_non_nullable
                  as String,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ExportPayrollRunPdfParams].
extension ExportPayrollRunPdfParamsPatterns on ExportPayrollRunPdfParams {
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
    TResult Function(_ExportPayrollRunPdfParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportPayrollRunPdfParams() when $default != null:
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
    TResult Function(_ExportPayrollRunPdfParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportPayrollRunPdfParams():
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
    TResult? Function(_ExportPayrollRunPdfParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportPayrollRunPdfParams() when $default != null:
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
    TResult Function(String runId, IdempotencyKey idempotencyKey)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportPayrollRunPdfParams() when $default != null:
        return $default(_that.runId, _that.idempotencyKey);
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
    TResult Function(String runId, IdempotencyKey idempotencyKey) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportPayrollRunPdfParams():
        return $default(_that.runId, _that.idempotencyKey);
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
    TResult? Function(String runId, IdempotencyKey idempotencyKey)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportPayrollRunPdfParams() when $default != null:
        return $default(_that.runId, _that.idempotencyKey);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ExportPayrollRunPdfParams implements ExportPayrollRunPdfParams {
  const _ExportPayrollRunPdfParams({
    required this.runId,
    required this.idempotencyKey,
  });

  @override
  final String runId;
  @override
  final IdempotencyKey idempotencyKey;

  /// Create a copy of ExportPayrollRunPdfParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExportPayrollRunPdfParamsCopyWith<_ExportPayrollRunPdfParams>
  get copyWith =>
      __$ExportPayrollRunPdfParamsCopyWithImpl<_ExportPayrollRunPdfParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExportPayrollRunPdfParams &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode => Object.hash(runtimeType, runId, idempotencyKey);

  @override
  String toString() {
    return 'ExportPayrollRunPdfParams(runId: $runId, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class _$ExportPayrollRunPdfParamsCopyWith<$Res>
    implements $ExportPayrollRunPdfParamsCopyWith<$Res> {
  factory _$ExportPayrollRunPdfParamsCopyWith(
    _ExportPayrollRunPdfParams value,
    $Res Function(_ExportPayrollRunPdfParams) _then,
  ) = __$ExportPayrollRunPdfParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String runId, IdempotencyKey idempotencyKey});
}

/// @nodoc
class __$ExportPayrollRunPdfParamsCopyWithImpl<$Res>
    implements _$ExportPayrollRunPdfParamsCopyWith<$Res> {
  __$ExportPayrollRunPdfParamsCopyWithImpl(this._self, this._then);

  final _ExportPayrollRunPdfParams _self;
  final $Res Function(_ExportPayrollRunPdfParams) _then;

  /// Create a copy of ExportPayrollRunPdfParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? runId = null, Object? idempotencyKey = null}) {
    return _then(
      _ExportPayrollRunPdfParams(
        runId: null == runId
            ? _self.runId
            : runId // ignore: cast_nullable_to_non_nullable
                  as String,
        idempotencyKey: null == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey,
      ),
    );
  }
}
