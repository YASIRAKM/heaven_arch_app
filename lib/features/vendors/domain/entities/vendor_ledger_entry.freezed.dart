// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_ledger_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorLedgerEntry {
  String get id;

  /// Date-only.
  DateTime get entryDate;
  LedgerDirection get direction;
  VendorLedgerKind get kind;
  Decimal get amount;
  String get description;

  /// The posting source, such as `MaterialBill` or `VendorPayment`.
  String get sourceType;
  String get sourceId;
  bool get isReversed;
  Decimal get runningPayable;
  String? get projectId;
  String? get reversesEntryId;

  /// Create a copy of VendorLedgerEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorLedgerEntryCopyWith<VendorLedgerEntry> get copyWith =>
      _$VendorLedgerEntryCopyWithImpl<VendorLedgerEntry>(
        this as VendorLedgerEntry,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorLedgerEntry &&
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
            (identical(other.runningPayable, runningPayable) ||
                other.runningPayable == runningPayable) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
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
    runningPayable,
    projectId,
    reversesEntryId,
  );

  @override
  String toString() {
    return 'VendorLedgerEntry(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningPayable: $runningPayable, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class $VendorLedgerEntryCopyWith<$Res> {
  factory $VendorLedgerEntryCopyWith(
    VendorLedgerEntry value,
    $Res Function(VendorLedgerEntry) _then,
  ) = _$VendorLedgerEntryCopyWithImpl;
  @useResult
  $Res call({
    String id,
    DateTime entryDate,
    LedgerDirection direction,
    VendorLedgerKind kind,
    Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    Decimal runningPayable,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class _$VendorLedgerEntryCopyWithImpl<$Res>
    implements $VendorLedgerEntryCopyWith<$Res> {
  _$VendorLedgerEntryCopyWithImpl(this._self, this._then);

  final VendorLedgerEntry _self;
  final $Res Function(VendorLedgerEntry) _then;

  /// Create a copy of VendorLedgerEntry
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
    Object? runningPayable = null,
    Object? projectId = freezed,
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
                  as VendorLedgerKind,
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
        runningPayable: null == runningPayable
            ? _self.runningPayable
            : runningPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reversesEntryId: freezed == reversesEntryId
            ? _self.reversesEntryId
            : reversesEntryId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorLedgerEntry].
extension VendorLedgerEntryPatterns on VendorLedgerEntry {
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
    TResult Function(_VendorLedgerEntry value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntry() when $default != null:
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
    TResult Function(_VendorLedgerEntry value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntry():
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
    TResult? Function(_VendorLedgerEntry value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntry() when $default != null:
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
      VendorLedgerKind kind,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      Decimal runningPayable,
      String? projectId,
      String? reversesEntryId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntry() when $default != null:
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
          _that.runningPayable,
          _that.projectId,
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
      VendorLedgerKind kind,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      Decimal runningPayable,
      String? projectId,
      String? reversesEntryId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntry():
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
          _that.runningPayable,
          _that.projectId,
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
      VendorLedgerKind kind,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      Decimal runningPayable,
      String? projectId,
      String? reversesEntryId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntry() when $default != null:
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
          _that.runningPayable,
          _that.projectId,
          _that.reversesEntryId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VendorLedgerEntry extends VendorLedgerEntry {
  const _VendorLedgerEntry({
    required this.id,
    required this.entryDate,
    required this.direction,
    required this.kind,
    required this.amount,
    required this.description,
    required this.sourceType,
    required this.sourceId,
    required this.isReversed,
    required this.runningPayable,
    this.projectId,
    this.reversesEntryId,
  }) : super._();

  @override
  final String id;

  /// Date-only.
  @override
  final DateTime entryDate;
  @override
  final LedgerDirection direction;
  @override
  final VendorLedgerKind kind;
  @override
  final Decimal amount;
  @override
  final String description;

  /// The posting source, such as `MaterialBill` or `VendorPayment`.
  @override
  final String sourceType;
  @override
  final String sourceId;
  @override
  final bool isReversed;
  @override
  final Decimal runningPayable;
  @override
  final String? projectId;
  @override
  final String? reversesEntryId;

  /// Create a copy of VendorLedgerEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorLedgerEntryCopyWith<_VendorLedgerEntry> get copyWith =>
      __$VendorLedgerEntryCopyWithImpl<_VendorLedgerEntry>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorLedgerEntry &&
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
            (identical(other.runningPayable, runningPayable) ||
                other.runningPayable == runningPayable) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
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
    runningPayable,
    projectId,
    reversesEntryId,
  );

  @override
  String toString() {
    return 'VendorLedgerEntry(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningPayable: $runningPayable, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class _$VendorLedgerEntryCopyWith<$Res>
    implements $VendorLedgerEntryCopyWith<$Res> {
  factory _$VendorLedgerEntryCopyWith(
    _VendorLedgerEntry value,
    $Res Function(_VendorLedgerEntry) _then,
  ) = __$VendorLedgerEntryCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    DateTime entryDate,
    LedgerDirection direction,
    VendorLedgerKind kind,
    Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    Decimal runningPayable,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class __$VendorLedgerEntryCopyWithImpl<$Res>
    implements _$VendorLedgerEntryCopyWith<$Res> {
  __$VendorLedgerEntryCopyWithImpl(this._self, this._then);

  final _VendorLedgerEntry _self;
  final $Res Function(_VendorLedgerEntry) _then;

  /// Create a copy of VendorLedgerEntry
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
    Object? runningPayable = null,
    Object? projectId = freezed,
    Object? reversesEntryId = freezed,
  }) {
    return _then(
      _VendorLedgerEntry(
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
                  as VendorLedgerKind,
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
        runningPayable: null == runningPayable
            ? _self.runningPayable
            : runningPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reversesEntryId: freezed == reversesEntryId
            ? _self.reversesEntryId
            : reversesEntryId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
