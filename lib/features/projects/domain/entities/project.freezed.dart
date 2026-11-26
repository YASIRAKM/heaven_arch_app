// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Project {
  String get id;
  String get clientId;
  String get clientName;
  String get name;
  ProjectCategory get category;
  Decimal get groundFloorSqft;
  Decimal get firstFloorSqft;
  Decimal get totalSqft;
  bool get totalSqftOverridden;
  ProjectStatus get status;
  bool get isArchived;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;
  String? get siteAddress;
  String? get place;
  String? get designerName;
  String? get contractorName;
  DateTime? get startDate;
  DateTime? get endDate;
  String? get notes;
  DateTime? get closedAtUtc;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectCopyWith<Project> get copyWith =>
      _$ProjectCopyWithImpl<Project>(this as Project, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Project &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.groundFloorSqft, groundFloorSqft) ||
                other.groundFloorSqft == groundFloorSqft) &&
            (identical(other.firstFloorSqft, firstFloorSqft) ||
                other.firstFloorSqft == firstFloorSqft) &&
            (identical(other.totalSqft, totalSqft) ||
                other.totalSqft == totalSqft) &&
            (identical(other.totalSqftOverridden, totalSqftOverridden) ||
                other.totalSqftOverridden == totalSqftOverridden) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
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
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.closedAtUtc, closedAtUtc) ||
                other.closedAtUtc == closedAtUtc));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    clientId,
    clientName,
    name,
    category,
    groundFloorSqft,
    firstFloorSqft,
    totalSqft,
    totalSqftOverridden,
    status,
    isArchived,
    createdAtUtc,
    updatedAtUtc,
    siteAddress,
    place,
    designerName,
    contractorName,
    startDate,
    endDate,
    notes,
    closedAtUtc,
  ]);

  @override
  String toString() {
    return 'Project(id: $id, clientId: $clientId, clientName: $clientName, name: $name, category: $category, groundFloorSqft: $groundFloorSqft, firstFloorSqft: $firstFloorSqft, totalSqft: $totalSqft, totalSqftOverridden: $totalSqftOverridden, status: $status, isArchived: $isArchived, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, siteAddress: $siteAddress, place: $place, designerName: $designerName, contractorName: $contractorName, startDate: $startDate, endDate: $endDate, notes: $notes, closedAtUtc: $closedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ProjectCopyWith<$Res> {
  factory $ProjectCopyWith(Project value, $Res Function(Project) _then) =
      _$ProjectCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String clientId,
    String clientName,
    String name,
    ProjectCategory category,
    Decimal groundFloorSqft,
    Decimal firstFloorSqft,
    Decimal totalSqft,
    bool totalSqftOverridden,
    ProjectStatus status,
    bool isArchived,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? siteAddress,
    String? place,
    String? designerName,
    String? contractorName,
    DateTime? startDate,
    DateTime? endDate,
    String? notes,
    DateTime? closedAtUtc,
  });
}

/// @nodoc
class _$ProjectCopyWithImpl<$Res> implements $ProjectCopyWith<$Res> {
  _$ProjectCopyWithImpl(this._self, this._then);

  final Project _self;
  final $Res Function(Project) _then;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? name = null,
    Object? category = null,
    Object? groundFloorSqft = null,
    Object? firstFloorSqft = null,
    Object? totalSqft = null,
    Object? totalSqftOverridden = null,
    Object? status = null,
    Object? isArchived = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? siteAddress = freezed,
    Object? place = freezed,
    Object? designerName = freezed,
    Object? contractorName = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? notes = freezed,
    Object? closedAtUtc = freezed,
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
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ProjectCategory,
        groundFloorSqft: null == groundFloorSqft
            ? _self.groundFloorSqft
            : groundFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        firstFloorSqft: null == firstFloorSqft
            ? _self.firstFloorSqft
            : firstFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalSqft: null == totalSqft
            ? _self.totalSqft
            : totalSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalSqftOverridden: null == totalSqftOverridden
            ? _self.totalSqftOverridden
            : totalSqftOverridden // ignore: cast_nullable_to_non_nullable
                  as bool,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectStatus,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
        closedAtUtc: freezed == closedAtUtc
            ? _self.closedAtUtc
            : closedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Project].
