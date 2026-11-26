// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_statement_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorStatementModel {
  ReportMetaModel get meta;
  StatementVendorModel get vendor;
  VendorLedgerModel get ledger;
  List<VendorBillLineModel> get bills;

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorStatementModelCopyWith<VendorStatementModel> get copyWith =>
      _$VendorStatementModelCopyWithImpl<VendorStatementModel>(
        this as VendorStatementModel,
        _$identity,
      );

  /// Serializes this VendorStatementModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorStatementModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.vendor, vendor) || other.vendor == vendor) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other.bills, bills));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorStatementModel(meta: $meta, vendor: $vendor, ledger: $ledger, bills: $bills)';
  }
}

/// @nodoc
abstract mixin class $VendorStatementModelCopyWith<$Res> {
  factory $VendorStatementModelCopyWith(
    VendorStatementModel value,
    $Res Function(VendorStatementModel) _then,
  ) = _$VendorStatementModelCopyWithImpl;
  @useResult
  $Res call({
    ReportMetaModel meta,
    StatementVendorModel vendor,
    VendorLedgerModel ledger,
    List<VendorBillLineModel> bills,
  });

  $ReportMetaModelCopyWith<$Res> get meta;
  $StatementVendorModelCopyWith<$Res> get vendor;
  $VendorLedgerModelCopyWith<$Res> get ledger;
}

/// @nodoc
class _$VendorStatementModelCopyWithImpl<$Res>
    implements $VendorStatementModelCopyWith<$Res> {
  _$VendorStatementModelCopyWithImpl(this._self, this._then);

  final VendorStatementModel _self;
  final $Res Function(VendorStatementModel) _then;

  /// Create a copy of VendorStatementModel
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
                  as ReportMetaModel,
        vendor: null == vendor
            ? _self.vendor
            : vendor // ignore: cast_nullable_to_non_nullable
                  as StatementVendorModel,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as VendorLedgerModel,
        bills: null == bills
            ? _self.bills
            : bills // ignore: cast_nullable_to_non_nullable
                  as List<VendorBillLineModel>,
      ),
    );
  }

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementVendorModelCopyWith<$Res> get vendor {
    return $StatementVendorModelCopyWith<$Res>(_self.vendor, (value) {
      return _then(_self.copyWith(vendor: value));
    });
  }

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VendorLedgerModelCopyWith<$Res> get ledger {
    return $VendorLedgerModelCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// Adds pattern-matching-related methods to [VendorStatementModel].
extension VendorStatementModelPatterns on VendorStatementModel {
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
    TResult Function(_VendorStatementModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorStatementModel() when $default != null:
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
    TResult Function(_VendorStatementModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatementModel():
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
    TResult? Function(_VendorStatementModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatementModel() when $default != null:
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
      ReportMetaModel meta,
      StatementVendorModel vendor,
      VendorLedgerModel ledger,
      List<VendorBillLineModel> bills,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorStatementModel() when $default != null:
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
      ReportMetaModel meta,
      StatementVendorModel vendor,
      VendorLedgerModel ledger,
      List<VendorBillLineModel> bills,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatementModel():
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
      ReportMetaModel meta,
      StatementVendorModel vendor,
      VendorLedgerModel ledger,
      List<VendorBillLineModel> bills,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorStatementModel() when $default != null:
        return $default(_that.meta, _that.vendor, _that.ledger, _that.bills);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorStatementModel extends VendorStatementModel {
  const _VendorStatementModel({
    required this.meta,
    required this.vendor,
    required this.ledger,
    required final List<VendorBillLineModel> bills,
  }) : _bills = bills,
       super._();
  factory _VendorStatementModel.fromJson(Map<String, dynamic> json) =>
      _$VendorStatementModelFromJson(json);

  @override
  final ReportMetaModel meta;
  @override
  final StatementVendorModel vendor;
  @override
  final VendorLedgerModel ledger;
  final List<VendorBillLineModel> _bills;
  @override
  List<VendorBillLineModel> get bills {
    if (_bills is EqualUnmodifiableListView) return _bills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bills);
  }

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorStatementModelCopyWith<_VendorStatementModel> get copyWith =>
      __$VendorStatementModelCopyWithImpl<_VendorStatementModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$VendorStatementModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorStatementModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.vendor, vendor) || other.vendor == vendor) &&
            (identical(other.ledger, ledger) || other.ledger == ledger) &&
            const DeepCollectionEquality().equals(other._bills, _bills));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorStatementModel(meta: $meta, vendor: $vendor, ledger: $ledger, bills: $bills)';
  }
}

