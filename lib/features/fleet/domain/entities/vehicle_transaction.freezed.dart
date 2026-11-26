// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehicle_transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VehicleTransaction {
  String get id;
  String get vehicleId;

  /// Date only, held as `DateTime.utc(y, m, d)`.
  DateTime get transactionDate;
  VehicleTransactionDirection get direction;
  VehicleTransactionCategory get category;
  Decimal get amount;
  String get cashAccountId;
  PaymentMode get mode;
  RecordStatus get status;
  DateTime get createdAtUtc;
  String? get projectId;
  String? get attachmentId;
  String? get description;

  /// Create a copy of VehicleTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleTransactionCopyWith<VehicleTransaction> get copyWith =>
      _$VehicleTransactionCopyWithImpl<VehicleTransaction>(
        this as VehicleTransaction,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleTransaction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vehicleId,
    transactionDate,
    direction,
    category,
    amount,
    cashAccountId,
    mode,
    status,
    createdAtUtc,
    projectId,
    attachmentId,
    description,
  );

  @override
  String toString() {
    return 'VehicleTransaction(id: $id, vehicleId: $vehicleId, transactionDate: $transactionDate, direction: $direction, category: $category, amount: $amount, cashAccountId: $cashAccountId, mode: $mode, status: $status, createdAtUtc: $createdAtUtc, projectId: $projectId, attachmentId: $attachmentId, description: $description)';
  }
}

/// @nodoc
abstract mixin class $VehicleTransactionCopyWith<$Res> {
  factory $VehicleTransactionCopyWith(
    VehicleTransaction value,
    $Res Function(VehicleTransaction) _then,
  ) = _$VehicleTransactionCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String vehicleId,
    DateTime transactionDate,
    VehicleTransactionDirection direction,
    VehicleTransactionCategory category,
    Decimal amount,
    String cashAccountId,
    PaymentMode mode,
    RecordStatus status,
    DateTime createdAtUtc,
    String? projectId,
    String? attachmentId,
    String? description,
  });
}

