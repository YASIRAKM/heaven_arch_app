// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorDraft {
  String get name;
  Decimal get openingBalance;
  String? get contactPerson;
  String? get phone;
  String? get email;
  String? get category;
  String? get address;
  String? get gstin;
  DateTime? get openingBalanceDate;
  String? get notes;

  /// Create a copy of VendorDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorDraftCopyWith<VendorDraft> get copyWith =>
      _$VendorDraftCopyWithImpl<VendorDraft>(this as VendorDraft, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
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
    name,
    openingBalance,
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
    return 'VendorDraft(name: $name, openingBalance: $openingBalance, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalanceDate: $openingBalanceDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $VendorDraftCopyWith<$Res> {
  factory $VendorDraftCopyWith(
    VendorDraft value,
    $Res Function(VendorDraft) _then,
  ) = _$VendorDraftCopyWithImpl;
  @useResult
  $Res call({
    String name,
    Decimal openingBalance,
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
class _$VendorDraftCopyWithImpl<$Res> implements $VendorDraftCopyWith<$Res> {
  _$VendorDraftCopyWithImpl(this._self, this._then);

  final VendorDraft _self;
  final $Res Function(VendorDraft) _then;

  /// Create a copy of VendorDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? openingBalance = null,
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
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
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

/// Adds pattern-matching-related methods to [VendorDraft].
extension VendorDraftPatterns on VendorDraft {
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
    TResult Function(_VendorDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorDraft() when $default != null:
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
    TResult Function(_VendorDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorDraft():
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
    TResult? Function(_VendorDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorDraft() when $default != null:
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
      Decimal openingBalance,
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
      case _VendorDraft() when $default != null:
        return $default(
          _that.name,
          _that.openingBalance,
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
      String name,
      Decimal openingBalance,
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
      case _VendorDraft():
        return $default(
          _that.name,
          _that.openingBalance,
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
      String name,
      Decimal openingBalance,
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
      case _VendorDraft() when $default != null:
        return $default(
          _that.name,
          _that.openingBalance,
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

class _VendorDraft implements VendorDraft {
  const _VendorDraft({
    required this.name,
    required this.openingBalance,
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
  final String name;
  @override
  final Decimal openingBalance;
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
  final DateTime? openingBalanceDate;
  @override
  final String? notes;

  /// Create a copy of VendorDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorDraftCopyWith<_VendorDraft> get copyWith =>
      __$VendorDraftCopyWithImpl<_VendorDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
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
    name,
    openingBalance,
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
    return 'VendorDraft(name: $name, openingBalance: $openingBalance, contactPerson: $contactPerson, phone: $phone, email: $email, category: $category, address: $address, gstin: $gstin, openingBalanceDate: $openingBalanceDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$VendorDraftCopyWith<$Res>
    implements $VendorDraftCopyWith<$Res> {
  factory _$VendorDraftCopyWith(
    _VendorDraft value,
    $Res Function(_VendorDraft) _then,
  ) = __$VendorDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String name,
    Decimal openingBalance,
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
class __$VendorDraftCopyWithImpl<$Res> implements _$VendorDraftCopyWith<$Res> {
  __$VendorDraftCopyWithImpl(this._self, this._then);

  final _VendorDraft _self;
  final $Res Function(_VendorDraft) _then;

  /// Create a copy of VendorDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? openingBalance = null,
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
      _VendorDraft(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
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