/// @nodoc
abstract mixin class _$VendorStatementModelCopyWith<$Res>
    implements $VendorStatementModelCopyWith<$Res> {
  factory _$VendorStatementModelCopyWith(
    _VendorStatementModel value,
    $Res Function(_VendorStatementModel) _then,
  ) = __$VendorStatementModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMetaModel meta,
    StatementVendorModel vendor,
    VendorLedgerModel ledger,
    List<VendorBillLineModel> bills,
  });

  @override
  $ReportMetaModelCopyWith<$Res> get meta;
  @override
  $StatementVendorModelCopyWith<$Res> get vendor;
  @override
  $VendorLedgerModelCopyWith<$Res> get ledger;
}

/// @nodoc
class __$VendorStatementModelCopyWithImpl<$Res>
    implements _$VendorStatementModelCopyWith<$Res> {
  __$VendorStatementModelCopyWithImpl(this._self, this._then);

  final _VendorStatementModel _self;
  final $Res Function(_VendorStatementModel) _then;

  /// Create a copy of VendorStatementModel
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
      _VendorStatementModel(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        vendor: null == vendor
            ? _self.vendor
            : vendor // ignore: cast_nullable_to_non_nullable
                  as StatementVendorModel,
        ledger: null == ledger
            ? _self.ledger
            : ledger // ignore: cast_nullable_to_non_nullable
                  as VendorLedgerModel,
        bills: null == bills
            ? _self._bills
            : bills // ignore: cast_nullable_to_non_nullable
                  as List<VendorBillLineModel>,
      ),
    );
  }

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatementVendorModelCopyWith<$Res> get vendor {
    return $StatementVendorModelCopyWith<$Res>(_self.vendor, (value) {
      return _then(_self.copyWith(vendor: value));
    });
  }

  /// Create a copy of VendorStatementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VendorLedgerModelCopyWith<$Res> get ledger {
    return $VendorLedgerModelCopyWith<$Res>(_self.ledger, (value) {
      return _then(_self.copyWith(ledger: value));
    });
  }
}

/// @nodoc
mixin _$StatementVendorModel {
  String get id;
  String get name;
  @DecimalConverter()
  Decimal get remainingPayable;
  String? get contactPerson;
  String? get phone;
  String? get category;
  String? get gstin;

  /// Create a copy of StatementVendorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatementVendorModelCopyWith<StatementVendorModel> get copyWith =>
      _$StatementVendorModelCopyWithImpl<StatementVendorModel>(
        this as StatementVendorModel,
        _$identity,
      );

  /// Serializes this StatementVendorModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatementVendorModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'StatementVendorModel(id: $id, name: $name, remainingPayable: $remainingPayable, contactPerson: $contactPerson, phone: $phone, category: $category, gstin: $gstin)';
  }
}

/// @nodoc
abstract mixin class $StatementVendorModelCopyWith<$Res> {
  factory $StatementVendorModelCopyWith(
    StatementVendorModel value,
    $Res Function(StatementVendorModel) _then,
  ) = _$StatementVendorModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    @DecimalConverter() Decimal remainingPayable,
    String? contactPerson,
    String? phone,
    String? category,
    String? gstin,
  });
}

