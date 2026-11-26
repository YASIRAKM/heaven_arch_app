// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_payment_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorPaymentDraft {
  /// Date-only (`DateTime.utc(y, m, d)`).
  DateTime get paymentDate;
  Decimal get amount;
  PaymentMode get mode;
  String? get cashAccountId;

  /// Optional project attribution. The vendor payment screen does not set
  /// it: UX §4.11 allows attribution only when the source has a project.
  String? get projectId;
  String? get reference;
  String? get notes;

  /// Create a copy of VendorPaymentDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorPaymentDraftCopyWith<VendorPaymentDraft> get copyWith =>
      _$VendorPaymentDraftCopyWithImpl<VendorPaymentDraft>(
        this as VendorPaymentDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorPaymentDraft &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    projectId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'VendorPaymentDraft(paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, projectId: $projectId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VendorPaymentDraftCopyWith<$Res> {
  factory $VendorPaymentDraftCopyWith(
    VendorPaymentDraft value,
    $Res Function(VendorPaymentDraft) _then,
  ) = _$VendorPaymentDraftCopyWithImpl;
  @useResult
  $Res call({
    DateTime paymentDate,
    Decimal amount,
    PaymentMode mode,
    String? cashAccountId,
    String? projectId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class _$VendorPaymentDraftCopyWithImpl<$Res>
    implements $VendorPaymentDraftCopyWith<$Res> {
  _$VendorPaymentDraftCopyWithImpl(this._self, this._then);

  final VendorPaymentDraft _self;
  final $Res Function(VendorPaymentDraft) _then;

  /// Create a copy of VendorPaymentDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = freezed,
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        paymentDate: null == paymentDate
            ? _self.paymentDate
            : paymentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PaymentMode,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reference: freezed == reference
            ? _self.reference
            : reference // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorPaymentDraft].
extension VendorPaymentDraftPatterns on VendorPaymentDraft {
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
    TResult Function(_VendorPaymentDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentDraft() when $default != null:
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
    TResult Function(_VendorPaymentDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentDraft():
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
    TResult? Function(_VendorPaymentDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentDraft() when $default != null:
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
      DateTime paymentDate,
      Decimal amount,
      PaymentMode mode,
      String? cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentDraft() when $default != null:
        return $default(
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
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
      DateTime paymentDate,
      Decimal amount,
      PaymentMode mode,
      String? cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentDraft():
        return $default(
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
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
      DateTime paymentDate,
      Decimal amount,
      PaymentMode mode,
      String? cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentDraft() when $default != null:
        return $default(
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VendorPaymentDraft implements VendorPaymentDraft {
  const _VendorPaymentDraft({
    required this.paymentDate,
    required this.amount,
    required this.mode,
    this.cashAccountId,
    this.projectId,
    this.reference,
    this.notes,
  });

  /// Date-only (`DateTime.utc(y, m, d)`).
  @override
  final DateTime paymentDate;
  @override
  final Decimal amount;
  @override
  final PaymentMode mode;
  @override
  final String? cashAccountId;

  /// Optional project attribution. The vendor payment screen does not set
  /// it: UX §4.11 allows attribution only when the source has a project.
  @override
  final String? projectId;
  @override
  final String? reference;
  @override
  final String? notes;

  /// Create a copy of VendorPaymentDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorPaymentDraftCopyWith<_VendorPaymentDraft> get copyWith =>
      __$VendorPaymentDraftCopyWithImpl<_VendorPaymentDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorPaymentDraft &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    projectId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'VendorPaymentDraft(paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, projectId: $projectId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VendorPaymentDraftCopyWith<$Res>
    implements $VendorPaymentDraftCopyWith<$Res> {
  factory _$VendorPaymentDraftCopyWith(
    _VendorPaymentDraft value,
    $Res Function(_VendorPaymentDraft) _then,
  ) = __$VendorPaymentDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime paymentDate,
    Decimal amount,
    PaymentMode mode,
    String? cashAccountId,
    String? projectId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class __$VendorPaymentDraftCopyWithImpl<$Res>
    implements _$VendorPaymentDraftCopyWith<$Res> {
  __$VendorPaymentDraftCopyWithImpl(this._self, this._then);

  final _VendorPaymentDraft _self;
  final $Res Function(_VendorPaymentDraft) _then;

  /// Create a copy of VendorPaymentDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = freezed,
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _VendorPaymentDraft(
        paymentDate: null == paymentDate
            ? _self.paymentDate
            : paymentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PaymentMode,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reference: freezed == reference
            ? _self.reference
            : reference // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
