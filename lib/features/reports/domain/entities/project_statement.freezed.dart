// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_statement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectStatement {
  ReportMeta get meta;
  StatementProject get project;
  ProjectLedger get ledger;
  List<LedgerKindTotal> get byKind;

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectStatementCopyWith<ProjectStatement> get copyWith =>
      _$ProjectStatementCopyWithImpl<ProjectStatement>(
        this as ProjectStatement,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectStatement &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other.byKind, byKind));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    project,
    ledger,
    const DeepCollectionEquality().hash(byKind),
  );

  @override
  String toString() {
    return 'ProjectStatement(meta: $meta, project: $project, ledger: $ledger, byKind: $byKind)';
  }
}

/// @nodoc
abstract mixin class $ProjectStatementCopyWith<$Res> {
  factory $ProjectStatementCopyWith(
    ProjectStatement value,
    $Res Function(ProjectStatement) _then,
  ) = _$ProjectStatementCopyWithImpl;
  @useResult
  $Res call({
    ReportMeta meta,
    StatementProject project,
    ProjectLedger ledger,
    List<LedgerKindTotal> byKind,
  });

  $ReportMetaCopyWith<$Res> get meta;
  $StatementProjectCopyWith<$Res> get project;
  $ProjectLedgerCopyWith<$Res> get ledger;
}

/// @nodoc
class _$ProjectStatementCopyWithImpl<$Res>
    implements $ProjectStatementCopyWith<$Res> {
  _$ProjectStatementCopyWithImpl(this._self, this._then);

  final ProjectStatement _self;
  final $Res Function(ProjectStatement) _then;

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? project = null,
    Object? ledger = null,
    Object? byKind = null,
  }) {
    return _then(
      _self.copyWith(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as StatementProject,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as ProjectLedger,
        byKind: null == byKind
            ? _self.byKind
            : byKind // ignore: cast_nullable_to_non_nullable
                  as List<LedgerKindTotal>,
      ),
    );
  }

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementProjectCopyWith<$Res> get project {
    return $StatementProjectCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectLedgerCopyWith<$Res> get ledger {
    return $ProjectLedgerCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ProjectStatement].
extension ProjectStatementPatterns on ProjectStatement {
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
    TResult Function(_ProjectStatement value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectStatement() when $default != null:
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
    TResult Function(_ProjectStatement value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatement():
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
    TResult? Function(_ProjectStatement value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatement() when $default != null:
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
      ReportMeta meta,
      StatementProject project,
      ProjectLedger ledger,
      List<LedgerKindTotal> byKind,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectStatement() when $default != null:
        return $default(_that.meta, _that.project, _that.ledger, _that.byKind);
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
      ReportMeta meta,
      StatementProject project,
      ProjectLedger ledger,
      List<LedgerKindTotal> byKind,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatement():
        return $default(_that.meta, _that.project, _that.ledger, _that.byKind);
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
      ReportMeta meta,
      StatementProject project,
      ProjectLedger ledger,
      List<LedgerKindTotal> byKind,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatement() when $default != null:
        return $default(_that.meta, _that.project, _that.ledger, _that.byKind);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectStatement implements ProjectStatement {
  const _ProjectStatement({
    required this.meta,
    required this.project,
    required this.ledger,
    required final List<LedgerKindTotal> byKind,
  }) : _byKind = byKind;

  @override
  final ReportMeta meta;
  @override
  final StatementProject project;
  @override
  final ProjectLedger ledger;
  final List<LedgerKindTotal> _byKind;
  @override
  List<LedgerKindTotal> get byKind {
    if (_byKind is EqualUnmodifiableListView) return _byKind;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byKind);
  }

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectStatementCopyWith<_ProjectStatement> get copyWith =>
      __$ProjectStatementCopyWithImpl<_ProjectStatement>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectStatement &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other._byKind, _byKind));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    project,
    ledger,
    const DeepCollectionEquality().hash(_byKind),
  );

  @override
  String toString() {
    return 'ProjectStatement(meta: $meta, project: $project, ledger: $ledger, byKind: $byKind)';
  }
}

/// @nodoc
abstract mixin class _$ProjectStatementCopyWith<$Res>
    implements $ProjectStatementCopyWith<$Res> {
  factory _$ProjectStatementCopyWith(
    _ProjectStatement value,
    $Res Function(_ProjectStatement) _then,
  ) = __$ProjectStatementCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMeta meta,
    StatementProject project,
    ProjectLedger ledger,
    List<LedgerKindTotal> byKind,
  });

  @override
  $ReportMetaCopyWith<$Res> get meta;
  @override
  $StatementProjectCopyWith<$Res> get project;
  @override
  $ProjectLedgerCopyWith<$Res> get ledger;
}