/// @nodoc
class _$StatementVendorModelCopyWithImpl<$Res>
    implements $StatementVendorModelCopyWith<$Res> {
  _$StatementVendorModelCopyWithImpl(this._self, this._then);

  final StatementVendorModel _self;
  final $Res Function(StatementVendorModel) _then;

  /// Create a copy of StatementVendorModel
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

/// Adds pattern-matching-related methods to [StatementVendorModel].
extension StatementVendorModelPatterns on StatementVendorModel {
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
    TResult Function(_StatementVendorModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatementVendorModel() when $default != null:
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
    TResult Function(_StatementVendorModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendorModel():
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
    TResult? Function(_StatementVendorModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendorModel() when $default != null:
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
      @DecimalConverter() Decimal remainingPayable,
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
      case _StatementVendorModel() when $default != null:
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
      @DecimalConverter() Decimal remainingPayable,
      String? contactPerson,
      String? phone,
      String? category,
      String? gstin,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendorModel():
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
      @DecimalConverter() Decimal remainingPayable,
      String? contactPerson,
      String? phone,
      String? category,
      String? gstin,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatementVendorModel() when $default != null:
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
@JsonSerializable()
class _StatementVendorModel extends StatementVendorModel {
  const _StatementVendorModel({
    required this.id,
    required this.name,
    @DecimalConverter() required this.remainingPayable,
    this.contactPerson,
    this.phone,
    this.category,
    this.gstin,
  }) : super._();
  factory _StatementVendorModel.fromJson(Map<String, dynamic> json) =>
      _$StatementVendorModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @DecimalConverter()
  final Decimal remainingPayable;
  @override
  final String? contactPerson;
  @override
  final String? phone;
  @override
  final String? category;
  @override
  final String? gstin;

  /// Create a copy of StatementVendorModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatementVendorModelCopyWith<_StatementVendorModel> get copyWith =>
      __$StatementVendorModelCopyWithImpl<_StatementVendorModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$StatementVendorModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatementVendorModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'StatementVendorModel(id: $id, name: $name, remainingPayable: $remainingPayable, contactPerson: $contactPerson, phone: $phone, category: $category, gstin: $gstin)';
  }
}

/// @nodoc
abstract mixin class _$StatementVendorModelCopyWith<$Res>
    implements $StatementVendorModelCopyWith<$Res> {
  factory _$StatementVendorModelCopyWith(
    _StatementVendorModel value,
    $Res Function(_StatementVendorModel) _then,
  ) = __$StatementVendorModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @DecimalConverter() Decimal remainingPayable,
    String? contactPerson,
    String? phone,
    String? category,
    String? gstin,
  });
}

/// @nodoc
class __$StatementVendorModelCopyWithImpl<$Res>
    implements _$StatementVendorModelCopyWith<$Res> {
  __$StatementVendorModelCopyWithImpl(this._self, this._then);

  final _StatementVendorModel _self;
  final $Res Function(_StatementVendorModel) _then;

  /// Create a copy of StatementVendorModel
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
      _StatementVendorModel(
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
mixin _$VendorLedgerModel {
  String get vendorId;
  String get vendorName;
  @DecimalConverter()
  Decimal get openingPayable;
  @DecimalConverter()
  Decimal get credits;
  @DecimalConverter()
  Decimal get debits;
  @DecimalConverter()
  Decimal get closingPayable;
  String get signConvention;
  List<VendorLedgerEntryModel> get entries;
  @NullableDateOnlyConverter()
  DateTime? get from;
  @NullableDateOnlyConverter()
  DateTime? get to;

  /// Create a copy of VendorLedgerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorLedgerModelCopyWith<VendorLedgerModel> get copyWith =>
      _$VendorLedgerModelCopyWithImpl<VendorLedgerModel>(
        this as VendorLedgerModel,
        _$identity,
      );

  /// Serializes this VendorLedgerModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorLedgerModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorLedgerModel(vendorId: $vendorId, vendorName: $vendorName, openingPayable: $openingPayable, credits: $credits, debits: $debits, closingPayable: $closingPayable, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $VendorLedgerModelCopyWith<$Res> {
  factory $VendorLedgerModelCopyWith(
    VendorLedgerModel value,
    $Res Function(VendorLedgerModel) _then,
  ) = _$VendorLedgerModelCopyWithImpl;
  @useResult
  $Res call({
    String vendorId,
    String vendorName,
    @DecimalConverter() Decimal openingPayable,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    @DecimalConverter() Decimal closingPayable,
    String signConvention,
    List<VendorLedgerEntryModel> entries,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
  });
}

/// @nodoc
class _$VendorLedgerModelCopyWithImpl<$Res>
    implements $VendorLedgerModelCopyWith<$Res> {
  _$VendorLedgerModelCopyWithImpl(this._self, this._then);

  final VendorLedgerModel _self;
  final $Res Function(VendorLedgerModel) _then;

  /// Create a copy of VendorLedgerModel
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
                  as List<VendorLedgerEntryModel>,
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

/// Adds pattern-matching-related methods to [VendorLedgerModel].
extension VendorLedgerModelPatterns on VendorLedgerModel {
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
    TResult Function(_VendorLedgerModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel() when $default != null:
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
    TResult Function(_VendorLedgerModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel():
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
    TResult? Function(_VendorLedgerModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel() when $default != null:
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
      @DecimalConverter() Decimal openingPayable,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntryModel> entries,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel() when $default != null:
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
      @DecimalConverter() Decimal openingPayable,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntryModel> entries,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel():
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
      @DecimalConverter() Decimal openingPayable,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntryModel> entries,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel() when $default != null:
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
@JsonSerializable()
class _VendorLedgerModel extends VendorLedgerModel {
  const _VendorLedgerModel({
    required this.vendorId,
    required this.vendorName,
    @DecimalConverter() required this.openingPayable,
    @DecimalConverter() required this.credits,
    @DecimalConverter() required this.debits,
    @DecimalConverter() required this.closingPayable,
    required this.signConvention,
    required final List<VendorLedgerEntryModel> entries,
    @NullableDateOnlyConverter() this.from,
    @NullableDateOnlyConverter() this.to,
  }) : _entries = entries,
       super._();
  factory _VendorLedgerModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerModelFromJson(json);

  @override
  final String vendorId;
  @override
  final String vendorName;
  @override
  @DecimalConverter()
  final Decimal openingPayable;
  @override
  @DecimalConverter()
  final Decimal credits;
  @override
  @DecimalConverter()
  final Decimal debits;
  @override
  @DecimalConverter()
  final Decimal closingPayable;
  @override
  final String signConvention;
  final List<VendorLedgerEntryModel> _entries;
  @override
  List<VendorLedgerEntryModel> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  @NullableDateOnlyConverter()
  final DateTime? from;
  @override
  @NullableDateOnlyConverter()
  final DateTime? to;

  /// Create a copy of VendorLedgerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorLedgerModelCopyWith<_VendorLedgerModel> get copyWith =>
      __$VendorLedgerModelCopyWithImpl<_VendorLedgerModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VendorLedgerModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorLedgerModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorLedgerModel(vendorId: $vendorId, vendorName: $vendorName, openingPayable: $openingPayable, credits: $credits, debits: $debits, closingPayable: $closingPayable, signConvention: $signConvention, entries: $entries, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$VendorLedgerModelCopyWith<$Res>
    implements $VendorLedgerModelCopyWith<$Res> {
  factory _$VendorLedgerModelCopyWith(
    _VendorLedgerModel value,
    $Res Function(_VendorLedgerModel) _then,
  ) = __$VendorLedgerModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String vendorId,
    String vendorName,
    @DecimalConverter() Decimal openingPayable,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    @DecimalConverter() Decimal closingPayable,
    String signConvention,
    List<VendorLedgerEntryModel> entries,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
  });
}

/// @nodoc
class __$VendorLedgerModelCopyWithImpl<$Res>
    implements _$VendorLedgerModelCopyWith<$Res> {
  __$VendorLedgerModelCopyWithImpl(this._self, this._then);

  final _VendorLedgerModel _self;
  final $Res Function(_VendorLedgerModel) _then;

  /// Create a copy of VendorLedgerModel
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
      _VendorLedgerModel(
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
                  as List<VendorLedgerEntryModel>,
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
mixin _$VendorLedgerEntryModel {
  String get id;
  @DateOnlyConverter()
  DateTime get entryDate;
  String get direction;
  String get kind;
  @DecimalConverter()
  Decimal get amount;
  String get description;
  String get sourceType;
  String get sourceId;
  bool get isReversed;
  @DecimalConverter()
  Decimal get runningPayable;
  String? get projectId;
  String? get reversesEntryId;

  /// Create a copy of VendorLedgerEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorLedgerEntryModelCopyWith<VendorLedgerEntryModel> get copyWith =>
      _$VendorLedgerEntryModelCopyWithImpl<VendorLedgerEntryModel>(
        this as VendorLedgerEntryModel,
        _$identity,
      );

  /// Serializes this VendorLedgerEntryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorLedgerEntryModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorLedgerEntryModel(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningPayable: $runningPayable, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class $VendorLedgerEntryModelCopyWith<$Res> {
  factory $VendorLedgerEntryModelCopyWith(
    VendorLedgerEntryModel value,
    $Res Function(VendorLedgerEntryModel) _then,
  ) = _$VendorLedgerEntryModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime entryDate,
    String direction,
    String kind,
    @DecimalConverter() Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    @DecimalConverter() Decimal runningPayable,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class _$VendorLedgerEntryModelCopyWithImpl<$Res>
    implements $VendorLedgerEntryModelCopyWith<$Res> {
  _$VendorLedgerEntryModelCopyWithImpl(this._self, this._then);

  final VendorLedgerEntryModel _self;
  final $Res Function(VendorLedgerEntryModel) _then;

  /// Create a copy of VendorLedgerEntryModel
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
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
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

/// Adds pattern-matching-related methods to [VendorLedgerEntryModel].
extension VendorLedgerEntryModelPatterns on VendorLedgerEntryModel {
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
    TResult Function(_VendorLedgerEntryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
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
    TResult Function(_VendorLedgerEntryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel():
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
    TResult? Function(_VendorLedgerEntryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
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
      @DateOnlyConverter() DateTime entryDate,
      String direction,
      String kind,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      @DecimalConverter() Decimal runningPayable,
      String? projectId,
      String? reversesEntryId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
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
      @DateOnlyConverter() DateTime entryDate,
      String direction,
      String kind,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      @DecimalConverter() Decimal runningPayable,
      String? projectId,
      String? reversesEntryId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel():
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
      @DateOnlyConverter() DateTime entryDate,
      String direction,
      String kind,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      bool isReversed,
      @DecimalConverter() Decimal runningPayable,
      String? projectId,
      String? reversesEntryId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerEntryModel() when $default != null:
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
@JsonSerializable()
class _VendorLedgerEntryModel extends VendorLedgerEntryModel {
  const _VendorLedgerEntryModel({
    required this.id,
    @DateOnlyConverter() required this.entryDate,
    required this.direction,
    required this.kind,
    @DecimalConverter() required this.amount,
    required this.description,
    required this.sourceType,
    required this.sourceId,
    required this.isReversed,
    @DecimalConverter() required this.runningPayable,
    this.projectId,
    this.reversesEntryId,
  }) : super._();
  factory _VendorLedgerEntryModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerEntryModelFromJson(json);

  @override
  final String id;
  @override
  @DateOnlyConverter()
  final DateTime entryDate;
  @override
  final String direction;
  @override
  final String kind;
  @override
  @DecimalConverter()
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
  @DecimalConverter()
  final Decimal runningPayable;
  @override
  final String? projectId;
  @override
  final String? reversesEntryId;

  /// Create a copy of VendorLedgerEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorLedgerEntryModelCopyWith<_VendorLedgerEntryModel> get copyWith =>
      __$VendorLedgerEntryModelCopyWithImpl<_VendorLedgerEntryModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$VendorLedgerEntryModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorLedgerEntryModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorLedgerEntryModel(id: $id, entryDate: $entryDate, direction: $direction, kind: $kind, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, isReversed: $isReversed, runningPayable: $runningPayable, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class _$VendorLedgerEntryModelCopyWith<$Res>
    implements $VendorLedgerEntryModelCopyWith<$Res> {
  factory _$VendorLedgerEntryModelCopyWith(
    _VendorLedgerEntryModel value,
    $Res Function(_VendorLedgerEntryModel) _then,
  ) = __$VendorLedgerEntryModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime entryDate,
    String direction,
    String kind,
    @DecimalConverter() Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    bool isReversed,
    @DecimalConverter() Decimal runningPayable,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class __$VendorLedgerEntryModelCopyWithImpl<$Res>
    implements _$VendorLedgerEntryModelCopyWith<$Res> {
  __$VendorLedgerEntryModelCopyWithImpl(this._self, this._then);

  final _VendorLedgerEntryModel _self;
  final $Res Function(_VendorLedgerEntryModel) _then;

  /// Create a copy of VendorLedgerEntryModel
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
      _VendorLedgerEntryModel(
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
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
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
mixin _$VendorBillLineModel {
  String get billId;
  String get billNumber;
  @DateOnlyConverter()
  DateTime get billDate;
  String get status;
  @DecimalConverter()
  Decimal get netAmount;
  @DecimalConverter()
  Decimal get returns;
  String? get projectName;

  /// Create a copy of VendorBillLineModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorBillLineModelCopyWith<VendorBillLineModel> get copyWith =>
      _$VendorBillLineModelCopyWithImpl<VendorBillLineModel>(
        this as VendorBillLineModel,
        _$identity,
      );

  /// Serializes this VendorBillLineModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorBillLineModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorBillLineModel(billId: $billId, billNumber: $billNumber, billDate: $billDate, status: $status, netAmount: $netAmount, returns: $returns, projectName: $projectName)';
  }
}

/// @nodoc
abstract mixin class $VendorBillLineModelCopyWith<$Res> {
  factory $VendorBillLineModelCopyWith(
    VendorBillLineModel value,
    $Res Function(VendorBillLineModel) _then,
  ) = _$VendorBillLineModelCopyWithImpl;
  @useResult
  $Res call({
    String billId,
    String billNumber,
    @DateOnlyConverter() DateTime billDate,
    String status,
    @DecimalConverter() Decimal netAmount,
    @DecimalConverter() Decimal returns,
    String? projectName,
  });
}

/// @nodoc
class _$VendorBillLineModelCopyWithImpl<$Res>
    implements $VendorBillLineModelCopyWith<$Res> {
  _$VendorBillLineModelCopyWithImpl(this._self, this._then);

  final VendorBillLineModel _self;
  final $Res Function(VendorBillLineModel) _then;

  /// Create a copy of VendorBillLineModel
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
                  as String,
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

/// Adds pattern-matching-related methods to [VendorBillLineModel].
extension VendorBillLineModelPatterns on VendorBillLineModel {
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
    TResult Function(_VendorBillLineModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorBillLineModel() when $default != null:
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
    TResult Function(_VendorBillLineModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLineModel():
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
    TResult? Function(_VendorBillLineModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLineModel() when $default != null:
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
      @DateOnlyConverter() DateTime billDate,
      String status,
      @DecimalConverter() Decimal netAmount,
      @DecimalConverter() Decimal returns,
      String? projectName,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorBillLineModel() when $default != null:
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
      @DateOnlyConverter() DateTime billDate,
      String status,
      @DecimalConverter() Decimal netAmount,
      @DecimalConverter() Decimal returns,
      String? projectName,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLineModel():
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
      @DateOnlyConverter() DateTime billDate,
      String status,
      @DecimalConverter() Decimal netAmount,
      @DecimalConverter() Decimal returns,
      String? projectName,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorBillLineModel() when $default != null:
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
@JsonSerializable()
class _VendorBillLineModel extends VendorBillLineModel {
  const _VendorBillLineModel({
    required this.billId,
    required this.billNumber,
    @DateOnlyConverter() required this.billDate,
    required this.status,
    @DecimalConverter() required this.netAmount,
    @DecimalConverter() required this.returns,
    this.projectName,
  }) : super._();
  factory _VendorBillLineModel.fromJson(Map<String, dynamic> json) =>
      _$VendorBillLineModelFromJson(json);

  @override
  final String billId;
  @override
  final String billNumber;
  @override
  @DateOnlyConverter()
  final DateTime billDate;
  @override
  final String status;
  @override
  @DecimalConverter()
  final Decimal netAmount;
  @override
  @DecimalConverter()
  final Decimal returns;
  @override
  final String? projectName;

  /// Create a copy of VendorBillLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorBillLineModelCopyWith<_VendorBillLineModel> get copyWith =>
      __$VendorBillLineModelCopyWithImpl<_VendorBillLineModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$VendorBillLineModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorBillLineModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'VendorBillLineModel(billId: $billId, billNumber: $billNumber, billDate: $billDate, status: $status, netAmount: $netAmount, returns: $returns, projectName: $projectName)';
  }
}

/// @nodoc
abstract mixin class _$VendorBillLineModelCopyWith<$Res>
    implements $VendorBillLineModelCopyWith<$Res> {
  factory _$VendorBillLineModelCopyWith(
    _VendorBillLineModel value,
    $Res Function(_VendorBillLineModel) _then,
  ) = __$VendorBillLineModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String billId,
    String billNumber,
    @DateOnlyConverter() DateTime billDate,
    String status,
    @DecimalConverter() Decimal netAmount,
    @DecimalConverter() Decimal returns,
    String? projectName,
  });
}

/// @nodoc
class __$VendorBillLineModelCopyWithImpl<$Res>
    implements _$VendorBillLineModelCopyWith<$Res> {
  __$VendorBillLineModelCopyWithImpl(this._self, this._then);

  final _VendorBillLineModel _self;
  final $Res Function(_VendorBillLineModel) _then;

  /// Create a copy of VendorBillLineModel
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
      _VendorBillLineModel(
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
                  as String,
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
