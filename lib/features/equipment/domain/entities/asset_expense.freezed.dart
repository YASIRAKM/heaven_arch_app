// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asset_expense.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssetExpense {
  String get id;
  AssetExpenseKind get kind;
  String get name;
  String get category;

  /// Date only, `DateTime.utc(y, m, d)`.
  DateTime get entryDate;

  /// Quantity, scale 3.
  Decimal get quantity;
  Decimal get amount;
  ExpenseStatus get status;
  ExpenseSourceMode get sourceMode;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;
  String? get vendorId;
  String? get vendorName;
  String? get condition;
  String? get attachmentId;
  String? get projectId;
  String? get vehicleId;

  /// Null when the amount is owed to a vendor instead of paid from an
  /// account (`AssetExpenseService.ApplyAndPostAsync`).
  String? get cashAccountId;
  ExpensePaymentMode? get mode;
  String? get notes;
  DateTime? get voidedAtUtc;
  String? get voidReason;

  /// Create a copy of AssetExpense
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetExpenseCopyWith<AssetExpense> get copyWith =>
      _$AssetExpenseCopyWithImpl<AssetExpense>(
        this as AssetExpense,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssetExpense &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.sourceMode, sourceMode) ||
                other.sourceMode == sourceMode) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.voidedAtUtc, voidedAtUtc) ||
                other.voidedAtUtc == voidedAtUtc) &&
            (identical(other.voidReason, voidReason) ||
                other.voidReason == voidReason));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    kind,
    name,
    category,
    entryDate,
    quantity,
    amount,
    status,
    sourceMode,
    createdAtUtc,
    updatedAtUtc,
    vendorId,
    vendorName,
    condition,
    attachmentId,
    projectId,
    vehicleId,
    cashAccountId,
    mode,
    notes,
    voidedAtUtc,
    voidReason,
  ]);

  @override
  String toString() {
    return 'AssetExpense(id: $id, kind: $kind, name: $name, category: $category, entryDate: $entryDate, quantity: $quantity, amount: $amount, status: $status, sourceMode: $sourceMode, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, vendorId: $vendorId, vendorName: $vendorName, condition: $condition, attachmentId: $attachmentId, projectId: $projectId, vehicleId: $vehicleId, cashAccountId: $cashAccountId, mode: $mode, notes: $notes, voidedAtUtc: $voidedAtUtc, voidReason: $voidReason)';
  }
}

/// @nodoc
abstract mixin class $AssetExpenseCopyWith<$Res> {
  factory $AssetExpenseCopyWith(
    AssetExpense value,
    $Res Function(AssetExpense) _then,
  ) = _$AssetExpenseCopyWithImpl;
  @useResult
  $Res call({
    String id,
    AssetExpenseKind kind,
    String name,
    String category,
    DateTime entryDate,
    Decimal quantity,
    Decimal amount,
    ExpenseStatus status,
    ExpenseSourceMode sourceMode,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? vendorId,
    String? vendorName,
    String? condition,
    String? attachmentId,
    String? projectId,
    String? vehicleId,
    String? cashAccountId,
    ExpensePaymentMode? mode,
    String? notes,
    DateTime? voidedAtUtc,
    String? voidReason,
  });
}

/// @nodoc
class _$AssetExpenseCopyWithImpl<$Res> implements $AssetExpenseCopyWith<$Res> {
  _$AssetExpenseCopyWithImpl(this._self, this._then);

  final AssetExpense _self;
  final $Res Function(AssetExpense) _then;

  /// Create a copy of AssetExpense
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? name = null,
    Object? category = null,
    Object? entryDate = null,
    Object? quantity = null,
    Object? amount = null,
    Object? status = null,
    Object? sourceMode = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? vendorId = freezed,
    Object? vendorName = freezed,
    Object? condition = freezed,
    Object? attachmentId = freezed,
    Object? projectId = freezed,
    Object? vehicleId = freezed,
    Object? cashAccountId = freezed,
    Object? mode = freezed,
    Object? notes = freezed,
    Object? voidedAtUtc = freezed,
    Object? voidReason = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseKind,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        entryDate: null == entryDate
            ? _self.entryDate
            : entryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        quantity: null == quantity
            ? _self.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ExpenseStatus,
        sourceMode: null == sourceMode
            ? _self.sourceMode
            : sourceMode // ignore: cast_nullable_to_non_nullable
                  as ExpenseSourceMode,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorName: freezed == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        condition: freezed == condition
            ? _self.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        mode: freezed == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ExpensePaymentMode?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        voidedAtUtc: freezed == voidedAtUtc
            ? _self.voidedAtUtc
            : voidedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        voidReason: freezed == voidReason
            ? _self.voidReason
            : voidReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssetExpense].