extension ProjectPatterns on Project {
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
    TResult Function(_Project value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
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
    TResult Function(_Project value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project():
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
    TResult? Function(_Project value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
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
      ProjectCategory category,
      Decimal groundFloorSqft,
      Decimal firstFloorSqft,
      Decimal totalSqft,
      bool totalSqftOverridden,
      ProjectStatus status,
      bool isArchived,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? siteAddress,
      String? place,
      String? designerName,
      String? contractorName,
      DateTime? startDate,
      DateTime? endDate,
      String? notes,
      DateTime? closedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
        return $default(
          _that.id,
          _that.clientId,
          _that.clientName,
          _that.name,
          _that.category,
          _that.groundFloorSqft,
          _that.firstFloorSqft,
          _that.totalSqft,
          _that.totalSqftOverridden,
          _that.status,
          _that.isArchived,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.siteAddress,
          _that.place,
          _that.designerName,
          _that.contractorName,
          _that.startDate,
          _that.endDate,
          _that.notes,
          _that.closedAtUtc,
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
      ProjectCategory category,
      Decimal groundFloorSqft,
      Decimal firstFloorSqft,
      Decimal totalSqft,
      bool totalSqftOverridden,
      ProjectStatus status,
      bool isArchived,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? siteAddress,
      String? place,
      String? designerName,
      String? contractorName,
      DateTime? startDate,
      DateTime? endDate,
      String? notes,
      DateTime? closedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project():
        return $default(
          _that.id,
          _that.clientId,
          _that.clientName,
          _that.name,
          _that.category,
          _that.groundFloorSqft,
          _that.firstFloorSqft,
          _that.totalSqft,
          _that.totalSqftOverridden,
          _that.status,
          _that.isArchived,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.siteAddress,
          _that.place,
          _that.designerName,
          _that.contractorName,
          _that.startDate,
          _that.endDate,
          _that.notes,
          _that.closedAtUtc,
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
      ProjectCategory category,
      Decimal groundFloorSqft,
      Decimal firstFloorSqft,
      Decimal totalSqft,
      bool totalSqftOverridden,
      ProjectStatus status,
      bool isArchived,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? siteAddress,
      String? place,
      String? designerName,
      String? contractorName,
      DateTime? startDate,
      DateTime? endDate,
      String? notes,
      DateTime? closedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
        return $default(
          _that.id,
          _that.clientId,
          _that.clientName,
          _that.name,
          _that.category,
          _that.groundFloorSqft,
          _that.firstFloorSqft,
          _that.totalSqft,
          _that.totalSqftOverridden,
          _that.status,
          _that.isArchived,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.siteAddress,
          _that.place,
          _that.designerName,
          _that.contractorName,
          _that.startDate,
          _that.endDate,
          _that.notes,
          _that.closedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Project extends Project {
  const _Project({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.name,
    required this.category,
    required this.groundFloorSqft,
    required this.firstFloorSqft,
    required this.totalSqft,
    required this.totalSqftOverridden,
    required this.status,
    required this.isArchived,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.siteAddress,
    this.place,
    this.designerName,
    this.contractorName,
    this.startDate,
    this.endDate,
    this.notes,
    this.closedAtUtc,
  }) : super._();

  @override
  final String id;
  @override
  final String clientId;
  @override
  final String clientName;
  @override
  final String name;
  @override
  final ProjectCategory category;
  @override
  final Decimal groundFloorSqft;
  @override
  final Decimal firstFloorSqft;
  @override
  final Decimal totalSqft;
  @override
  final bool totalSqftOverridden;
  @override
  final ProjectStatus status;
  @override
  final bool isArchived;
  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;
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
  @override
  final DateTime? closedAtUtc;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectCopyWith<_Project> get copyWith =>
      __$ProjectCopyWithImpl<_Project>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Project &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.groundFloorSqft, groundFloorSqft) ||
                other.groundFloorSqft == groundFloorSqft) &&
            (identical(other.firstFloorSqft, firstFloorSqft) ||
                other.firstFloorSqft == firstFloorSqft) &&
            (identical(other.totalSqft, totalSqft) ||
                other.totalSqft == totalSqft) &&
            (identical(other.totalSqftOverridden, totalSqftOverridden) ||
                other.totalSqftOverridden == totalSqftOverridden) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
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
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.closedAtUtc, closedAtUtc) ||
                other.closedAtUtc == closedAtUtc));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    clientId,
    clientName,
    name,
    category,
    groundFloorSqft,
    firstFloorSqft,
    totalSqft,
    totalSqftOverridden,
    status,
    isArchived,
    createdAtUtc,
    updatedAtUtc,
    siteAddress,
    place,
    designerName,
    contractorName,
    startDate,
    endDate,
    notes,
    closedAtUtc,
  ]);

  @override
  String toString() {
    return 'Project(id: $id, clientId: $clientId, clientName: $clientName, name: $name, category: $category, groundFloorSqft: $groundFloorSqft, firstFloorSqft: $firstFloorSqft, totalSqft: $totalSqft, totalSqftOverridden: $totalSqftOverridden, status: $status, isArchived: $isArchived, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, siteAddress: $siteAddress, place: $place, designerName: $designerName, contractorName: $contractorName, startDate: $startDate, endDate: $endDate, notes: $notes, closedAtUtc: $closedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ProjectCopyWith<$Res> implements $ProjectCopyWith<$Res> {
  factory _$ProjectCopyWith(_Project value, $Res Function(_Project) _then) =
      __$ProjectCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String clientId,
    String clientName,
    String name,
    ProjectCategory category,
    Decimal groundFloorSqft,
    Decimal firstFloorSqft,
    Decimal totalSqft,
    bool totalSqftOverridden,
    ProjectStatus status,
    bool isArchived,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? siteAddress,
    String? place,
    String? designerName,
    String? contractorName,
    DateTime? startDate,
    DateTime? endDate,
    String? notes,
    DateTime? closedAtUtc,
  });
}

/// @nodoc
class __$ProjectCopyWithImpl<$Res> implements _$ProjectCopyWith<$Res> {
  __$ProjectCopyWithImpl(this._self, this._then);

  final _Project _self;
  final $Res Function(_Project) _then;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? name = null,
    Object? category = null,
    Object? groundFloorSqft = null,
    Object? firstFloorSqft = null,
    Object? totalSqft = null,
    Object? totalSqftOverridden = null,
    Object? status = null,
    Object? isArchived = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? siteAddress = freezed,
    Object? place = freezed,
    Object? designerName = freezed,
    Object? contractorName = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? notes = freezed,
    Object? closedAtUtc = freezed,
  }) {
    return _then(
      _Project(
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
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ProjectCategory,
        groundFloorSqft: null == groundFloorSqft
            ? _self.groundFloorSqft
            : groundFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        firstFloorSqft: null == firstFloorSqft
            ? _self.firstFloorSqft
            : firstFloorSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalSqft: null == totalSqft
            ? _self.totalSqft
            : totalSqft // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalSqftOverridden: null == totalSqftOverridden
            ? _self.totalSqftOverridden
            : totalSqftOverridden // ignore: cast_nullable_to_non_nullable
                  as bool,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProjectStatus,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
        closedAtUtc: freezed == closedAtUtc
            ? _self.closedAtUtc
            : closedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}
