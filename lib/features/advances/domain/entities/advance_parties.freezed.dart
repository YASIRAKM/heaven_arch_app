// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'advance_parties.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdvanceProject {
  String get id;
  String get name;
  String get clientId;
  String get clientName;
  AdvanceProjectStatus get status;

  /// Create a copy of AdvanceProject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AdvanceProjectCopyWith<AdvanceProject> get copyWith =>
      _$AdvanceProjectCopyWithImpl<AdvanceProject>(
        this as AdvanceProject,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AdvanceProject &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, clientId, clientName, status);

  @override
  String toString() {
    return 'AdvanceProject(id: $id, name: $name, clientId: $clientId, clientName: $clientName, status: $status)';
  }
}

/// @nodoc
abstract mixin class $AdvanceProjectCopyWith<$Res> {
  factory $AdvanceProjectCopyWith(
    AdvanceProject value,
    $Res Function(AdvanceProject) _then,
  ) = _$AdvanceProjectCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String clientId,
    String clientName,
    AdvanceProjectStatus status,
  });
}

/// @nodoc
class _$AdvanceProjectCopyWithImpl<$Res>
    implements $AdvanceProjectCopyWith<$Res> {
  _$AdvanceProjectCopyWithImpl(this._self, this._then);

  final AdvanceProject _self;
  final $Res Function(AdvanceProject) _then;

  /// Create a copy of AdvanceProject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? status = null,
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
        clientId: null == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AdvanceProjectStatus,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AdvanceProject].
extension AdvanceProjectPatterns on AdvanceProject {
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
    TResult Function(_AdvanceProject value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AdvanceProject() when $default != null:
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
    TResult Function(_AdvanceProject value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProject():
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
    TResult? Function(_AdvanceProject value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProject() when $default != null:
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
      String clientId,
      String clientName,
      AdvanceProjectStatus status,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AdvanceProject() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.clientId,
          _that.clientName,
          _that.status,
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
      String clientId,
      String clientName,
      AdvanceProjectStatus status,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProject():
        return $default(
          _that.id,
          _that.name,
          _that.clientId,
          _that.clientName,
          _that.status,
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
      String clientId,
      String clientName,
      AdvanceProjectStatus status,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProject() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.clientId,
          _that.clientName,
          _that.status,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AdvanceProject extends AdvanceProject {
  const _AdvanceProject({
    required this.id,
    required this.name,
    required this.clientId,
    required this.clientName,
    required this.status,
  }) : super._();

  @override
  final String id;
  @override
  final String name;
  @override
  final String clientId;
  @override
  final String clientName;
  @override
  final AdvanceProjectStatus status;

  /// Create a copy of AdvanceProject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AdvanceProjectCopyWith<_AdvanceProject> get copyWith =>
      __$AdvanceProjectCopyWithImpl<_AdvanceProject>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AdvanceProject &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, clientId, clientName, status);

  @override
  String toString() {
    return 'AdvanceProject(id: $id, name: $name, clientId: $clientId, clientName: $clientName, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$AdvanceProjectCopyWith<$Res>
    implements $AdvanceProjectCopyWith<$Res> {
  factory _$AdvanceProjectCopyWith(
    _AdvanceProject value,
    $Res Function(_AdvanceProject) _then,
  ) = __$AdvanceProjectCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String clientId,
    String clientName,
    AdvanceProjectStatus status,
  });
}

/// @nodoc
class __$AdvanceProjectCopyWithImpl<$Res>
    implements _$AdvanceProjectCopyWith<$Res> {
  __$AdvanceProjectCopyWithImpl(this._self, this._then);

  final _AdvanceProject _self;
  final $Res Function(_AdvanceProject) _then;

  /// Create a copy of AdvanceProject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? status = null,
  }) {
    return _then(
      _AdvanceProject(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AdvanceProjectStatus,
      ),
    );
  }
}

/// @nodoc
mixin _$AdvanceProjectSummary {
  AdvanceProject get project;
  Decimal get advancesReceived;
  Decimal get balance;

  /// Create a copy of AdvanceProjectSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AdvanceProjectSummaryCopyWith<AdvanceProjectSummary> get copyWith =>
      _$AdvanceProjectSummaryCopyWithImpl<AdvanceProjectSummary>(
        this as AdvanceProjectSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AdvanceProjectSummary &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.advancesReceived, advancesReceived) ||
                other.advancesReceived == advancesReceived) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, project, advancesReceived, balance);

