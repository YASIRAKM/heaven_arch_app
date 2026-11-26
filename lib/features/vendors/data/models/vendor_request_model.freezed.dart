// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorRequestModel {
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

  /// Create a copy of VendorRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorRequestModelCopyWith<VendorRequestModel> get copyWith =>
      _$VendorRequestModelCopyWithImpl<VendorRequestModel>(
        this as VendorRequestModel,
        _$identity,
      );

  /// Serializes this VendorRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorRequestModel &&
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
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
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
  );

  @override
  String toString() {
    return 'VendorRequestModel(name: $name, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalance: $openingBalance, openingBalanceDate: $openingBalanceDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VendorRequestModelCopyWith<$Res> {
  factory $VendorRequestModelCopyWith(
    VendorRequestModel value,
    $Res Function(VendorRequestModel) _then,
  ) = _$VendorRequestModelCopyWithImpl;
  @useResult
  $Res call({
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
  });
}

/// @nodoc
class _$VendorRequestModelCopyWithImpl<$Res>
    implements $VendorRequestModelCopyWith<$Res> {
  _$VendorRequestModelCopyWithImpl(this._self, this._then);

  final VendorRequestModel _self;
  final $Res Function(VendorRequestModel) _then;

  /// Create a copy of VendorRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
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
  }) {
    return _then(
      _self.copyWith(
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorRequestModel].
extension VendorRequestModelPatterns on VendorRequestModel {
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
    TResult Function(_VendorRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorRequestModel() when $default != null:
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
    TResult Function(_VendorRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorRequestModel():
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
    TResult? Function(_VendorRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorRequestModel() when $default != null:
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
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorRequestModel() when $default != null:
        return $default(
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
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorRequestModel():
        return $default(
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
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorRequestModel() when $default != null:
        return $default(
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
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorRequestModel implements VendorRequestModel {
  const _VendorRequestModel({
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
  });
  factory _VendorRequestModel.fromJson(Map<String, dynamic> json) =>
      _$VendorRequestModelFromJson(json);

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

  /// Create a copy of VendorRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorRequestModelCopyWith<_VendorRequestModel> get copyWith =>
      __$VendorRequestModelCopyWithImpl<_VendorRequestModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VendorRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorRequestModel &&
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
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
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
  );

  @override
  String toString() {
    return 'VendorRequestModel(name: $name, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalance: $openingBalance, openingBalanceDate: $openingBalanceDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VendorRequestModelCopyWith<$Res>
    implements $VendorRequestModelCopyWith<$Res> {
  factory _$VendorRequestModelCopyWith(
    _VendorRequestModel value,
    $Res Function(_VendorRequestModel) _then,
  ) = __$VendorRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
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
  });
}

/// @nodoc
class __$VendorRequestModelCopyWithImpl<$Res>
    implements _$VendorRequestModelCopyWith<$Res> {
  __$VendorRequestModelCopyWithImpl(this._self, this._then);

  final _VendorRequestModel _self;
  final $Res Function(_VendorRequestModel) _then;

  /// Create a copy of VendorRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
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
  }) {
    return _then(
      _VendorRequestModel(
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
      ),
    );
  }
}
