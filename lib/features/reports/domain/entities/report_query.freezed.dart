// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportQuery {
  DateTime? get from;
  DateTime? get to;
  String? get projectId;
  String? get vendorId;
  String? get employeeId;
  String? get vehicleId;
  String? get accountId;

  /// Create a copy of ReportQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportQueryCopyWith<ReportQuery> get copyWith =>
      _$ReportQueryCopyWithImpl<ReportQuery>(this as ReportQuery, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportQuery &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    projectId,
    vendorId,
    employeeId,
    vehicleId,
    accountId,
  );

  @override
  String toString() {
    return 'ReportQuery(from: $from, to: $to, projectId: $projectId, vendorId: $vendorId, employeeId: $employeeId, vehicleId: $vehicleId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $ReportQueryCopyWith<$Res> {
  factory $ReportQueryCopyWith(
    ReportQuery value,
    $Res Function(ReportQuery) _then,
  ) = _$ReportQueryCopyWithImpl;
  @useResult
  $Res call({
    DateTime? from,
    DateTime? to,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
  });
}

/// @nodoc
class _$ReportQueryCopyWithImpl<$Res> implements $ReportQueryCopyWith<$Res> {
  _$ReportQueryCopyWithImpl(this._self, this._then);

  final ReportQuery _self;
  final $Res Function(ReportQuery) _then;

