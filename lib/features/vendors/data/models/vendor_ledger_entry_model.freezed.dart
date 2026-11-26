// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_ledger_entry_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorLedgerEntryModel {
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
  String? get projectId;
  String? get reversesEntryId;
  bool get isReversed;
  @DecimalConverter()
  Decimal get runningPayable;

  /// Create a copy of VendorLedgerEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorLedgerEntryModelCopyWith<VendorLedgerEntryModel> get copyWith =>
      _$VendorLedgerEntryModelCopyWithImpl<VendorLedgerEntryModel>(
        this as VendorLedgerEntryModel,
        _$identity,
      );

  /// Serializes this VendorLedgerEntryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorLedgerEntryModel &&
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
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reversesEntryId, reversesEntryId) ||
                other.reversesEntryId == reversesEntryId) &&
            (identical(other.isReversed, isReversed) ||
                other.isReversed == isReversed) &&
            (identical(other.runningPayable, runningPayable) ||
                other.runningPayable == runningPayable));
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
    projectId,
    reversesEntryId,
    isReversed,
    runningPayable,
  );

  @override
  String toString() {
    return 'VendorLedgerEntryModel(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, projectId: $projectId, reversesEntryId: $reversesEntryId, isReversed: $isReversed, runningPayable: $runningPayable)';
  }
}

/// @nodoc
abstract mixin class $VendorLedgerEntryModelCopyWith<$Res> {
  factory $VendorLedgerEntryModelCopyWith(
    VendorLedgerEntryModel value,
    $Res Function(VendorLedgerEntryModel) _then,
  ) = _$VendorLedgerEntryModelCopyWithImpl;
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
    String? projectId,
    String? reversesEntryId,
    bool isReversed,
    @DecimalConverter() Decimal runningPayable,
  });
}

/// @nodoc
class _$VendorLedgerEntryModelCopyWithImpl<$Res>
    implements $VendorLedgerEntryModelCopyWith<$Res> {
  _$VendorLedgerEntryModelCopyWithImpl(this._self, this._then);

  final VendorLedgerEntryModel _self;
  final $Res Function(VendorLedgerEntryModel) _then;

  /// Create a copy of VendorLedgerEntryModel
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
    Object? projectId = freezed,
    Object? reversesEntryId = freezed,
    Object? isReversed = null,
    Object? runningPayable = null,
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
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reversesEntryId: freezed == reversesEntryId
            ? _self.reversesEntryId
            : reversesEntryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        isReversed: null == isReversed
            ? _self.isReversed
            : isReversed // ignore: cast_nullable_to_non_nullable
                  as bool,
        runningPayable: null == runningPayable
            ? _self.runningPayable
            : runningPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorLedgerEntryModel].
extension VendorLedgerEntryModelPatterns on VendorLedgerEntryModel {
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
    TResult Function(_VendorLedgerEntryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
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
    TResult Function(_VendorLedgerEntryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel():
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
    TResult? Function(_VendorLedgerEntryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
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
      String? projectId,
      String? reversesEntryId,
      bool isReversed,
      @DecimalConverter() Decimal runningPayable,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
        return $default(
          _that.id,
          _that.entryDate,
          _that.direction,
          _that.kind,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.projectId,
          _that.reversesEntryId,
          _that.isReversed,
          _that.runningPayable,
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
      String? projectId,
      String? reversesEntryId,
      bool isReversed,
      @DecimalConverter() Decimal runningPayable,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel():
        return $default(
          _that.id,
          _that.entryDate,
          _that.direction,
          _that.kind,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.projectId,
          _that.reversesEntryId,
          _that.isReversed,
          _that.runningPayable,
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
      String? projectId,
      String? reversesEntryId,
      bool isReversed,
      @DecimalConverter() Decimal runningPayable,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
        return $default(
          _that.id,
          _that.entryDate,
          _that.direction,
          _that.kind,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.projectId,
          _that.reversesEntryId,
          _that.isReversed,
          _that.runningPayable,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorLedgerEntryModel extends VendorLedgerEntryModel {
  const _VendorLedgerEntryModel({
    required this.id,
    @DateOnlyConverter() required this.entryDate,
    required this.direction,
    required this.kind,
    @DecimalConverter() required this.amount,
    required this.description,
    required this.sourceType,
    required this.sourceId,
    required this.projectId,
    required this.reversesEntryId,
    required this.isReversed,
    @DecimalConverter() required this.runningPayable,
  }) : super._();
  factory _VendorLedgerEntryModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerEntryModelFromJson(json);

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
  final String? projectId;
  @override
  final String? reversesEntryId;
  @override
  final bool isReversed;
  @override
  @DecimalConverter()
  final Decimal runningPayable;

  /// Create a copy of VendorLedgerEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorLedgerEntryModelCopyWith<_VendorLedgerEntryModel> get copyWith =>
      __$VendorLedgerEntryModelCopyWithImpl<_VendorLedgerEntryModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$VendorLedgerEntryModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorLedgerEntryModel &&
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
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reversesEntryId, reversesEntryId) ||
                other.reversesEntryId == reversesEntryId) &&
            (identical(other.isReversed, isReversed) ||
                other.isReversed == isReversed) &&
            (identical(other.runningPayable, runningPayable) ||
                other.runningPayable == runningPayable));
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
    projectId,
    reversesEntryId,
    isReversed,
    runningPayable,
  );

  @override
  String toString() {
    return 'VendorLedgerEntryModel(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, projectId: $projectId, reversesEntryId: $reversesEntryId, isReversed: $isReversed, runningPayable: $runningPayable)';
  }
}

/// @nodoc
abstract mixin class _$VendorLedgerEntryModelCopyWith<$Res>
    implements $VendorLedgerEntryModelCopyWith<$Res> {
  factory _$VendorLedgerEntryModelCopyWith(
    _VendorLedgerEntryModel value,
    $Res Function(_VendorLedgerEntryModel) _then,
  ) = __$VendorLedgerEntryModelCopyWithImpl;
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
    String? projectId,
    String? reversesEntryId,
    bool isReversed,
    @DecimalConverter() Decimal runningPayable,
  });
}

/// @nodoc
class __$VendorLedgerEntryModelCopyWithImpl<$Res>
    implements _$VendorLedgerEntryModelCopyWith<$Res> {
  __$VendorLedgerEntryModelCopyWithImpl(this._self, this._then);

  final _VendorLedgerEntryModel _self;
  final $Res Function(_VendorLedgerEntryModel) _then;

  /// Create a copy of VendorLedgerEntryModel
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
    Object? projectId = freezed,
    Object? reversesEntryId = freezed,
    Object? isReversed = null,
    Object? runningPayable = null,
  }) {
    return _then(
      _VendorLedgerEntryModel(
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
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reversesEntryId: freezed == reversesEntryId
            ? _self.reversesEntryId
            : reversesEntryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        isReversed: null == isReversed
            ? _self.isReversed
            : isReversed // ignore: cast_nullable_to_non_nullable
                  as bool,
        runningPayable: null == runningPayable
            ? _self.runningPayable
            : runningPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