  @override
  String toString() {
    return 'AdvanceProjectSummary(project: $project, advancesReceived: $advancesReceived, balance: $balance)';
  }
}

/// @nodoc
abstract mixin class $AdvanceProjectSummaryCopyWith<$Res> {
  factory $AdvanceProjectSummaryCopyWith(
    AdvanceProjectSummary value,
    $Res Function(AdvanceProjectSummary) _then,
  ) = _$AdvanceProjectSummaryCopyWithImpl;
  @useResult
  $Res call({
    AdvanceProject project,
    Decimal advancesReceived,
    Decimal balance,
  });

  $AdvanceProjectCopyWith<$Res> get project;
}

/// @nodoc
class _$AdvanceProjectSummaryCopyWithImpl<$Res>
    implements $AdvanceProjectSummaryCopyWith<$Res> {
  _$AdvanceProjectSummaryCopyWithImpl(this._self, this._then);

  final AdvanceProjectSummary _self;
  final $Res Function(AdvanceProjectSummary) _then;

  /// Create a copy of AdvanceProjectSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? project = null,
    Object? advancesReceived = null,
    Object? balance = null,
  }) {
    return _then(
      _self.copyWith(
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as AdvanceProject,
        advancesReceived: null == advancesReceived
            ? _self.advancesReceived
            : advancesReceived // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        balance: null == balance
            ? _self.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }

  /// Create a copy of AdvanceProjectSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdvanceProjectCopyWith<$Res> get project {
    return $AdvanceProjectCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AdvanceProjectSummary].
extension AdvanceProjectSummaryPatterns on AdvanceProjectSummary {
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
    TResult Function(_AdvanceProjectSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AdvanceProjectSummary() when $default != null:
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
    TResult Function(_AdvanceProjectSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProjectSummary():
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
    TResult? Function(_AdvanceProjectSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProjectSummary() when $default != null:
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
      AdvanceProject project,
      Decimal advancesReceived,
      Decimal balance,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AdvanceProjectSummary() when $default != null:
        return $default(_that.project, _that.advancesReceived, _that.balance);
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
      AdvanceProject project,
      Decimal advancesReceived,
      Decimal balance,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProjectSummary():
        return $default(_that.project, _that.advancesReceived, _that.balance);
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
      AdvanceProject project,
      Decimal advancesReceived,
      Decimal balance,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceProjectSummary() when $default != null:
        return $default(_that.project, _that.advancesReceived, _that.balance);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AdvanceProjectSummary implements AdvanceProjectSummary {
  const _AdvanceProjectSummary({
    required this.project,
    required this.advancesReceived,
    required this.balance,
  });

  @override
  final AdvanceProject project;
  @override
  final Decimal advancesReceived;
  @override
  final Decimal balance;

  /// Create a copy of AdvanceProjectSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AdvanceProjectSummaryCopyWith<_AdvanceProjectSummary> get copyWith =>
      __$AdvanceProjectSummaryCopyWithImpl<_AdvanceProjectSummary>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AdvanceProjectSummary &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.advancesReceived, advancesReceived) ||
                other.advancesReceived == advancesReceived) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, project, advancesReceived, balance);

  @override
  String toString() {
    return 'AdvanceProjectSummary(project: $project, advancesReceived: $advancesReceived, balance: $balance)';
  }
}

/// @nodoc
abstract mixin class _$AdvanceProjectSummaryCopyWith<$Res>
    implements $AdvanceProjectSummaryCopyWith<$Res> {
  factory _$AdvanceProjectSummaryCopyWith(
    _AdvanceProjectSummary value,
    $Res Function(_AdvanceProjectSummary) _then,
  ) = __$AdvanceProjectSummaryCopyWithImpl;
  @override
  @useResult
  $Res call({
    AdvanceProject project,
    Decimal advancesReceived,
    Decimal balance,
  });

  @override
  $AdvanceProjectCopyWith<$Res> get project;
}

/// @nodoc
class __$AdvanceProjectSummaryCopyWithImpl<$Res>
    implements _$AdvanceProjectSummaryCopyWith<$Res> {
  __$AdvanceProjectSummaryCopyWithImpl(this._self, this._then);

  final _AdvanceProjectSummary _self;
  final $Res Function(_AdvanceProjectSummary) _then;

  /// Create a copy of AdvanceProjectSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? project = null,
    Object? advancesReceived = null,
    Object? balance = null,
  }) {
    return _then(
      _AdvanceProjectSummary(
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as AdvanceProject,
        advancesReceived: null == advancesReceived
            ? _self.advancesReceived
            : advancesReceived // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        balance: null == balance
            ? _self.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }

  /// Create a copy of AdvanceProjectSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdvanceProjectCopyWith<$Res> get project {
    return $AdvanceProjectCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }
}

/// @nodoc
mixin _$AdvanceEmployee {
  String get id;
  String get fullName;
  bool get isActive;
  Decimal get openAdvances;
  String? get role;

  /// Create a copy of AdvanceEmployee
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AdvanceEmployeeCopyWith<AdvanceEmployee> get copyWith =>
      _$AdvanceEmployeeCopyWithImpl<AdvanceEmployee>(
        this as AdvanceEmployee,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AdvanceEmployee &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.openAdvances, openAdvances) ||
                other.openAdvances == openAdvances) &&
            (identical(other.role, role) || other.role == role));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, fullName, isActive, openAdvances, role);

  @override
  String toString() {
    return 'AdvanceEmployee(id: $id, fullName: $fullName, isActive: $isActive, openAdvances: $openAdvances, role: $role)';
  }
}

