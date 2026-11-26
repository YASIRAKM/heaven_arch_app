// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_payment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorPaymentModel {
  String get id;
  String get vendorId;
  @DateOnlyConverter()
  DateTime get paymentDate;
  @DecimalConverter()
  Decimal get amount;
  String get mode;
  String get cashAccountId;
  String? get projectId;
  String? get reference;
  String? get notes;
  String get status;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;

  /// Create a copy of VendorPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorPaymentModelCopyWith<VendorPaymentModel> get copyWith =>
      _$VendorPaymentModelCopyWithImpl<VendorPaymentModel>(
        this as VendorPaymentModel,
        _$identity,
      );

  /// Serializes this VendorPaymentModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorPaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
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
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vendorId,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    projectId,
    reference,
    notes,
    status,
    createdAtUtc,
  );

  @override
  String toString() {
    return 'VendorPaymentModel(id: $id, vendorId: $vendorId, paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, projectId: $projectId, reference: $reference, notes: $notes, status: $status, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class $VendorPaymentModelCopyWith<$Res> {
  factory $VendorPaymentModelCopyWith(
    VendorPaymentModel value,
    $Res Function(VendorPaymentModel) _then,
  ) = _$VendorPaymentModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String vendorId,
    @DateOnlyConverter() DateTime paymentDate,
    @DecimalConverter() Decimal amount,
    String mode,
    String cashAccountId,
    String? projectId,
    String? reference,
    String? notes,
    String status,
    @UtcDateTimeConverter() DateTime createdAtUtc,
  });
}

/// @nodoc
class _$VendorPaymentModelCopyWithImpl<$Res>
    implements $VendorPaymentModelCopyWith<$Res> {
  _$VendorPaymentModelCopyWithImpl(this._self, this._then);

  final VendorPaymentModel _self;
  final $Res Function(VendorPaymentModel) _then;

  /// Create a copy of VendorPaymentModel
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
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
    Object? status = null,
    Object? createdAtUtc = null,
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
                  as String,
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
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
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorPaymentModel].
extension VendorPaymentModelPatterns on VendorPaymentModel {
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
    TResult Function(_VendorPaymentModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentModel() when $default != null:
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
    TResult Function(_VendorPaymentModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentModel():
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
    TResult? Function(_VendorPaymentModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentModel() when $default != null:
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
      @DateOnlyConverter() DateTime paymentDate,
      @DecimalConverter() Decimal amount,
      String mode,
      String cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
      String status,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentModel() when $default != null:
        return $default(
          _that.id,
          _that.vendorId,
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
          _that.notes,
          _that.status,
          _that.createdAtUtc,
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
      @DateOnlyConverter() DateTime paymentDate,
      @DecimalConverter() Decimal amount,
      String mode,
      String cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
      String status,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentModel():
        return $default(
          _that.id,
          _that.vendorId,
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
          _that.notes,
          _that.status,
          _that.createdAtUtc,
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
      @DateOnlyConverter() DateTime paymentDate,
      @DecimalConverter() Decimal amount,
      String mode,
      String cashAccountId,
      String? projectId,
      String? reference,
      String? notes,
      String status,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorPaymentModel() when $default != null:
        return $default(
          _that.id,
          _that.vendorId,
          _that.paymentDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.projectId,
          _that.reference,
          _that.notes,
          _that.status,
          _that.createdAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorPaymentModel extends VendorPaymentModel {
  const _VendorPaymentModel({
    required this.id,
    required this.vendorId,
    @DateOnlyConverter() required this.paymentDate,
    @DecimalConverter() required this.amount,
    required this.mode,
    required this.cashAccountId,
    required this.projectId,
    required this.reference,
    required this.notes,
    required this.status,
    @UtcDateTimeConverter() required this.createdAtUtc,
  }) : super._();
  factory _VendorPaymentModel.fromJson(Map<String, dynamic> json) =>
      _$VendorPaymentModelFromJson(json);

  @override
  final String id;
  @override
  final String vendorId;
  @override
  @DateOnlyConverter()
  final DateTime paymentDate;
  @override
  @DecimalConverter()
  final Decimal amount;
  @override
  final String mode;
  @override
  final String cashAccountId;
  @override
  final String? projectId;
  @override
  final String? reference;
  @override
  final String? notes;
  @override
  final String status;
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;

  /// Create a copy of VendorPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorPaymentModelCopyWith<_VendorPaymentModel> get copyWith =>
      __$VendorPaymentModelCopyWithImpl<_VendorPaymentModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VendorPaymentModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorPaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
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
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vendorId,
    paymentDate,
    amount,
    mode,
    cashAccountId,
    projectId,
    reference,
    notes,
    status,
    createdAtUtc,
  );

  @override
  String toString() {
    return 'VendorPaymentModel(id: $id, vendorId: $vendorId, paymentDate: $paymentDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, projectId: $projectId, reference: $reference, notes: $notes, status: $status, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$VendorPaymentModelCopyWith<$Res>
    implements $VendorPaymentModelCopyWith<$Res> {
  factory _$VendorPaymentModelCopyWith(
    _VendorPaymentModel value,
    $Res Function(_VendorPaymentModel) _then,
  ) = __$VendorPaymentModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String vendorId,
    @DateOnlyConverter() DateTime paymentDate,
    @DecimalConverter() Decimal amount,
    String mode,
    String cashAccountId,
    String? projectId,
    String? reference,
    String? notes,
    String status,
    @UtcDateTimeConverter() DateTime createdAtUtc,
  });
}

/// @nodoc
class __$VendorPaymentModelCopyWithImpl<$Res>
    implements _$VendorPaymentModelCopyWith<$Res> {
  __$VendorPaymentModelCopyWithImpl(this._self, this._then);

  final _VendorPaymentModel _self;
  final $Res Function(_VendorPaymentModel) _then;

  /// Create a copy of VendorPaymentModel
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
    Object? projectId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
    Object? status = null,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _VendorPaymentModel(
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
                  as String,
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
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
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
