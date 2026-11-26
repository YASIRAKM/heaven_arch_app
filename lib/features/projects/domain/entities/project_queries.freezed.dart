// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_queries.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectListQuery {
  int get page;
  int get pageSize;
  String? get search;
  ProjectStatus? get status;
  String? get clientId;
  String? get place;
  bool get includeArchived;

  /// Create a copy of ProjectListQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectListQueryCopyWith<ProjectListQuery> get copyWith =>
      _$ProjectListQueryCopyWithImpl<ProjectListQuery>(
        this as ProjectListQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectListQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.includeArchived, includeArchived) ||
                other.includeArchived == includeArchived));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pageSize,
    search,
    status,
    clientId,
    place,
    includeArchived,
  );

  @override
  String toString() {
    return 'ProjectListQuery(page: $page, pageSize: $pageSize, search: $search, status: $status, clientId: $clientId, place: $place, includeArchived: $includeArchived)';
  }
}

/// @nodoc
abstract mixin class $ProjectListQueryCopyWith<$Res> {
  factory $ProjectListQueryCopyWith(
    ProjectListQuery value,
    $Res Function(ProjectListQuery) _then,
  ) = _$ProjectListQueryCopyWithImpl;
  @useResult
  $Res call({
    int page,
    int pageSize,
    String? search,
    ProjectStatus? status,
    String? clientId,
    String? place,
    bool includeArchived,
  });
}

/// @nodoc
class _$ProjectListQueryCopyWithImpl<$Res>
    implements $ProjectListQueryCopyWith<$Res> {
  _$ProjectListQueryCopyWithImpl(this._self, this._then);

  final ProjectListQuery _self;
  final $Res Function(ProjectListQuery) _then;

  /// Create a copy of ProjectListQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? search = freezed,
    Object? status = freezed,
    Object? clientId = freezed,
    Object? place = freezed,
    Object? includeArchived = null,
  }) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _self.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        search: freezed == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectStatus?,
        clientId: freezed == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        includeArchived: null == includeArchived
            ? _self.includeArchived
            : includeArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectListQuery].