extension AssetExpensePatterns on AssetExpense {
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
    TResult Function(_AssetExpense value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetExpense() when $default != null:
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
    TResult Function(_AssetExpense value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpense():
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
    TResult? Function(_AssetExpense value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpense() when $default != null:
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
      AssetExpenseKind kind,
      String name,
      String category,
      DateTime entryDate,
      Decimal quantity,
      Decimal amount,
      ExpenseStatus status,
      ExpenseSourceMode sourceMode,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? vendorId,
      String? vendorName,
      String? condition,
      String? attachmentId,
      String? projectId,
      String? vehicleId,
      String? cashAccountId,
      ExpensePaymentMode? mode,
      String? notes,
      DateTime? voidedAtUtc,
      String? voidReason,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetExpense() when $default != null:
        return $default(
          _that.id,
          _that.kind,
          _that.name,
          _that.category,
          _that.entryDate,
          _that.quantity,
          _that.amount,
          _that.status,
          _that.sourceMode,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.vendorId,
          _that.vendorName,
          _that.condition,
          _that.attachmentId,
          _that.projectId,
          _that.vehicleId,
          _that.cashAccountId,
          _that.mode,
          _that.notes,
          _that.voidedAtUtc,
          _that.voidReason,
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
      AssetExpenseKind kind,
      String name,
      String category,
      DateTime entryDate,
      Decimal quantity,
      Decimal amount,
      ExpenseStatus status,
      ExpenseSourceMode sourceMode,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? vendorId,
      String? vendorName,
      String? condition,
      String? attachmentId,
      String? projectId,
      String? vehicleId,
      String? cashAccountId,
      ExpensePaymentMode? mode,
      String? notes,
      DateTime? voidedAtUtc,
      String? voidReason,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpense():
        return $default(
          _that.id,
          _that.kind,
          _that.name,
          _that.category,
          _that.entryDate,
          _that.quantity,
          _that.amount,
          _that.status,
          _that.sourceMode,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.vendorId,
          _that.vendorName,
          _that.condition,
          _that.attachmentId,
          _that.projectId,
          _that.vehicleId,
          _that.cashAccountId,
          _that.mode,
          _that.notes,
          _that.voidedAtUtc,
          _that.voidReason,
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
      AssetExpenseKind kind,
      String name,
      String category,
      DateTime entryDate,
      Decimal quantity,
      Decimal amount,
      ExpenseStatus status,
      ExpenseSourceMode sourceMode,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? vendorId,
      String? vendorName,
      String? condition,
      String? attachmentId,
      String? projectId,
      String? vehicleId,
      String? cashAccountId,
      ExpensePaymentMode? mode,
      String? notes,
      DateTime? voidedAtUtc,
      String? voidReason,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpense() when $default != null:
        return $default(
          _that.id,
          _that.kind,
          _that.name,
          _that.category,
          _that.entryDate,
          _that.quantity,
          _that.amount,
          _that.status,
          _that.sourceMode,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.vendorId,
          _that.vendorName,
          _that.condition,
          _that.attachmentId,
          _that.projectId,
          _that.vehicleId,
          _that.cashAccountId,
          _that.mode,
          _that.notes,
          _that.voidedAtUtc,
          _that.voidReason,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AssetExpense extends AssetExpense {
  const _AssetExpense({
    required this.id,
    required this.kind,
    required this.name,
    required this.category,
    required this.entryDate,
    required this.quantity,
    required this.amount,
    required this.status,
    required this.sourceMode,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.vendorId,
    this.vendorName,
    this.condition,
    this.attachmentId,
    this.projectId,
    this.vehicleId,
    this.cashAccountId,
    this.mode,
    this.notes,
    this.voidedAtUtc,
    this.voidReason,
  }) : super._();

  @override
  final String id;
  @override
  final AssetExpenseKind kind;
  @override
  final String name;
  @override
  final String category;

  /// Date only, `DateTime.utc(y, m, d)`.
  @override
  final DateTime entryDate;

  /// Quantity, scale 3.
  @override
  final Decimal quantity;
  @override
  final Decimal amount;
  @override
  final ExpenseStatus status;
  @override
  final ExpenseSourceMode sourceMode;
  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;
  @override
  final String? vendorId;
  @override
  final String? vendorName;
  @override
  final String? condition;
  @override
  final String? attachmentId;
  @override
  final String? projectId;
  @override
  final String? vehicleId;

  /// Null when the amount is owed to a vendor instead of paid from an
  /// account (`AssetExpenseService.ApplyAndPostAsync`).
  @override
  final String? cashAccountId;
  @override
  final ExpensePaymentMode? mode;
  @override
  final String? notes;
  @override
  final DateTime? voidedAtUtc;
  @override
  final String? voidReason;

  /// Create a copy of AssetExpense
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetExpenseCopyWith<_AssetExpense> get copyWith =>
      __$AssetExpenseCopyWithImpl<_AssetExpense>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssetExpense &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.sourceMode, sourceMode) ||
                other.sourceMode == sourceMode) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.voidedAtUtc, voidedAtUtc) ||
                other.voidedAtUtc == voidedAtUtc) &&
            (identical(other.voidReason, voidReason) ||
                other.voidReason == voidReason));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    kind,
    name,
    category,
    entryDate,
    quantity,
    amount,
    status,
    sourceMode,
    createdAtUtc,
    updatedAtUtc,
    vendorId,
    vendorName,
    condition,
    attachmentId,
    projectId,
    vehicleId,
    cashAccountId,
    mode,
    notes,
    voidedAtUtc,
    voidReason,
  ]);

