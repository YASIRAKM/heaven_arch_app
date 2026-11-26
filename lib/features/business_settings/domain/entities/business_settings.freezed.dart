// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessSettings {
  String get id;
  String get name;
  String get currency;
  String get timeZoneId;
  WeekDay get weekStartsOn;
  Decimal get halfDayUnits;
  Decimal get leaveUnits;
  Decimal get monthlyToDailyDivisor;
  String get quotationNumberPrefix;
  int get nextQuotationSequence;
  String get settlementNumberPrefix;
  int get nextSettlementSequence;
  String? get address;
  String? get phone;
  String? get email;

  /// Create a copy of BusinessSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BusinessSettingsCopyWith<BusinessSettings> get copyWith =>
      _$BusinessSettingsCopyWithImpl<BusinessSettings>(
        this as BusinessSettings,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BusinessSettings &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.timeZoneId, timeZoneId) ||
                other.timeZoneId == timeZoneId) &&
            (identical(other.weekStartsOn, weekStartsOn) ||
                other.weekStartsOn == weekStartsOn) &&
            (identical(other.halfDayUnits, halfDayUnits) ||
                other.halfDayUnits == halfDayUnits) &&
            (identical(other.leaveUnits, leaveUnits) ||
                other.leaveUnits == leaveUnits) &&
            (identical(other.monthlyToDailyDivisor, monthlyToDailyDivisor) ||
                other.monthlyToDailyDivisor == monthlyToDailyDivisor) &&
            (identical(other.quotationNumberPrefix, quotationNumberPrefix) ||
                other.quotationNumberPrefix == quotationNumberPrefix) &&
            (identical(other.nextQuotationSequence, nextQuotationSequence) ||
                other.nextQuotationSequence == nextQuotationSequence) &&
            (identical(other.settlementNumberPrefix, settlementNumberPrefix) ||
                other.settlementNumberPrefix == settlementNumberPrefix) &&
            (identical(other.nextSettlementSequence, nextSettlementSequence) ||
                other.nextSettlementSequence == nextSettlementSequence) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    currency,
    timeZoneId,
    weekStartsOn,
    halfDayUnits,
    leaveUnits,
    monthlyToDailyDivisor,
    quotationNumberPrefix,
    nextQuotationSequence,
    settlementNumberPrefix,
    nextSettlementSequence,
    address,
    phone,
    email,
  );

  @override
  String toString() {
    return 'BusinessSettings(id: $id, name: $name, currency: $currency, timeZoneId: $timeZoneId, weekStartsOn: $weekStartsOn, halfDayUnits: $halfDayUnits, leaveUnits: $leaveUnits, monthlyToDailyDivisor: $monthlyToDailyDivisor, quotationNumberPrefix: $quotationNumberPrefix, nextQuotationSequence: $nextQuotationSequence, settlementNumberPrefix: $settlementNumberPrefix, nextSettlementSequence: $nextSettlementSequence, address: $address, phone: $phone, email: $email)';
  }
}

/// @nodoc
abstract mixin class $BusinessSettingsCopyWith<$Res> {
  factory $BusinessSettingsCopyWith(
    BusinessSettings value,
    $Res Function(BusinessSettings) _then,
  ) = _$BusinessSettingsCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String currency,
    String timeZoneId,
    WeekDay weekStartsOn,
    Decimal halfDayUnits,
    Decimal leaveUnits,
    Decimal monthlyToDailyDivisor,
    String quotationNumberPrefix,
    int nextQuotationSequence,
    String settlementNumberPrefix,
    int nextSettlementSequence,
    String? address,
    String? phone,
    String? email,
  });
}

/// @nodoc
class _$BusinessSettingsCopyWithImpl<$Res>
    implements $BusinessSettingsCopyWith<$Res> {
  _$BusinessSettingsCopyWithImpl(this._self, this._then);

  final BusinessSettings _self;
  final $Res Function(BusinessSettings) _then;

  /// Create a copy of BusinessSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? timeZoneId = null,
    Object? weekStartsOn = null,
    Object? halfDayUnits = null,
    Object? leaveUnits = null,
    Object? monthlyToDailyDivisor = null,
    Object? quotationNumberPrefix = null,
    Object? nextQuotationSequence = null,
    Object? settlementNumberPrefix = null,
    Object? nextSettlementSequence = null,
    Object? address = freezed,
    Object? phone = freezed,
    Object? email = freezed,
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
        currency: null == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        timeZoneId: null == timeZoneId
            ? _self.timeZoneId
            : timeZoneId // ignore: cast_nullable_to_non_nullable
                  as String,
        weekStartsOn: null == weekStartsOn
            ? _self.weekStartsOn
            : weekStartsOn // ignore: cast_nullable_to_non_nullable
                  as WeekDay,
        halfDayUnits: null == halfDayUnits
            ? _self.halfDayUnits
            : halfDayUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        leaveUnits: null == leaveUnits
            ? _self.leaveUnits
            : leaveUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        monthlyToDailyDivisor: null == monthlyToDailyDivisor
            ? _self.monthlyToDailyDivisor
            : monthlyToDailyDivisor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        quotationNumberPrefix: null == quotationNumberPrefix
            ? _self.quotationNumberPrefix
            : quotationNumberPrefix // ignore: cast_nullable_to_non_nullable
                  as String,
        nextQuotationSequence: null == nextQuotationSequence
            ? _self.nextQuotationSequence
            : nextQuotationSequence // ignore: cast_nullable_to_non_nullable
                  as int,
        settlementNumberPrefix: null == settlementNumberPrefix
            ? _self.settlementNumberPrefix
            : settlementNumberPrefix // ignore: cast_nullable_to_non_nullable
                  as String,
        nextSettlementSequence: null == nextSettlementSequence
            ? _self.nextSettlementSequence
            : nextSettlementSequence // ignore: cast_nullable_to_non_nullable
                  as int,
        address: freezed == address
            ? _self.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BusinessSettings].
