// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorModel {
  String get id;
  String get name;
  String? get contactPerson;
  String? get phone;
  String? get email;
  String? get category;
  String? get address;
  String? get gstin;
  @DecimalConverter()
  Decimal get openingBalance;
  @NullableDateOnlyConverter()
  DateTime? get openingBalanceDate;
  String? get notes;
  bool get isArchived;
  @DecimalConverter()
  Decimal get remainingPayable;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  @UtcDateTimeConverter()
  DateTime get updatedAtUtc;

  /// Create a copy of VendorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorModelCopyWith<VendorModel> get copyWith =>
      _$VendorModelCopyWithImpl<VendorModel>(this as VendorModel, _$identity);

  /// Serializes this VendorModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.gstin, gstin) || other.gstin == gstin) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.openingBalanceDate, openingBalanceDate) ||
                other.openingBalanceDate == openingBalanceDate) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.remainingPayable, remainingPayable) ||
                other.remainingPayable == remainingPayable) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    contactPerson,
    phone,
    email,
    category,
    address,
    gstin,
    openingBalance,
    openingBalanceDate,
    notes,
    isArchived,
    remainingPayable,
    createdAtUtc,
    updatedAtUtc,
  );

  @override
  String toString() {
    return 'VendorModel(id: $id, name: $name, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalance: $openingBalance, openingBalanceDate: $openingBalanceDate, notes: $notes, isArchived: $isArchived, remainingPayable: $remainingPayable, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $VendorModelCopyWith<$Res> {
  factory $VendorModelCopyWith(
    VendorModel value,
    $Res Function(VendorModel) _then,
  ) = _$VendorModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? category,
    String? address,
    String? gstin,
    @DecimalConverter() Decimal openingBalance,
    @NullableDateOnlyConverter() DateTime? openingBalanceDate,
    String? notes,
    bool isArchived,
    @DecimalConverter() Decimal remainingPayable,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class _$VendorModelCopyWithImpl<$Res> implements $VendorModelCopyWith<$Res> {
  _$VendorModelCopyWithImpl(this._self, this._then);

  final VendorModel _self;
  final $Res Function(VendorModel) _then;

  /// Create a copy of VendorModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? contactPerson = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? category = freezed,
    Object? address = freezed,
    Object? gstin = freezed,
    Object? openingBalance = null,
    Object? openingBalanceDate = freezed,
    Object? notes = freezed,
    Object? isArchived = null,
    Object? remainingPayable = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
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
        contactPerson: freezed == contactPerson
            ? _self.contactPerson
            : contactPerson // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _self.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        gstin: freezed == gstin
            ? _self.gstin
            : gstin // ignore: cast_nullable_to_non_nullable
                  as String?,
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        openingBalanceDate: freezed == openingBalanceDate
            ? _self.openingBalanceDate
            : openingBalanceDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        remainingPayable: null == remainingPayable
            ? _self.remainingPayable
            : remainingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorModel].
extension VendorModelPatterns on VendorModel {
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
    TResult Function(_VendorModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorModel() when $default != null:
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
    TResult Function(_VendorModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorModel():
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
    TResult? Function(_VendorModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorModel() when $default != null:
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
      String? contactPerson,
      String? phone,
      String? email,
      String? category,
      String? address,
      String? gstin,
      @DecimalConverter() Decimal openingBalance,
      @NullableDateOnlyConverter() DateTime? openingBalanceDate,
      String? notes,
      bool isArchived,
      @DecimalConverter() Decimal remainingPayable,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.contactPerson,
          _that.phone,
          _that.email,
          _that.category,
          _that.address,
          _that.gstin,
          _that.openingBalance,
          _that.openingBalanceDate,
          _that.notes,
          _that.isArchived,
          _that.remainingPayable,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String? contactPerson,
      String? phone,
      String? email,
      String? category,
      String? address,
      String? gstin,
      @DecimalConverter() Decimal openingBalance,
      @NullableDateOnlyConverter() DateTime? openingBalanceDate,
      String? notes,
      bool isArchived,
      @DecimalConverter() Decimal remainingPayable,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorModel():
        return $default(
          _that.id,
          _that.name,
          _that.contactPerson,
          _that.phone,
          _that.email,
          _that.category,
          _that.address,
          _that.gstin,
          _that.openingBalance,
          _that.openingBalanceDate,
          _that.notes,
          _that.isArchived,
          _that.remainingPayable,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String? contactPerson,
      String? phone,
      String? email,
      String? category,
      String? address,
      String? gstin,
      @DecimalConverter() Decimal openingBalance,
      @NullableDateOnlyConverter() DateTime? openingBalanceDate,
      String? notes,
      bool isArchived,
      @DecimalConverter() Decimal remainingPayable,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.contactPerson,
          _that.phone,
          _that.email,
          _that.category,
          _that.address,
          _that.gstin,
          _that.openingBalance,
          _that.openingBalanceDate,
          _that.notes,
          _that.isArchived,
          _that.remainingPayable,
          _that.createdAtUtc,
          _that.updatedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorModel extends VendorModel {
  const _VendorModel({
    required this.id,
    required this.name,
    required this.contactPerson,
    required this.phone,
    required this.email,
    required this.category,
    required this.address,
    required this.gstin,
    @DecimalConverter() required this.openingBalance,
    @NullableDateOnlyConverter() required this.openingBalanceDate,
    required this.notes,
    required this.isArchived,
    @DecimalConverter() required this.remainingPayable,
    @UtcDateTimeConverter() required this.createdAtUtc,
    @UtcDateTimeConverter() required this.updatedAtUtc,
  }) : super._();
  factory _VendorModel.fromJson(Map<String, dynamic> json) =>
      _$VendorModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? contactPerson;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  final String? category;
  @override
  final String? address;
  @override
  final String? gstin;
  @override
  @DecimalConverter()
  final Decimal openingBalance;
  @override
  @NullableDateOnlyConverter()
  final DateTime? openingBalanceDate;
  @override
  final String? notes;
  @override
  final bool isArchived;
  @override
  @DecimalConverter()
  final Decimal remainingPayable;
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @override
  @UtcDateTimeConverter()
  final DateTime updatedAtUtc;

  /// Create a copy of VendorModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorModelCopyWith<_VendorModel> get copyWith =>
      __$VendorModelCopyWithImpl<_VendorModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VendorModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.gstin, gstin) || other.gstin == gstin) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.openingBalanceDate, openingBalanceDate) ||
                other.openingBalanceDate == openingBalanceDate) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.remainingPayable, remainingPayable) ||
                other.remainingPayable == remainingPayable) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    contactPerson,
    phone,
    email,
    category,
    address,
    gstin,
    openingBalance,
    openingBalanceDate,
    notes,
    isArchived,
    remainingPayable,
    createdAtUtc,
    updatedAtUtc,
  );

  @override
  String toString() {
    return 'VendorModel(id: $id, name: $name, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalance: $openingBalance, openingBalanceDate: $openingBalanceDate, notes: $notes, isArchived: $isArchived, remainingPayable: $remainingPayable, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$VendorModelCopyWith<$Res>
    implements $VendorModelCopyWith<$Res> {
  factory _$VendorModelCopyWith(
    _VendorModel value,
    $Res Function(_VendorModel) _then,
  ) = __$VendorModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? category,
    String? address,
    String? gstin,
    @DecimalConverter() Decimal openingBalance,
    @NullableDateOnlyConverter() DateTime? openingBalanceDate,
    String? notes,
    bool isArchived,
    @DecimalConverter() Decimal remainingPayable,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class __$VendorModelCopyWithImpl<$Res> implements _$VendorModelCopyWith<$Res> {
  __$VendorModelCopyWithImpl(this._self, this._then);

  final _VendorModel _self;
  final $Res Function(_VendorModel) _then;

  /// Create a copy of VendorModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? contactPerson = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? category = freezed,
    Object? address = freezed,
    Object? gstin = freezed,
    Object? openingBalance = null,
    Object? openingBalanceDate = freezed,
    Object? notes = freezed,
    Object? isArchived = null,
    Object? remainingPayable = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
  }) {
    return _then(
      _VendorModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        contactPerson: freezed == contactPerson
            ? _self.contactPerson
            : contactPerson // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _self.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        gstin: freezed == gstin
            ? _self.gstin
            : gstin // ignore: cast_nullable_to_non_nullable
                  as String?,
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        openingBalanceDate: freezed == openingBalanceDate
            ? _self.openingBalanceDate
            : openingBalanceDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        remainingPayable: null == remainingPayable
            ? _self.remainingPayable
            : remainingPayable // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
