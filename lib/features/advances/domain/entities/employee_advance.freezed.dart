// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_advance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmployeeAdvance {
  String get id;
  String get employeeId;
  DateTime get advanceDate;
  Decimal get amount;
  AdvanceStatus get status;
  String get cashAccountId;
  DateTime get createdAtUtc;
  String? get reason;
  String? get recoveredInPaymentId;

  /// Create a copy of EmployeeAdvance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmployeeAdvanceCopyWith<EmployeeAdvance> get copyWith =>
      _$EmployeeAdvanceCopyWithImpl<EmployeeAdvance>(
        this as EmployeeAdvance,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmployeeAdvance &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.advanceDate, advanceDate) ||
                other.advanceDate == advanceDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.recoveredInPaymentId, recoveredInPaymentId) ||
                other.recoveredInPaymentId == recoveredInPaymentId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeId,
    advanceDate,
    amount,
    status,
    cashAccountId,
    createdAtUtc,
    reason,
    recoveredInPaymentId,
  );

  @override
  String toString() {
    return 'EmployeeAdvance(id: $id, employeeId: $employeeId, advanceDate: $advanceDate, amount: $amount, status: $status, cashAccountId: $cashAccountId, createdAtUtc: $createdAtUtc, reason: $reason, recoveredInPaymentId: $recoveredInPaymentId)';
  }
}

/// @nodoc
abstract mixin class $EmployeeAdvanceCopyWith<$Res> {
  factory $EmployeeAdvanceCopyWith(
    EmployeeAdvance value,
    $Res Function(EmployeeAdvance) _then,
  ) = _$EmployeeAdvanceCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String employeeId,
    DateTime advanceDate,
    Decimal amount,
    AdvanceStatus status,
    String cashAccountId,
    DateTime createdAtUtc,
    String? reason,
    String? recoveredInPaymentId,
  });
}

