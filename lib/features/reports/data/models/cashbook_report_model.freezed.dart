// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cashbook_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashbookReportModel {
  ReportMetaModel get meta;
  CashbookModel get cashbook;

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookReportModelCopyWith<CashbookReportModel> get copyWith =>
      _$CashbookReportModelCopyWithImpl<CashbookReportModel>(
        this as CashbookReportModel,
        _$identity,
      );

  /// Serializes this CashbookReportModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.cashbook, cashbook) ||
                other.cashbook == cashbook));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, meta, cashbook);

  @override
  String toString() {
    return 'CashbookReportModel(meta: $meta, cashbook: $cashbook)';
  }
}

/// @nodoc
abstract mixin class $CashbookReportModelCopyWith<$Res> {
  factory $CashbookReportModelCopyWith(
    CashbookReportModel value,
    $Res Function(CashbookReportModel) _then,
  ) = _$CashbookReportModelCopyWithImpl;
  @useResult
  $Res call({ReportMetaModel meta, CashbookModel cashbook});

  $ReportMetaModelCopyWith<$Res> get meta;
  $CashbookModelCopyWith<$Res> get cashbook;
}

/// @nodoc
class _$CashbookReportModelCopyWithImpl<$Res>
    implements $CashbookReportModelCopyWith<$Res> {
  _$CashbookReportModelCopyWithImpl(this._self, this._then);

  final CashbookReportModel _self;
  final $Res Function(CashbookReportModel) _then;

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? meta = null, Object? cashbook = null}) {
    return _then(
      _self.copyWith(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        cashbook: null == cashbook
            ? _self.cashbook
            : cashbook // ignore: cast_nullable_to_non_nullable
                  as CashbookModel,
      ),
    );
  }

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashbookModelCopyWith<$Res> get cashbook {
    return $CashbookModelCopyWith<$Res>(_self.cashbook, (value) {
      return _then(_self.copyWith(cashbook: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CashbookReportModel].
extension CashbookReportModelPatterns on CashbookReportModel {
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
    TResult Function(_CashbookReportModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookReportModel() when $default != null:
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
    TResult Function(_CashbookReportModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReportModel():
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
    TResult? Function(_CashbookReportModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReportModel() when $default != null:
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
    TResult Function(ReportMetaModel meta, CashbookModel cashbook)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookReportModel() when $default != null:
        return $default(_that.meta, _that.cashbook);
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
    TResult Function(ReportMetaModel meta, CashbookModel cashbook) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReportModel():
        return $default(_that.meta, _that.cashbook);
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
    TResult? Function(ReportMetaModel meta, CashbookModel cashbook)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReportModel() when $default != null:
        return $default(_that.meta, _that.cashbook);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CashbookReportModel extends CashbookReportModel {
  const _CashbookReportModel({required this.meta, required this.cashbook})
    : super._();
  factory _CashbookReportModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookReportModelFromJson(json);

  @override
  final ReportMetaModel meta;
  @override
  final CashbookModel cashbook;

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookReportModelCopyWith<_CashbookReportModel> get copyWith =>
      __$CashbookReportModelCopyWithImpl<_CashbookReportModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$CashbookReportModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.cashbook, cashbook) ||
                other.cashbook == cashbook));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, meta, cashbook);

  @override
  String toString() {
    return 'CashbookReportModel(meta: $meta, cashbook: $cashbook)';
  }
}

/// @nodoc
abstract mixin class _$CashbookReportModelCopyWith<$Res>
    implements $CashbookReportModelCopyWith<$Res> {
  factory _$CashbookReportModelCopyWith(
    _CashbookReportModel value,
    $Res Function(_CashbookReportModel) _then,
  ) = __$CashbookReportModelCopyWithImpl;
  @override
  @useResult
  $Res call({ReportMetaModel meta, CashbookModel cashbook});

  @override
  $ReportMetaModelCopyWith<$Res> get meta;
  @override
  $CashbookModelCopyWith<$Res> get cashbook;
}

/// @nodoc
class __$CashbookReportModelCopyWithImpl<$Res>
    implements _$CashbookReportModelCopyWith<$Res> {
  __$CashbookReportModelCopyWithImpl(this._self, this._then);

  final _CashbookReportModel _self;
  final $Res Function(_CashbookReportModel) _then;

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? meta = null, Object? cashbook = null}) {
    return _then(
      _CashbookReportModel(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        cashbook: null == cashbook
            ? _self.cashbook
            : cashbook // ignore: cast_nullable_to_non_nullable
                  as CashbookModel,
      ),
    );
  }

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of CashbookReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashbookModelCopyWith<$Res> get cashbook {
    return $CashbookModelCopyWith<$Res>(_self.cashbook, (value) {
      return _then(_self.copyWith(cashbook: value));
    });
  }
}

/// @nodoc
mixin _$CashbookModel {
  @DateOnlyConverter()
  DateTime get from;
  @DateOnlyConverter()
  DateTime get to;
  @DecimalConverter()
  Decimal get opening;
  @DecimalConverter()
  Decimal get inflows;
  @DecimalConverter()
  Decimal get outflows;
  @DecimalConverter()
  Decimal get closing;
  String get rule;
  List<CashbookAccountSummaryModel> get accounts;
  List<CashbookEntryModel> get entries;
  String? get accountId;

  /// Create a copy of CashbookModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookModelCopyWith<CashbookModel> get copyWith =>
      _$CashbookModelCopyWithImpl<CashbookModel>(
        this as CashbookModel,
        _$identity,
      );

  /// Serializes this CashbookModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookModel &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.opening, opening) || other.opening == opening) &&
            (identical(other.inflows, inflows) || other.inflows == inflows) &&
            (identical(other.outflows, outflows) ||
                other.outflows == outflows) &&
            (identical(other.closing, closing) || other.closing == closing) &&
            (identical(other.rule, rule) || other.rule == rule) &&
            const DeepCollectionEquality().equals(other.accounts, accounts) &&
            const DeepCollectionEquality().equals(other.entries, entries) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    opening,
    inflows,
    outflows,
    closing,
    rule,
    const DeepCollectionEquality().hash(accounts),
    const DeepCollectionEquality().hash(entries),
    accountId,
  );

  @override
  String toString() {
    return 'CashbookModel(from: $from, to: $to, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing, rule: $rule, accounts: $accounts, entries: $entries, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $CashbookModelCopyWith<$Res> {
  factory $CashbookModelCopyWith(
    CashbookModel value,
    $Res Function(CashbookModel) _then,
  ) = _$CashbookModelCopyWithImpl;
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime from,
    @DateOnlyConverter() DateTime to,
    @DecimalConverter() Decimal opening,
    @DecimalConverter() Decimal inflows,
    @DecimalConverter() Decimal outflows,
    @DecimalConverter() Decimal closing,
    String rule,
    List<CashbookAccountSummaryModel> accounts,
    List<CashbookEntryModel> entries,
    String? accountId,
  });
}

