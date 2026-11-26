// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_ledger_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorLedgerModel {
  String get vendorId;
  String get vendorName;
  @NullableDateOnlyConverter()
  DateTime? get from;
  @NullableDateOnlyConverter()
  DateTime? get to;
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
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.openingPayable, openingPayable) ||
                other.openingPayable == openingPayable) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.closingPayable, closingPayable) ||
                other.closingPayable == closingPayable) &&
            (identical(other.signConvention, signConvention) ||
                other.signConvention == signConvention) &&
            const DeepCollectionEquality().equals(other.entries, entries));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    vendorId,
    vendorName,
    from,
    to,
    openingPayable,
    credits,
    debits,
    closingPayable,
    signConvention,
    const DeepCollectionEquality().hash(entries),
  );

  @override
  String toString() {
    return 'VendorLedgerModel(vendorId: $vendorId, vendorName: $vendorName, from: $from, to: $to, openingPayable: $openingPayable, credits: $credits, debits: $debits, closingPayable: $closingPayable, signConvention: $signConvention, entries: $entries)';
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
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
    @DecimalConverter() Decimal openingPayable,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    @DecimalConverter() Decimal closingPayable,
    String signConvention,
    List<VendorLedgerEntryModel> entries,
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
    Object? from = freezed,
    Object? to = freezed,
    Object? openingPayable = null,
    Object? credits = null,
    Object? debits = null,
    Object? closingPayable = null,
    Object? signConvention = null,
    Object? entries = null,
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
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
      @DecimalConverter() Decimal openingPayable,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntryModel> entries,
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
          _that.from,
          _that.to,
          _that.openingPayable,
          _that.credits,
          _that.debits,
          _that.closingPayable,
          _that.signConvention,
          _that.entries,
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
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
      @DecimalConverter() Decimal openingPayable,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntryModel> entries,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel():
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.from,
          _that.to,
          _that.openingPayable,
          _that.credits,
          _that.debits,
          _that.closingPayable,
          _that.signConvention,
          _that.entries,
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
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
      @DecimalConverter() Decimal openingPayable,
      @DecimalConverter() Decimal credits,
      @DecimalConverter() Decimal debits,
      @DecimalConverter() Decimal closingPayable,
      String signConvention,
      List<VendorLedgerEntryModel> entries,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorLedgerModel() when $default != null:
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.from,
          _that.to,
          _that.openingPayable,
          _that.credits,
          _that.debits,
          _that.closingPayable,
          _that.signConvention,
          _that.entries,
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
    @NullableDateOnlyConverter() required this.from,
    @NullableDateOnlyConverter() required this.to,
    @DecimalConverter() required this.openingPayable,
    @DecimalConverter() required this.credits,
    @DecimalConverter() required this.debits,
    @DecimalConverter() required this.closingPayable,
    required this.signConvention,
    required final List<VendorLedgerEntryModel> entries,
  }) : _entries = entries,
       super._();
  factory _VendorLedgerModel.fromJson(Map<String, dynamic> json) =>
      _$VendorLedgerModelFromJson(json);

  @override
  final String vendorId;
  @override
  final String vendorName;
  @override
  @NullableDateOnlyConverter()
  final DateTime? from;
  @override
  @NullableDateOnlyConverter()
  final DateTime? to;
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
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.openingPayable, openingPayable) ||
                other.openingPayable == openingPayable) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.closingPayable, closingPayable) ||
                other.closingPayable == closingPayable) &&
            (identical(other.signConvention, signConvention) ||
                other.signConvention == signConvention) &&
            const DeepCollectionEquality().equals(other._entries, _entries));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    vendorId,
    vendorName,
    from,
    to,
    openingPayable,
    credits,
    debits,
    closingPayable,
    signConvention,
    const DeepCollectionEquality().hash(_entries),
  );

  @override
  String toString() {
    return 'VendorLedgerModel(vendorId: $vendorId, vendorName: $vendorName, from: $from, to: $to, openingPayable: $openingPayable, credits: $credits, debits: $debits, closingPayable: $closingPayable, signConvention: $signConvention, entries: $entries)';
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
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
    @DecimalConverter() Decimal openingPayable,
    @DecimalConverter() Decimal credits,
    @DecimalConverter() Decimal debits,
    @DecimalConverter() Decimal closingPayable,
    String signConvention,
    List<VendorLedgerEntryModel> entries,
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
    Object? from = freezed,
    Object? to = freezed,
    Object? openingPayable = null,
    Object? credits = null,
    Object? debits = null,
    Object? closingPayable = null,
    Object? signConvention = null,
    Object? entries = null,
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
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
      ),
    );
  }
}
