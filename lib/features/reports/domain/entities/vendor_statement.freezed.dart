// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_statement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorStatement {
  ReportMeta get meta;
  StatementVendor get vendor;
  VendorLedger get ledger;
  List<VendorBillLine> get bills;

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorStatementCopyWith<VendorStatement> get copyWith =>
      _$VendorStatementCopyWithImpl<VendorStatement>(
        this as VendorStatement,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorStatement &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.vendor, vendor) || other.vendor == vendor) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other.bills, bills));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    vendor,
    ledger,
    const DeepCollectionEquality().hash(bills),
  );

  @override
  String toString() {
    return 'VendorStatement(meta: $meta, vendor: $vendor, ledger: $ledger, bills: $bills)';
  }
}

/// @nodoc
abstract mixin class $VendorStatementCopyWith<$Res> {
  factory $VendorStatementCopyWith(
    VendorStatement value,
    $Res Function(VendorStatement) _then,
  ) = _$VendorStatementCopyWithImpl;
  @useResult
  $Res call({
    ReportMeta meta,
    StatementVendor vendor,
    VendorLedger ledger,
    List<VendorBillLine> bills,
  });

  $ReportMetaCopyWith<$Res> get meta;
  $StatementVendorCopyWith<$Res> get vendor;
  $VendorLedgerCopyWith<$Res> get ledger;
}

/// @nodoc
class _$VendorStatementCopyWithImpl<$Res>
    implements $VendorStatementCopyWith<$Res> {
  _$VendorStatementCopyWithImpl(this._self, this._then);

  final VendorStatement _self;
  final $Res Function(VendorStatement) _then;

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? vendor = null,
    Object? ledger = null,
    Object? bills = null,
  }) {
    return _then(
      _self.copyWith(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
        vendor: null == vendor
            ? _self.vendor
            : vendor // ignore: cast_nullable_to_non_nullable
                  as StatementVendor,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as VendorLedger,
        bills: null == bills
            ? _self.bills
            : bills // ignore: cast_nullable_to_non_nullable
                  as List<VendorBillLine>,
      ),
    );
  }

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementVendorCopyWith<$Res> get vendor {
    return $StatementVendorCopyWith<$Res>(_self.vendor, (value) {
      return _then(_self.copyWith(vendor: value));
    });
  }

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VendorLedgerCopyWith<$Res> get ledger {
    return $VendorLedgerCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// Adds pattern-matching-related methods to [VendorStatement].
extension VendorStatementPatterns on VendorStatement {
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
    TResult Function(_VendorStatement value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorStatement() when $default != null:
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
    TResult Function(_VendorStatement value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatement():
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
    TResult? Function(_VendorStatement value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatement() when $default != null:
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
      ReportMeta meta,
      StatementVendor vendor,
      VendorLedger ledger,
      List<VendorBillLine> bills,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorStatement() when $default != null:
        return $default(_that.meta, _that.vendor, _that.ledger, _that.bills);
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
      ReportMeta meta,
      StatementVendor vendor,
      VendorLedger ledger,
      List<VendorBillLine> bills,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatement():
        return $default(_that.meta, _that.vendor, _that.ledger, _that.bills);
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
      ReportMeta meta,
      StatementVendor vendor,
      VendorLedger ledger,
      List<VendorBillLine> bills,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatement() when $default != null:
        return $default(_that.meta, _that.vendor, _that.ledger, _that.bills);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VendorStatement implements VendorStatement {
  const _VendorStatement({
    required this.meta,
    required this.vendor,
    required this.ledger,
    required final List<VendorBillLine> bills,
  }) : _bills = bills;

  @override
  final ReportMeta meta;
  @override
  final StatementVendor vendor;
  @override
  final VendorLedger ledger;
  final List<VendorBillLine> _bills;
  @override
  List<VendorBillLine> get bills {
    if (_bills is EqualUnmodifiableListView) return _bills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bills);
  }

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorStatementCopyWith<_VendorStatement> get copyWith =>
      __$VendorStatementCopyWithImpl<_VendorStatement>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorStatement &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.vendor, vendor) || other.vendor == vendor) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other._bills, _bills));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    vendor,
    ledger,
    const DeepCollectionEquality().hash(_bills),
  );

  @override
  String toString() {
    return 'VendorStatement(meta: $meta, vendor: $vendor, ledger: $ledger, bills: $bills)';
  }
}

