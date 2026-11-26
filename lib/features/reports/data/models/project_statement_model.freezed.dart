// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_statement_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectStatementModel {
  ReportMetaModel get meta;
  StatementProjectModel get project;
  ProjectLedgerModel get ledger;
  List<LedgerKindTotalModel> get byKind;

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectStatementModelCopyWith<ProjectStatementModel> get copyWith =>
      _$ProjectStatementModelCopyWithImpl<ProjectStatementModel>(
        this as ProjectStatementModel,
        _$identity,
      );

  /// Serializes this ProjectStatementModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectStatementModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other.byKind, byKind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ProjectStatementModel(meta: $meta, project: $project, ledger: $ledger, byKind: $byKind)';
  }
}

/// @nodoc
abstract mixin class $ProjectStatementModelCopyWith<$Res> {
  factory $ProjectStatementModelCopyWith(
    ProjectStatementModel value,
    $Res Function(ProjectStatementModel) _then,
  ) = _$ProjectStatementModelCopyWithImpl;
  @useResult
  $Res call({
    ReportMetaModel meta,
    StatementProjectModel project,
    ProjectLedgerModel ledger,
    List<LedgerKindTotalModel> byKind,
  });

  $ReportMetaModelCopyWith<$Res> get meta;
  $StatementProjectModelCopyWith<$Res> get project;
  $ProjectLedgerModelCopyWith<$Res> get ledger;
}

/// @nodoc
class _$ProjectStatementModelCopyWithImpl<$Res>
    implements $ProjectStatementModelCopyWith<$Res> {
  _$ProjectStatementModelCopyWithImpl(this._self, this._then);

  final ProjectStatementModel _self;
  final $Res Function(ProjectStatementModel) _then;

  /// Create a copy of ProjectStatementModel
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
                  as ReportMetaModel,
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as StatementProjectModel,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as ProjectLedgerModel,
        byKind: null == byKind
            ? _self.byKind
            : byKind // ignore: cast_nullable_to_non_nullable
                  as List<LedgerKindTotalModel>,
      ),
    );
  }

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementProjectModelCopyWith<$Res> get project {
    return $StatementProjectModelCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectLedgerModelCopyWith<$Res> get ledger {
    return $ProjectLedgerModelCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ProjectStatementModel].
extension ProjectStatementModelPatterns on ProjectStatementModel {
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
    TResult Function(_ProjectStatementModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectStatementModel() when $default != null:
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
    TResult Function(_ProjectStatementModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatementModel():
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
    TResult? Function(_ProjectStatementModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatementModel() when $default != null:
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
      ReportMetaModel meta,
      StatementProjectModel project,
      ProjectLedgerModel ledger,
      List<LedgerKindTotalModel> byKind,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectStatementModel() when $default != null:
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
      ReportMetaModel meta,
      StatementProjectModel project,
      ProjectLedgerModel ledger,
      List<LedgerKindTotalModel> byKind,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatementModel():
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
      ReportMetaModel meta,
      StatementProjectModel project,
      ProjectLedgerModel ledger,
      List<LedgerKindTotalModel> byKind,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectStatementModel() when $default != null:
        return $default(_that.meta, _that.project, _that.ledger, _that.byKind);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ProjectStatementModel extends ProjectStatementModel {
  const _ProjectStatementModel({
    required this.meta,
    required this.project,
    required this.ledger,
    required final List<LedgerKindTotalModel> byKind,
  }) : _byKind = byKind,
       super._();
  factory _ProjectStatementModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectStatementModelFromJson(json);

  @override
  final ReportMetaModel meta;
  @override
  final StatementProjectModel project;
  @override
  final ProjectLedgerModel ledger;
  final List<LedgerKindTotalModel> _byKind;
  @override
  List<LedgerKindTotalModel> get byKind {
    if (_byKind is EqualUnmodifiableListView) return _byKind;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byKind);
  }

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectStatementModelCopyWith<_ProjectStatementModel> get copyWith =>
      __$ProjectStatementModelCopyWithImpl<_ProjectStatementModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$ProjectStatementModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectStatementModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other._byKind, _byKind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ProjectStatementModel(meta: $meta, project: $project, ledger: $ledger, byKind: $byKind)';
  }
}

/// @nodoc
abstract mixin class _$ProjectStatementModelCopyWith<$Res>
    implements $ProjectStatementModelCopyWith<$Res> {
  factory _$ProjectStatementModelCopyWith(
    _ProjectStatementModel value,
    $Res Function(_ProjectStatementModel) _then,
  ) = __$ProjectStatementModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMetaModel meta,
    StatementProjectModel project,
    ProjectLedgerModel ledger,
    List<LedgerKindTotalModel> byKind,
  });

  @override
  $ReportMetaModelCopyWith<$Res> get meta;
  @override
  $StatementProjectModelCopyWith<$Res> get project;
  @override
  $ProjectLedgerModelCopyWith<$Res> get ledger;
}

/// @nodoc
class __$ProjectStatementModelCopyWithImpl<$Res>
    implements _$ProjectStatementModelCopyWith<$Res> {
  __$ProjectStatementModelCopyWithImpl(this._self, this._then);

  final _ProjectStatementModel _self;
  final $Res Function(_ProjectStatementModel) _then;

  /// Create a copy of ProjectStatementModel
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
      _ProjectStatementModel(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as StatementProjectModel,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as ProjectLedgerModel,
        byKind: null == byKind
            ? _self._byKind
            : byKind // ignore: cast_nullable_to_non_nullable
                  as List<LedgerKindTotalModel>,
      ),
    );
  }

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementProjectModelCopyWith<$Res> get project {
    return $StatementProjectModelCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }

  /// Create a copy of ProjectStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectLedgerModelCopyWith<$Res> get ledger {
    return $ProjectLedgerModelCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// @nodoc
