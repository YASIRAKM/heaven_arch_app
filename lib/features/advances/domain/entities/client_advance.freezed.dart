// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_advance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientAdvance {
  String get id;
  String get projectId;
  DateTime get receivedDate;
  Decimal get amount;
  PaymentMode get mode;
  String get cashAccountId;
  RecordStatus get status;
  DateTime get createdAtUtc;
  String? get reference;
  String? get notes;

  /// Create a copy of ClientAdvance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientAdvanceCopyWith<ClientAdvance> get copyWith =>
      _$ClientAdvanceCopyWithImpl<ClientAdvance>(
        this as ClientAdvance,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClientAdvance &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.receivedDate, receivedDate) ||
                other.receivedDate == receivedDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    projectId,
    receivedDate,
    amount,
    mode,
    cashAccountId,
    status,
    createdAtUtc,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'ClientAdvance(id: $id, projectId: $projectId, receivedDate: $receivedDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, status: $status, createdAtUtc: $createdAtUtc, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $ClientAdvanceCopyWith<$Res> {
  factory $ClientAdvanceCopyWith(
    ClientAdvance value,
    $Res Function(ClientAdvance) _then,
  ) = _$ClientAdvanceCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String projectId,
    DateTime receivedDate,
    Decimal amount,
    PaymentMode mode,
    String cashAccountId,
    RecordStatus status,
    DateTime createdAtUtc,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class _$ClientAdvanceCopyWithImpl<$Res>
    implements $ClientAdvanceCopyWith<$Res> {
  _$ClientAdvanceCopyWithImpl(this._self, this._then);

  final ClientAdvance _self;
  final $Res Function(ClientAdvance) _then;

  /// Create a copy of ClientAdvance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? receivedDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        receivedDate: null == receivedDate
            ? _self.receivedDate
            : receivedDate // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [ClientAdvance].
extension ClientAdvancePatterns on ClientAdvance {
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
    TResult Function(_ClientAdvance value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientAdvance() when $default != null:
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
    TResult Function(_ClientAdvance value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvance():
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
    TResult? Function(_ClientAdvance value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvance() when $default != null:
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
      String projectId,
      DateTime receivedDate,
      Decimal amount,
      PaymentMode mode,
      String cashAccountId,
      RecordStatus status,
      DateTime createdAtUtc,
      String? reference,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientAdvance() when $default != null:
        return $default(
          _that.id,
          _that.projectId,
          _that.receivedDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.status,
          _that.createdAtUtc,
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
      String projectId,
      DateTime receivedDate,
      Decimal amount,
      PaymentMode mode,
      String cashAccountId,
      RecordStatus status,
      DateTime createdAtUtc,
      String? reference,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvance():
        return $default(
          _that.id,
          _that.projectId,
          _that.receivedDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.status,
          _that.createdAtUtc,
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
      String projectId,
      DateTime receivedDate,
      Decimal amount,
      PaymentMode mode,
      String cashAccountId,
      RecordStatus status,
      DateTime createdAtUtc,
      String? reference,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvance() when $default != null:
        return $default(
          _that.id,
          _that.projectId,
          _that.receivedDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.status,
          _that.createdAtUtc,
          _that.reference,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ClientAdvance implements ClientAdvance {
  const _ClientAdvance({
    required this.id,
    required this.projectId,
    required this.receivedDate,
    required this.amount,
    required this.mode,
    required this.cashAccountId,
    required this.status,
    required this.createdAtUtc,
    this.reference,
    this.notes,
  });

  @override
  final String id;
  @override
  final String projectId;
  @override
  final DateTime receivedDate;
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
  final String? reference;
  @override
  final String? notes;

  /// Create a copy of ClientAdvance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientAdvanceCopyWith<_ClientAdvance> get copyWith =>
      __$ClientAdvanceCopyWithImpl<_ClientAdvance>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClientAdvance &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.receivedDate, receivedDate) ||
                other.receivedDate == receivedDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    projectId,
    receivedDate,
    amount,
    mode,
    cashAccountId,
    status,
    createdAtUtc,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'ClientAdvance(id: $id, projectId: $projectId, receivedDate: $receivedDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, status: $status, createdAtUtc: $createdAtUtc, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$ClientAdvanceCopyWith<$Res>
    implements $ClientAdvanceCopyWith<$Res> {
  factory _$ClientAdvanceCopyWith(
    _ClientAdvance value,
    $Res Function(_ClientAdvance) _then,
  ) = __$ClientAdvanceCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String projectId,
    DateTime receivedDate,
    Decimal amount,
    PaymentMode mode,
    String cashAccountId,
    RecordStatus status,
    DateTime createdAtUtc,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class __$ClientAdvanceCopyWithImpl<$Res>
    implements _$ClientAdvanceCopyWith<$Res> {
  __$ClientAdvanceCopyWithImpl(this._self, this._then);

  final _ClientAdvance _self;
  final $Res Function(_ClientAdvance) _then;

  /// Create a copy of ClientAdvance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? receivedDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = null,
    Object? status = null,
    Object? createdAtUtc = null,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _ClientAdvance(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        receivedDate: null == receivedDate
            ? _self.receivedDate
            : receivedDate // ignore: cast_nullable_to_non_nullable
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

/// @nodoc
mixin _$ClientAdvanceDraft {
  DateTime get receivedDate;
  Decimal get amount;
  PaymentMode get mode;
  String? get cashAccountId;
  String? get reference;
  String? get notes;

  /// Create a copy of ClientAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientAdvanceDraftCopyWith<ClientAdvanceDraft> get copyWith =>
      _$ClientAdvanceDraftCopyWithImpl<ClientAdvanceDraft>(
        this as ClientAdvanceDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClientAdvanceDraft &&
            (identical(other.receivedDate, receivedDate) ||
                other.receivedDate == receivedDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    receivedDate,
    amount,
    mode,
    cashAccountId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'ClientAdvanceDraft(receivedDate: $receivedDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $ClientAdvanceDraftCopyWith<$Res> {
  factory $ClientAdvanceDraftCopyWith(
    ClientAdvanceDraft value,
    $Res Function(ClientAdvanceDraft) _then,
  ) = _$ClientAdvanceDraftCopyWithImpl;
  @useResult
  $Res call({
    DateTime receivedDate,
    Decimal amount,
    PaymentMode mode,
    String? cashAccountId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class _$ClientAdvanceDraftCopyWithImpl<$Res>
    implements $ClientAdvanceDraftCopyWith<$Res> {
  _$ClientAdvanceDraftCopyWithImpl(this._self, this._then);

  final ClientAdvanceDraft _self;
  final $Res Function(ClientAdvanceDraft) _then;

  /// Create a copy of ClientAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? receivedDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        receivedDate: null == receivedDate
            ? _self.receivedDate
            : receivedDate // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [ClientAdvanceDraft].
extension ClientAdvanceDraftPatterns on ClientAdvanceDraft {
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
    TResult Function(_ClientAdvanceDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientAdvanceDraft() when $default != null:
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
    TResult Function(_ClientAdvanceDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvanceDraft():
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
    TResult? Function(_ClientAdvanceDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvanceDraft() when $default != null:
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
      DateTime receivedDate,
      Decimal amount,
      PaymentMode mode,
      String? cashAccountId,
      String? reference,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientAdvanceDraft() when $default != null:
        return $default(
          _that.receivedDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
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
      DateTime receivedDate,
      Decimal amount,
      PaymentMode mode,
      String? cashAccountId,
      String? reference,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvanceDraft():
        return $default(
          _that.receivedDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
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
      DateTime receivedDate,
      Decimal amount,
      PaymentMode mode,
      String? cashAccountId,
      String? reference,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientAdvanceDraft() when $default != null:
        return $default(
          _that.receivedDate,
          _that.amount,
          _that.mode,
          _that.cashAccountId,
          _that.reference,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ClientAdvanceDraft implements ClientAdvanceDraft {
  const _ClientAdvanceDraft({
    required this.receivedDate,
    required this.amount,
    required this.mode,
    this.cashAccountId,
    this.reference,
    this.notes,
  });

  @override
  final DateTime receivedDate;
  @override
  final Decimal amount;
  @override
  final PaymentMode mode;
  @override
  final String? cashAccountId;
  @override
  final String? reference;
  @override
  final String? notes;

  /// Create a copy of ClientAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientAdvanceDraftCopyWith<_ClientAdvanceDraft> get copyWith =>
      __$ClientAdvanceDraftCopyWithImpl<_ClientAdvanceDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClientAdvanceDraft &&
            (identical(other.receivedDate, receivedDate) ||
                other.receivedDate == receivedDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    receivedDate,
    amount,
    mode,
    cashAccountId,
    reference,
    notes,
  );

  @override
  String toString() {
    return 'ClientAdvanceDraft(receivedDate: $receivedDate, amount: $amount, mode: $mode, cashAccountId: $cashAccountId, reference: $reference, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$ClientAdvanceDraftCopyWith<$Res>
    implements $ClientAdvanceDraftCopyWith<$Res> {
  factory _$ClientAdvanceDraftCopyWith(
    _ClientAdvanceDraft value,
    $Res Function(_ClientAdvanceDraft) _then,
  ) = __$ClientAdvanceDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime receivedDate,
    Decimal amount,
    PaymentMode mode,
    String? cashAccountId,
    String? reference,
    String? notes,
  });
}

/// @nodoc
class __$ClientAdvanceDraftCopyWithImpl<$Res>
    implements _$ClientAdvanceDraftCopyWith<$Res> {
  __$ClientAdvanceDraftCopyWithImpl(this._self, this._then);

  final _ClientAdvanceDraft _self;
  final $Res Function(_ClientAdvanceDraft) _then;

  /// Create a copy of ClientAdvanceDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? receivedDate = null,
    Object? amount = null,
    Object? mode = null,
    Object? cashAccountId = freezed,
    Object? reference = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _ClientAdvanceDraft(
        receivedDate: null == receivedDate
            ? _self.receivedDate
            : receivedDate // ignore: cast_nullable_to_non_nullable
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