extension BusinessSettingsPatterns on BusinessSettings {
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
    TResult Function(_BusinessSettings value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessSettings() when $default != null:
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
    TResult Function(_BusinessSettings value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSettings():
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
    TResult? Function(_BusinessSettings value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSettings() when $default != null:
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
      String currency,
      String timeZoneId,
      WeekDay weekStartsOn,
      Decimal halfDayUnits,
      Decimal leaveUnits,
      Decimal monthlyToDailyDivisor,
      String quotationNumberPrefix,
      int nextQuotationSequence,
      String settlementNumberPrefix,
      int nextSettlementSequence,
      String? address,
      String? phone,
      String? email,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessSettings() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.currency,
          _that.timeZoneId,
          _that.weekStartsOn,
          _that.halfDayUnits,
          _that.leaveUnits,
          _that.monthlyToDailyDivisor,
          _that.quotationNumberPrefix,
          _that.nextQuotationSequence,
          _that.settlementNumberPrefix,
          _that.nextSettlementSequence,
          _that.address,
          _that.phone,
          _that.email,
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
      String currency,
      String timeZoneId,
      WeekDay weekStartsOn,
      Decimal halfDayUnits,
      Decimal leaveUnits,
      Decimal monthlyToDailyDivisor,
      String quotationNumberPrefix,
      int nextQuotationSequence,
      String settlementNumberPrefix,
      int nextSettlementSequence,
      String? address,
      String? phone,
      String? email,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSettings():
        return $default(
          _that.id,
          _that.name,
          _that.currency,
          _that.timeZoneId,
          _that.weekStartsOn,
          _that.halfDayUnits,
          _that.leaveUnits,
          _that.monthlyToDailyDivisor,
          _that.quotationNumberPrefix,
          _that.nextQuotationSequence,
          _that.settlementNumberPrefix,
          _that.nextSettlementSequence,
          _that.address,
          _that.phone,
          _that.email,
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
      String currency,
      String timeZoneId,
      WeekDay weekStartsOn,
      Decimal halfDayUnits,
      Decimal leaveUnits,
      Decimal monthlyToDailyDivisor,
      String quotationNumberPrefix,
      int nextQuotationSequence,
      String settlementNumberPrefix,
      int nextSettlementSequence,
      String? address,
      String? phone,
      String? email,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSettings() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.currency,
          _that.timeZoneId,
          _that.weekStartsOn,
          _that.halfDayUnits,
          _that.leaveUnits,
          _that.monthlyToDailyDivisor,
          _that.quotationNumberPrefix,
          _that.nextQuotationSequence,
          _that.settlementNumberPrefix,
          _that.nextSettlementSequence,
          _that.address,
          _that.phone,
          _that.email,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BusinessSettings implements BusinessSettings {
  const _BusinessSettings({
    required this.id,
    required this.name,
    required this.currency,
    required this.timeZoneId,
    required this.weekStartsOn,
    required this.halfDayUnits,
    required this.leaveUnits,
    required this.monthlyToDailyDivisor,
    required this.quotationNumberPrefix,
    required this.nextQuotationSequence,
    required this.settlementNumberPrefix,
    required this.nextSettlementSequence,
    this.address,
    this.phone,
    this.email,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final String currency;
  @override
  final String timeZoneId;
  @override
  final WeekDay weekStartsOn;
  @override
  final Decimal halfDayUnits;
  @override
  final Decimal leaveUnits;
  @override
  final Decimal monthlyToDailyDivisor;
  @override
  final String quotationNumberPrefix;
  @override
  final int nextQuotationSequence;
  @override
  final String settlementNumberPrefix;
  @override
  final int nextSettlementSequence;
  @override
  final String? address;
  @override
  final String? phone;
  @override
  final String? email;

  /// Create a copy of BusinessSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BusinessSettingsCopyWith<_BusinessSettings> get copyWith =>
      __$BusinessSettingsCopyWithImpl<_BusinessSettings>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BusinessSettings &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.timeZoneId, timeZoneId) ||
                other.timeZoneId == timeZoneId) &&
            (identical(other.weekStartsOn, weekStartsOn) ||
                other.weekStartsOn == weekStartsOn) &&
            (identical(other.halfDayUnits, halfDayUnits) ||
                other.halfDayUnits == halfDayUnits) &&
            (identical(other.leaveUnits, leaveUnits) ||
                other.leaveUnits == leaveUnits) &&
            (identical(other.monthlyToDailyDivisor, monthlyToDailyDivisor) ||
                other.monthlyToDailyDivisor == monthlyToDailyDivisor) &&
            (identical(other.quotationNumberPrefix, quotationNumberPrefix) ||
                other.quotationNumberPrefix == quotationNumberPrefix) &&
            (identical(other.nextQuotationSequence, nextQuotationSequence) ||
                other.nextQuotationSequence == nextQuotationSequence) &&
            (identical(other.settlementNumberPrefix, settlementNumberPrefix) ||
                other.settlementNumberPrefix == settlementNumberPrefix) &&
            (identical(other.nextSettlementSequence, nextSettlementSequence) ||
                other.nextSettlementSequence == nextSettlementSequence) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    currency,
    timeZoneId,
    weekStartsOn,
    halfDayUnits,
    leaveUnits,
    monthlyToDailyDivisor,
    quotationNumberPrefix,
    nextQuotationSequence,
    settlementNumberPrefix,
    nextSettlementSequence,
    address,
    phone,
    email,
  );

  @override
  String toString() {
    return 'BusinessSettings(id: $id, name: $name, currency: $currency, timeZoneId: $timeZoneId, weekStartsOn: $weekStartsOn, halfDayUnits: $halfDayUnits, leaveUnits: $leaveUnits, monthlyToDailyDivisor: $monthlyToDailyDivisor, quotationNumberPrefix: $quotationNumberPrefix, nextQuotationSequence: $nextQuotationSequence, settlementNumberPrefix: $settlementNumberPrefix, nextSettlementSequence: $nextSettlementSequence, address: $address, phone: $phone, email: $email)';
  }
}

/// @nodoc
abstract mixin class _$BusinessSettingsCopyWith<$Res>
    implements $BusinessSettingsCopyWith<$Res> {
  factory _$BusinessSettingsCopyWith(
    _BusinessSettings value,
    $Res Function(_BusinessSettings) _then,
  ) = __$BusinessSettingsCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String currency,
    String timeZoneId,
    WeekDay weekStartsOn,
    Decimal halfDayUnits,
    Decimal leaveUnits,
    Decimal monthlyToDailyDivisor,
    String quotationNumberPrefix,
    int nextQuotationSequence,
    String settlementNumberPrefix,
    int nextSettlementSequence,
    String? address,
    String? phone,
    String? email,
  });
}

/// @nodoc
class __$BusinessSettingsCopyWithImpl<$Res>
    implements _$BusinessSettingsCopyWith<$Res> {
  __$BusinessSettingsCopyWithImpl(this._self, this._then);

  final _BusinessSettings _self;
  final $Res Function(_BusinessSettings) _then;

  /// Create a copy of BusinessSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? timeZoneId = null,
    Object? weekStartsOn = null,
    Object? halfDayUnits = null,
    Object? leaveUnits = null,
    Object? monthlyToDailyDivisor = null,
    Object? quotationNumberPrefix = null,
    Object? nextQuotationSequence = null,
    Object? settlementNumberPrefix = null,
    Object? nextSettlementSequence = null,
    Object? address = freezed,
    Object? phone = freezed,
    Object? email = freezed,
  }) {
    return _then(
      _BusinessSettings(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        timeZoneId: null == timeZoneId
            ? _self.timeZoneId
            : timeZoneId // ignore: cast_nullable_to_non_nullable
                  as String,
        weekStartsOn: null == weekStartsOn
            ? _self.weekStartsOn
            : weekStartsOn // ignore: cast_nullable_to_non_nullable
                  as WeekDay,
        halfDayUnits: null == halfDayUnits
            ? _self.halfDayUnits
            : halfDayUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        leaveUnits: null == leaveUnits
            ? _self.leaveUnits
            : leaveUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        monthlyToDailyDivisor: null == monthlyToDailyDivisor
            ? _self.monthlyToDailyDivisor
            : monthlyToDailyDivisor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        quotationNumberPrefix: null == quotationNumberPrefix
            ? _self.quotationNumberPrefix
            : quotationNumberPrefix // ignore: cast_nullable_to_non_nullable
                  as String,
        nextQuotationSequence: null == nextQuotationSequence
            ? _self.nextQuotationSequence
            : nextQuotationSequence // ignore: cast_nullable_to_non_nullable
                  as int,
        settlementNumberPrefix: null == settlementNumberPrefix
            ? _self.settlementNumberPrefix
            : settlementNumberPrefix // ignore: cast_nullable_to_non_nullable
                  as String,
        nextSettlementSequence: null == nextSettlementSequence
            ? _self.nextSettlementSequence
            : nextSettlementSequence // ignore: cast_nullable_to_non_nullable
                  as int,
        address: freezed == address
            ? _self.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