/// @nodoc
class _$CashbookModelCopyWithImpl<$Res>
    implements $CashbookModelCopyWith<$Res> {
  _$CashbookModelCopyWithImpl(this._self, this._then);

  final CashbookModel _self;
  final $Res Function(CashbookModel) _then;

  /// Create a copy of CashbookModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? opening = null,
    Object? inflows = null,
    Object? outflows = null,
    Object? closing = null,
    Object? rule = null,
    Object? accounts = null,
    Object? entries = null,
    Object? accountId = freezed,
  }) {
    return _then(
      _self.copyWith(
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        opening: null == opening
            ? _self.opening
            : opening // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        inflows: null == inflows
            ? _self.inflows
            : inflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        outflows: null == outflows
            ? _self.outflows
            : outflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closing: null == closing
            ? _self.closing
            : closing // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rule: null == rule
            ? _self.rule
            : rule // ignore: cast_nullable_to_non_nullable
                  as String,
        accounts: null == accounts
            ? _self.accounts
            : accounts // ignore: cast_nullable_to_non_nullable
                  as List<CashbookAccountSummaryModel>,
        entries: null == entries
            ? _self.entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<CashbookEntryModel>,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CashbookModel].
extension CashbookModelPatterns on CashbookModel {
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
    TResult Function(_CashbookModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookModel() when $default != null:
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
    TResult Function(_CashbookModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookModel():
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
    TResult? Function(_CashbookModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookModel() when $default != null:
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
      @DateOnlyConverter() DateTime from,
      @DateOnlyConverter() DateTime to,
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal inflows,
      @DecimalConverter() Decimal outflows,
      @DecimalConverter() Decimal closing,
      String rule,
      List<CashbookAccountSummaryModel> accounts,
      List<CashbookEntryModel> entries,
      String? accountId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookModel() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.opening,
          _that.inflows,
          _that.outflows,
          _that.closing,
          _that.rule,
          _that.accounts,
          _that.entries,
          _that.accountId,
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
      @DateOnlyConverter() DateTime from,
      @DateOnlyConverter() DateTime to,
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal inflows,
      @DecimalConverter() Decimal outflows,
      @DecimalConverter() Decimal closing,
      String rule,
      List<CashbookAccountSummaryModel> accounts,
      List<CashbookEntryModel> entries,
      String? accountId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookModel():
        return $default(
          _that.from,
          _that.to,
          _that.opening,
          _that.inflows,
          _that.outflows,
          _that.closing,
          _that.rule,
          _that.accounts,
          _that.entries,
          _that.accountId,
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
      @DateOnlyConverter() DateTime from,
      @DateOnlyConverter() DateTime to,
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal inflows,
      @DecimalConverter() Decimal outflows,
      @DecimalConverter() Decimal closing,
      String rule,
      List<CashbookAccountSummaryModel> accounts,
      List<CashbookEntryModel> entries,
      String? accountId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookModel() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.opening,
          _that.inflows,
          _that.outflows,
          _that.closing,
          _that.rule,
          _that.accounts,
          _that.entries,
          _that.accountId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CashbookModel implements CashbookModel {
  const _CashbookModel({
    @DateOnlyConverter() required this.from,
    @DateOnlyConverter() required this.to,
    @DecimalConverter() required this.opening,
    @DecimalConverter() required this.inflows,
    @DecimalConverter() required this.outflows,
    @DecimalConverter() required this.closing,
    required this.rule,
    required final List<CashbookAccountSummaryModel> accounts,
    required final List<CashbookEntryModel> entries,
    this.accountId,
  }) : _accounts = accounts,
       _entries = entries;
  factory _CashbookModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookModelFromJson(json);

  @override
  @DateOnlyConverter()
  final DateTime from;
  @override
  @DateOnlyConverter()
  final DateTime to;
  @override
  @DecimalConverter()
  final Decimal opening;
  @override
  @DecimalConverter()
  final Decimal inflows;
  @override
  @DecimalConverter()
  final Decimal outflows;
  @override
  @DecimalConverter()
  final Decimal closing;
  @override
  final String rule;
  final List<CashbookAccountSummaryModel> _accounts;
  @override
  List<CashbookAccountSummaryModel> get accounts {
    if (_accounts is EqualUnmodifiableListView) return _accounts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_accounts);
  }

  final List<CashbookEntryModel> _entries;
  @override
  List<CashbookEntryModel> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final String? accountId;

  /// Create a copy of CashbookModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookModelCopyWith<_CashbookModel> get copyWith =>
      __$CashbookModelCopyWithImpl<_CashbookModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CashbookModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookModel &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.opening, opening) || other.opening == opening) &&
            (identical(other.inflows, inflows) || other.inflows == inflows) &&
            (identical(other.outflows, outflows) ||
                other.outflows == outflows) &&
            (identical(other.closing, closing) || other.closing == closing) &&
            (identical(other.rule, rule) || other.rule == rule) &&
            const DeepCollectionEquality().equals(other._accounts, _accounts) &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    opening,
    inflows,
    outflows,
    closing,
    rule,
    const DeepCollectionEquality().hash(_accounts),
    const DeepCollectionEquality().hash(_entries),
    accountId,
  );

  @override
  String toString() {
    return 'CashbookModel(from: $from, to: $to, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing, rule: $rule, accounts: $accounts, entries: $entries, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$CashbookModelCopyWith<$Res>
    implements $CashbookModelCopyWith<$Res> {
  factory _$CashbookModelCopyWith(
    _CashbookModel value,
    $Res Function(_CashbookModel) _then,
  ) = __$CashbookModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime from,
    @DateOnlyConverter() DateTime to,
    @DecimalConverter() Decimal opening,
    @DecimalConverter() Decimal inflows,
    @DecimalConverter() Decimal outflows,
    @DecimalConverter() Decimal closing,
    String rule,
    List<CashbookAccountSummaryModel> accounts,
    List<CashbookEntryModel> entries,
    String? accountId,
  });
}

/// @nodoc
class __$CashbookModelCopyWithImpl<$Res>
    implements _$CashbookModelCopyWith<$Res> {
  __$CashbookModelCopyWithImpl(this._self, this._then);

  final _CashbookModel _self;
  final $Res Function(_CashbookModel) _then;

  /// Create a copy of CashbookModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? opening = null,
    Object? inflows = null,
    Object? outflows = null,
    Object? closing = null,
    Object? rule = null,
    Object? accounts = null,
    Object? entries = null,
    Object? accountId = freezed,
  }) {
    return _then(
      _CashbookModel(
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        opening: null == opening
            ? _self.opening
            : opening // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        inflows: null == inflows
            ? _self.inflows
            : inflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        outflows: null == outflows
            ? _self.outflows
            : outflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closing: null == closing
            ? _self.closing
            : closing // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rule: null == rule
            ? _self.rule
            : rule // ignore: cast_nullable_to_non_nullable
                  as String,
        accounts: null == accounts
            ? _self._accounts
            : accounts // ignore: cast_nullable_to_non_nullable
                  as List<CashbookAccountSummaryModel>,
        entries: null == entries
            ? _self._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<CashbookEntryModel>,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$CashbookAccountSummaryModel {
  String get accountId;
  String get name;
  String get type;
  @DecimalConverter()
  Decimal get opening;
  @DecimalConverter()
  Decimal get inflows;
  @DecimalConverter()
  Decimal get outflows;
  @DecimalConverter()
  Decimal get closing;

  /// Create a copy of CashbookAccountSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookAccountSummaryModelCopyWith<CashbookAccountSummaryModel>
  get copyWith =>
      _$CashbookAccountSummaryModelCopyWithImpl<CashbookAccountSummaryModel>(
        this as CashbookAccountSummaryModel,
        _$identity,
      );

  /// Serializes this CashbookAccountSummaryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookAccountSummaryModel &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.opening, opening) || other.opening == opening) &&
            (identical(other.inflows, inflows) || other.inflows == inflows) &&
            (identical(other.outflows, outflows) ||
                other.outflows == outflows) &&
            (identical(other.closing, closing) || other.closing == closing));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    accountId,
    name,
    type,
    opening,
    inflows,
    outflows,
    closing,
  );

  @override
  String toString() {
    return 'CashbookAccountSummaryModel(accountId: $accountId, name: $name, type: $type, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing)';
  }
}

/// @nodoc
abstract mixin class $CashbookAccountSummaryModelCopyWith<$Res> {
  factory $CashbookAccountSummaryModelCopyWith(
    CashbookAccountSummaryModel value,
    $Res Function(CashbookAccountSummaryModel) _then,
  ) = _$CashbookAccountSummaryModelCopyWithImpl;
  @useResult
  $Res call({
    String accountId,
    String name,
    String type,
    @DecimalConverter() Decimal opening,
    @DecimalConverter() Decimal inflows,
    @DecimalConverter() Decimal outflows,
    @DecimalConverter() Decimal closing,
  });
}

/// @nodoc
class _$CashbookAccountSummaryModelCopyWithImpl<$Res>
    implements $CashbookAccountSummaryModelCopyWith<$Res> {
  _$CashbookAccountSummaryModelCopyWithImpl(this._self, this._then);

  final CashbookAccountSummaryModel _self;
  final $Res Function(CashbookAccountSummaryModel) _then;

  /// Create a copy of CashbookAccountSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = null,
    Object? name = null,
    Object? type = null,
    Object? opening = null,
    Object? inflows = null,
    Object? outflows = null,
    Object? closing = null,
  }) {
    return _then(
      _self.copyWith(
        accountId: null == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        opening: null == opening
            ? _self.opening
            : opening // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        inflows: null == inflows
            ? _self.inflows
            : inflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        outflows: null == outflows
            ? _self.outflows
            : outflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closing: null == closing
            ? _self.closing
            : closing // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CashbookAccountSummaryModel].
extension CashbookAccountSummaryModelPatterns on CashbookAccountSummaryModel {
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
    TResult Function(_CashbookAccountSummaryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummaryModel() when $default != null:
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
    TResult Function(_CashbookAccountSummaryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummaryModel():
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
    TResult? Function(_CashbookAccountSummaryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummaryModel() when $default != null:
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
      String accountId,
      String name,
      String type,
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal inflows,
      @DecimalConverter() Decimal outflows,
      @DecimalConverter() Decimal closing,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummaryModel() when $default != null:
        return $default(
          _that.accountId,
          _that.name,
          _that.type,
          _that.opening,
          _that.inflows,
          _that.outflows,
          _that.closing,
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
      String accountId,
      String name,
      String type,
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal inflows,
      @DecimalConverter() Decimal outflows,
      @DecimalConverter() Decimal closing,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummaryModel():
        return $default(
          _that.accountId,
          _that.name,
          _that.type,
          _that.opening,
          _that.inflows,
          _that.outflows,
          _that.closing,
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
      String accountId,
      String name,
      String type,
      @DecimalConverter() Decimal opening,
      @DecimalConverter() Decimal inflows,
      @DecimalConverter() Decimal outflows,
      @DecimalConverter() Decimal closing,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummaryModel() when $default != null:
        return $default(
          _that.accountId,
          _that.name,
          _that.type,
          _that.opening,
          _that.inflows,
          _that.outflows,
          _that.closing,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CashbookAccountSummaryModel extends CashbookAccountSummaryModel {
  const _CashbookAccountSummaryModel({
    required this.accountId,
    required this.name,
    required this.type,
    @DecimalConverter() required this.opening,
    @DecimalConverter() required this.inflows,
    @DecimalConverter() required this.outflows,
    @DecimalConverter() required this.closing,
  }) : super._();
  factory _CashbookAccountSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookAccountSummaryModelFromJson(json);

  @override
  final String accountId;
  @override
  final String name;
  @override
  final String type;
  @override
  @DecimalConverter()
  final Decimal opening;
  @override
  @DecimalConverter()
  final Decimal inflows;
  @override
  @DecimalConverter()
  final Decimal outflows;
  @override
  @DecimalConverter()
  final Decimal closing;

  /// Create a copy of CashbookAccountSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookAccountSummaryModelCopyWith<_CashbookAccountSummaryModel>
  get copyWith =>
      __$CashbookAccountSummaryModelCopyWithImpl<_CashbookAccountSummaryModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$CashbookAccountSummaryModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookAccountSummaryModel &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.opening, opening) || other.opening == opening) &&
            (identical(other.inflows, inflows) || other.inflows == inflows) &&
            (identical(other.outflows, outflows) ||
                other.outflows == outflows) &&
            (identical(other.closing, closing) || other.closing == closing));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    accountId,
    name,
    type,
    opening,
    inflows,
    outflows,
    closing,
  );

  @override
  String toString() {
    return 'CashbookAccountSummaryModel(accountId: $accountId, name: $name, type: $type, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing)';
  }
}

/// @nodoc
abstract mixin class _$CashbookAccountSummaryModelCopyWith<$Res>
    implements $CashbookAccountSummaryModelCopyWith<$Res> {
  factory _$CashbookAccountSummaryModelCopyWith(
    _CashbookAccountSummaryModel value,
    $Res Function(_CashbookAccountSummaryModel) _then,
  ) = __$CashbookAccountSummaryModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String accountId,
    String name,
    String type,
    @DecimalConverter() Decimal opening,
    @DecimalConverter() Decimal inflows,
    @DecimalConverter() Decimal outflows,
    @DecimalConverter() Decimal closing,
  });
}

/// @nodoc
class __$CashbookAccountSummaryModelCopyWithImpl<$Res>
    implements _$CashbookAccountSummaryModelCopyWith<$Res> {
  __$CashbookAccountSummaryModelCopyWithImpl(this._self, this._then);

  final _CashbookAccountSummaryModel _self;
  final $Res Function(_CashbookAccountSummaryModel) _then;

  /// Create a copy of CashbookAccountSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = null,
    Object? name = null,
    Object? type = null,
    Object? opening = null,
    Object? inflows = null,
    Object? outflows = null,
    Object? closing = null,
  }) {
    return _then(
      _CashbookAccountSummaryModel(
        accountId: null == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        opening: null == opening
            ? _self.opening
            : opening // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        inflows: null == inflows
            ? _self.inflows
            : inflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        outflows: null == outflows
            ? _self.outflows
            : outflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        closing: null == closing
            ? _self.closing
            : closing // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// @nodoc
mixin _$CashbookEntryModel {
  String get id;
  @DateOnlyConverter()
  DateTime get entryDate;
  String get accountId;
  String get accountName;
  String get direction;
  @DecimalConverter()
  Decimal get amount;
  String get description;
  String get sourceType;
  String get sourceId;
  String get reconciliationState;
  bool get isReversed;
  String? get projectId;
  String? get reversesEntryId;

  /// Create a copy of CashbookEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookEntryModelCopyWith<CashbookEntryModel> get copyWith =>
      _$CashbookEntryModelCopyWithImpl<CashbookEntryModel>(
        this as CashbookEntryModel,
        _$identity,
      );

  /// Serializes this CashbookEntryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookEntryModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.accountName, accountName) ||
                other.accountName == accountName) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.reconciliationState, reconciliationState) ||
                other.reconciliationState == reconciliationState) &&
            (identical(other.isReversed, isReversed) ||
                other.isReversed == isReversed) &&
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
    accountId,
    accountName,
    direction,
    amount,
    description,
    sourceType,
    sourceId,
    reconciliationState,
    isReversed,
    projectId,
    reversesEntryId,
  );

  @override
  String toString() {
    return 'CashbookEntryModel(id: $id, entryDate: $entryDate, accountId: $accountId, accountName: $accountName, direction: $direction, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, reconciliationState: $reconciliationState, isReversed: $isReversed, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class $CashbookEntryModelCopyWith<$Res> {
  factory $CashbookEntryModelCopyWith(
    CashbookEntryModel value,
    $Res Function(CashbookEntryModel) _then,
  ) = _$CashbookEntryModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime entryDate,
    String accountId,
    String accountName,
    String direction,
    @DecimalConverter() Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    String reconciliationState,
    bool isReversed,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class _$CashbookEntryModelCopyWithImpl<$Res>
    implements $CashbookEntryModelCopyWith<$Res> {
  _$CashbookEntryModelCopyWithImpl(this._self, this._then);

  final CashbookEntryModel _self;
  final $Res Function(CashbookEntryModel) _then;

  /// Create a copy of CashbookEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entryDate = null,
    Object? accountId = null,
    Object? accountName = null,
    Object? direction = null,
    Object? amount = null,
    Object? description = null,
    Object? sourceType = null,
    Object? sourceId = null,
    Object? reconciliationState = null,
    Object? isReversed = null,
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
        accountId: null == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        accountName: null == accountName
            ? _self.accountName
            : accountName // ignore: cast_nullable_to_non_nullable
                  as String,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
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
        reconciliationState: null == reconciliationState
            ? _self.reconciliationState
            : reconciliationState // ignore: cast_nullable_to_non_nullable
                  as String,
        isReversed: null == isReversed
            ? _self.isReversed
            : isReversed // ignore: cast_nullable_to_non_nullable
                  as bool,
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

/// Adds pattern-matching-related methods to [CashbookEntryModel].
extension CashbookEntryModelPatterns on CashbookEntryModel {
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
    TResult Function(_CashbookEntryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookEntryModel() when $default != null:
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
    TResult Function(_CashbookEntryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntryModel():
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
    TResult? Function(_CashbookEntryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntryModel() when $default != null:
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
      String accountId,
      String accountName,
      String direction,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      String reconciliationState,
      bool isReversed,
      String? projectId,
      String? reversesEntryId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookEntryModel() when $default != null:
        return $default(
          _that.id,
          _that.entryDate,
          _that.accountId,
          _that.accountName,
          _that.direction,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.reconciliationState,
          _that.isReversed,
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
      String accountId,
      String accountName,
      String direction,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      String reconciliationState,
      bool isReversed,
      String? projectId,
      String? reversesEntryId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntryModel():
        return $default(
          _that.id,
          _that.entryDate,
          _that.accountId,
          _that.accountName,
          _that.direction,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.reconciliationState,
          _that.isReversed,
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
      String accountId,
      String accountName,
      String direction,
      @DecimalConverter() Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      String reconciliationState,
      bool isReversed,
      String? projectId,
      String? reversesEntryId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntryModel() when $default != null:
        return $default(
          _that.id,
          _that.entryDate,
          _that.accountId,
          _that.accountName,
          _that.direction,
          _that.amount,
          _that.description,
          _that.sourceType,
          _that.sourceId,
          _that.reconciliationState,
          _that.isReversed,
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
class _CashbookEntryModel extends CashbookEntryModel {
  const _CashbookEntryModel({
    required this.id,
    @DateOnlyConverter() required this.entryDate,
    required this.accountId,
    required this.accountName,
    required this.direction,
    @DecimalConverter() required this.amount,
    required this.description,
    required this.sourceType,
    required this.sourceId,
    required this.reconciliationState,
    required this.isReversed,
    this.projectId,
    this.reversesEntryId,
  }) : super._();
  factory _CashbookEntryModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookEntryModelFromJson(json);

  @override
  final String id;
  @override
  @DateOnlyConverter()
  final DateTime entryDate;
  @override
  final String accountId;
  @override
  final String accountName;
  @override
  final String direction;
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
  final String reconciliationState;
  @override
  final bool isReversed;
  @override
  final String? projectId;
  @override
  final String? reversesEntryId;

  /// Create a copy of CashbookEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookEntryModelCopyWith<_CashbookEntryModel> get copyWith =>
      __$CashbookEntryModelCopyWithImpl<_CashbookEntryModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CashbookEntryModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookEntryModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.accountName, accountName) ||
                other.accountName == accountName) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.reconciliationState, reconciliationState) ||
                other.reconciliationState == reconciliationState) &&
            (identical(other.isReversed, isReversed) ||
                other.isReversed == isReversed) &&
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
    accountId,
    accountName,
    direction,
    amount,
    description,
    sourceType,
    sourceId,
    reconciliationState,
    isReversed,
    projectId,
    reversesEntryId,
  );

  @override
  String toString() {
    return 'CashbookEntryModel(id: $id, entryDate: $entryDate, accountId: $accountId, accountName: $accountName, direction: $direction, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, reconciliationState: $reconciliationState, isReversed: $isReversed, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class _$CashbookEntryModelCopyWith<$Res>
    implements $CashbookEntryModelCopyWith<$Res> {
  factory _$CashbookEntryModelCopyWith(
    _CashbookEntryModel value,
    $Res Function(_CashbookEntryModel) _then,
  ) = __$CashbookEntryModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    @DateOnlyConverter() DateTime entryDate,
    String accountId,
    String accountName,
    String direction,
    @DecimalConverter() Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    String reconciliationState,
    bool isReversed,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class __$CashbookEntryModelCopyWithImpl<$Res>
    implements _$CashbookEntryModelCopyWith<$Res> {
  __$CashbookEntryModelCopyWithImpl(this._self, this._then);

  final _CashbookEntryModel _self;
  final $Res Function(_CashbookEntryModel) _then;

  /// Create a copy of CashbookEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? entryDate = null,
    Object? accountId = null,
    Object? accountName = null,
    Object? direction = null,
    Object? amount = null,
    Object? description = null,
    Object? sourceType = null,
    Object? sourceId = null,
    Object? reconciliationState = null,
    Object? isReversed = null,
    Object? projectId = freezed,
    Object? reversesEntryId = freezed,
  }) {
    return _then(
      _CashbookEntryModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        entryDate: null == entryDate
            ? _self.entryDate
            : entryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        accountId: null == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        accountName: null == accountName
            ? _self.accountName
            : accountName // ignore: cast_nullable_to_non_nullable
                  as String,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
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
        reconciliationState: null == reconciliationState
            ? _self.reconciliationState
            : reconciliationState // ignore: cast_nullable_to_non_nullable
                  as String,
        isReversed: null == isReversed
            ? _self.isReversed
            : isReversed // ignore: cast_nullable_to_non_nullable
                  as bool,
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