extension ProjectListQueryPatterns on ProjectListQuery {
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
    TResult Function(_ProjectListQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectListQuery() when $default != null:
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
    TResult Function(_ProjectListQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectListQuery():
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
    TResult? Function(_ProjectListQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectListQuery() when $default != null:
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
      int page,
      int pageSize,
      String? search,
      ProjectStatus? status,
      String? clientId,
      String? place,
      bool includeArchived,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectListQuery() when $default != null:
        return $default(
          _that.page,
          _that.pageSize,
          _that.search,
          _that.status,
          _that.clientId,
          _that.place,
          _that.includeArchived,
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
      int page,
      int pageSize,
      String? search,
      ProjectStatus? status,
      String? clientId,
      String? place,
      bool includeArchived,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectListQuery():
        return $default(
          _that.page,
          _that.pageSize,
          _that.search,
          _that.status,
          _that.clientId,
          _that.place,
          _that.includeArchived,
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
      int page,
      int pageSize,
      String? search,
      ProjectStatus? status,
      String? clientId,
      String? place,
      bool includeArchived,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectListQuery() when $default != null:
        return $default(
          _that.page,
          _that.pageSize,
          _that.search,
          _that.status,
          _that.clientId,
          _that.place,
          _that.includeArchived,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectListQuery implements ProjectListQuery {
  const _ProjectListQuery({
    this.page = 1,
    this.pageSize = PageRequest.defaultPageSize,
    this.search,
    this.status,
    this.clientId,
    this.place,
    this.includeArchived = false,
  });

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  final String? search;
  @override
  final ProjectStatus? status;
  @override
  final String? clientId;
  @override
  final String? place;
  @override
  @JsonKey()
  final bool includeArchived;

  /// Create a copy of ProjectListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectListQueryCopyWith<_ProjectListQuery> get copyWith =>
      __$ProjectListQueryCopyWithImpl<_ProjectListQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectListQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.includeArchived, includeArchived) ||
                other.includeArchived == includeArchived));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pageSize,
    search,
    status,
    clientId,
    place,
    includeArchived,
  );

  @override
  String toString() {
    return 'ProjectListQuery(page: $page, pageSize: $pageSize, search: $search, status: $status, clientId: $clientId, place: $place, includeArchived: $includeArchived)';
  }
}

/// @nodoc
abstract mixin class _$ProjectListQueryCopyWith<$Res>
    implements $ProjectListQueryCopyWith<$Res> {
  factory _$ProjectListQueryCopyWith(
    _ProjectListQuery value,
    $Res Function(_ProjectListQuery) _then,
  ) = __$ProjectListQueryCopyWithImpl;
  @override
  @useResult
  $Res call({
    int page,
    int pageSize,
    String? search,
    ProjectStatus? status,
    String? clientId,
    String? place,
    bool includeArchived,
  });
}

/// @nodoc
class __$ProjectListQueryCopyWithImpl<$Res>
    implements _$ProjectListQueryCopyWith<$Res> {
  __$ProjectListQueryCopyWithImpl(this._self, this._then);

  final _ProjectListQuery _self;
  final $Res Function(_ProjectListQuery) _then;

  /// Create a copy of ProjectListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? search = freezed,
    Object? status = freezed,
    Object? clientId = freezed,
    Object? place = freezed,
    Object? includeArchived = null,
  }) {
    return _then(
      _ProjectListQuery(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _self.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        search: freezed == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectStatus?,
        clientId: freezed == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        includeArchived: null == includeArchived
            ? _self.includeArchived
            : includeArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
mixin _$ProjectDraft {
  String get name;
  ProjectCategory get category;
  ProjectStatus get status;
  Decimal get groundFloorSqft;
  Decimal get firstFloorSqft;
  Decimal? get totalSqftOverride;
  String? get siteAddress;
  String? get place;
  String? get designerName;
  String? get contractorName;
  DateTime? get startDate;
  DateTime? get endDate;
  String? get notes;

  /// Create a copy of ProjectDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectDraftCopyWith<ProjectDraft> get copyWith =>
      _$ProjectDraftCopyWithImpl<ProjectDraft>(
        this as ProjectDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.groundFloorSqft, groundFloorSqft) ||
                other.groundFloorSqft == groundFloorSqft) &&
            (identical(other.firstFloorSqft, firstFloorSqft) ||
                other.firstFloorSqft == firstFloorSqft) &&
            (identical(other.totalSqftOverride, totalSqftOverride) ||
                other.totalSqftOverride == totalSqftOverride) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.designerName, designerName) ||
                other.designerName == designerName) &&
            (identical(other.contractorName, contractorName) ||
                other.contractorName == contractorName) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    category,
    status,
    groundFloorSqft,
    firstFloorSqft,
    totalSqftOverride,
    siteAddress,
    place,
    designerName,
    contractorName,
    startDate,
    endDate,
    notes,
  );

  @override
  String toString() {
    return 'ProjectDraft(name: $name, category: $category, status: $status, groundFloorSqft: $groundFloorSqft, firstFloorSqft: $firstFloorSqft, totalSqftOverride: $totalSqftOverride, siteAddress: $siteAddress, place: $place, designerName: $designerName, contractorName: $contractorName, startDate: $startDate, endDate: $endDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $ProjectDraftCopyWith<$Res> {
  factory $ProjectDraftCopyWith(
    ProjectDraft value,
    $Res Function(ProjectDraft) _then,
  ) = _$ProjectDraftCopyWithImpl;
  @useResult
  $Res call({
    String name,
    ProjectCategory category,
    ProjectStatus status,
    Decimal groundFloorSqft,
    Decimal firstFloorSqft,
    Decimal? totalSqftOverride,
    String? siteAddress,
    String? place,
    String? designerName,
    String? contractorName,
    DateTime? startDate,
    DateTime? endDate,
    String? notes,
  });
}

/// @nodoc
class _$ProjectDraftCopyWithImpl<$Res> implements $ProjectDraftCopyWith<$Res> {
  _$ProjectDraftCopyWithImpl(this._self, this._then);

  final ProjectDraft _self;
  final $Res Function(ProjectDraft) _then;

  /// Create a copy of ProjectDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? category = null,
    Object? status = null,
    Object? groundFloorSqft = null,
    Object? firstFloorSqft = null,
    Object? totalSqftOverride = freezed,
    Object? siteAddress = freezed,
    Object? place = freezed,
    Object? designerName = freezed,
    Object? contractorName = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ProjectCategory,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectStatus,
        groundFloorSqft: null == groundFloorSqft
            ? _self.groundFloorSqft
            : groundFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        firstFloorSqft: null == firstFloorSqft
            ? _self.firstFloorSqft
            : firstFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalSqftOverride: freezed == totalSqftOverride
            ? _self.totalSqftOverride
            : totalSqftOverride // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        siteAddress: freezed == siteAddress
            ? _self.siteAddress
            : siteAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        designerName: freezed == designerName
            ? _self.designerName
            : designerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        contractorName: freezed == contractorName
            ? _self.contractorName
            : contractorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _self.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _self.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectDraft].
extension ProjectDraftPatterns on ProjectDraft {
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
    TResult Function(_ProjectDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectDraft() when $default != null:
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
    TResult Function(_ProjectDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDraft():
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
    TResult? Function(_ProjectDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDraft() when $default != null:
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
      ProjectCategory category,
      ProjectStatus status,
      Decimal groundFloorSqft,
      Decimal firstFloorSqft,
      Decimal? totalSqftOverride,
      String? siteAddress,
      String? place,
      String? designerName,
      String? contractorName,
      DateTime? startDate,
      DateTime? endDate,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectDraft() when $default != null:
        return $default(
          _that.name,
          _that.category,
          _that.status,
          _that.groundFloorSqft,
          _that.firstFloorSqft,
          _that.totalSqftOverride,
          _that.siteAddress,
          _that.place,
          _that.designerName,
          _that.contractorName,
          _that.startDate,
          _that.endDate,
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
      ProjectCategory category,
      ProjectStatus status,
      Decimal groundFloorSqft,
      Decimal firstFloorSqft,
      Decimal? totalSqftOverride,
      String? siteAddress,
      String? place,
      String? designerName,
      String? contractorName,
      DateTime? startDate,
      DateTime? endDate,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDraft():
        return $default(
          _that.name,
          _that.category,
          _that.status,
          _that.groundFloorSqft,
          _that.firstFloorSqft,
          _that.totalSqftOverride,
          _that.siteAddress,
          _that.place,
          _that.designerName,
          _that.contractorName,
          _that.startDate,
          _that.endDate,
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
      ProjectCategory category,
      ProjectStatus status,
      Decimal groundFloorSqft,
      Decimal firstFloorSqft,
      Decimal? totalSqftOverride,
      String? siteAddress,
      String? place,
      String? designerName,
      String? contractorName,
      DateTime? startDate,
      DateTime? endDate,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDraft() when $default != null:
        return $default(
          _that.name,
          _that.category,
          _that.status,
          _that.groundFloorSqft,
          _that.firstFloorSqft,
          _that.totalSqftOverride,
          _that.siteAddress,
          _that.place,
          _that.designerName,
          _that.contractorName,
          _that.startDate,
          _that.endDate,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectDraft implements ProjectDraft {
  const _ProjectDraft({
    required this.name,
    required this.category,
    required this.status,
    required this.groundFloorSqft,
    required this.firstFloorSqft,
    this.totalSqftOverride,
    this.siteAddress,
    this.place,
    this.designerName,
    this.contractorName,
    this.startDate,
    this.endDate,
    this.notes,
  });

  @override
  final String name;
  @override
  final ProjectCategory category;
  @override
  final ProjectStatus status;
  @override
  final Decimal groundFloorSqft;
  @override
  final Decimal firstFloorSqft;
  @override
  final Decimal? totalSqftOverride;
  @override
  final String? siteAddress;
  @override
  final String? place;
  @override
  final String? designerName;
  @override
  final String? contractorName;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  final String? notes;

  /// Create a copy of ProjectDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectDraftCopyWith<_ProjectDraft> get copyWith =>
      __$ProjectDraftCopyWithImpl<_ProjectDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.groundFloorSqft, groundFloorSqft) ||
                other.groundFloorSqft == groundFloorSqft) &&
            (identical(other.firstFloorSqft, firstFloorSqft) ||
                other.firstFloorSqft == firstFloorSqft) &&
            (identical(other.totalSqftOverride, totalSqftOverride) ||
                other.totalSqftOverride == totalSqftOverride) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.designerName, designerName) ||
                other.designerName == designerName) &&
            (identical(other.contractorName, contractorName) ||
                other.contractorName == contractorName) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    category,
    status,
    groundFloorSqft,
    firstFloorSqft,
    totalSqftOverride,
    siteAddress,
    place,
    designerName,
    contractorName,
    startDate,
    endDate,
    notes,
  );

  @override
  String toString() {
    return 'ProjectDraft(name: $name, category: $category, status: $status, groundFloorSqft: $groundFloorSqft, firstFloorSqft: $firstFloorSqft, totalSqftOverride: $totalSqftOverride, siteAddress: $siteAddress, place: $place, designerName: $designerName, contractorName: $contractorName, startDate: $startDate, endDate: $endDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$ProjectDraftCopyWith<$Res>
    implements $ProjectDraftCopyWith<$Res> {
  factory _$ProjectDraftCopyWith(
    _ProjectDraft value,
    $Res Function(_ProjectDraft) _then,
  ) = __$ProjectDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String name,
    ProjectCategory category,
    ProjectStatus status,
    Decimal groundFloorSqft,
    Decimal firstFloorSqft,
    Decimal? totalSqftOverride,
    String? siteAddress,
    String? place,
    String? designerName,
    String? contractorName,
    DateTime? startDate,
    DateTime? endDate,
    String? notes,
  });
}

/// @nodoc
class __$ProjectDraftCopyWithImpl<$Res>
    implements _$ProjectDraftCopyWith<$Res> {
  __$ProjectDraftCopyWithImpl(this._self, this._then);

  final _ProjectDraft _self;
  final $Res Function(_ProjectDraft) _then;

  /// Create a copy of ProjectDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? category = null,
    Object? status = null,
    Object? groundFloorSqft = null,
    Object? firstFloorSqft = null,
    Object? totalSqftOverride = freezed,
    Object? siteAddress = freezed,
    Object? place = freezed,
    Object? designerName = freezed,
    Object? contractorName = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _ProjectDraft(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ProjectCategory,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectStatus,
        groundFloorSqft: null == groundFloorSqft
            ? _self.groundFloorSqft
            : groundFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        firstFloorSqft: null == firstFloorSqft
            ? _self.firstFloorSqft
            : firstFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalSqftOverride: freezed == totalSqftOverride
            ? _self.totalSqftOverride
            : totalSqftOverride // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        siteAddress: freezed == siteAddress
            ? _self.siteAddress
            : siteAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        designerName: freezed == designerName
            ? _self.designerName
            : designerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        contractorName: freezed == contractorName
            ? _self.contractorName
            : contractorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _self.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _self.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