/// @nodoc
class _$EmployeeAdvanceCopyWithImpl<$Res>
    implements $EmployeeAdvanceCopyWith<$Res> {
  _$EmployeeAdvanceCopyWithImpl(this._self, this._then);

  final EmployeeAdvance _self;
  final $Res Function(EmployeeAdvance) _then;

  /// Create a copy of EmployeeAdvance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? advanceDate = null,
    Object? amount = null,
    Object? status = null,
    Object? cashAccountId = null,
    Object? createdAtUtc = null,
    Object? reason = freezed,
    Object? recoveredInPaymentId = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        advanceDate: null == advanceDate
            ? _self.advanceDate
            : advanceDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AdvanceStatus,
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        recoveredInPaymentId: freezed == recoveredInPaymentId
            ? _self.recoveredInPaymentId
            : recoveredInPaymentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [EmployeeAdvance].
extension EmployeeAdvancePatterns on EmployeeAdvance {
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
    TResult Function(_EmployeeAdvance value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvance() when $default != null:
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
    TResult Function(_EmployeeAdvance value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvance():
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
    TResult? Function(_EmployeeAdvance value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvance() when $default != null:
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
      String employeeId,
      DateTime advanceDate,
      Decimal amount,
      AdvanceStatus status,
      String cashAccountId,
      DateTime createdAtUtc,
      String? reason,
      String? recoveredInPaymentId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvance() when $default != null:
        return $default(
          _that.id,
          _that.employeeId,
          _that.advanceDate,
          _that.amount,
          _that.status,
          _that.cashAccountId,
          _that.createdAtUtc,
          _that.reason,
          _that.recoveredInPaymentId,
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
      String employeeId,
      DateTime advanceDate,
      Decimal amount,
      AdvanceStatus status,
      String cashAccountId,
      DateTime createdAtUtc,
      String? reason,
      String? recoveredInPaymentId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvance():
        return $default(
          _that.id,
          _that.employeeId,
          _that.advanceDate,
          _that.amount,
          _that.status,
          _that.cashAccountId,
          _that.createdAtUtc,
          _that.reason,
          _that.recoveredInPaymentId,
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
      String employeeId,
      DateTime advanceDate,
      Decimal amount,
      AdvanceStatus status,
      String cashAccountId,
      DateTime createdAtUtc,
      String? reason,
      String? recoveredInPaymentId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvance() when $default != null:
        return $default(
          _that.id,
          _that.employeeId,
          _that.advanceDate,
          _that.amount,
          _that.status,
          _that.cashAccountId,
          _that.createdAtUtc,
          _that.reason,
          _that.recoveredInPaymentId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EmployeeAdvance extends EmployeeAdvance {
  const _EmployeeAdvance({
    required this.id,
    required this.employeeId,
    required this.advanceDate,
    required this.amount,
    required this.status,
    required this.cashAccountId,
    required this.createdAtUtc,
    this.reason,
    this.recoveredInPaymentId,
  }) : super._();

  @override
  final String id;
  @override
  final String employeeId;
  @override
  final DateTime advanceDate;
  @override
  final Decimal amount;
  @override
  final AdvanceStatus status;
  @override
  final String cashAccountId;
  @override
  final DateTime createdAtUtc;
  @override
  final String? reason;
  @override
  final String? recoveredInPaymentId;

  /// Create a copy of EmployeeAdvance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmployeeAdvanceCopyWith<_EmployeeAdvance> get copyWith =>
      __$EmployeeAdvanceCopyWithImpl<_EmployeeAdvance>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EmployeeAdvance &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.advanceDate, advanceDate) ||
                other.advanceDate == advanceDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.recoveredInPaymentId, recoveredInPaymentId) ||
                other.recoveredInPaymentId == recoveredInPaymentId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeId,
    advanceDate,
    amount,
    status,
    cashAccountId,
    createdAtUtc,
    reason,
    recoveredInPaymentId,
  );

  @override
  String toString() {
    return 'EmployeeAdvance(id: $id, employeeId: $employeeId, advanceDate: $advanceDate, amount: $amount, status: $status, cashAccountId: $cashAccountId, createdAtUtc: $createdAtUtc, reason: $reason, recoveredInPaymentId: $recoveredInPaymentId)';
  }
}

/// @nodoc
abstract mixin class _$EmployeeAdvanceCopyWith<$Res>
    implements $EmployeeAdvanceCopyWith<$Res> {
  factory _$EmployeeAdvanceCopyWith(
    _EmployeeAdvance value,
    $Res Function(_EmployeeAdvance) _then,
  ) = __$EmployeeAdvanceCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String employeeId,
    DateTime advanceDate,
    Decimal amount,
    AdvanceStatus status,
    String cashAccountId,
    DateTime createdAtUtc,
    String? reason,
    String? recoveredInPaymentId,
  });
}

/// @nodoc
class __$EmployeeAdvanceCopyWithImpl<$Res>
    implements _$EmployeeAdvanceCopyWith<$Res> {
  __$EmployeeAdvanceCopyWithImpl(this._self, this._then);

  final _EmployeeAdvance _self;
  final $Res Function(_EmployeeAdvance) _then;

  /// Create a copy of EmployeeAdvance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? advanceDate = null,
    Object? amount = null,
    Object? status = null,
    Object? cashAccountId = null,
    Object? createdAtUtc = null,
    Object? reason = freezed,
    Object? recoveredInPaymentId = freezed,
  }) {
    return _then(
      _EmployeeAdvance(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        advanceDate: null == advanceDate
            ? _self.advanceDate
            : advanceDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AdvanceStatus,
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        recoveredInPaymentId: freezed == recoveredInPaymentId
            ? _self.recoveredInPaymentId
            : recoveredInPaymentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$EmployeeAdvanceDraft {
  DateTime get advanceDate;
  Decimal get amount;
  String? get reason;
  String? get cashAccountId;

  /// Create a copy of EmployeeAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmployeeAdvanceDraftCopyWith<EmployeeAdvanceDraft> get copyWith =>
      _$EmployeeAdvanceDraftCopyWithImpl<EmployeeAdvanceDraft>(
        this as EmployeeAdvanceDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmployeeAdvanceDraft &&
            (identical(other.advanceDate, advanceDate) ||
                other.advanceDate == advanceDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, advanceDate, amount, reason, cashAccountId);

  @override
  String toString() {
    return 'EmployeeAdvanceDraft(advanceDate: $advanceDate, amount: $amount, reason: $reason, cashAccountId: $cashAccountId)';
  }
}

/// @nodoc
abstract mixin class $EmployeeAdvanceDraftCopyWith<$Res> {
  factory $EmployeeAdvanceDraftCopyWith(
    EmployeeAdvanceDraft value,
    $Res Function(EmployeeAdvanceDraft) _then,
  ) = _$EmployeeAdvanceDraftCopyWithImpl;
  @useResult
  $Res call({
    DateTime advanceDate,
    Decimal amount,
    String? reason,
    String? cashAccountId,
  });
}

/// @nodoc
class _$EmployeeAdvanceDraftCopyWithImpl<$Res>
    implements $EmployeeAdvanceDraftCopyWith<$Res> {
  _$EmployeeAdvanceDraftCopyWithImpl(this._self, this._then);

  final EmployeeAdvanceDraft _self;
  final $Res Function(EmployeeAdvanceDraft) _then;

  /// Create a copy of EmployeeAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? advanceDate = null,
    Object? amount = null,
    Object? reason = freezed,
    Object? cashAccountId = freezed,
  }) {
    return _then(
      _self.copyWith(
        advanceDate: null == advanceDate
            ? _self.advanceDate
            : advanceDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [EmployeeAdvanceDraft].
extension EmployeeAdvanceDraftPatterns on EmployeeAdvanceDraft {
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
    TResult Function(_EmployeeAdvanceDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvanceDraft() when $default != null:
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
    TResult Function(_EmployeeAdvanceDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvanceDraft():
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
    TResult? Function(_EmployeeAdvanceDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvanceDraft() when $default != null:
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
      DateTime advanceDate,
      Decimal amount,
      String? reason,
      String? cashAccountId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvanceDraft() when $default != null:
        return $default(
          _that.advanceDate,
          _that.amount,
          _that.reason,
          _that.cashAccountId,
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
      DateTime advanceDate,
      Decimal amount,
      String? reason,
      String? cashAccountId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvanceDraft():
        return $default(
          _that.advanceDate,
          _that.amount,
          _that.reason,
          _that.cashAccountId,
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
      DateTime advanceDate,
      Decimal amount,
      String? reason,
      String? cashAccountId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmployeeAdvanceDraft() when $default != null:
        return $default(
          _that.advanceDate,
          _that.amount,
          _that.reason,
          _that.cashAccountId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EmployeeAdvanceDraft implements EmployeeAdvanceDraft {
  const _EmployeeAdvanceDraft({
    required this.advanceDate,
    required this.amount,
    this.reason,
    this.cashAccountId,
  });

  @override
  final DateTime advanceDate;
  @override
  final Decimal amount;
  @override
  final String? reason;
  @override
  final String? cashAccountId;

  /// Create a copy of EmployeeAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmployeeAdvanceDraftCopyWith<_EmployeeAdvanceDraft> get copyWith =>
      __$EmployeeAdvanceDraftCopyWithImpl<_EmployeeAdvanceDraft>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EmployeeAdvanceDraft &&
            (identical(other.advanceDate, advanceDate) ||
                other.advanceDate == advanceDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, advanceDate, amount, reason, cashAccountId);

  @override
  String toString() {
    return 'EmployeeAdvanceDraft(advanceDate: $advanceDate, amount: $amount, reason: $reason, cashAccountId: $cashAccountId)';
  }
}

/// @nodoc
abstract mixin class _$EmployeeAdvanceDraftCopyWith<$Res>
    implements $EmployeeAdvanceDraftCopyWith<$Res> {
  factory _$EmployeeAdvanceDraftCopyWith(
    _EmployeeAdvanceDraft value,
    $Res Function(_EmployeeAdvanceDraft) _then,
  ) = __$EmployeeAdvanceDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime advanceDate,
    Decimal amount,
    String? reason,
    String? cashAccountId,
  });
}

/// @nodoc
class __$EmployeeAdvanceDraftCopyWithImpl<$Res>
    implements _$EmployeeAdvanceDraftCopyWith<$Res> {
  __$EmployeeAdvanceDraftCopyWithImpl(this._self, this._then);

  final _EmployeeAdvanceDraft _self;
  final $Res Function(_EmployeeAdvanceDraft) _then;

  /// Create a copy of EmployeeAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? advanceDate = null,
    Object? amount = null,
    Object? reason = freezed,
    Object? cashAccountId = freezed,
  }) {
    return _then(
      _EmployeeAdvanceDraft(
        advanceDate: null == advanceDate
            ? _self.advanceDate
            : advanceDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
