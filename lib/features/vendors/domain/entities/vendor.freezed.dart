// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Vendor {
  String get id;
  String get name;
  Decimal get openingBalance;
  bool get isArchived;

  /// Credits minus debits on the vendor ledger, as the server sends it.
  Decimal get remainingPayable;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;
  String? get contactPerson;
  String? get phone;
  String? get email;
  String? get category;
  String? get address;
  String? get gstin;

  /// Date-only (`DateTime.utc(y, m, d)`).
  DateTime? get openingBalanceDate;
  String? get notes;

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorCopyWith<Vendor> get copyWith =>
      _$VendorCopyWithImpl<Vendor>(this as Vendor, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Vendor &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.remainingPayable, remainingPayable) ||
                other.remainingPayable == remainingPayable) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.gstin, gstin) || other.gstin == gstin) &&
            (identical(other.openingBalanceDate, openingBalanceDate) ||
                other.openingBalanceDate == openingBalanceDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    openingBalance,
    isArchived,
    remainingPayable,
    createdAtUtc,
    updatedAtUtc,
    contactPerson,
    phone,
    email,
    category,
    address,
    gstin,
    openingBalanceDate,
    notes,
  );

  @override
  String toString() {
    return 'Vendor(id: $id, name: $name, openingBalance: $openingBalance, isArchived: $isArchived, remainingPayable: $remainingPayable, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalanceDate: $openingBalanceDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VendorCopyWith<$Res> {
  factory $VendorCopyWith(Vendor value, $Res Function(Vendor) _then) =
      _$VendorCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    Decimal openingBalance,
    bool isArchived,
    Decimal remainingPayable,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? contactPerson,
    String? phone,
    String? email,
    String? category,
    String? address,
    String? gstin,
    DateTime? openingBalanceDate,
    String? notes,
  });
}

/// @nodoc
class _$VendorCopyWithImpl<$Res> implements $VendorCopyWith<$Res> {
  _$VendorCopyWithImpl(this._self, this._then);

  final Vendor _self;
  final $Res Function(Vendor) _then;

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? openingBalance = null,
    Object? isArchived = null,
    Object? remainingPayable = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? contactPerson = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? category = freezed,
    Object? address = freezed,
    Object? gstin = freezed,
    Object? openingBalanceDate = freezed,
    Object? notes = freezed,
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
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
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

/// Adds pattern-matching-related methods to [Vendor].
extension VendorPatterns on Vendor {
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
    TResult Function(_Vendor value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Vendor() when $default != null:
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
    TResult Function(_Vendor value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vendor():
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
    TResult? Function(_Vendor value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vendor() when $default != null:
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
      Decimal openingBalance,
      bool isArchived,
      Decimal remainingPayable,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? contactPerson,
      String? phone,
      String? email,
      String? category,
      String? address,
      String? gstin,
      DateTime? openingBalanceDate,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Vendor() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.openingBalance,
          _that.isArchived,
          _that.remainingPayable,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.contactPerson,
          _that.phone,
          _that.email,
          _that.category,
          _that.address,
          _that.gstin,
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
      String id,
      String name,
      Decimal openingBalance,
      bool isArchived,
      Decimal remainingPayable,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? contactPerson,
      String? phone,
      String? email,
      String? category,
      String? address,
      String? gstin,
      DateTime? openingBalanceDate,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vendor():
        return $default(
          _that.id,
          _that.name,
          _that.openingBalance,
          _that.isArchived,
          _that.remainingPayable,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.contactPerson,
          _that.phone,
          _that.email,
          _that.category,
          _that.address,
          _that.gstin,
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
      String id,
      String name,
      Decimal openingBalance,
      bool isArchived,
      Decimal remainingPayable,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? contactPerson,
      String? phone,
      String? email,
      String? category,
      String? address,
      String? gstin,
      DateTime? openingBalanceDate,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Vendor() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.openingBalance,
          _that.isArchived,
          _that.remainingPayable,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.contactPerson,
          _that.phone,
          _that.email,
          _that.category,
          _that.address,
          _that.gstin,
          _that.openingBalanceDate,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Vendor implements Vendor {
  const _Vendor({
    required this.id,
    required this.name,
    required this.openingBalance,
    required this.isArchived,
    required this.remainingPayable,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.contactPerson,
    this.phone,
    this.email,
    this.category,
    this.address,
    this.gstin,
    this.openingBalanceDate,
    this.notes,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final Decimal openingBalance;
  @override
  final bool isArchived;

  /// Credits minus debits on the vendor ledger, as the server sends it.
  @override
  final Decimal remainingPayable;
  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;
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

  /// Date-only (`DateTime.utc(y, m, d)`).
  @override
  final DateTime? openingBalanceDate;
  @override
  final String? notes;

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorCopyWith<_Vendor> get copyWith =>
      __$VendorCopyWithImpl<_Vendor>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Vendor &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.remainingPayable, remainingPayable) ||
                other.remainingPayable == remainingPayable) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.gstin, gstin) || other.gstin == gstin) &&
            (identical(other.openingBalanceDate, openingBalanceDate) ||
                other.openingBalanceDate == openingBalanceDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    openingBalance,
    isArchived,
    remainingPayable,
    createdAtUtc,
    updatedAtUtc,
    contactPerson,
    phone,
    email,
    category,
    address,
    gstin,
    openingBalanceDate,
    notes,
  );

  @override
  String toString() {
    return 'Vendor(id: $id, name: $name, openingBalance: $openingBalance, isArchived: $isArchived, remainingPayable: $remainingPayable, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalanceDate: $openingBalanceDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VendorCopyWith<$Res> implements $VendorCopyWith<$Res> {
  factory _$VendorCopyWith(_Vendor value, $Res Function(_Vendor) _then) =
      __$VendorCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    Decimal openingBalance,
    bool isArchived,
    Decimal remainingPayable,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? contactPerson,
    String? phone,
    String? email,
    String? category,
    String? address,
    String? gstin,
    DateTime? openingBalanceDate,
    String? notes,
  });
}

/// @nodoc
class __$VendorCopyWithImpl<$Res> implements _$VendorCopyWith<$Res> {
  __$VendorCopyWithImpl(this._self, this._then);

  final _Vendor _self;
  final $Res Function(_Vendor) _then;

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? openingBalance = null,
    Object? isArchived = null,
    Object? remainingPayable = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? contactPerson = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? category = freezed,
    Object? address = freezed,
    Object? gstin = freezed,
    Object? openingBalanceDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _Vendor(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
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