/// @nodoc
abstract mixin class _$VendorStatementCopyWith<$Res>
    implements $VendorStatementCopyWith<$Res> {
  factory _$VendorStatementCopyWith(
    _VendorStatement value,
    $Res Function(_VendorStatement) _then,
  ) = __$VendorStatementCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMeta meta,
    StatementVendor vendor,
    VendorLedger ledger,
    List<VendorBillLine> bills,
  });

  @override
  $ReportMetaCopyWith<$Res> get meta;
  @override
  $StatementVendorCopyWith<$Res> get vendor;
  @override
  $VendorLedgerCopyWith<$Res> get ledger;
}

/// @nodoc
class __$VendorStatementCopyWithImpl<$Res>
    implements _$VendorStatementCopyWith<$Res> {
  __$VendorStatementCopyWithImpl(this._self, this._then);

  final _VendorStatement _self;
  final $Res Function(_VendorStatement) _then;

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? meta = null,
    Object? vendor = null,
    Object? ledger = null,
    Object? bills = null,
  }) {
    return _then(
      _VendorStatement(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
        vendor: null == vendor
            ? _self.vendor
            : vendor // ignore: cast_nullable_to_non_nullable
                  as StatementVendor,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as VendorLedger,
        bills: null == bills
            ? _self._bills
            : bills // ignore: cast_nullable_to_non_nullable
                  as List<VendorBillLine>,
      ),
    );
  }

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementVendorCopyWith<$Res> get vendor {
    return $StatementVendorCopyWith<$Res>(_self.vendor, (value) {
      return _then(_self.copyWith(vendor: value));
    });
  }

  /// Create a copy of VendorStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VendorLedgerCopyWith<$Res> get ledger {
    return $VendorLedgerCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// @nodoc
mixin _$StatementVendor {
  String get id;
  String get name;
  Decimal get remainingPayable;
  String? get contactPerson;
  String? get phone;
  String? get category;
  String? get gstin;

  /// Create a copy of StatementVendor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatementVendorCopyWith<StatementVendor> get copyWith =>
      _$StatementVendorCopyWithImpl<StatementVendor>(
        this as StatementVendor,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatementVendor &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.remainingPayable, remainingPayable) ||
                other.remainingPayable == remainingPayable) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.gstin, gstin) || other.gstin == gstin));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    remainingPayable,
    contactPerson,
    phone,
    category,
    gstin,
  );

  @override
  String toString() {
    return 'StatementVendor(id: $id, name: $name, remainingPayable: $remainingPayable, contactPerson: $contactPerson, phone: $phone, category: $category, gstin: $gstin)';
  }
}

/// @nodoc
abstract mixin class $StatementVendorCopyWith<$Res> {
  factory $StatementVendorCopyWith(
    StatementVendor value,
    $Res Function(StatementVendor) _then,
  ) = _$StatementVendorCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    Decimal remainingPayable,
    String? contactPerson,
    String? phone,
    String? category,
    String? gstin,
  });
}