mixin _$StatementProjectModel {
  String get id;
  String get clientId;
  String get clientName;
  String get name;
  String get status;
  String? get siteAddress;
  String? get place;
  @NullableDateOnlyConverter()
  DateTime? get startDate;
  @NullableDateOnlyConverter()
  DateTime? get endDate;

  /// Create a copy of StatementProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatementProjectModelCopyWith<StatementProjectModel> get copyWith =>
      _$StatementProjectModelCopyWithImpl<StatementProjectModel>(
        this as StatementProjectModel,
        _$identity,
      );

  /// Serializes this StatementProjectModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatementProjectModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'StatementProjectModel(id: $id, clientId: $clientId, clientName: $clientName, name: $name, status: $status, siteAddress: $siteAddress, place: $place, startDate: $startDate, endDate: $endDate)';
  }
}

/// @nodoc
abstract mixin class $StatementProjectModelCopyWith<$Res> {
  factory $StatementProjectModelCopyWith(
    StatementProjectModel value,
    $Res Function(StatementProjectModel) _then,
  ) = _$StatementProjectModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String clientId,
    String clientName,
    String name,
    String status,
    String? siteAddress,
    String? place,
    @NullableDateOnlyConverter() DateTime? startDate,
    @NullableDateOnlyConverter() DateTime? endDate,
  });
}

