// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_ledger.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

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