/// @nodoc
class _$StatementVendorCopyWithImpl<$Res>
    implements $StatementVendorCopyWith<$Res> {
  _$StatementVendorCopyWithImpl(this._self, this._then);

  final StatementVendor _self;
  final $Res Function(StatementVendor) _then;

  /// Create a copy of StatementVendor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? remainingPayable = null,
    Object? contactPerson = freezed,
    Object? phone = freezed,
    Object? category = freezed,
    Object? gstin = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        remainingPayable: null == remainingPayable
            ? _self.remainingPayable
            : remainingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        contactPerson: freezed == contactPerson
            ? _self.contactPerson
            : contactPerson // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        gstin: freezed == gstin
            ? _self.gstin
            : gstin // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [StatementVendor].
extension StatementVendorPatterns on StatementVendor {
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
    TResult Function(_StatementVendor value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementVendor() when $default != null:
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
    TResult Function(_StatementVendor value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendor():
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
    TResult? Function(_StatementVendor value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendor() when $default != null:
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
      String name,
      Decimal remainingPayable,
      String? contactPerson,
      String? phone,
      String? category,
      String? gstin,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementVendor() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.remainingPayable,
          _that.contactPerson,
          _that.phone,
          _that.category,
          _that.gstin,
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
      String name,
      Decimal remainingPayable,
      String? contactPerson,
      String? phone,
      String? category,
      String? gstin,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendor():
        return $default(
          _that.id,
          _that.name,
          _that.remainingPayable,
          _that.contactPerson,
          _that.phone,
          _that.category,
          _that.gstin,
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
      String name,
      Decimal remainingPayable,
      String? contactPerson,
      String? phone,
      String? category,
      String? gstin,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendor() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.remainingPayable,
          _that.contactPerson,
          _that.phone,
          _that.category,
          _that.gstin,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StatementVendor implements StatementVendor {
  const _StatementVendor({
    required this.id,
    required this.name,
    required this.remainingPayable,
    this.contactPerson,
    this.phone,
    this.category,
    this.gstin,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final Decimal remainingPayable;
  @override
  final String? contactPerson;
  @override
  final String? phone;
  @override
  final String? category;
  @override
  final String? gstin;

  /// Create a copy of StatementVendor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatementVendorCopyWith<_StatementVendor> get copyWith =>
      __$StatementVendorCopyWithImpl<_StatementVendor>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatementVendor &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.remainingPayable, remainingPayable) ||
                other.remainingPayable == remainingPayable) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.gstin, gstin) || other.gstin == gstin));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    remainingPayable,
    contactPerson,
    phone,
    category,
    gstin,
  );

  @override
  String toString() {
    return 'StatementVendor(id: $id, name: $name, remainingPayable: $remainingPayable, contactPerson: $contactPerson, phone: $phone, category: $category, gstin: $gstin)';
  }
}

/// @nodoc
abstract mixin class _$StatementVendorCopyWith<$Res>
    implements $StatementVendorCopyWith<$Res> {
  factory _$StatementVendorCopyWith(
    _StatementVendor value,
    $Res Function(_StatementVendor) _then,
  ) = __$StatementVendorCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    Decimal remainingPayable,
    String? contactPerson,
    String? phone,
    String? category,
    String? gstin,
  });
}