/// @nodoc
class _$VehicleTransactionCopyWithImpl<$Res>
    implements $VehicleTransactionCopyWith<$Res> {
  _$VehicleTransactionCopyWithImpl(this._self, this._then);

  final VehicleTransaction _self;
  final $Res Function(VehicleTransaction) _then;

  /// Create a copy of VehicleTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? transactionDate = null,
    Object? direction = null,
    Object? category = null,
    Object? amount = null,
    Object? cashAccountId = null,
    Object? mode = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? projectId = freezed,
    Object? attachmentId = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionDate: null == transactionDate
            ? _self.transactionDate
            : transactionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDirection,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionCategory,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PaymentMode,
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
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VehicleTransaction].
extension VehicleTransactionPatterns on VehicleTransaction {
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
    TResult Function(_VehicleTransaction value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleTransaction() when $default != null:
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
    TResult Function(_VehicleTransaction value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransaction():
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
    TResult? Function(_VehicleTransaction value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransaction() when $default != null:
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
      String vehicleId,
      DateTime transactionDate,
      VehicleTransactionDirection direction,
      VehicleTransactionCategory category,
      Decimal amount,
      String cashAccountId,
      PaymentMode mode,
      RecordStatus status,
      DateTime createdAtUtc,
      String? projectId,
      String? attachmentId,
      String? description,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleTransaction() when $default != null:
        return $default(
          _that.id,
          _that.vehicleId,
          _that.transactionDate,
          _that.direction,
          _that.category,
          _that.amount,
          _that.cashAccountId,
          _that.mode,
          _that.status,
          _that.createdAtUtc,
          _that.projectId,
          _that.attachmentId,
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
      String id,
      String vehicleId,
      DateTime transactionDate,
      VehicleTransactionDirection direction,
      VehicleTransactionCategory category,
      Decimal amount,
      String cashAccountId,
      PaymentMode mode,
      RecordStatus status,
      DateTime createdAtUtc,
      String? projectId,
      String? attachmentId,
      String? description,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransaction():
        return $default(
          _that.id,
          _that.vehicleId,
          _that.transactionDate,
          _that.direction,
          _that.category,
          _that.amount,
          _that.cashAccountId,
          _that.mode,
          _that.status,
          _that.createdAtUtc,
          _that.projectId,
          _that.attachmentId,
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
      String id,
      String vehicleId,
      DateTime transactionDate,
      VehicleTransactionDirection direction,
      VehicleTransactionCategory category,
      Decimal amount,
      String cashAccountId,
      PaymentMode mode,
      RecordStatus status,
      DateTime createdAtUtc,
      String? projectId,
      String? attachmentId,
      String? description,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleTransaction() when $default != null:
        return $default(
          _that.id,
          _that.vehicleId,
          _that.transactionDate,
          _that.direction,
          _that.category,
          _that.amount,
          _that.cashAccountId,
          _that.mode,
          _that.status,
          _that.createdAtUtc,
          _that.projectId,
          _that.attachmentId,
          _that.description,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VehicleTransaction extends VehicleTransaction {
  const _VehicleTransaction({
    required this.id,
    required this.vehicleId,
    required this.transactionDate,
    required this.direction,
    required this.category,
    required this.amount,
    required this.cashAccountId,
    required this.mode,
    required this.status,
    required this.createdAtUtc,
    this.projectId,
    this.attachmentId,
    this.description,
  }) : super._();

  @override
  final String id;
  @override
  final String vehicleId;

  /// Date only, held as `DateTime.utc(y, m, d)`.
  @override
  final DateTime transactionDate;
  @override
  final VehicleTransactionDirection direction;
  @override
  final VehicleTransactionCategory category;
  @override
  final Decimal amount;
  @override
  final String cashAccountId;
  @override
  final PaymentMode mode;
  @override
  final RecordStatus status;
  @override
  final DateTime createdAtUtc;
  @override
  final String? projectId;
  @override
  final String? attachmentId;
  @override
  final String? description;

  /// Create a copy of VehicleTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleTransactionCopyWith<_VehicleTransaction> get copyWith =>
      __$VehicleTransactionCopyWithImpl<_VehicleTransaction>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleTransaction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vehicleId,
    transactionDate,
    direction,
    category,
    amount,
    cashAccountId,
    mode,
    status,
    createdAtUtc,
    projectId,
    attachmentId,
    description,
  );

  @override
  String toString() {
    return 'VehicleTransaction(id: $id, vehicleId: $vehicleId, transactionDate: $transactionDate, direction: $direction, category: $category, amount: $amount, cashAccountId: $cashAccountId, mode: $mode, status: $status, createdAtUtc: $createdAtUtc, projectId: $projectId, attachmentId: $attachmentId, description: $description)';
  }
}

/// @nodoc
abstract mixin class _$VehicleTransactionCopyWith<$Res>
    implements $VehicleTransactionCopyWith<$Res> {
  factory _$VehicleTransactionCopyWith(
    _VehicleTransaction value,
    $Res Function(_VehicleTransaction) _then,
  ) = __$VehicleTransactionCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String vehicleId,
    DateTime transactionDate,
    VehicleTransactionDirection direction,
    VehicleTransactionCategory category,
    Decimal amount,
    String cashAccountId,
    PaymentMode mode,
    RecordStatus status,
    DateTime createdAtUtc,
    String? projectId,
    String? attachmentId,
    String? description,
  });
}

/// @nodoc
class __$VehicleTransactionCopyWithImpl<$Res>
    implements _$VehicleTransactionCopyWith<$Res> {
  __$VehicleTransactionCopyWithImpl(this._self, this._then);

  final _VehicleTransaction _self;
  final $Res Function(_VehicleTransaction) _then;

  /// Create a copy of VehicleTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? transactionDate = null,
    Object? direction = null,
    Object? category = null,
    Object? amount = null,
    Object? cashAccountId = null,
    Object? mode = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? projectId = freezed,
    Object? attachmentId = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _VehicleTransaction(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionDate: null == transactionDate
            ? _self.transactionDate
            : transactionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionDirection,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionCategory,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashAccountId: null == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PaymentMode,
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
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