/// @nodoc
class __$ProjectStatementCopyWithImpl<$Res>
    implements _$ProjectStatementCopyWith<$Res> {
  __$ProjectStatementCopyWithImpl(this._self, this._then);

  final _ProjectStatement _self;
  final $Res Function(_ProjectStatement) _then;

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? meta = null,
    Object? project = null,
    Object? ledger = null,
    Object? byKind = null,
  }) {
    return _then(
      _ProjectStatement(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as StatementProject,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as ProjectLedger,
        byKind: null == byKind
            ? _self._byKind
            : byKind // ignore: cast_nullable_to_non_nullable
                  as List<LedgerKindTotal>,
      ),
    );
  }

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementProjectCopyWith<$Res> get project {
    return $StatementProjectCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }

  /// Create a copy of ProjectStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectLedgerCopyWith<$Res> get ledger {
    return $ProjectLedgerCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// @nodoc
mixin _$StatementProject {
  String get id;
  String get clientId;
  String get clientName;
  String get name;
  ReportProjectStatus get status;
  String? get siteAddress;
  String? get place;
  DateTime? get startDate;
  DateTime? get endDate;

  /// Create a copy of StatementProject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatementProjectCopyWith<StatementProject> get copyWith =>
      _$StatementProjectCopyWithImpl<StatementProject>(
        this as StatementProject,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatementProject &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    clientId,
    clientName,
    name,
    status,
    siteAddress,
    place,
    startDate,
    endDate,
  );

  @override
  String toString() {
    return 'StatementProject(id: $id, clientId: $clientId, clientName: $clientName, name: $name, status: $status, siteAddress: $siteAddress, place: $place, startDate: $startDate, endDate: $endDate)';
  }
}

/// @nodoc
abstract mixin class $StatementProjectCopyWith<$Res> {
  factory $StatementProjectCopyWith(
    StatementProject value,
    $Res Function(StatementProject) _then,
  ) = _$StatementProjectCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String clientId,
    String clientName,
    String name,
    ReportProjectStatus status,
    String? siteAddress,
    String? place,
    DateTime? startDate,
    DateTime? endDate,
  });
}