  @override
  String toString() {
    return 'AssetExpense(id: $id, kind: $kind, name: $name, category: $category, entryDate: $entryDate, quantity: $quantity, amount: $amount, status: $status, sourceMode: $sourceMode, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, vendorId: $vendorId, vendorName: $vendorName, condition: $condition, attachmentId: $attachmentId, projectId: $projectId, vehicleId: $vehicleId, cashAccountId: $cashAccountId, mode: $mode, notes: $notes, voidedAtUtc: $voidedAtUtc, voidReason: $voidReason)';
  }
}

/// @nodoc
abstract mixin class _$AssetExpenseCopyWith<$Res>
    implements $AssetExpenseCopyWith<$Res> {
  factory _$AssetExpenseCopyWith(
    _AssetExpense value,
    $Res Function(_AssetExpense) _then,
  ) = __$AssetExpenseCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    AssetExpenseKind kind,
    String name,
    String category,
    DateTime entryDate,
    Decimal quantity,
    Decimal amount,
    ExpenseStatus status,
    ExpenseSourceMode sourceMode,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? vendorId,
    String? vendorName,
    String? condition,
    String? attachmentId,
    String? projectId,
    String? vehicleId,
    String? cashAccountId,
    ExpensePaymentMode? mode,
    String? notes,
    DateTime? voidedAtUtc,
    String? voidReason,
  });
}

/// @nodoc
class __$AssetExpenseCopyWithImpl<$Res>
    implements _$AssetExpenseCopyWith<$Res> {
  __$AssetExpenseCopyWithImpl(this._self, this._then);

  final _AssetExpense _self;
  final $Res Function(_AssetExpense) _then;

  /// Create a copy of AssetExpense
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? name = null,
    Object? category = null,
    Object? entryDate = null,
    Object? quantity = null,
    Object? amount = null,
    Object? status = null,
    Object? sourceMode = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? vendorId = freezed,
    Object? vendorName = freezed,
    Object? condition = freezed,
    Object? attachmentId = freezed,
    Object? projectId = freezed,
    Object? vehicleId = freezed,
    Object? cashAccountId = freezed,
    Object? mode = freezed,
    Object? notes = freezed,
    Object? voidedAtUtc = freezed,
    Object? voidReason = freezed,
  }) {
    return _then(
      _AssetExpense(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseKind,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        entryDate: null == entryDate
            ? _self.entryDate
            : entryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        quantity: null == quantity
            ? _self.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ExpenseStatus,
        sourceMode: null == sourceMode
            ? _self.sourceMode
            : sourceMode // ignore: cast_nullable_to_non_nullable
                  as ExpenseSourceMode,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorName: freezed == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        condition: freezed == condition
            ? _self.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        mode: freezed == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ExpensePaymentMode?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        voidedAtUtc: freezed == voidedAtUtc
            ? _self.voidedAtUtc
            : voidedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        voidReason: freezed == voidReason
            ? _self.voidReason
            : voidReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