/// @nodoc
class _$StatementProjectModelCopyWithImpl<$Res>
    implements $StatementProjectModelCopyWith<$Res> {
  _$StatementProjectModelCopyWithImpl(this._self, this._then);

  final StatementProjectModel _self;
  final $Res Function(StatementProjectModel) _then;

  /// Create a copy of StatementProjectModel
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
                  as String,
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

/// Adds pattern-matching-related methods to [StatementProjectModel].
extension StatementProjectModelPatterns on StatementProjectModel {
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
    TResult Function(_StatementProjectModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementProjectModel() when $default != null:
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
    TResult Function(_StatementProjectModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProjectModel():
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
    TResult? Function(_StatementProjectModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProjectModel() when $default != null:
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
      String status,
      String? siteAddress,
      String? place,
      @NullableDateOnlyConverter() DateTime? startDate,
      @NullableDateOnlyConverter() DateTime? endDate,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementProjectModel() when $default != null:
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
      String status,
      String? siteAddress,
      String? place,
      @NullableDateOnlyConverter() DateTime? startDate,
      @NullableDateOnlyConverter() DateTime? endDate,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProjectModel():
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
      String status,
      String? siteAddress,
      String? place,
      @NullableDateOnlyConverter() DateTime? startDate,
      @NullableDateOnlyConverter() DateTime? endDate,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementProjectModel() when $default != null:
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
@JsonSerializable()
class _StatementProjectModel extends StatementProjectModel {
  const _StatementProjectModel({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.name,
    required this.status,
    this.siteAddress,
    this.place,
    @NullableDateOnlyConverter() this.startDate,
    @NullableDateOnlyConverter() this.endDate,
  }) : super._();
  factory _StatementProjectModel.fromJson(Map<String, dynamic> json) =>
      _$StatementProjectModelFromJson(json);

  @override
  final String id;
  @override
  final String clientId;
  @override
  final String clientName;
  @override
  final String name;
  @override
  final String status;
  @override
  final String? siteAddress;
  @override
  final String? place;
  @override
  @NullableDateOnlyConverter()
  final DateTime? startDate;
  @override
  @NullableDateOnlyConverter()
  final DateTime? endDate;

  /// Create a copy of StatementProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatementProjectModelCopyWith<_StatementProjectModel> get copyWith =>
      __$StatementProjectModelCopyWithImpl<_StatementProjectModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$StatementProjectModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatementProjectModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'StatementProjectModel(id: $id, clientId: $clientId, clientName: $clientName, name: $name, status: $status, siteAddress: $siteAddress, place: $place, startDate: $startDate, endDate: $endDate)';
  }
}

/// @nodoc
abstract mixin class _$StatementProjectModelCopyWith<$Res>
    implements $StatementProjectModelCopyWith<$Res> {
  factory _$StatementProjectModelCopyWith(
    _StatementProjectModel value,
    $Res Function(_StatementProjectModel) _then,
  ) = __$StatementProjectModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String clientId,
    String clientName,
    String name,
    String status,
    String? siteAddress,
    String? place,
    @NullableDateOnlyConverter() DateTime? startDate,
    @NullableDateOnlyConverter() DateTime? endDate,
  });
}

/// @nodoc
class __$StatementProjectModelCopyWithImpl<$Res>
    implements _$StatementProjectModelCopyWith<$Res> {
  __$StatementProjectModelCopyWithImpl(this._self, this._then);

  final _StatementProjectModel _self;
  final $Res Function(_StatementProjectModel) _then;

  /// Create a copy of StatementProjectModel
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
      _StatementProjectModel(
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
                  as String,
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
mixin _$ProjectLedgerModel {
  String get projectId;
  String get projectName;
  @DecimalConverter()
  Decimal get opening;
  @DecimalConverter()
  Decimal get credits;
  @DecimalConverter()
  Decimal get debits;
  @DecimalConverter()
  Decimal get closing;
  String get signConvention;
  List<ProjectLedgerEntryModel> get entries;
  @NullableDateOnlyConverter()
  DateTime? get from;
  @NullableDateOnlyConverter()
  DateTime? get to;

  /// Create a copy of ProjectLedgerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectLedgerModelCopyWith<ProjectLedgerModel> get copyWith =>
      _$ProjectLedgerModelCopyWithImpl<ProjectLedgerModel>(
        this as ProjectLedgerModel,
        _$identity,
      );

  /// Serializes this ProjectLedgerModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectLedgerModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ProjectLedgerModel(projectId: $projectId, projectName: $projectName, opening: $opening, credits: $credits, debits: $debits, closing: $closing, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $ProjectLedgerModelCopyWith<$Res> {
  factory $ProjectLedgerModelCopyWith(
    ProjectLedgerModel value,
    $Res Function(ProjectLedgerModel) _then,
  ) = _$ProjectLedgerModelCopyWithImpl;
  @useResult
  $Res call({
    String projectId,
    String projectName,
    @DecimalConverter() Decimal opening,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    @DecimalConverter() Decimal closing,
    String signConvention,
    List<ProjectLedgerEntryModel> entries,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
  });
}

/// @nodoc
class _$ProjectLedgerModelCopyWithImpl<$Res>
    implements $ProjectLedgerModelCopyWith<$Res> {
  _$ProjectLedgerModelCopyWithImpl(this._self, this._then);

  final ProjectLedgerModel _self;
  final $Res Function(ProjectLedgerModel) _then;

  /// Create a copy of ProjectLedgerModel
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
                  as List<ProjectLedgerEntryModel>,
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

/// Adds pattern-matching-related methods to [ProjectLedgerModel].
extension ProjectLedgerModelPatterns on ProjectLedgerModel {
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
    TResult Function(_ProjectLedgerModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerModel() when $default != null:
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
    TResult Function(_ProjectLedgerModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerModel():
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
    TResult? Function(_ProjectLedgerModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerModel() when $default != null:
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
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closing,
      String signConvention,
      List<ProjectLedgerEntryModel> entries,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerModel() when $default != null:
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
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closing,
      String signConvention,
      List<ProjectLedgerEntryModel> entries,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerModel():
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
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closing,
      String signConvention,
      List<ProjectLedgerEntryModel> entries,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerModel() when $default != null:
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
@JsonSerializable()
class _ProjectLedgerModel extends ProjectLedgerModel {
  const _ProjectLedgerModel({
    required this.projectId,
    required this.projectName,
    @DecimalConverter() required this.opening,
    @DecimalConverter() required this.credits,
    @DecimalConverter() required this.debits,
    @DecimalConverter() required this.closing,
    required this.signConvention,
    required final List<ProjectLedgerEntryModel> entries,
    @NullableDateOnlyConverter() this.from,
    @NullableDateOnlyConverter() this.to,
  }) : _entries = entries,
       super._();
  factory _ProjectLedgerModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectLedgerModelFromJson(json);

  @override
  final String projectId;
  @override
  final String projectName;
  @override
  @DecimalConverter()
  final Decimal opening;
  @override
  @DecimalConverter()
  final Decimal credits;
  @override
  @DecimalConverter()
  final Decimal debits;
  @override
  @DecimalConverter()
  final Decimal closing;
  @override
  final String signConvention;
  final List<ProjectLedgerEntryModel> _entries;
  @override
  List<ProjectLedgerEntryModel> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  @NullableDateOnlyConverter()
  final DateTime? from;
  @override
  @NullableDateOnlyConverter()
  final DateTime? to;

  /// Create a copy of ProjectLedgerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectLedgerModelCopyWith<_ProjectLedgerModel> get copyWith =>
      __$ProjectLedgerModelCopyWithImpl<_ProjectLedgerModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ProjectLedgerModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectLedgerModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ProjectLedgerModel(projectId: $projectId, projectName: $projectName, opening: $opening, credits: $credits, debits: $debits, closing: $closing, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$ProjectLedgerModelCopyWith<$Res>
    implements $ProjectLedgerModelCopyWith<$Res> {
  factory _$ProjectLedgerModelCopyWith(
    _ProjectLedgerModel value,
    $Res Function(_ProjectLedgerModel) _then,
  ) = __$ProjectLedgerModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String projectId,
    String projectName,
    @DecimalConverter() Decimal opening,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    @DecimalConverter() Decimal closing,
    String signConvention,
    List<ProjectLedgerEntryModel> entries,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
  });
}

/// @nodoc
class __$ProjectLedgerModelCopyWithImpl<$Res>
    implements _$ProjectLedgerModelCopyWith<$Res> {
  __$ProjectLedgerModelCopyWithImpl(this._self, this._then);

  final _ProjectLedgerModel _self;
  final $Res Function(_ProjectLedgerModel) _then;

  /// Create a copy of ProjectLedgerModel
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
      _ProjectLedgerModel(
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
                  as List<ProjectLedgerEntryModel>,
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
mixin _$ProjectLedgerEntryModel {
  String get id;
  @DateOnlyConverter()
  DateTime get entryDate;
  String get direction;
  String get kind;
  @DecimalConverter()
  Decimal get amount;
  String get description;
  String get sourceType;
  String get sourceId;
  bool get isReversed;
  @DecimalConverter()
  Decimal get runningBalance;
  String? get reversesEntryId;

  /// Create a copy of ProjectLedgerEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectLedgerEntryModelCopyWith<ProjectLedgerEntryModel> get copyWith =>
      _$ProjectLedgerEntryModelCopyWithImpl<ProjectLedgerEntryModel>(
        this as ProjectLedgerEntryModel,
        _$identity,
      );

  /// Serializes this ProjectLedgerEntryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectLedgerEntryModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ProjectLedgerEntryModel(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningBalance: $runningBalance, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class $ProjectLedgerEntryModelCopyWith<$Res> {
  factory $ProjectLedgerEntryModelCopyWith(
    ProjectLedgerEntryModel value,
    $Res Function(ProjectLedgerEntryModel) _then,
  ) = _$ProjectLedgerEntryModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime entryDate,
    String direction,
    String kind,
    @DecimalConverter() Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    @DecimalConverter() Decimal runningBalance,
    String? reversesEntryId,
  });
}

/// @nodoc
class _$ProjectLedgerEntryModelCopyWithImpl<$Res>
    implements $ProjectLedgerEntryModelCopyWith<$Res> {
  _$ProjectLedgerEntryModelCopyWithImpl(this._self, this._then);

  final ProjectLedgerEntryModel _self;
  final $Res Function(ProjectLedgerEntryModel) _then;

  /// Create a copy of ProjectLedgerEntryModel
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
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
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

/// Adds pattern-matching-related methods to [ProjectLedgerEntryModel].
extension ProjectLedgerEntryModelPatterns on ProjectLedgerEntryModel {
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
    TResult Function(_ProjectLedgerEntryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntryModel() when $default != null:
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
    TResult Function(_ProjectLedgerEntryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntryModel():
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
    TResult? Function(_ProjectLedgerEntryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntryModel() when $default != null:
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
      @DateOnlyConverter() DateTime entryDate,
      String direction,
      String kind,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      @DecimalConverter() Decimal runningBalance,
      String? reversesEntryId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntryModel() when $default != null:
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
      @DateOnlyConverter() DateTime entryDate,
      String direction,
      String kind,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      @DecimalConverter() Decimal runningBalance,
      String? reversesEntryId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntryModel():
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
      @DateOnlyConverter() DateTime entryDate,
      String direction,
      String kind,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      @DecimalConverter() Decimal runningBalance,
      String? reversesEntryId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectLedgerEntryModel() when $default != null:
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
@JsonSerializable()
class _ProjectLedgerEntryModel extends ProjectLedgerEntryModel {
  const _ProjectLedgerEntryModel({
    required this.id,
    @DateOnlyConverter() required this.entryDate,
    required this.direction,
    required this.kind,
    @DecimalConverter() required this.amount,
    required this.description,
    required this.sourceType,
    required this.sourceId,
    required this.isReversed,
    @DecimalConverter() required this.runningBalance,
    this.reversesEntryId,
  }) : super._();
  factory _ProjectLedgerEntryModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectLedgerEntryModelFromJson(json);

  @override
  final String id;
  @override
  @DateOnlyConverter()
  final DateTime entryDate;
  @override
  final String direction;
  @override
  final String kind;
  @override
  @DecimalConverter()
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
  @DecimalConverter()
  final Decimal runningBalance;
  @override
  final String? reversesEntryId;

  /// Create a copy of ProjectLedgerEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectLedgerEntryModelCopyWith<_ProjectLedgerEntryModel> get copyWith =>
      __$ProjectLedgerEntryModelCopyWithImpl<_ProjectLedgerEntryModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$ProjectLedgerEntryModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectLedgerEntryModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ProjectLedgerEntryModel(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningBalance: $runningBalance, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class _$ProjectLedgerEntryModelCopyWith<$Res>
    implements $ProjectLedgerEntryModelCopyWith<$Res> {
  factory _$ProjectLedgerEntryModelCopyWith(
    _ProjectLedgerEntryModel value,
    $Res Function(_ProjectLedgerEntryModel) _then,
  ) = __$ProjectLedgerEntryModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime entryDate,
    String direction,
    String kind,
    @DecimalConverter() Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    @DecimalConverter() Decimal runningBalance,
    String? reversesEntryId,
  });
}

/// @nodoc
class __$ProjectLedgerEntryModelCopyWithImpl<$Res>
    implements _$ProjectLedgerEntryModelCopyWith<$Res> {
  __$ProjectLedgerEntryModelCopyWithImpl(this._self, this._then);

  final _ProjectLedgerEntryModel _self;
  final $Res Function(_ProjectLedgerEntryModel) _then;

  /// Create a copy of ProjectLedgerEntryModel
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
      _ProjectLedgerEntryModel(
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
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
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
mixin _$LedgerKindTotalModel {
  String get kind;
  @DecimalConverter()
  Decimal get credits;
  @DecimalConverter()
  Decimal get debits;
  int get count;

  /// Create a copy of LedgerKindTotalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LedgerKindTotalModelCopyWith<LedgerKindTotalModel> get copyWith =>
      _$LedgerKindTotalModelCopyWithImpl<LedgerKindTotalModel>(
        this as LedgerKindTotalModel,
        _$identity,
      );

  /// Serializes this LedgerKindTotalModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LedgerKindTotalModel &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, kind, credits, debits, count);

  @override
  String toString() {
    return 'LedgerKindTotalModel(kind: $kind, credits: $credits, debits: $debits, count: $count)';
  }
}

/// @nodoc
abstract mixin class $LedgerKindTotalModelCopyWith<$Res> {
  factory $LedgerKindTotalModelCopyWith(
    LedgerKindTotalModel value,
    $Res Function(LedgerKindTotalModel) _then,
  ) = _$LedgerKindTotalModelCopyWithImpl;
  @useResult
  $Res call({
    String kind,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    int count,
  });
}

/// @nodoc
class _$LedgerKindTotalModelCopyWithImpl<$Res>
    implements $LedgerKindTotalModelCopyWith<$Res> {
  _$LedgerKindTotalModelCopyWithImpl(this._self, this._then);

  final LedgerKindTotalModel _self;
  final $Res Function(LedgerKindTotalModel) _then;

  /// Create a copy of LedgerKindTotalModel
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

/// Adds pattern-matching-related methods to [LedgerKindTotalModel].
extension LedgerKindTotalModelPatterns on LedgerKindTotalModel {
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
    TResult Function(_LedgerKindTotalModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotalModel() when $default != null:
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
    TResult Function(_LedgerKindTotalModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotalModel():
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
    TResult? Function(_LedgerKindTotalModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotalModel() when $default != null:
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
      String kind,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      int count,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotalModel() when $default != null:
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
    TResult Function(
      String kind,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      int count,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotalModel():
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
    TResult? Function(
      String kind,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      int count,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LedgerKindTotalModel() when $default != null:
        return $default(_that.kind, _that.credits, _that.debits, _that.count);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LedgerKindTotalModel extends LedgerKindTotalModel {
  const _LedgerKindTotalModel({
    required this.kind,
    @DecimalConverter() required this.credits,
    @DecimalConverter() required this.debits,
    required this.count,
  }) : super._();
  factory _LedgerKindTotalModel.fromJson(Map<String, dynamic> json) =>
      _$LedgerKindTotalModelFromJson(json);

  @override
  final String kind;
  @override
  @DecimalConverter()
  final Decimal credits;
  @override
  @DecimalConverter()
  final Decimal debits;
  @override
  final int count;

  /// Create a copy of LedgerKindTotalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LedgerKindTotalModelCopyWith<_LedgerKindTotalModel> get copyWith =>
      __$LedgerKindTotalModelCopyWithImpl<_LedgerKindTotalModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$LedgerKindTotalModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LedgerKindTotalModel &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, kind, credits, debits, count);

  @override
  String toString() {
    return 'LedgerKindTotalModel(kind: $kind, credits: $credits, debits: $debits, count: $count)';
  }
}

/// @nodoc
abstract mixin class _$LedgerKindTotalModelCopyWith<$Res>
    implements $LedgerKindTotalModelCopyWith<$Res> {
  factory _$LedgerKindTotalModelCopyWith(
    _LedgerKindTotalModel value,
    $Res Function(_LedgerKindTotalModel) _then,
  ) = __$LedgerKindTotalModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String kind,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    int count,
  });
}

/// @nodoc
class __$LedgerKindTotalModelCopyWithImpl<$Res>
    implements _$LedgerKindTotalModelCopyWith<$Res> {
  __$LedgerKindTotalModelCopyWithImpl(this._self, this._then);

  final _LedgerKindTotalModel _self;
  final $Res Function(_LedgerKindTotalModel) _then;

  /// Create a copy of LedgerKindTotalModel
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
      _LedgerKindTotalModel(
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