/// @nodoc
class _$StatementProjectCopyWithImpl<$Res>
    implements $StatementProjectCopyWith<$Res> {
  _$StatementProjectCopyWithImpl(this._self, this._then);

  final StatementProject _self;
  final $Res Function(StatementProject) _then;

  /// Create a copy of StatementProject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? name = null,
    Object? status = null,
    Object? siteAddress = freezed,
    Object? place = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ReportProjectStatus,
        siteAddress: freezed == siteAddress
            ? _self.siteAddress
            : siteAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _self.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _self.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [StatementProject].
extension StatementProjectPatterns on StatementProject {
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
    TResult Function(_StatementProject value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementProject() when $default != null:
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
    TResult Function(_StatementProject value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProject():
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
    TResult? Function(_StatementProject value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProject() when $default != null:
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
      String clientId,
      String clientName,
      String name,
      ReportProjectStatus status,
      String? siteAddress,
      String? place,
      DateTime? startDate,
      DateTime? endDate,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementProject() when $default != null:
        return $default(
          _that.id,
          _that.clientId,
          _that.clientName,
          _that.name,
          _that.status,
          _that.siteAddress,
          _that.place,
          _that.startDate,
          _that.endDate,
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
      String clientId,
      String clientName,
      String name,
      ReportProjectStatus status,
      String? siteAddress,
      String? place,
      DateTime? startDate,
      DateTime? endDate,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProject():
        return $default(
          _that.id,
          _that.clientId,
          _that.clientName,
          _that.name,
          _that.status,
          _that.siteAddress,
          _that.place,
          _that.startDate,
          _that.endDate,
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
      String clientId,
      String clientName,
      String name,
      ReportProjectStatus status,
      String? siteAddress,
      String? place,
      DateTime? startDate,
      DateTime? endDate,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProject() when $default != null:
        return $default(
          _that.id,
          _that.clientId,
          _that.clientName,
          _that.name,
          _that.status,
          _that.siteAddress,
          _that.place,
          _that.startDate,
          _that.endDate,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StatementProject implements StatementProject {
  const _StatementProject({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.name,
    required this.status,
    this.siteAddress,
    this.place,
    this.startDate,
    this.endDate,
  });

  @override
  final String id;
  @override
  final String clientId;
  @override
  final String clientName;
  @override
  final String name;
  @override
  final ReportProjectStatus status;
  @override
  final String? siteAddress;
  @override
  final String? place;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;

  /// Create a copy of StatementProject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatementProjectCopyWith<_StatementProject> get copyWith =>
      __$StatementProjectCopyWithImpl<_StatementProject>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatementProject &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    clientId,
    clientName,
    name,
    status,
    siteAddress,
    place,
    startDate,
    endDate,
  );

  @override
  String toString() {
    return 'StatementProject(id: $id, clientId: $clientId, clientName: $clientName, name: $name, status: $status, siteAddress: $siteAddress, place: $place, startDate: $startDate, endDate: $endDate)';
  }
}

/// @nodoc
abstract mixin class _$StatementProjectCopyWith<$Res>
    implements $StatementProjectCopyWith<$Res> {
  factory _$StatementProjectCopyWith(
    _StatementProject value,
    $Res Function(_StatementProject) _then,
  ) = __$StatementProjectCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String clientId,
    String clientName,
    String name,
    ReportProjectStatus status,
    String? siteAddress,
    String? place,
    DateTime? startDate,
    DateTime? endDate,
  });
}

/// @nodoc
class __$StatementProjectCopyWithImpl<$Res>
    implements _$StatementProjectCopyWith<$Res> {
  __$StatementProjectCopyWithImpl(this._self, this._then);

  final _StatementProject _self;
  final $Res Function(_StatementProject) _then;

  /// Create a copy of StatementProject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? name = null,
    Object? status = null,
    Object? siteAddress = freezed,
    Object? place = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _StatementProject(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ReportProjectStatus,
        siteAddress: freezed == siteAddress
            ? _self.siteAddress
            : siteAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _self.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _self.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
mixin _$ProjectLedger {
  String get projectId;
  String get projectName;
  Decimal get opening;
  Decimal get credits;
  Decimal get debits;
  Decimal get closing;
  String get signConvention;
  List<ProjectLedgerEntry> get entries;
  DateTime? get from;
  DateTime? get to;

  /// Create a copy of ProjectLedger
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectLedgerCopyWith<ProjectLedger> get copyWith =>
      _$ProjectLedgerCopyWithImpl<ProjectLedger>(
        this as ProjectLedger,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectLedger &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.opening, opening) || other.opening == opening) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.closing, closing) || other.closing == closing) &&
            (identical(other.signConvention, signConvention) ||
                other.signConvention == signConvention) &&
            const DeepCollectionEquality().equals(other.entries, entries) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    projectId,
    projectName,
    opening,
    credits,
    debits,
    closing,
    signConvention,
    const DeepCollectionEquality().hash(entries),
    from,
    to,
  );

  @override
  String toString() {
    return 'ProjectLedger(projectId: $projectId, projectName: $projectName, opening: $opening, credits: $credits, debits: $debits, closing: $closing, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $ProjectLedgerCopyWith<$Res> {
  factory $ProjectLedgerCopyWith(
    ProjectLedger value,
    $Res Function(ProjectLedger) _then,
  ) = _$ProjectLedgerCopyWithImpl;
  @useResult
  $Res call({
    String projectId,
    String projectName,
    Decimal opening,
    Decimal credits,
    Decimal debits,
    Decimal closing,
    String signConvention,
    List<ProjectLedgerEntry> entries,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class _$ProjectLedgerCopyWithImpl<$Res>
    implements $ProjectLedgerCopyWith<$Res> {
  _$ProjectLedgerCopyWithImpl(this._self, this._then);

  final ProjectLedger _self;
  final $Res Function(ProjectLedger) _then;

  /// Create a copy of ProjectLedger
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectId = null,
    Object? projectName = null,
    Object? opening = null,
    Object? credits = null,
    Object? debits = null,
    Object? closing = null,
    Object? signConvention = null,
    Object? entries = null,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _self.copyWith(
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        projectName: null == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String,
        opening: null == opening
            ? _self.opening
            : opening // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closing: null == closing
            ? _self.closing
            : closing // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        signConvention: null == signConvention
            ? _self.signConvention
            : signConvention // ignore: cast_nullable_to_non_nullable
                  as String,
        entries: null == entries
            ? _self.entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<ProjectLedgerEntry>,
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

/// Adds pattern-matching-related methods to [ProjectLedger].
extension ProjectLedgerPatterns on ProjectLedger {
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
    TResult Function(_ProjectLedger value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedger() when $default != null:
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
    TResult Function(_ProjectLedger value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedger():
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
    TResult? Function(_ProjectLedger value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedger() when $default != null:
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
      String projectId,
      String projectName,
      Decimal opening,
      Decimal credits,
      Decimal debits,
      Decimal closing,
      String signConvention,
      List<ProjectLedgerEntry> entries,
      DateTime? from,
      DateTime? to,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedger() when $default != null:
        return $default(
          _that.projectId,
          _that.projectName,
          _that.opening,
          _that.credits,
          _that.debits,
          _that.closing,
          _that.signConvention,
          _that.entries,
          _that.from,
          _that.to,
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
      String projectId,
      String projectName,
      Decimal opening,
      Decimal credits,
      Decimal debits,
      Decimal closing,
      String signConvention,
      List<ProjectLedgerEntry> entries,
      DateTime? from,
      DateTime? to,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedger():
        return $default(
          _that.projectId,
          _that.projectName,
          _that.opening,
          _that.credits,
          _that.debits,
          _that.closing,
          _that.signConvention,
          _that.entries,
          _that.from,
          _that.to,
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
      String projectId,
      String projectName,
      Decimal opening,
      Decimal credits,
      Decimal debits,
      Decimal closing,
      String signConvention,
      List<ProjectLedgerEntry> entries,
      DateTime? from,
      DateTime? to,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedger() when $default != null:
        return $default(
          _that.projectId,
          _that.projectName,
          _that.opening,
          _that.credits,
          _that.debits,
          _that.closing,
          _that.signConvention,
          _that.entries,
          _that.from,
          _that.to,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectLedger implements ProjectLedger {
  const _ProjectLedger({
    required this.projectId,
    required this.projectName,
    required this.opening,
    required this.credits,
    required this.debits,
    required this.closing,
    required this.signConvention,
    required final List<ProjectLedgerEntry> entries,
    this.from,
    this.to,
  }) : _entries = entries;

  @override
  final String projectId;
  @override
  final String projectName;
  @override
  final Decimal opening;
  @override
  final Decimal credits;
  @override
  final Decimal debits;
  @override
  final Decimal closing;
  @override
  final String signConvention;
  final List<ProjectLedgerEntry> _entries;
  @override
  List<ProjectLedgerEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final DateTime? from;
  @override
  final DateTime? to;

  /// Create a copy of ProjectLedger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectLedgerCopyWith<_ProjectLedger> get copyWith =>
      __$ProjectLedgerCopyWithImpl<_ProjectLedger>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectLedger &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.opening, opening) || other.opening == opening) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.closing, closing) || other.closing == closing) &&
            (identical(other.signConvention, signConvention) ||
                other.signConvention == signConvention) &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    projectId,
    projectName,
    opening,
    credits,
    debits,
    closing,
    signConvention,
    const DeepCollectionEquality().hash(_entries),
    from,
    to,
  );

  @override
  String toString() {
    return 'ProjectLedger(projectId: $projectId, projectName: $projectName, opening: $opening, credits: $credits, debits: $debits, closing: $closing, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$ProjectLedgerCopyWith<$Res>
    implements $ProjectLedgerCopyWith<$Res> {
  factory _$ProjectLedgerCopyWith(
    _ProjectLedger value,
    $Res Function(_ProjectLedger) _then,
  ) = __$ProjectLedgerCopyWithImpl;
  @override
  @useResult
  $Res call({
    String projectId,
    String projectName,
    Decimal opening,
    Decimal credits,
    Decimal debits,
    Decimal closing,
    String signConvention,
    List<ProjectLedgerEntry> entries,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class __$ProjectLedgerCopyWithImpl<$Res>
    implements _$ProjectLedgerCopyWith<$Res> {
  __$ProjectLedgerCopyWithImpl(this._self, this._then);

  final _ProjectLedger _self;
  final $Res Function(_ProjectLedger) _then;

  /// Create a copy of ProjectLedger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? projectId = null,
    Object? projectName = null,
    Object? opening = null,
    Object? credits = null,
    Object? debits = null,
    Object? closing = null,
    Object? signConvention = null,
    Object? entries = null,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _ProjectLedger(
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        projectName: null == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String,
        opening: null == opening
            ? _self.opening
            : opening // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closing: null == closing
            ? _self.closing
            : closing // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        signConvention: null == signConvention
            ? _self.signConvention
            : signConvention // ignore: cast_nullable_to_non_nullable
                  as String,
        entries: null == entries
            ? _self._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<ProjectLedgerEntry>,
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
mixin _$ProjectLedgerEntry {
  String get id;
  DateTime get entryDate;
  LedgerDirection get direction;
  ProjectLedgerKind get kind;
  Decimal get amount;
  String get description;
  String get sourceType;
  String get sourceId;
  bool get isReversed;
  Decimal get runningBalance;
  String? get reversesEntryId;

  /// Create a copy of ProjectLedgerEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectLedgerEntryCopyWith<ProjectLedgerEntry> get copyWith =>
      _$ProjectLedgerEntryCopyWithImpl<ProjectLedgerEntry>(
        this as ProjectLedgerEntry,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectLedgerEntry &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.isReversed, isReversed) ||
                other.isReversed == isReversed) &&
            (identical(other.runningBalance, runningBalance) ||
                other.runningBalance == runningBalance) &&
            (identical(other.reversesEntryId, reversesEntryId) ||
                other.reversesEntryId == reversesEntryId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    entryDate,
    direction,
    kind,
    amount,
    description,
    sourceType,
    sourceId,
    isReversed,
    runningBalance,
    reversesEntryId,
  );

  @override
  String toString() {
    return 'ProjectLedgerEntry(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningBalance: $runningBalance, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class $ProjectLedgerEntryCopyWith<$Res> {
  factory $ProjectLedgerEntryCopyWith(
    ProjectLedgerEntry value,
    $Res Function(ProjectLedgerEntry) _then,
  ) = _$ProjectLedgerEntryCopyWithImpl;
  @useResult
  $Res call({
    String id,
    DateTime entryDate,
    LedgerDirection direction,
    ProjectLedgerKind kind,
    Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    Decimal runningBalance,
    String? reversesEntryId,
  });
}

/// @nodoc
class _$ProjectLedgerEntryCopyWithImpl<$Res>
    implements $ProjectLedgerEntryCopyWith<$Res> {
  _$ProjectLedgerEntryCopyWithImpl(this._self, this._then);

  final ProjectLedgerEntry _self;
  final $Res Function(ProjectLedgerEntry) _then;

  /// Create a copy of ProjectLedgerEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entryDate = null,
    Object? direction = null,
    Object? kind = null,
    Object? amount = null,
    Object? description = null,
    Object? sourceType = null,
    Object? sourceId = null,
    Object? isReversed = null,
    Object? runningBalance = null,
    Object? reversesEntryId = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        entryDate: null == entryDate
            ? _self.entryDate
            : entryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as LedgerDirection,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as ProjectLedgerKind,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        description: null == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceType: null == sourceType
            ? _self.sourceType
            : sourceType // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceId: null == sourceId
            ? _self.sourceId
            : sourceId // ignore: cast_nullable_to_non_nullable
                  as String,
        isReversed: null == isReversed
            ? _self.isReversed
            : isReversed // ignore: cast_nullable_to_non_nullable
                  as bool,
        runningBalance: null == runningBalance
            ? _self.runningBalance
            : runningBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reversesEntryId: freezed == reversesEntryId
            ? _self.reversesEntryId
            : reversesEntryId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectLedgerEntry].
extension ProjectLedgerEntryPatterns on ProjectLedgerEntry {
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
    TResult Function(_ProjectLedgerEntry value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntry() when $default != null:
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
    TResult Function(_ProjectLedgerEntry value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntry():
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
    TResult? Function(_ProjectLedgerEntry value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntry() when $default != null:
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
      DateTime entryDate,
      LedgerDirection direction,
      ProjectLedgerKind kind,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      Decimal runningBalance,
      String? reversesEntryId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntry() when $default != null:
        return $default(
          _that.id,
          _that.entryDate,
          _that.direction,
          _that.kind,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.isReversed,
          _that.runningBalance,
          _that.reversesEntryId,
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
      DateTime entryDate,
      LedgerDirection direction,
      ProjectLedgerKind kind,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      Decimal runningBalance,
      String? reversesEntryId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntry():
        return $default(
          _that.id,
          _that.entryDate,
          _that.direction,
          _that.kind,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.isReversed,
          _that.runningBalance,
          _that.reversesEntryId,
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
      DateTime entryDate,
      LedgerDirection direction,
      ProjectLedgerKind kind,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      Decimal runningBalance,
      String? reversesEntryId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntry() when $default != null:
        return $default(
          _that.id,
          _that.entryDate,
          _that.direction,
          _that.kind,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.isReversed,
          _that.runningBalance,
          _that.reversesEntryId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectLedgerEntry implements ProjectLedgerEntry {
  const _ProjectLedgerEntry({
    required this.id,
    required this.entryDate,
    required this.direction,
    required this.kind,
    required this.amount,
    required this.description,
    required this.sourceType,
    required this.sourceId,
    required this.isReversed,
    required this.runningBalance,
    this.reversesEntryId,
  });

  @override
  final String id;
  @override
  final DateTime entryDate;
  @override
  final LedgerDirection direction;
  @override
  final ProjectLedgerKind kind;
  @override
  final Decimal amount;
  @override
  final String description;
  @override
  final String sourceType;
  @override
  final String sourceId;
  @override
  final bool isReversed;
  @override
  final Decimal runningBalance;
  @override
  final String? reversesEntryId;

  /// Create a copy of ProjectLedgerEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectLedgerEntryCopyWith<_ProjectLedgerEntry> get copyWith =>
      __$ProjectLedgerEntryCopyWithImpl<_ProjectLedgerEntry>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectLedgerEntry &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.isReversed, isReversed) ||
                other.isReversed == isReversed) &&
            (identical(other.runningBalance, runningBalance) ||
                other.runningBalance == runningBalance) &&
            (identical(other.reversesEntryId, reversesEntryId) ||
                other.reversesEntryId == reversesEntryId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    entryDate,
    direction,
    kind,
    amount,
    description,
    sourceType,
    sourceId,
    isReversed,
    runningBalance,
    reversesEntryId,
  );

  @override
  String toString() {
    return 'ProjectLedgerEntry(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningBalance: $runningBalance, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class _$ProjectLedgerEntryCopyWith<$Res>
    implements $ProjectLedgerEntryCopyWith<$Res> {
  factory _$ProjectLedgerEntryCopyWith(
    _ProjectLedgerEntry value,
    $Res Function(_ProjectLedgerEntry) _then,
  ) = __$ProjectLedgerEntryCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    DateTime entryDate,
    LedgerDirection direction,
    ProjectLedgerKind kind,
    Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    Decimal runningBalance,
    String? reversesEntryId,
  });
}

/// @nodoc
class __$ProjectLedgerEntryCopyWithImpl<$Res>
    implements _$ProjectLedgerEntryCopyWith<$Res> {
  __$ProjectLedgerEntryCopyWithImpl(this._self, this._then);

  final _ProjectLedgerEntry _self;
  final $Res Function(_ProjectLedgerEntry) _then;

  /// Create a copy of ProjectLedgerEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? entryDate = null,
    Object? direction = null,
    Object? kind = null,
    Object? amount = null,
    Object? description = null,
    Object? sourceType = null,
    Object? sourceId = null,
    Object? isReversed = null,
    Object? runningBalance = null,
    Object? reversesEntryId = freezed,
  }) {
    return _then(
      _ProjectLedgerEntry(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        entryDate: null == entryDate
            ? _self.entryDate
            : entryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as LedgerDirection,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as ProjectLedgerKind,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        description: null == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceType: null == sourceType
            ? _self.sourceType
            : sourceType // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceId: null == sourceId
            ? _self.sourceId
            : sourceId // ignore: cast_nullable_to_non_nullable
                  as String,
        isReversed: null == isReversed
            ? _self.isReversed
            : isReversed // ignore: cast_nullable_to_non_nullable
                  as bool,
        runningBalance: null == runningBalance
            ? _self.runningBalance
            : runningBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reversesEntryId: freezed == reversesEntryId
            ? _self.reversesEntryId
            : reversesEntryId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$LedgerKindTotal {
  String get kind;
  Decimal get credits;
  Decimal get debits;
  int get count;

  /// Create a copy of LedgerKindTotal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LedgerKindTotalCopyWith<LedgerKindTotal> get copyWith =>
      _$LedgerKindTotalCopyWithImpl<LedgerKindTotal>(
        this as LedgerKindTotal,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LedgerKindTotal &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.count, count) || other.count == count));
  }

  @override
  int get hashCode => Object.hash(runtimeType, kind, credits, debits, count);

  @override
  String toString() {
    return 'LedgerKindTotal(kind: $kind, credits: $credits, debits: $debits, count: $count)';
  }
}

/// @nodoc
abstract mixin class $LedgerKindTotalCopyWith<$Res> {
  factory $LedgerKindTotalCopyWith(
    LedgerKindTotal value,
    $Res Function(LedgerKindTotal) _then,
  ) = _$LedgerKindTotalCopyWithImpl;
  @useResult
  $Res call({String kind, Decimal credits, Decimal debits, int count});
}

/// @nodoc
class _$LedgerKindTotalCopyWithImpl<$Res>
    implements $LedgerKindTotalCopyWith<$Res> {
  _$LedgerKindTotalCopyWithImpl(this._self, this._then);

  final LedgerKindTotal _self;
  final $Res Function(LedgerKindTotal) _then;

  /// Create a copy of LedgerKindTotal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? credits = null,
    Object? debits = null,
    Object? count = null,
  }) {
    return _then(
      _self.copyWith(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        count: null == count
            ? _self.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LedgerKindTotal].
extension LedgerKindTotalPatterns on LedgerKindTotal {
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
    TResult Function(_LedgerKindTotal value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotal() when $default != null:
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
    TResult Function(_LedgerKindTotal value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotal():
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
    TResult? Function(_LedgerKindTotal value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotal() when $default != null:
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
    TResult Function(String kind, Decimal credits, Decimal debits, int count)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotal() when $default != null:
        return $default(_that.kind, _that.credits, _that.debits, _that.count);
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
    TResult Function(String kind, Decimal credits, Decimal debits, int count)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotal():
        return $default(_that.kind, _that.credits, _that.debits, _that.count);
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
    TResult? Function(String kind, Decimal credits, Decimal debits, int count)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotal() when $default != null:
        return $default(_that.kind, _that.credits, _that.debits, _that.count);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LedgerKindTotal implements LedgerKindTotal {
  const _LedgerKindTotal({
    required this.kind,
    required this.credits,
    required this.debits,
    required this.count,
  });

  @override
  final String kind;
  @override
  final Decimal credits;
  @override
  final Decimal debits;
  @override
  final int count;

  /// Create a copy of LedgerKindTotal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LedgerKindTotalCopyWith<_LedgerKindTotal> get copyWith =>
      __$LedgerKindTotalCopyWithImpl<_LedgerKindTotal>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LedgerKindTotal &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.count, count) || other.count == count));
  }

  @override
  int get hashCode => Object.hash(runtimeType, kind, credits, debits, count);

  @override
  String toString() {
    return 'LedgerKindTotal(kind: $kind, credits: $credits, debits: $debits, count: $count)';
  }
}

/// @nodoc
abstract mixin class _$LedgerKindTotalCopyWith<$Res>
    implements $LedgerKindTotalCopyWith<$Res> {
  factory _$LedgerKindTotalCopyWith(
    _LedgerKindTotal value,
    $Res Function(_LedgerKindTotal) _then,
  ) = __$LedgerKindTotalCopyWithImpl;
  @override
  @useResult
  $Res call({String kind, Decimal credits, Decimal debits, int count});
}

/// @nodoc
class __$LedgerKindTotalCopyWithImpl<$Res>
    implements _$LedgerKindTotalCopyWith<$Res> {
  __$LedgerKindTotalCopyWithImpl(this._self, this._then);

  final _LedgerKindTotal _self;
  final $Res Function(_LedgerKindTotal) _then;

  /// Create a copy of LedgerKindTotal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? kind = null,
    Object? credits = null,
    Object? debits = null,
    Object? count = null,
  }) {
    return _then(
      _LedgerKindTotal(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        count: null == count
            ? _self.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
