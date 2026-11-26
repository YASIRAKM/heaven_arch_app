// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorPayment {
  String get id;
  String get vendorId;

  /// Date-only.
  DateTime get paymentDate;
  Decimal get amount;
  PaymentMode get mode;
  String get cashAccountId;
  RecordStatus get status;
  DateTime get createdAtUtc;
  String? get projectId;
  String? get reference;
  String? get notes;

  /// Create a copy of VendorPayment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorPaymentCopyWith<VendorPayment> get copyWith =>
      _$VendorPaymentCopyWithImpl<VendorPayment>(
        this as VendorPayment,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorPayment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vendorId,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    status,
    createdAtUtc,
    projectId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'VendorPayment(id: $id, vendorId: $vendorId, paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, status: $status, createdAtUtc: $createdAtUtc, projectId: $projectId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VendorPaymentCopyWith<$Res> {
  factory $VendorPaymentCopyWith(
    VendorPayment value,
    $Res Function(VendorPayment) _then,
  ) = _$VendorPaymentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String vendorId,
    DateTime paymentDate,
    Decimal amount,
    PaymentMode mode,
    String cashAccountId,
    RecordStatus status,
    DateTime createdAtUtc,
    String? projectId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class _$VendorPaymentCopyWithImpl<$Res>
    implements $VendorPaymentCopyWith<$Res> {
  _$VendorPaymentCopyWithImpl(this._self, this._then);

  final VendorPayment _self;
  final $Res Function(VendorPayment) _then;

  /// Create a copy of VendorPayment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vendorId = null,
    Object? paymentDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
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
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as RecordStatus,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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

/// Adds pattern-matching-related methods to [VendorPayment].
extension VendorPaymentPatterns on VendorPayment {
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
    TResult Function(_VendorPayment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPayment() when $default != null:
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
    TResult Function(_VendorPayment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPayment():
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
    TResult? Function(_VendorPayment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPayment() when $default != null:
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
      String vendorId,
      DateTime paymentDate,
      Decimal amount,
      PaymentMode mode,
      String cashAccountId,
      RecordStatus status,
      DateTime createdAtUtc,
      String? projectId,
      String? reference,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPayment() when $default != null:
        return $default(
          _that.id,
          _that.vendorId,
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.status,
          _that.createdAtUtc,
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
      String id,
      String vendorId,
      DateTime paymentDate,
      Decimal amount,
      PaymentMode mode,
      String cashAccountId,
      RecordStatus status,
      DateTime createdAtUtc,
      String? projectId,
      String? reference,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPayment():
        return $default(
          _that.id,
          _that.vendorId,
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.status,
          _that.createdAtUtc,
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
      String id,
      String vendorId,
      DateTime paymentDate,
      Decimal amount,
      PaymentMode mode,
      String cashAccountId,
      RecordStatus status,
      DateTime createdAtUtc,
      String? projectId,
      String? reference,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPayment() when $default != null:
        return $default(
          _that.id,
          _that.vendorId,
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.status,
          _that.createdAtUtc,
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

class _VendorPayment implements VendorPayment {
  const _VendorPayment({
    required this.id,
    required this.vendorId,
    required this.paymentDate,
    required this.amount,
    required this.mode,
    required this.cashAccountId,
    required this.status,
    required this.createdAtUtc,
    this.projectId,
    this.reference,
    this.notes,
  });

  @override
  final String id;
  @override
  final String vendorId;

  /// Date-only.
  @override
  final DateTime paymentDate;
  @override
  final Decimal amount;
  @override
  final PaymentMode mode;
  @override
  final String cashAccountId;
  @override
  final RecordStatus status;
  @override
  final DateTime createdAtUtc;
  @override
  final String? projectId;
  @override
  final String? reference;
  @override
  final String? notes;

  /// Create a copy of VendorPayment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorPaymentCopyWith<_VendorPayment> get copyWith =>
      __$VendorPaymentCopyWithImpl<_VendorPayment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorPayment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vendorId,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    status,
    createdAtUtc,
    projectId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'VendorPayment(id: $id, vendorId: $vendorId, paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, status: $status, createdAtUtc: $createdAtUtc, projectId: $projectId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VendorPaymentCopyWith<$Res>
    implements $VendorPaymentCopyWith<$Res> {
  factory _$VendorPaymentCopyWith(
    _VendorPayment value,
    $Res Function(_VendorPayment) _then,
  ) = __$VendorPaymentCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String vendorId,
    DateTime paymentDate,
    Decimal amount,
    PaymentMode mode,
    String cashAccountId,
    RecordStatus status,
    DateTime createdAtUtc,
    String? projectId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class __$VendorPaymentCopyWithImpl<$Res>
    implements _$VendorPaymentCopyWith<$Res> {
  __$VendorPaymentCopyWithImpl(this._self, this._then);

  final _VendorPayment _self;
  final $Res Function(_VendorPayment) _then;

  /// Create a copy of VendorPayment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? vendorId = null,
    Object? paymentDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _VendorPayment(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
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
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as RecordStatus,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