/// @nodoc
abstract mixin class $AdvanceEmployeeCopyWith<$Res> {
  factory $AdvanceEmployeeCopyWith(
    AdvanceEmployee value,
    $Res Function(AdvanceEmployee) _then,
  ) = _$AdvanceEmployeeCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String fullName,
    bool isActive,
    Decimal openAdvances,
    String? role,
  });
}

/// @nodoc
class _$AdvanceEmployeeCopyWithImpl<$Res>
    implements $AdvanceEmployeeCopyWith<$Res> {
  _$AdvanceEmployeeCopyWithImpl(this._self, this._then);

  final AdvanceEmployee _self;
  final $Res Function(AdvanceEmployee) _then;

  /// Create a copy of AdvanceEmployee
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? isActive = null,
    Object? openAdvances = null,
    Object? role = freezed,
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
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        openAdvances: null == openAdvances
            ? _self.openAdvances
            : openAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AdvanceEmployee].
extension AdvanceEmployeePatterns on AdvanceEmployee {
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
    TResult Function(_AdvanceEmployee value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AdvanceEmployee() when $default != null:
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
    TResult Function(_AdvanceEmployee value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceEmployee():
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
    TResult? Function(_AdvanceEmployee value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceEmployee() when $default != null:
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
      bool isActive,
      Decimal openAdvances,
      String? role,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AdvanceEmployee() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.isActive,
          _that.openAdvances,
          _that.role,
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
      bool isActive,
      Decimal openAdvances,
      String? role,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceEmployee():
        return $default(
          _that.id,
          _that.fullName,
          _that.isActive,
          _that.openAdvances,
          _that.role,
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
      bool isActive,
      Decimal openAdvances,
      String? role,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AdvanceEmployee() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.isActive,
          _that.openAdvances,
          _that.role,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AdvanceEmployee implements AdvanceEmployee {
  const _AdvanceEmployee({
    required this.id,
    required this.fullName,
    required this.isActive,
    required this.openAdvances,
    this.role,
  });

  @override
  final String id;
  @override
  final String fullName;
  @override
  final bool isActive;
  @override
  final Decimal openAdvances;
  @override
  final String? role;

  /// Create a copy of AdvanceEmployee
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AdvanceEmployeeCopyWith<_AdvanceEmployee> get copyWith =>
      __$AdvanceEmployeeCopyWithImpl<_AdvanceEmployee>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AdvanceEmployee &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.openAdvances, openAdvances) ||
                other.openAdvances == openAdvances) &&
            (identical(other.role, role) || other.role == role));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, fullName, isActive, openAdvances, role);

  @override
  String toString() {
    return 'AdvanceEmployee(id: $id, fullName: $fullName, isActive: $isActive, openAdvances: $openAdvances, role: $role)';
  }
}

/// @nodoc
abstract mixin class _$AdvanceEmployeeCopyWith<$Res>
    implements $AdvanceEmployeeCopyWith<$Res> {
  factory _$AdvanceEmployeeCopyWith(
    _AdvanceEmployee value,
    $Res Function(_AdvanceEmployee) _then,
  ) = __$AdvanceEmployeeCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String fullName,
    bool isActive,
    Decimal openAdvances,
    String? role,
  });
}

