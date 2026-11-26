// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cashbook_inputs.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashbookPeriod {
  DateTime? get from;
  DateTime? get to;
  String? get accountId;

  /// Create a copy of CashbookPeriod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookPeriodCopyWith<CashbookPeriod> get copyWith =>
      _$CashbookPeriodCopyWithImpl<CashbookPeriod>(
        this as CashbookPeriod,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookPeriod &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, from, to, accountId);

  @override
  String toString() {
    return 'CashbookPeriod(from: $from, to: $to, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $CashbookPeriodCopyWith<$Res> {
  factory $CashbookPeriodCopyWith(
    CashbookPeriod value,
    $Res Function(CashbookPeriod) _then,
  ) = _$CashbookPeriodCopyWithImpl;
  @useResult
  $Res call({DateTime? from, DateTime? to, String? accountId});
}

/// @nodoc
class _$CashbookPeriodCopyWithImpl<$Res>
    implements $CashbookPeriodCopyWith<$Res> {
  _$CashbookPeriodCopyWithImpl(this._self, this._then);

  final CashbookPeriod _self;
  final $Res Function(CashbookPeriod) _then;

  /// Create a copy of CashbookPeriod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = freezed,
    Object? to = freezed,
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
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CashbookPeriod].
extension CashbookPeriodPatterns on CashbookPeriod {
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
    TResult Function(_CashbookPeriod value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookPeriod() when $default != null:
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
    TResult Function(_CashbookPeriod value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookPeriod():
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
    TResult? Function(_CashbookPeriod value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookPeriod() when $default != null:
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
    TResult Function(DateTime? from, DateTime? to, String? accountId)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookPeriod() when $default != null:
        return $default(_that.from, _that.to, _that.accountId);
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
    TResult Function(DateTime? from, DateTime? to, String? accountId) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookPeriod():
        return $default(_that.from, _that.to, _that.accountId);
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
    TResult? Function(DateTime? from, DateTime? to, String? accountId)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookPeriod() when $default != null:
        return $default(_that.from, _that.to, _that.accountId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashbookPeriod implements CashbookPeriod {
  const _CashbookPeriod({this.from, this.to, this.accountId});

  @override
  final DateTime? from;
  @override
  final DateTime? to;
  @override
  final String? accountId;

  /// Create a copy of CashbookPeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookPeriodCopyWith<_CashbookPeriod> get copyWith =>
      __$CashbookPeriodCopyWithImpl<_CashbookPeriod>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookPeriod &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, from, to, accountId);

  @override
  String toString() {
    return 'CashbookPeriod(from: $from, to: $to, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$CashbookPeriodCopyWith<$Res>
    implements $CashbookPeriodCopyWith<$Res> {
  factory _$CashbookPeriodCopyWith(
    _CashbookPeriod value,
    $Res Function(_CashbookPeriod) _then,
  ) = __$CashbookPeriodCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime? from, DateTime? to, String? accountId});
}

/// @nodoc
class __$CashbookPeriodCopyWithImpl<$Res>
    implements _$CashbookPeriodCopyWith<$Res> {
  __$CashbookPeriodCopyWithImpl(this._self, this._then);

  final _CashbookPeriod _self;
  final $Res Function(_CashbookPeriod) _then;

  /// Create a copy of CashbookPeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? from = freezed,
    Object? to = freezed,
    Object? accountId = freezed,
  }) {
    return _then(
      _CashbookPeriod(
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$ManualCashEntryDraft {
  String get accountId;
  DateTime get entryDate;
  CashDirection get direction;
  Decimal get amount;
  String get description;
  String? get projectId;

  /// Create a copy of ManualCashEntryDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ManualCashEntryDraftCopyWith<ManualCashEntryDraft> get copyWith =>
      _$ManualCashEntryDraftCopyWithImpl<ManualCashEntryDraft>(
        this as ManualCashEntryDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ManualCashEntryDraft &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    accountId,
    entryDate,
    direction,
    amount,
    description,
    projectId,
  );

  @override
  String toString() {
    return 'ManualCashEntryDraft(accountId: $accountId, entryDate: $entryDate, direction: $direction, amount: $amount, description: $description, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class $ManualCashEntryDraftCopyWith<$Res> {
  factory $ManualCashEntryDraftCopyWith(
    ManualCashEntryDraft value,
    $Res Function(ManualCashEntryDraft) _then,
  ) = _$ManualCashEntryDraftCopyWithImpl;
  @useResult
  $Res call({
    String accountId,
    DateTime entryDate,
    CashDirection direction,
    Decimal amount,
    String description,
    String? projectId,
  });
}

/// @nodoc
class _$ManualCashEntryDraftCopyWithImpl<$Res>
    implements $ManualCashEntryDraftCopyWith<$Res> {
  _$ManualCashEntryDraftCopyWithImpl(this._self, this._then);

  final ManualCashEntryDraft _self;
  final $Res Function(ManualCashEntryDraft) _then;

  /// Create a copy of ManualCashEntryDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = null,
    Object? entryDate = null,
    Object? direction = null,
    Object? amount = null,
    Object? description = null,
    Object? projectId = freezed,
  }) {
    return _then(
      _self.copyWith(
        accountId: null == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        entryDate: null == entryDate
            ? _self.entryDate
            : entryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as CashDirection,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        description: null == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ManualCashEntryDraft].
extension ManualCashEntryDraftPatterns on ManualCashEntryDraft {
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
    TResult Function(_ManualCashEntryDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ManualCashEntryDraft() when $default != null:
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
    TResult Function(_ManualCashEntryDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManualCashEntryDraft():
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
    TResult? Function(_ManualCashEntryDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManualCashEntryDraft() when $default != null:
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
      String accountId,
      DateTime entryDate,
      CashDirection direction,
      Decimal amount,
      String description,
      String? projectId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ManualCashEntryDraft() when $default != null:
        return $default(
          _that.accountId,
          _that.entryDate,
          _that.direction,
          _that.amount,
          _that.description,
          _that.projectId,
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
      String accountId,
      DateTime entryDate,
      CashDirection direction,
      Decimal amount,
      String description,
      String? projectId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManualCashEntryDraft():
        return $default(
          _that.accountId,
          _that.entryDate,
          _that.direction,
          _that.amount,
          _that.description,
          _that.projectId,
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
      String accountId,
      DateTime entryDate,
      CashDirection direction,
      Decimal amount,
      String description,
      String? projectId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManualCashEntryDraft() when $default != null:
        return $default(
          _that.accountId,
          _that.entryDate,
          _that.direction,
          _that.amount,
          _that.description,
          _that.projectId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ManualCashEntryDraft implements ManualCashEntryDraft {
  const _ManualCashEntryDraft({
    required this.accountId,
    required this.entryDate,
    required this.direction,
    required this.amount,
    required this.description,
    this.projectId,
  });

  @override
  final String accountId;
  @override
  final DateTime entryDate;
  @override
  final CashDirection direction;
  @override
  final Decimal amount;
  @override
  final String description;
  @override
  final String? projectId;

  /// Create a copy of ManualCashEntryDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ManualCashEntryDraftCopyWith<_ManualCashEntryDraft> get copyWith =>
      __$ManualCashEntryDraftCopyWithImpl<_ManualCashEntryDraft>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ManualCashEntryDraft &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    accountId,
    entryDate,
    direction,
    amount,
    description,
    projectId,
  );

  @override
  String toString() {
    return 'ManualCashEntryDraft(accountId: $accountId, entryDate: $entryDate, direction: $direction, amount: $amount, description: $description, projectId: $projectId)';
  }
}

/// @nodoc
abstract mixin class _$ManualCashEntryDraftCopyWith<$Res>
    implements $ManualCashEntryDraftCopyWith<$Res> {
  factory _$ManualCashEntryDraftCopyWith(
    _ManualCashEntryDraft value,
    $Res Function(_ManualCashEntryDraft) _then,
  ) = __$ManualCashEntryDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String accountId,
    DateTime entryDate,
    CashDirection direction,
    Decimal amount,
    String description,
    String? projectId,
  });
}

/// @nodoc
class __$ManualCashEntryDraftCopyWithImpl<$Res>
    implements _$ManualCashEntryDraftCopyWith<$Res> {
  __$ManualCashEntryDraftCopyWithImpl(this._self, this._then);

  final _ManualCashEntryDraft _self;
  final $Res Function(_ManualCashEntryDraft) _then;

  /// Create a copy of ManualCashEntryDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = null,
    Object? entryDate = null,
    Object? direction = null,
    Object? amount = null,
    Object? description = null,
    Object? projectId = freezed,
  }) {
    return _then(
      _ManualCashEntryDraft(
        accountId: null == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        entryDate: null == entryDate
            ? _self.entryDate
            : entryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as CashDirection,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        description: null == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$CashTransferDraft {
  String get fromAccountId;
  String get toAccountId;
  DateTime get transferDate;
  Decimal get amount;
  String? get description;

  /// Create a copy of CashTransferDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashTransferDraftCopyWith<CashTransferDraft> get copyWith =>
      _$CashTransferDraftCopyWithImpl<CashTransferDraft>(
        this as CashTransferDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashTransferDraft &&
            (identical(other.fromAccountId, fromAccountId) ||
                other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId) &&
            (identical(other.transferDate, transferDate) ||
                other.transferDate == transferDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    fromAccountId,
    toAccountId,
    transferDate,
    amount,
    description,
  );

  @override
  String toString() {
    return 'CashTransferDraft(fromAccountId: $fromAccountId, toAccountId: $toAccountId, transferDate: $transferDate, amount: $amount, description: $description)';
  }
}

/// @nodoc
abstract mixin class $CashTransferDraftCopyWith<$Res> {
  factory $CashTransferDraftCopyWith(
    CashTransferDraft value,
    $Res Function(CashTransferDraft) _then,
  ) = _$CashTransferDraftCopyWithImpl;
  @useResult
  $Res call({
    String fromAccountId,
    String toAccountId,
    DateTime transferDate,
    Decimal amount,
    String? description,
  });
}

/// @nodoc
class _$CashTransferDraftCopyWithImpl<$Res>
    implements $CashTransferDraftCopyWith<$Res> {
  _$CashTransferDraftCopyWithImpl(this._self, this._then);

  final CashTransferDraft _self;
  final $Res Function(CashTransferDraft) _then;

  /// Create a copy of CashTransferDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromAccountId = null,
    Object? toAccountId = null,
    Object? transferDate = null,
    Object? amount = null,
    Object? description = freezed,
  }) {
    return _then(
      _self.copyWith(
        fromAccountId: null == fromAccountId
            ? _self.fromAccountId
            : fromAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        toAccountId: null == toAccountId
            ? _self.toAccountId
            : toAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        transferDate: null == transferDate
            ? _self.transferDate
            : transferDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CashTransferDraft].
extension CashTransferDraftPatterns on CashTransferDraft {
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
    TResult Function(_CashTransferDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashTransferDraft() when $default != null:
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
    TResult Function(_CashTransferDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashTransferDraft():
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
    TResult? Function(_CashTransferDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashTransferDraft() when $default != null:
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
      String fromAccountId,
      String toAccountId,
      DateTime transferDate,
      Decimal amount,
      String? description,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashTransferDraft() when $default != null:
        return $default(
          _that.fromAccountId,
          _that.toAccountId,
          _that.transferDate,
          _that.amount,
          _that.description,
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
      String fromAccountId,
      String toAccountId,
      DateTime transferDate,
      Decimal amount,
      String? description,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashTransferDraft():
        return $default(
          _that.fromAccountId,
          _that.toAccountId,
          _that.transferDate,
          _that.amount,
          _that.description,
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
      String fromAccountId,
      String toAccountId,
      DateTime transferDate,
      Decimal amount,
      String? description,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashTransferDraft() when $default != null:
        return $default(
          _that.fromAccountId,
          _that.toAccountId,
          _that.transferDate,
          _that.amount,
          _that.description,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashTransferDraft implements CashTransferDraft {
  const _CashTransferDraft({
    required this.fromAccountId,
    required this.toAccountId,
    required this.transferDate,
    required this.amount,
    this.description,
  });

  @override
  final String fromAccountId;
  @override
  final String toAccountId;
  @override
  final DateTime transferDate;
  @override
  final Decimal amount;
  @override
  final String? description;

  /// Create a copy of CashTransferDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashTransferDraftCopyWith<_CashTransferDraft> get copyWith =>
      __$CashTransferDraftCopyWithImpl<_CashTransferDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashTransferDraft &&
            (identical(other.fromAccountId, fromAccountId) ||
                other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId) &&
            (identical(other.transferDate, transferDate) ||
                other.transferDate == transferDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    fromAccountId,
    toAccountId,
    transferDate,
    amount,
    description,
  );

  @override
  String toString() {
    return 'CashTransferDraft(fromAccountId: $fromAccountId, toAccountId: $toAccountId, transferDate: $transferDate, amount: $amount, description: $description)';
  }
}

/// @nodoc
abstract mixin class _$CashTransferDraftCopyWith<$Res>
    implements $CashTransferDraftCopyWith<$Res> {
  factory _$CashTransferDraftCopyWith(
    _CashTransferDraft value,
    $Res Function(_CashTransferDraft) _then,
  ) = __$CashTransferDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String fromAccountId,
    String toAccountId,
    DateTime transferDate,
    Decimal amount,
    String? description,
  });
}

/// @nodoc
class __$CashTransferDraftCopyWithImpl<$Res>
    implements _$CashTransferDraftCopyWith<$Res> {
  __$CashTransferDraftCopyWithImpl(this._self, this._then);

  final _CashTransferDraft _self;
  final $Res Function(_CashTransferDraft) _then;

  /// Create a copy of CashTransferDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fromAccountId = null,
    Object? toAccountId = null,
    Object? transferDate = null,
    Object? amount = null,
    Object? description = freezed,
  }) {
    return _then(
      _CashTransferDraft(
        fromAccountId: null == fromAccountId
            ? _self.fromAccountId
            : fromAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        toAccountId: null == toAccountId
            ? _self.toAccountId
            : toAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        transferDate: null == transferDate
            ? _self.transferDate
            : transferDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