  /// Create a copy of ReportQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = freezed,
    Object? to = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? employeeId = freezed,
    Object? vehicleId = freezed,
    Object? accountId = freezed,
  }) {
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
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportQuery].
extension ReportQueryPatterns on ReportQuery {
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
    TResult Function(_ReportQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportQuery() when $default != null:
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
    TResult Function(_ReportQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportQuery():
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
    TResult? Function(_ReportQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportQuery() when $default != null:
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
      DateTime? from,
      DateTime? to,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportQuery() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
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
      DateTime? from,
      DateTime? to,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportQuery():
        return $default(
          _that.from,
          _that.to,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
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
      DateTime? from,
      DateTime? to,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportQuery() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReportQuery implements ReportQuery {
  const _ReportQuery({
    this.from,
    this.to,
    this.projectId,
    this.vendorId,
    this.employeeId,
    this.vehicleId,
    this.accountId,
  });

  @override
  final DateTime? from;
  @override
  final DateTime? to;
  @override
  final String? projectId;
  @override
  final String? vendorId;
  @override
  final String? employeeId;
  @override
  final String? vehicleId;
  @override
  final String? accountId;

  /// Create a copy of ReportQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportQueryCopyWith<_ReportQuery> get copyWith =>
      __$ReportQueryCopyWithImpl<_ReportQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportQuery &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    projectId,
    vendorId,
    employeeId,
    vehicleId,
    accountId,
  );

  @override
  String toString() {
    return 'ReportQuery(from: $from, to: $to, projectId: $projectId, vendorId: $vendorId, employeeId: $employeeId, vehicleId: $vehicleId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$ReportQueryCopyWith<$Res>
    implements $ReportQueryCopyWith<$Res> {
  factory _$ReportQueryCopyWith(
    _ReportQuery value,
    $Res Function(_ReportQuery) _then,
  ) = __$ReportQueryCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime? from,
    DateTime? to,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
  });
}

/// @nodoc
class __$ReportQueryCopyWithImpl<$Res> implements _$ReportQueryCopyWith<$Res> {
  __$ReportQueryCopyWithImpl(this._self, this._then);

  final _ReportQuery _self;
  final $Res Function(_ReportQuery) _then;

  /// Create a copy of ReportQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? from = freezed,
    Object? to = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? employeeId = freezed,
    Object? vehicleId = freezed,
    Object? accountId = freezed,
  }) {
    return _then(
      _ReportQuery(
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$StatementParams {
  String get subjectId;
  ReportQuery get query;

  /// Create a copy of StatementParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatementParamsCopyWith<StatementParams> get copyWith =>
      _$StatementParamsCopyWithImpl<StatementParams>(
        this as StatementParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatementParams &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subjectId, query);

  @override
  String toString() {
    return 'StatementParams(subjectId: $subjectId, query: $query)';
  }
}

/// @nodoc
abstract mixin class $StatementParamsCopyWith<$Res> {
  factory $StatementParamsCopyWith(
    StatementParams value,
    $Res Function(StatementParams) _then,
  ) = _$StatementParamsCopyWithImpl;
  @useResult
  $Res call({String subjectId, ReportQuery query});

  $ReportQueryCopyWith<$Res> get query;
}

/// @nodoc
class _$StatementParamsCopyWithImpl<$Res>
    implements $StatementParamsCopyWith<$Res> {
  _$StatementParamsCopyWithImpl(this._self, this._then);

  final StatementParams _self;
  final $Res Function(StatementParams) _then;

  /// Create a copy of StatementParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? subjectId = null, Object? query = null}) {
    return _then(
      _self.copyWith(
        subjectId: null == subjectId
            ? _self.subjectId
            : subjectId // ignore: cast_nullable_to_non_nullable
                  as String,
        query: null == query
            ? _self.query
            : query // ignore: cast_nullable_to_non_nullable
                  as ReportQuery,
      ),
    );
  }

  /// Create a copy of StatementParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportQueryCopyWith<$Res> get query {
    return $ReportQueryCopyWith<$Res>(_self.query, (value) {
      return _then(_self.copyWith(query: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StatementParams].
extension StatementParamsPatterns on StatementParams {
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
    TResult Function(_StatementParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementParams() when $default != null:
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
    TResult Function(_StatementParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementParams():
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
    TResult? Function(_StatementParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementParams() when $default != null:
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
    TResult Function(String subjectId, ReportQuery query)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementParams() when $default != null:
        return $default(_that.subjectId, _that.query);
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
    TResult Function(String subjectId, ReportQuery query) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementParams():
        return $default(_that.subjectId, _that.query);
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
    TResult? Function(String subjectId, ReportQuery query)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementParams() when $default != null:
        return $default(_that.subjectId, _that.query);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StatementParams implements StatementParams {
  const _StatementParams({
    required this.subjectId,
    this.query = const ReportQuery(),
  });

  @override
  final String subjectId;
  @override
  @JsonKey()
  final ReportQuery query;

  /// Create a copy of StatementParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatementParamsCopyWith<_StatementParams> get copyWith =>
      __$StatementParamsCopyWithImpl<_StatementParams>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatementParams &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subjectId, query);

  @override
  String toString() {
    return 'StatementParams(subjectId: $subjectId, query: $query)';
  }
}

/// @nodoc
abstract mixin class _$StatementParamsCopyWith<$Res>
    implements $StatementParamsCopyWith<$Res> {
  factory _$StatementParamsCopyWith(
    _StatementParams value,
    $Res Function(_StatementParams) _then,
  ) = __$StatementParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String subjectId, ReportQuery query});

  @override
  $ReportQueryCopyWith<$Res> get query;
}

/// @nodoc
class __$StatementParamsCopyWithImpl<$Res>
    implements _$StatementParamsCopyWith<$Res> {
  __$StatementParamsCopyWithImpl(this._self, this._then);

  final _StatementParams _self;
  final $Res Function(_StatementParams) _then;

  /// Create a copy of StatementParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? subjectId = null, Object? query = null}) {
    return _then(
      _StatementParams(
        subjectId: null == subjectId
            ? _self.subjectId
            : subjectId // ignore: cast_nullable_to_non_nullable
                  as String,
        query: null == query
            ? _self.query
            : query // ignore: cast_nullable_to_non_nullable
                  as ReportQuery,
      ),
    );
  }

  /// Create a copy of StatementParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportQueryCopyWith<$Res> get query {
    return $ReportQueryCopyWith<$Res>(_self.query, (value) {
      return _then(_self.copyWith(query: value));
    });
  }
}