/// @nodoc
class __$StatementVendorCopyWithImpl<$Res>
    implements _$StatementVendorCopyWith<$Res> {
  __$StatementVendorCopyWithImpl(this._self, this._then);

  final _StatementVendor _self;
  final $Res Function(_StatementVendor) _then;

  /// Create a copy of StatementVendor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? remainingPayable = null,
    Object? contactPerson = freezed,
    Object? phone = freezed,
    Object? category = freezed,
    Object? gstin = freezed,
  }) {
    return _then(
      _StatementVendor(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        remainingPayable: null == remainingPayable
            ? _self.remainingPayable
            : remainingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        contactPerson: freezed == contactPerson
            ? _self.contactPerson
            : contactPerson // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        gstin: freezed == gstin
            ? _self.gstin
            : gstin // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$VendorLedger {
  String get vendorId;
  String get vendorName;
  Decimal get openingPayable;
  Decimal get credits;
  Decimal get debits;
  Decimal get closingPayable;
  String get signConvention;
  List<VendorLedgerEntry> get entries;
  DateTime? get from;
  DateTime? get to;

  /// Create a copy of VendorLedger
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorLedgerCopyWith<VendorLedger> get copyWith =>
      _$VendorLedgerCopyWithImpl<VendorLedger>(
        this as VendorLedger,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorLedger &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.openingPayable, openingPayable) ||
                other.openingPayable == openingPayable) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.closingPayable, closingPayable) ||
                other.closingPayable == closingPayable) &&
            (identical(other.signConvention, signConvention) ||
                other.signConvention == signConvention) &&
            const DeepCollectionEquality().equals(other.entries, entries) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    vendorId,
    vendorName,
    openingPayable,
    credits,
    debits,
    closingPayable,
    signConvention,
    const DeepCollectionEquality().hash(entries),
    from,
    to,
  );

  @override
  String toString() {
    return 'VendorLedger(vendorId: $vendorId, vendorName: $vendorName, openingPayable: $openingPayable, credits: $credits, debits: $debits, closingPayable: $closingPayable, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $VendorLedgerCopyWith<$Res> {
  factory $VendorLedgerCopyWith(
    VendorLedger value,
    $Res Function(VendorLedger) _then,
  ) = _$VendorLedgerCopyWithImpl;
  @useResult
  $Res call({
    String vendorId,
    String vendorName,
    Decimal openingPayable,
    Decimal credits,
    Decimal debits,
    Decimal closingPayable,
    String signConvention,
    List<VendorLedgerEntry> entries,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class _$VendorLedgerCopyWithImpl<$Res> implements $VendorLedgerCopyWith<$Res> {
  _$VendorLedgerCopyWithImpl(this._self, this._then);

  final VendorLedger _self;
  final $Res Function(VendorLedger) _then;

  /// Create a copy of VendorLedger
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vendorId = null,
    Object? vendorName = null,
    Object? openingPayable = null,
    Object? credits = null,
    Object? debits = null,
    Object? closingPayable = null,
    Object? signConvention = null,
    Object? entries = null,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _self.copyWith(
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorName: null == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String,
        openingPayable: null == openingPayable
            ? _self.openingPayable
            : openingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closingPayable: null == closingPayable
            ? _self.closingPayable
            : closingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        signConvention: null == signConvention
            ? _self.signConvention
            : signConvention // ignore: cast_nullable_to_non_nullable
                  as String,
        entries: null == entries
            ? _self.entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<VendorLedgerEntry>,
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

/// Adds pattern-matching-related methods to [VendorLedger].
extension VendorLedgerPatterns on VendorLedger {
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
    TResult Function(_VendorLedger value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedger() when $default != null:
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
    TResult Function(_VendorLedger value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedger():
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
    TResult? Function(_VendorLedger value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedger() when $default != null:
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
      String vendorId,
      String vendorName,
      Decimal openingPayable,
      Decimal credits,
      Decimal debits,
      Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntry> entries,
      DateTime? from,
      DateTime? to,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedger() when $default != null:
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.openingPayable,
          _that.credits,
          _that.debits,
          _that.closingPayable,
          _that.signConvention,
          _that.entries,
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
      String vendorId,
      String vendorName,
      Decimal openingPayable,
      Decimal credits,
      Decimal debits,
      Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntry> entries,
      DateTime? from,
      DateTime? to,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedger():
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.openingPayable,
          _that.credits,
          _that.debits,
          _that.closingPayable,
          _that.signConvention,
          _that.entries,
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
      String vendorId,
      String vendorName,
      Decimal openingPayable,
      Decimal credits,
      Decimal debits,
      Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntry> entries,
      DateTime? from,
      DateTime? to,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedger() when $default != null:
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.openingPayable,
          _that.credits,
          _that.debits,
          _that.closingPayable,
          _that.signConvention,
          _that.entries,
          _that.from,
          _that.to,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VendorLedger implements VendorLedger {
  const _VendorLedger({
    required this.vendorId,
    required this.vendorName,
    required this.openingPayable,
    required this.credits,
    required this.debits,
    required this.closingPayable,
    required this.signConvention,
    required final List<VendorLedgerEntry> entries,
    this.from,
    this.to,
  }) : _entries = entries;

  @override
  final String vendorId;
  @override
  final String vendorName;
  @override
  final Decimal openingPayable;
  @override
  final Decimal credits;
  @override
  final Decimal debits;
  @override
  final Decimal closingPayable;
  @override
  final String signConvention;
  final List<VendorLedgerEntry> _entries;
  @override
  List<VendorLedgerEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final DateTime? from;
  @override
  final DateTime? to;

  /// Create a copy of VendorLedger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorLedgerCopyWith<_VendorLedger> get copyWith =>
      __$VendorLedgerCopyWithImpl<_VendorLedger>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorLedger &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.openingPayable, openingPayable) ||
                other.openingPayable == openingPayable) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.closingPayable, closingPayable) ||
                other.closingPayable == closingPayable) &&
            (identical(other.signConvention, signConvention) ||
                other.signConvention == signConvention) &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    vendorId,
    vendorName,
    openingPayable,
    credits,
    debits,
    closingPayable,
    signConvention,
    const DeepCollectionEquality().hash(_entries),
    from,
    to,
  );

  @override
  String toString() {
    return 'VendorLedger(vendorId: $vendorId, vendorName: $vendorName, openingPayable: $openingPayable, credits: $credits, debits: $debits, closingPayable: $closingPayable, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$VendorLedgerCopyWith<$Res>
    implements $VendorLedgerCopyWith<$Res> {
  factory _$VendorLedgerCopyWith(
    _VendorLedger value,
    $Res Function(_VendorLedger) _then,
  ) = __$VendorLedgerCopyWithImpl;
  @override
  @useResult
  $Res call({
    String vendorId,
    String vendorName,
    Decimal openingPayable,
    Decimal credits,
    Decimal debits,
    Decimal closingPayable,
    String signConvention,
    List<VendorLedgerEntry> entries,
    DateTime? from,
    DateTime? to,
  });
}

/// @nodoc
class __$VendorLedgerCopyWithImpl<$Res>
    implements _$VendorLedgerCopyWith<$Res> {
  __$VendorLedgerCopyWithImpl(this._self, this._then);

  final _VendorLedger _self;
  final $Res Function(_VendorLedger) _then;

  /// Create a copy of VendorLedger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vendorId = null,
    Object? vendorName = null,
    Object? openingPayable = null,
    Object? credits = null,
    Object? debits = null,
    Object? closingPayable = null,
    Object? signConvention = null,
    Object? entries = null,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(
      _VendorLedger(
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorName: null == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String,
        openingPayable: null == openingPayable
            ? _self.openingPayable
            : openingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closingPayable: null == closingPayable
            ? _self.closingPayable
            : closingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        signConvention: null == signConvention
            ? _self.signConvention
            : signConvention // ignore: cast_nullable_to_non_nullable
                  as String,
        entries: null == entries
            ? _self._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<VendorLedgerEntry>,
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
mixin _$VendorLedgerEntry {
  String get id;
  DateTime get entryDate;
  LedgerDirection get direction;
  VendorLedgerKind get kind;
  Decimal get amount;
  String get description;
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

class _VendorLedgerEntry implements VendorLedgerEntry {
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
  });

  @override
  final String id;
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

/// @nodoc
mixin _$VendorBillLine {
  String get billId;
  String get billNumber;
  DateTime get billDate;
  ReportBillStatus get status;
  Decimal get netAmount;
  Decimal get returns;
  String? get projectName;

  /// Create a copy of VendorBillLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorBillLineCopyWith<VendorBillLine> get copyWith =>
      _$VendorBillLineCopyWithImpl<VendorBillLine>(
        this as VendorBillLine,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorBillLine &&
            (identical(other.billId, billId) || other.billId == billId) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.returns, returns) || other.returns == returns) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    billId,
    billNumber,
    billDate,
    status,
    netAmount,
    returns,
    projectName,
  );

  @override
  String toString() {
    return 'VendorBillLine(billId: $billId, billNumber: $billNumber, billDate: $billDate, status: $status, netAmount: $netAmount, returns: $returns, projectName: $projectName)';
  }
}

/// @nodoc
abstract mixin class $VendorBillLineCopyWith<$Res> {
  factory $VendorBillLineCopyWith(
    VendorBillLine value,
    $Res Function(VendorBillLine) _then,
  ) = _$VendorBillLineCopyWithImpl;
  @useResult
  $Res call({
    String billId,
    String billNumber,
    DateTime billDate,
    ReportBillStatus status,
    Decimal netAmount,
    Decimal returns,
    String? projectName,
  });
}

/// @nodoc
class _$VendorBillLineCopyWithImpl<$Res>
    implements $VendorBillLineCopyWith<$Res> {
  _$VendorBillLineCopyWithImpl(this._self, this._then);

  final VendorBillLine _self;
  final $Res Function(VendorBillLine) _then;

  /// Create a copy of VendorBillLine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? billId = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? status = null,
    Object? netAmount = null,
    Object? returns = null,
    Object? projectName = freezed,
  }) {
    return _then(
      _self.copyWith(
        billId: null == billId
            ? _self.billId
            : billId // ignore: cast_nullable_to_non_nullable
                  as String,
        billNumber: null == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        billDate: null == billDate
            ? _self.billDate
            : billDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ReportBillStatus,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        returns: null == returns
            ? _self.returns
            : returns // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectName: freezed == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorBillLine].
extension VendorBillLinePatterns on VendorBillLine {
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
    TResult Function(_VendorBillLine value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorBillLine() when $default != null:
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
    TResult Function(_VendorBillLine value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLine():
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
    TResult? Function(_VendorBillLine value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLine() when $default != null:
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
      String billId,
      String billNumber,
      DateTime billDate,
      ReportBillStatus status,
      Decimal netAmount,
      Decimal returns,
      String? projectName,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorBillLine() when $default != null:
        return $default(
          _that.billId,
          _that.billNumber,
          _that.billDate,
          _that.status,
          _that.netAmount,
          _that.returns,
          _that.projectName,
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
      String billId,
      String billNumber,
      DateTime billDate,
      ReportBillStatus status,
      Decimal netAmount,
      Decimal returns,
      String? projectName,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLine():
        return $default(
          _that.billId,
          _that.billNumber,
          _that.billDate,
          _that.status,
          _that.netAmount,
          _that.returns,
          _that.projectName,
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
      String billId,
      String billNumber,
      DateTime billDate,
      ReportBillStatus status,
      Decimal netAmount,
      Decimal returns,
      String? projectName,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLine() when $default != null:
        return $default(
          _that.billId,
          _that.billNumber,
          _that.billDate,
          _that.status,
          _that.netAmount,
          _that.returns,
          _that.projectName,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VendorBillLine implements VendorBillLine {
  const _VendorBillLine({
    required this.billId,
    required this.billNumber,
    required this.billDate,
    required this.status,
    required this.netAmount,
    required this.returns,
    this.projectName,
  });

  @override
  final String billId;
  @override
  final String billNumber;
  @override
  final DateTime billDate;
  @override
  final ReportBillStatus status;
  @override
  final Decimal netAmount;
  @override
  final Decimal returns;
  @override
  final String? projectName;

  /// Create a copy of VendorBillLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorBillLineCopyWith<_VendorBillLine> get copyWith =>
      __$VendorBillLineCopyWithImpl<_VendorBillLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorBillLine &&
            (identical(other.billId, billId) || other.billId == billId) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.returns, returns) || other.returns == returns) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    billId,
    billNumber,
    billDate,
    status,
    netAmount,
    returns,
    projectName,
  );

  @override
  String toString() {
    return 'VendorBillLine(billId: $billId, billNumber: $billNumber, billDate: $billDate, status: $status, netAmount: $netAmount, returns: $returns, projectName: $projectName)';
  }
}

/// @nodoc
abstract mixin class _$VendorBillLineCopyWith<$Res>
    implements $VendorBillLineCopyWith<$Res> {
  factory _$VendorBillLineCopyWith(
    _VendorBillLine value,
    $Res Function(_VendorBillLine) _then,
  ) = __$VendorBillLineCopyWithImpl;
  @override
  @useResult
  $Res call({
    String billId,
    String billNumber,
    DateTime billDate,
    ReportBillStatus status,
    Decimal netAmount,
    Decimal returns,
    String? projectName,
  });
}

/// @nodoc
class __$VendorBillLineCopyWithImpl<$Res>
    implements _$VendorBillLineCopyWith<$Res> {
  __$VendorBillLineCopyWithImpl(this._self, this._then);

  final _VendorBillLine _self;
  final $Res Function(_VendorBillLine) _then;

  /// Create a copy of VendorBillLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? billId = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? status = null,
    Object? netAmount = null,
    Object? returns = null,
    Object? projectName = freezed,
  }) {
    return _then(
      _VendorBillLine(
        billId: null == billId
            ? _self.billId
            : billId // ignore: cast_nullable_to_non_nullable
                  as String,
        billNumber: null == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        billDate: null == billDate
            ? _self.billDate
            : billDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ReportBillStatus,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        returns: null == returns
            ? _self.returns
            : returns // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectName: freezed == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