/// @nodoc
class __$AdvanceEmployeeCopyWithImpl<$Res>
    implements _$AdvanceEmployeeCopyWith<$Res> {
  __$AdvanceEmployeeCopyWithImpl(this._self, this._then);

  final _AdvanceEmployee _self;
  final $Res Function(_AdvanceEmployee) _then;

  /// Create a copy of AdvanceEmployee
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? isActive = null,
    Object? openAdvances = null,
    Object? role = freezed,
  }) {
    return _then(
      _AdvanceEmployee(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        openAdvances: null == openAdvances
            ? _self.openAdvances
            : openAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$CashAccountOption {
  String get id;
  String get name;
  CashAccountType get type;
  bool get isDefault;
  bool get isActive;

  /// Create a copy of CashAccountOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashAccountOptionCopyWith<CashAccountOption> get copyWith =>
      _$CashAccountOptionCopyWithImpl<CashAccountOption>(
        this as CashAccountOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashAccountOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, type, isDefault, isActive);

  @override
  String toString() {
    return 'CashAccountOption(id: $id, name: $name, type: $type, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $CashAccountOptionCopyWith<$Res> {
  factory $CashAccountOptionCopyWith(
    CashAccountOption value,
    $Res Function(CashAccountOption) _then,
  ) = _$CashAccountOptionCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    CashAccountType type,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class _$CashAccountOptionCopyWithImpl<$Res>
    implements $CashAccountOptionCopyWith<$Res> {
  _$CashAccountOptionCopyWithImpl(this._self, this._then);

  final CashAccountOption _self;
  final $Res Function(CashAccountOption) _then;

  /// Create a copy of CashAccountOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? isDefault = null,
    Object? isActive = null,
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
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CashAccountType,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CashAccountOption].
extension CashAccountOptionPatterns on CashAccountOption {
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
    TResult Function(_CashAccountOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashAccountOption() when $default != null:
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
    TResult Function(_CashAccountOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountOption():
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
    TResult? Function(_CashAccountOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountOption() when $default != null:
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
      CashAccountType type,
      bool isDefault,
      bool isActive,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashAccountOption() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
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
      CashAccountType type,
      bool isDefault,
      bool isActive,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountOption():
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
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
      CashAccountType type,
      bool isDefault,
      bool isActive,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountOption() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashAccountOption implements CashAccountOption {
  const _CashAccountOption({
    required this.id,
    required this.name,
    required this.type,
    required this.isDefault,
    required this.isActive,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final CashAccountType type;
  @override
  final bool isDefault;
  @override
  final bool isActive;

  /// Create a copy of CashAccountOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashAccountOptionCopyWith<_CashAccountOption> get copyWith =>
      __$CashAccountOptionCopyWithImpl<_CashAccountOption>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashAccountOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, type, isDefault, isActive);

  @override
  String toString() {
    return 'CashAccountOption(id: $id, name: $name, type: $type, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$CashAccountOptionCopyWith<$Res>
    implements $CashAccountOptionCopyWith<$Res> {
  factory _$CashAccountOptionCopyWith(
    _CashAccountOption value,
    $Res Function(_CashAccountOption) _then,
  ) = __$CashAccountOptionCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    CashAccountType type,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class __$CashAccountOptionCopyWithImpl<$Res>
    implements _$CashAccountOptionCopyWith<$Res> {
  __$CashAccountOptionCopyWithImpl(this._self, this._then);

  final _CashAccountOption _self;
  final $Res Function(_CashAccountOption) _then;

  /// Create a copy of CashAccountOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _CashAccountOption(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CashAccountType,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
