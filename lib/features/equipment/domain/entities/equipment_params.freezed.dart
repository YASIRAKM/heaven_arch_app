// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssetExpenseListQuery {
  PageRequest get page;
  AssetExpenseKind? get kind;
  ExpenseStatus? get status;
  String? get category;
  String? get projectId;
  DateTime? get from;
  DateTime? get to;

  /// Create a copy of AssetExpenseListQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetExpenseListQueryCopyWith<AssetExpenseListQuery> get copyWith =>
      _$AssetExpenseListQueryCopyWithImpl<AssetExpenseListQuery>(
        this as AssetExpenseListQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssetExpenseListQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    kind,
    status,
    category,
    projectId,
    from,
    to,
  );

  @override
  String toString() {
    return 'AssetExpenseListQuery(page: $page, kind: $kind, status: $status, category: $category, projectId: $projectId, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $AssetExpenseListQueryCopyWith<$Res> {
  factory $AssetExpenseListQueryCopyWith(
    AssetExpenseListQuery value,
    $Res Function(AssetExpenseListQuery) _then,
  ) = _$AssetExpenseListQueryCopyWithImpl;
  @useResult
  $Res call({
    PageRequest page,
    AssetExpenseKind? kind,
    ExpenseStatus? status,
    String? category,
    String? projectId,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class _$AssetExpenseListQueryCopyWithImpl<$Res>
    implements $AssetExpenseListQueryCopyWith<$Res> {
  _$AssetExpenseListQueryCopyWithImpl(this._self, this._then);

  final AssetExpenseListQuery _self;
  final $Res Function(AssetExpenseListQuery) _then;

  /// Create a copy of AssetExpenseListQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? kind = freezed,
    Object? status = freezed,
    Object? category = freezed,
    Object? projectId = freezed,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        kind: freezed == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseKind?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ExpenseStatus?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [AssetExpenseListQuery].
extension AssetExpenseListQueryPatterns on AssetExpenseListQuery {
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
    TResult Function(_AssetExpenseListQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseListQuery() when $default != null:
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
    TResult Function(_AssetExpenseListQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseListQuery():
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
    TResult? Function(_AssetExpenseListQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseListQuery() when $default != null:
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
      AssetExpenseKind? kind,
      ExpenseStatus? status,
      String? category,
      String? projectId,
      DateTime? from,
      DateTime? to,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseListQuery() when $default != null:
        return $default(
          _that.page,
          _that.kind,
          _that.status,
          _that.category,
          _that.projectId,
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
      PageRequest page,
      AssetExpenseKind? kind,
      ExpenseStatus? status,
      String? category,
      String? projectId,
      DateTime? from,
      DateTime? to,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseListQuery():
        return $default(
          _that.page,
          _that.kind,
          _that.status,
          _that.category,
          _that.projectId,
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
      PageRequest page,
      AssetExpenseKind? kind,
      ExpenseStatus? status,
      String? category,
      String? projectId,
      DateTime? from,
      DateTime? to,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseListQuery() when $default != null:
        return $default(
          _that.page,
          _that.kind,
          _that.status,
          _that.category,
          _that.projectId,
          _that.from,
          _that.to,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AssetExpenseListQuery implements AssetExpenseListQuery {
  const _AssetExpenseListQuery({
    this.page = const PageRequest(),
    this.kind,
    this.status,
    this.category,
    this.projectId,
    this.from,
    this.to,
  });

  @override
  @JsonKey()
  final PageRequest page;
  @override
  final AssetExpenseKind? kind;
  @override
  final ExpenseStatus? status;
  @override
  final String? category;
  @override
  final String? projectId;
  @override
  final DateTime? from;
  @override
  final DateTime? to;

  /// Create a copy of AssetExpenseListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetExpenseListQueryCopyWith<_AssetExpenseListQuery> get copyWith =>
      __$AssetExpenseListQueryCopyWithImpl<_AssetExpenseListQuery>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssetExpenseListQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    kind,
    status,
    category,
    projectId,
    from,
    to,
  );

  @override
  String toString() {
    return 'AssetExpenseListQuery(page: $page, kind: $kind, status: $status, category: $category, projectId: $projectId, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$AssetExpenseListQueryCopyWith<$Res>
    implements $AssetExpenseListQueryCopyWith<$Res> {
  factory _$AssetExpenseListQueryCopyWith(
    _AssetExpenseListQuery value,
    $Res Function(_AssetExpenseListQuery) _then,
  ) = __$AssetExpenseListQueryCopyWithImpl;
  @override
  @useResult
  $Res call({
    PageRequest page,
    AssetExpenseKind? kind,
    ExpenseStatus? status,
    String? category,
    String? projectId,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class __$AssetExpenseListQueryCopyWithImpl<$Res>
    implements _$AssetExpenseListQueryCopyWith<$Res> {
  __$AssetExpenseListQueryCopyWithImpl(this._self, this._then);

  final _AssetExpenseListQuery _self;
  final $Res Function(_AssetExpenseListQuery) _then;

  /// Create a copy of AssetExpenseListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? kind = freezed,
    Object? status = freezed,
    Object? category = freezed,
    Object? projectId = freezed,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _AssetExpenseListQuery(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        kind: freezed == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseKind?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ExpenseStatus?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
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
mixin _$AssetExpenseDraft {
  AssetExpenseKind get kind;
  String get name;
  String get category;

  /// Date only, `DateTime.utc(y, m, d)`.
  DateTime get entryDate;
  Decimal get quantity;
  Decimal get amount;

  /// True: the amount leaves a cash or bank account. False: it is owed to
  /// [vendorId].
  bool get paidFromCashAccount;
  String? get vendorId;
  String? get vendorName;
  String? get condition;
  String? get attachmentId;
  String? get projectId;
  String? get vehicleId;

  /// Null lets the server use the default account.
  String? get cashAccountId;
  ExpensePaymentMode? get mode;
  String? get notes;

  /// Create a copy of AssetExpenseDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetExpenseDraftCopyWith<AssetExpenseDraft> get copyWith =>
      _$AssetExpenseDraftCopyWithImpl<AssetExpenseDraft>(
        this as AssetExpenseDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssetExpenseDraft &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paidFromCashAccount, paidFromCashAccount) ||
                other.paidFromCashAccount == paidFromCashAccount) &&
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
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    name,
    category,
    entryDate,
    quantity,
    amount,
    paidFromCashAccount,
    vendorId,
    vendorName,
    condition,
    attachmentId,
    projectId,
    vehicleId,
    cashAccountId,
    mode,
    notes,
  );

  @override
  String toString() {
    return 'AssetExpenseDraft(kind: $kind, name: $name, category: $category, entryDate: $entryDate, quantity: $quantity, amount: $amount, paidFromCashAccount: $paidFromCashAccount, vendorId: $vendorId, vendorName: $vendorName, condition: $condition, attachmentId: $attachmentId, projectId: $projectId, vehicleId: $vehicleId, cashAccountId: $cashAccountId, mode: $mode, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $AssetExpenseDraftCopyWith<$Res> {
  factory $AssetExpenseDraftCopyWith(
    AssetExpenseDraft value,
    $Res Function(AssetExpenseDraft) _then,
  ) = _$AssetExpenseDraftCopyWithImpl;
  @useResult
  $Res call({
    AssetExpenseKind kind,
    String name,
    String category,
    DateTime entryDate,
    Decimal quantity,
    Decimal amount,
    bool paidFromCashAccount,
    String? vendorId,
    String? vendorName,
    String? condition,
    String? attachmentId,
    String? projectId,
    String? vehicleId,
    String? cashAccountId,
    ExpensePaymentMode? mode,
    String? notes,
  });
}

/// @nodoc
class _$AssetExpenseDraftCopyWithImpl<$Res>
    implements $AssetExpenseDraftCopyWith<$Res> {
  _$AssetExpenseDraftCopyWithImpl(this._self, this._then);

  final AssetExpenseDraft _self;
  final $Res Function(AssetExpenseDraft) _then;

  /// Create a copy of AssetExpenseDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? name = null,
    Object? category = null,
    Object? entryDate = null,
    Object? quantity = null,
    Object? amount = null,
    Object? paidFromCashAccount = null,
    Object? vendorId = freezed,
    Object? vendorName = freezed,
    Object? condition = freezed,
    Object? attachmentId = freezed,
    Object? projectId = freezed,
    Object? vehicleId = freezed,
    Object? cashAccountId = freezed,
    Object? mode = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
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
        paidFromCashAccount: null == paidFromCashAccount
            ? _self.paidFromCashAccount
            : paidFromCashAccount // ignore: cast_nullable_to_non_nullable
                  as bool,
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssetExpenseDraft].
extension AssetExpenseDraftPatterns on AssetExpenseDraft {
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
    TResult Function(_AssetExpenseDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseDraft() when $default != null:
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
    TResult Function(_AssetExpenseDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseDraft():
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
    TResult? Function(_AssetExpenseDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseDraft() when $default != null:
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
      AssetExpenseKind kind,
      String name,
      String category,
      DateTime entryDate,
      Decimal quantity,
      Decimal amount,
      bool paidFromCashAccount,
      String? vendorId,
      String? vendorName,
      String? condition,
      String? attachmentId,
      String? projectId,
      String? vehicleId,
      String? cashAccountId,
      ExpensePaymentMode? mode,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseDraft() when $default != null:
        return $default(
          _that.kind,
          _that.name,
          _that.category,
          _that.entryDate,
          _that.quantity,
          _that.amount,
          _that.paidFromCashAccount,
          _that.vendorId,
          _that.vendorName,
          _that.condition,
          _that.attachmentId,
          _that.projectId,
          _that.vehicleId,
          _that.cashAccountId,
          _that.mode,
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
      AssetExpenseKind kind,
      String name,
      String category,
      DateTime entryDate,
      Decimal quantity,
      Decimal amount,
      bool paidFromCashAccount,
      String? vendorId,
      String? vendorName,
      String? condition,
      String? attachmentId,
      String? projectId,
      String? vehicleId,
      String? cashAccountId,
      ExpensePaymentMode? mode,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseDraft():
        return $default(
          _that.kind,
          _that.name,
          _that.category,
          _that.entryDate,
          _that.quantity,
          _that.amount,
          _that.paidFromCashAccount,
          _that.vendorId,
          _that.vendorName,
          _that.condition,
          _that.attachmentId,
          _that.projectId,
          _that.vehicleId,
          _that.cashAccountId,
          _that.mode,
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
      AssetExpenseKind kind,
      String name,
      String category,
      DateTime entryDate,
      Decimal quantity,
      Decimal amount,
      bool paidFromCashAccount,
      String? vendorId,
      String? vendorName,
      String? condition,
      String? attachmentId,
      String? projectId,
      String? vehicleId,
      String? cashAccountId,
      ExpensePaymentMode? mode,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetExpenseDraft() when $default != null:
        return $default(
          _that.kind,
          _that.name,
          _that.category,
          _that.entryDate,
          _that.quantity,
          _that.amount,
          _that.paidFromCashAccount,
          _that.vendorId,
          _that.vendorName,
          _that.condition,
          _that.attachmentId,
          _that.projectId,
          _that.vehicleId,
          _that.cashAccountId,
          _that.mode,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AssetExpenseDraft implements AssetExpenseDraft {
  const _AssetExpenseDraft({
    required this.kind,
    required this.name,
    required this.category,
    required this.entryDate,
    required this.quantity,
    required this.amount,
    this.paidFromCashAccount = true,
    this.vendorId,
    this.vendorName,
    this.condition,
    this.attachmentId,
    this.projectId,
    this.vehicleId,
    this.cashAccountId,
    this.mode,
    this.notes,
  });

  @override
  final AssetExpenseKind kind;
  @override
  final String name;
  @override
  final String category;

  /// Date only, `DateTime.utc(y, m, d)`.
  @override
  final DateTime entryDate;
  @override
  final Decimal quantity;
  @override
  final Decimal amount;

  /// True: the amount leaves a cash or bank account. False: it is owed to
  /// [vendorId].
  @override
  @JsonKey()
  final bool paidFromCashAccount;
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

  /// Null lets the server use the default account.
  @override
  final String? cashAccountId;
  @override
  final ExpensePaymentMode? mode;
  @override
  final String? notes;

  /// Create a copy of AssetExpenseDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetExpenseDraftCopyWith<_AssetExpenseDraft> get copyWith =>
      __$AssetExpenseDraftCopyWithImpl<_AssetExpenseDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssetExpenseDraft &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paidFromCashAccount, paidFromCashAccount) ||
                other.paidFromCashAccount == paidFromCashAccount) &&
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
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    name,
    category,
    entryDate,
    quantity,
    amount,
    paidFromCashAccount,
    vendorId,
    vendorName,
    condition,
    attachmentId,
    projectId,
    vehicleId,
    cashAccountId,
    mode,
    notes,
  );

  @override
  String toString() {
    return 'AssetExpenseDraft(kind: $kind, name: $name, category: $category, entryDate: $entryDate, quantity: $quantity, amount: $amount, paidFromCashAccount: $paidFromCashAccount, vendorId: $vendorId, vendorName: $vendorName, condition: $condition, attachmentId: $attachmentId, projectId: $projectId, vehicleId: $vehicleId, cashAccountId: $cashAccountId, mode: $mode, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$AssetExpenseDraftCopyWith<$Res>
    implements $AssetExpenseDraftCopyWith<$Res> {
  factory _$AssetExpenseDraftCopyWith(
    _AssetExpenseDraft value,
    $Res Function(_AssetExpenseDraft) _then,
  ) = __$AssetExpenseDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    AssetExpenseKind kind,
    String name,
    String category,
    DateTime entryDate,
    Decimal quantity,
    Decimal amount,
    bool paidFromCashAccount,
    String? vendorId,
    String? vendorName,
    String? condition,
    String? attachmentId,
    String? projectId,
    String? vehicleId,
    String? cashAccountId,
    ExpensePaymentMode? mode,
    String? notes,
  });
}

/// @nodoc
class __$AssetExpenseDraftCopyWithImpl<$Res>
    implements _$AssetExpenseDraftCopyWith<$Res> {
  __$AssetExpenseDraftCopyWithImpl(this._self, this._then);

  final _AssetExpenseDraft _self;
  final $Res Function(_AssetExpenseDraft) _then;

  /// Create a copy of AssetExpenseDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? kind = null,
    Object? name = null,
    Object? category = null,
    Object? entryDate = null,
    Object? quantity = null,
    Object? amount = null,
    Object? paidFromCashAccount = null,
    Object? vendorId = freezed,
    Object? vendorName = freezed,
    Object? condition = freezed,
    Object? attachmentId = freezed,
    Object? projectId = freezed,
    Object? vehicleId = freezed,
    Object? cashAccountId = freezed,
    Object? mode = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _AssetExpenseDraft(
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
        paidFromCashAccount: null == paidFromCashAccount
            ? _self.paidFromCashAccount
            : paidFromCashAccount // ignore: cast_nullable_to_non_nullable
                  as bool,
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
      ),
    );
  }
}

/// @nodoc
mixin _$CreateAssetExpenseParams {
  AssetExpenseDraft get draft;
  IdempotencyKey? get idempotencyKey;

  /// Create a copy of CreateAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateAssetExpenseParamsCopyWith<CreateAssetExpenseParams> get copyWith =>
      _$CreateAssetExpenseParamsCopyWithImpl<CreateAssetExpenseParams>(
        this as CreateAssetExpenseParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateAssetExpenseParams &&
            (identical(other.draft, draft) || other.draft == draft) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode => Object.hash(runtimeType, draft, idempotencyKey);

  @override
  String toString() {
    return 'CreateAssetExpenseParams(draft: $draft, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class $CreateAssetExpenseParamsCopyWith<$Res> {
  factory $CreateAssetExpenseParamsCopyWith(
    CreateAssetExpenseParams value,
    $Res Function(CreateAssetExpenseParams) _then,
  ) = _$CreateAssetExpenseParamsCopyWithImpl;
  @useResult
  $Res call({AssetExpenseDraft draft, IdempotencyKey? idempotencyKey});

  $AssetExpenseDraftCopyWith<$Res> get draft;
}

/// @nodoc
class _$CreateAssetExpenseParamsCopyWithImpl<$Res>
    implements $CreateAssetExpenseParamsCopyWith<$Res> {
  _$CreateAssetExpenseParamsCopyWithImpl(this._self, this._then);

  final CreateAssetExpenseParams _self;
  final $Res Function(CreateAssetExpenseParams) _then;

  /// Create a copy of CreateAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? draft = null, Object? idempotencyKey = freezed}) {
    return _then(
      _self.copyWith(
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseDraft,
        idempotencyKey: freezed == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey?,
      ),
    );
  }

  /// Create a copy of CreateAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssetExpenseDraftCopyWith<$Res> get draft {
    return $AssetExpenseDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CreateAssetExpenseParams].
extension CreateAssetExpenseParamsPatterns on CreateAssetExpenseParams {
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
    TResult Function(_CreateAssetExpenseParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateAssetExpenseParams() when $default != null:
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
    TResult Function(_CreateAssetExpenseParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateAssetExpenseParams():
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
    TResult? Function(_CreateAssetExpenseParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateAssetExpenseParams() when $default != null:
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
    TResult Function(AssetExpenseDraft draft, IdempotencyKey? idempotencyKey)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateAssetExpenseParams() when $default != null:
        return $default(_that.draft, _that.idempotencyKey);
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
    TResult Function(AssetExpenseDraft draft, IdempotencyKey? idempotencyKey)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateAssetExpenseParams():
        return $default(_that.draft, _that.idempotencyKey);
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
    TResult? Function(AssetExpenseDraft draft, IdempotencyKey? idempotencyKey)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateAssetExpenseParams() when $default != null:
        return $default(_that.draft, _that.idempotencyKey);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateAssetExpenseParams implements CreateAssetExpenseParams {
  const _CreateAssetExpenseParams({required this.draft, this.idempotencyKey});

  @override
  final AssetExpenseDraft draft;
  @override
  final IdempotencyKey? idempotencyKey;

  /// Create a copy of CreateAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateAssetExpenseParamsCopyWith<_CreateAssetExpenseParams> get copyWith =>
      __$CreateAssetExpenseParamsCopyWithImpl<_CreateAssetExpenseParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateAssetExpenseParams &&
            (identical(other.draft, draft) || other.draft == draft) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey));
  }

  @override
  int get hashCode => Object.hash(runtimeType, draft, idempotencyKey);

  @override
  String toString() {
    return 'CreateAssetExpenseParams(draft: $draft, idempotencyKey: $idempotencyKey)';
  }
}

/// @nodoc
abstract mixin class _$CreateAssetExpenseParamsCopyWith<$Res>
    implements $CreateAssetExpenseParamsCopyWith<$Res> {
  factory _$CreateAssetExpenseParamsCopyWith(
    _CreateAssetExpenseParams value,
    $Res Function(_CreateAssetExpenseParams) _then,
  ) = __$CreateAssetExpenseParamsCopyWithImpl;
  @override
  @useResult
  $Res call({AssetExpenseDraft draft, IdempotencyKey? idempotencyKey});

  @override
  $AssetExpenseDraftCopyWith<$Res> get draft;
}

/// @nodoc
class __$CreateAssetExpenseParamsCopyWithImpl<$Res>
    implements _$CreateAssetExpenseParamsCopyWith<$Res> {
  __$CreateAssetExpenseParamsCopyWithImpl(this._self, this._then);

  final _CreateAssetExpenseParams _self;
  final $Res Function(_CreateAssetExpenseParams) _then;

  /// Create a copy of CreateAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? draft = null, Object? idempotencyKey = freezed}) {
    return _then(
      _CreateAssetExpenseParams(
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseDraft,
        idempotencyKey: freezed == idempotencyKey
            ? _self.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as IdempotencyKey?,
      ),
    );
  }

  /// Create a copy of CreateAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssetExpenseDraftCopyWith<$Res> get draft {
    return $AssetExpenseDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// @nodoc
mixin _$CorrectAssetExpenseParams {
  String get expenseId;
  AssetExpenseDraft get draft;

  /// Create a copy of CorrectAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CorrectAssetExpenseParamsCopyWith<CorrectAssetExpenseParams> get copyWith =>
      _$CorrectAssetExpenseParamsCopyWithImpl<CorrectAssetExpenseParams>(
        this as CorrectAssetExpenseParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CorrectAssetExpenseParams &&
            (identical(other.expenseId, expenseId) ||
                other.expenseId == expenseId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, expenseId, draft);

  @override
  String toString() {
    return 'CorrectAssetExpenseParams(expenseId: $expenseId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class $CorrectAssetExpenseParamsCopyWith<$Res> {
  factory $CorrectAssetExpenseParamsCopyWith(
    CorrectAssetExpenseParams value,
    $Res Function(CorrectAssetExpenseParams) _then,
  ) = _$CorrectAssetExpenseParamsCopyWithImpl;
  @useResult
  $Res call({String expenseId, AssetExpenseDraft draft});

  $AssetExpenseDraftCopyWith<$Res> get draft;
}

/// @nodoc
class _$CorrectAssetExpenseParamsCopyWithImpl<$Res>
    implements $CorrectAssetExpenseParamsCopyWith<$Res> {
  _$CorrectAssetExpenseParamsCopyWithImpl(this._self, this._then);

  final CorrectAssetExpenseParams _self;
  final $Res Function(CorrectAssetExpenseParams) _then;

  /// Create a copy of CorrectAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? expenseId = null, Object? draft = null}) {
    return _then(
      _self.copyWith(
        expenseId: null == expenseId
            ? _self.expenseId
            : expenseId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseDraft,
      ),
    );
  }

  /// Create a copy of CorrectAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssetExpenseDraftCopyWith<$Res> get draft {
    return $AssetExpenseDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CorrectAssetExpenseParams].
extension CorrectAssetExpenseParamsPatterns on CorrectAssetExpenseParams {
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
    TResult Function(_CorrectAssetExpenseParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorrectAssetExpenseParams() when $default != null:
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
    TResult Function(_CorrectAssetExpenseParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectAssetExpenseParams():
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
    TResult? Function(_CorrectAssetExpenseParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectAssetExpenseParams() when $default != null:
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
    TResult Function(String expenseId, AssetExpenseDraft draft)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorrectAssetExpenseParams() when $default != null:
        return $default(_that.expenseId, _that.draft);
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
    TResult Function(String expenseId, AssetExpenseDraft draft) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectAssetExpenseParams():
        return $default(_that.expenseId, _that.draft);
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
    TResult? Function(String expenseId, AssetExpenseDraft draft)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorrectAssetExpenseParams() when $default != null:
        return $default(_that.expenseId, _that.draft);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CorrectAssetExpenseParams implements CorrectAssetExpenseParams {
  const _CorrectAssetExpenseParams({
    required this.expenseId,
    required this.draft,
  });

  @override
  final String expenseId;
  @override
  final AssetExpenseDraft draft;

  /// Create a copy of CorrectAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CorrectAssetExpenseParamsCopyWith<_CorrectAssetExpenseParams>
  get copyWith =>
      __$CorrectAssetExpenseParamsCopyWithImpl<_CorrectAssetExpenseParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CorrectAssetExpenseParams &&
            (identical(other.expenseId, expenseId) ||
                other.expenseId == expenseId) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, expenseId, draft);

  @override
  String toString() {
    return 'CorrectAssetExpenseParams(expenseId: $expenseId, draft: $draft)';
  }
}

/// @nodoc
abstract mixin class _$CorrectAssetExpenseParamsCopyWith<$Res>
    implements $CorrectAssetExpenseParamsCopyWith<$Res> {
  factory _$CorrectAssetExpenseParamsCopyWith(
    _CorrectAssetExpenseParams value,
    $Res Function(_CorrectAssetExpenseParams) _then,
  ) = __$CorrectAssetExpenseParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String expenseId, AssetExpenseDraft draft});

  @override
  $AssetExpenseDraftCopyWith<$Res> get draft;
}

/// @nodoc
class __$CorrectAssetExpenseParamsCopyWithImpl<$Res>
    implements _$CorrectAssetExpenseParamsCopyWith<$Res> {
  __$CorrectAssetExpenseParamsCopyWithImpl(this._self, this._then);

  final _CorrectAssetExpenseParams _self;
  final $Res Function(_CorrectAssetExpenseParams) _then;

  /// Create a copy of CorrectAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? expenseId = null, Object? draft = null}) {
    return _then(
      _CorrectAssetExpenseParams(
        expenseId: null == expenseId
            ? _self.expenseId
            : expenseId // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as AssetExpenseDraft,
      ),
    );
  }

  /// Create a copy of CorrectAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssetExpenseDraftCopyWith<$Res> get draft {
    return $AssetExpenseDraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

/// @nodoc
mixin _$VoidAssetExpenseParams {
  String get expenseId;
  String? get reason;

  /// Create a copy of VoidAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VoidAssetExpenseParamsCopyWith<VoidAssetExpenseParams> get copyWith =>
      _$VoidAssetExpenseParamsCopyWithImpl<VoidAssetExpenseParams>(
        this as VoidAssetExpenseParams,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VoidAssetExpenseParams &&
            (identical(other.expenseId, expenseId) ||
                other.expenseId == expenseId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, expenseId, reason);

  @override
  String toString() {
    return 'VoidAssetExpenseParams(expenseId: $expenseId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $VoidAssetExpenseParamsCopyWith<$Res> {
  factory $VoidAssetExpenseParamsCopyWith(
    VoidAssetExpenseParams value,
    $Res Function(VoidAssetExpenseParams) _then,
  ) = _$VoidAssetExpenseParamsCopyWithImpl;
  @useResult
  $Res call({String expenseId, String? reason});
}

/// @nodoc
class _$VoidAssetExpenseParamsCopyWithImpl<$Res>
    implements $VoidAssetExpenseParamsCopyWith<$Res> {
  _$VoidAssetExpenseParamsCopyWithImpl(this._self, this._then);

  final VoidAssetExpenseParams _self;
  final $Res Function(VoidAssetExpenseParams) _then;

  /// Create a copy of VoidAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? expenseId = null, Object? reason = freezed}) {
    return _then(
      _self.copyWith(
        expenseId: null == expenseId
            ? _self.expenseId
            : expenseId // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VoidAssetExpenseParams].
extension VoidAssetExpenseParamsPatterns on VoidAssetExpenseParams {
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
    TResult Function(_VoidAssetExpenseParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VoidAssetExpenseParams() when $default != null:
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
    TResult Function(_VoidAssetExpenseParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidAssetExpenseParams():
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
    TResult? Function(_VoidAssetExpenseParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidAssetExpenseParams() when $default != null:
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
    TResult Function(String expenseId, String? reason)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VoidAssetExpenseParams() when $default != null:
        return $default(_that.expenseId, _that.reason);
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
    TResult Function(String expenseId, String? reason) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidAssetExpenseParams():
        return $default(_that.expenseId, _that.reason);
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
    TResult? Function(String expenseId, String? reason)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoidAssetExpenseParams() when $default != null:
        return $default(_that.expenseId, _that.reason);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VoidAssetExpenseParams implements VoidAssetExpenseParams {
  const _VoidAssetExpenseParams({required this.expenseId, this.reason});

  @override
  final String expenseId;
  @override
  final String? reason;

  /// Create a copy of VoidAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VoidAssetExpenseParamsCopyWith<_VoidAssetExpenseParams> get copyWith =>
      __$VoidAssetExpenseParamsCopyWithImpl<_VoidAssetExpenseParams>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VoidAssetExpenseParams &&
            (identical(other.expenseId, expenseId) ||
                other.expenseId == expenseId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, expenseId, reason);

  @override
  String toString() {
    return 'VoidAssetExpenseParams(expenseId: $expenseId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class _$VoidAssetExpenseParamsCopyWith<$Res>
    implements $VoidAssetExpenseParamsCopyWith<$Res> {
  factory _$VoidAssetExpenseParamsCopyWith(
    _VoidAssetExpenseParams value,
    $Res Function(_VoidAssetExpenseParams) _then,
  ) = __$VoidAssetExpenseParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String expenseId, String? reason});
}

/// @nodoc
class __$VoidAssetExpenseParamsCopyWithImpl<$Res>
    implements _$VoidAssetExpenseParamsCopyWith<$Res> {
  __$VoidAssetExpenseParamsCopyWithImpl(this._self, this._then);

  final _VoidAssetExpenseParams _self;
  final $Res Function(_VoidAssetExpenseParams) _then;

  /// Create a copy of VoidAssetExpenseParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? expenseId = null, Object? reason = freezed}) {
    return _then(
      _VoidAssetExpenseParams(
        expenseId: null == expenseId
            ? _self.expenseId
            : expenseId // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
