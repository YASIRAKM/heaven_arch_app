// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cashbook_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashbookReport {
  ReportMeta get meta;
  Decimal get opening;
  Decimal get inflows;
  Decimal get outflows;
  Decimal get closing;
  String get rule;
  List<CashbookAccountSummary> get accounts;
  List<CashbookEntry> get entries;
  String? get accountId;

  /// Create a copy of CashbookReport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookReportCopyWith<CashbookReport> get copyWith =>
      _$CashbookReportCopyWithImpl<CashbookReport>(
        this as CashbookReport,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookReport &&
            (identical(other.meta, meta) || other.meta == meta) &&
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

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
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
    return 'CashbookReport(meta: $meta, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing, rule: $rule, accounts: $accounts, entries: $entries, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $CashbookReportCopyWith<$Res> {
  factory $CashbookReportCopyWith(
    CashbookReport value,
    $Res Function(CashbookReport) _then,
  ) = _$CashbookReportCopyWithImpl;
  @useResult
  $Res call({
    ReportMeta meta,
    Decimal opening,
    Decimal inflows,
    Decimal outflows,
    Decimal closing,
    String rule,
    List<CashbookAccountSummary> accounts,
    List<CashbookEntry> entries,
    String? accountId,
  });

  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$CashbookReportCopyWithImpl<$Res>
    implements $CashbookReportCopyWith<$Res> {
  _$CashbookReportCopyWithImpl(this._self, this._then);

  final CashbookReport _self;
  final $Res Function(CashbookReport) _then;

  /// Create a copy of CashbookReport
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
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
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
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
                  as List<CashbookAccountSummary>,
        entries: null == entries
            ? _self.entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<CashbookEntry>,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of CashbookReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CashbookReport].
extension CashbookReportPatterns on CashbookReport {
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
    TResult Function(_CashbookReport value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookReport() when $default != null:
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
    TResult Function(_CashbookReport value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReport():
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
    TResult? Function(_CashbookReport value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReport() when $default != null:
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
      Decimal opening,
      Decimal inflows,
      Decimal outflows,
      Decimal closing,
      String rule,
      List<CashbookAccountSummary> accounts,
      List<CashbookEntry> entries,
      String? accountId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookReport() when $default != null:
        return $default(
          _that.meta,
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
      ReportMeta meta,
      Decimal opening,
      Decimal inflows,
      Decimal outflows,
      Decimal closing,
      String rule,
      List<CashbookAccountSummary> accounts,
      List<CashbookEntry> entries,
      String? accountId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReport():
        return $default(
          _that.meta,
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
      ReportMeta meta,
      Decimal opening,
      Decimal inflows,
      Decimal outflows,
      Decimal closing,
      String rule,
      List<CashbookAccountSummary> accounts,
      List<CashbookEntry> entries,
      String? accountId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookReport() when $default != null:
        return $default(
          _that.meta,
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

class _CashbookReport implements CashbookReport {
  const _CashbookReport({
    required this.meta,
    required this.opening,
    required this.inflows,
    required this.outflows,
    required this.closing,
    required this.rule,
    required final List<CashbookAccountSummary> accounts,
    required final List<CashbookEntry> entries,
    this.accountId,
  }) : _accounts = accounts,
       _entries = entries;

  @override
  final ReportMeta meta;
  @override
  final Decimal opening;
  @override
  final Decimal inflows;
  @override
  final Decimal outflows;
  @override
  final Decimal closing;
  @override
  final String rule;
  final List<CashbookAccountSummary> _accounts;
  @override
  List<CashbookAccountSummary> get accounts {
    if (_accounts is EqualUnmodifiableListView) return _accounts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_accounts);
  }

  final List<CashbookEntry> _entries;
  @override
  List<CashbookEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final String? accountId;

  /// Create a copy of CashbookReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookReportCopyWith<_CashbookReport> get copyWith =>
      __$CashbookReportCopyWithImpl<_CashbookReport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookReport &&
            (identical(other.meta, meta) || other.meta == meta) &&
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

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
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
    return 'CashbookReport(meta: $meta, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing, rule: $rule, accounts: $accounts, entries: $entries, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$CashbookReportCopyWith<$Res>
    implements $CashbookReportCopyWith<$Res> {
  factory _$CashbookReportCopyWith(
    _CashbookReport value,
    $Res Function(_CashbookReport) _then,
  ) = __$CashbookReportCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMeta meta,
    Decimal opening,
    Decimal inflows,
    Decimal outflows,
    Decimal closing,
    String rule,
    List<CashbookAccountSummary> accounts,
    List<CashbookEntry> entries,
    String? accountId,
  });

  @override
  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$CashbookReportCopyWithImpl<$Res>
    implements _$CashbookReportCopyWith<$Res> {
  __$CashbookReportCopyWithImpl(this._self, this._then);

  final _CashbookReport _self;
  final $Res Function(_CashbookReport) _then;

  /// Create a copy of CashbookReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? meta = null,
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
      _CashbookReport(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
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
                  as List<CashbookAccountSummary>,
        entries: null == entries
            ? _self._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<CashbookEntry>,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of CashbookReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$CashbookAccountSummary {
  String get accountId;
  String get name;
  CashAccountType get type;
  Decimal get opening;
  Decimal get inflows;
  Decimal get outflows;
  Decimal get closing;

  /// Create a copy of CashbookAccountSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookAccountSummaryCopyWith<CashbookAccountSummary> get copyWith =>
      _$CashbookAccountSummaryCopyWithImpl<CashbookAccountSummary>(
        this as CashbookAccountSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookAccountSummary &&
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
    return 'CashbookAccountSummary(accountId: $accountId, name: $name, type: $type, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing)';
  }
}

/// @nodoc
abstract mixin class $CashbookAccountSummaryCopyWith<$Res> {
  factory $CashbookAccountSummaryCopyWith(
    CashbookAccountSummary value,
    $Res Function(CashbookAccountSummary) _then,
  ) = _$CashbookAccountSummaryCopyWithImpl;
  @useResult
  $Res call({
    String accountId,
    String name,
    CashAccountType type,
    Decimal opening,
    Decimal inflows,
    Decimal outflows,
    Decimal closing,
  });
}

/// @nodoc
class _$CashbookAccountSummaryCopyWithImpl<$Res>
    implements $CashbookAccountSummaryCopyWith<$Res> {
  _$CashbookAccountSummaryCopyWithImpl(this._self, this._then);

  final CashbookAccountSummary _self;
  final $Res Function(CashbookAccountSummary) _then;

  /// Create a copy of CashbookAccountSummary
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
                  as CashAccountType,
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

/// Adds pattern-matching-related methods to [CashbookAccountSummary].
extension CashbookAccountSummaryPatterns on CashbookAccountSummary {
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
    TResult Function(_CashbookAccountSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummary() when $default != null:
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
    TResult Function(_CashbookAccountSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummary():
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
    TResult? Function(_CashbookAccountSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummary() when $default != null:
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
      CashAccountType type,
      Decimal opening,
      Decimal inflows,
      Decimal outflows,
      Decimal closing,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummary() when $default != null:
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
      CashAccountType type,
      Decimal opening,
      Decimal inflows,
      Decimal outflows,
      Decimal closing,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummary():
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
      CashAccountType type,
      Decimal opening,
      Decimal inflows,
      Decimal outflows,
      Decimal closing,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookAccountSummary() when $default != null:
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

class _CashbookAccountSummary implements CashbookAccountSummary {
  const _CashbookAccountSummary({
    required this.accountId,
    required this.name,
    required this.type,
    required this.opening,
    required this.inflows,
    required this.outflows,
    required this.closing,
  });

  @override
  final String accountId;
  @override
  final String name;
  @override
  final CashAccountType type;
  @override
  final Decimal opening;
  @override
  final Decimal inflows;
  @override
  final Decimal outflows;
  @override
  final Decimal closing;

  /// Create a copy of CashbookAccountSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookAccountSummaryCopyWith<_CashbookAccountSummary> get copyWith =>
      __$CashbookAccountSummaryCopyWithImpl<_CashbookAccountSummary>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookAccountSummary &&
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
    return 'CashbookAccountSummary(accountId: $accountId, name: $name, type: $type, opening: $opening, inflows: $inflows, outflows: $outflows, closing: $closing)';
  }
}

/// @nodoc
abstract mixin class _$CashbookAccountSummaryCopyWith<$Res>
    implements $CashbookAccountSummaryCopyWith<$Res> {
  factory _$CashbookAccountSummaryCopyWith(
    _CashbookAccountSummary value,
    $Res Function(_CashbookAccountSummary) _then,
  ) = __$CashbookAccountSummaryCopyWithImpl;
  @override
  @useResult
  $Res call({
    String accountId,
    String name,
    CashAccountType type,
    Decimal opening,
    Decimal inflows,
    Decimal outflows,
    Decimal closing,
  });
}

/// @nodoc
class __$CashbookAccountSummaryCopyWithImpl<$Res>
    implements _$CashbookAccountSummaryCopyWith<$Res> {
  __$CashbookAccountSummaryCopyWithImpl(this._self, this._then);

  final _CashbookAccountSummary _self;
  final $Res Function(_CashbookAccountSummary) _then;

  /// Create a copy of CashbookAccountSummary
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
      _CashbookAccountSummary(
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
                  as CashAccountType,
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
mixin _$CashbookEntry {
  String get id;
  DateTime get entryDate;
  String get accountId;
  String get accountName;
  CashDirection get direction;
  Decimal get amount;
  String get description;
  String get sourceType;
  String get sourceId;
  ReconciliationState get reconciliationState;
  bool get isReversed;
  String? get projectId;
  String? get reversesEntryId;

  /// Create a copy of CashbookEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookEntryCopyWith<CashbookEntry> get copyWith =>
      _$CashbookEntryCopyWithImpl<CashbookEntry>(
        this as CashbookEntry,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookEntry &&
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
    return 'CashbookEntry(id: $id, entryDate: $entryDate, accountId: $accountId, accountName: $accountName, direction: $direction, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, reconciliationState: $reconciliationState, isReversed: $isReversed, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class $CashbookEntryCopyWith<$Res> {
  factory $CashbookEntryCopyWith(
    CashbookEntry value,
    $Res Function(CashbookEntry) _then,
  ) = _$CashbookEntryCopyWithImpl;
  @useResult
  $Res call({
    String id,
    DateTime entryDate,
    String accountId,
    String accountName,
    CashDirection direction,
    Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    ReconciliationState reconciliationState,
    bool isReversed,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class _$CashbookEntryCopyWithImpl<$Res>
    implements $CashbookEntryCopyWith<$Res> {
  _$CashbookEntryCopyWithImpl(this._self, this._then);

  final CashbookEntry _self;
  final $Res Function(CashbookEntry) _then;

  /// Create a copy of CashbookEntry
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
                  as CashDirection,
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
                  as ReconciliationState,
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

/// Adds pattern-matching-related methods to [CashbookEntry].
extension CashbookEntryPatterns on CashbookEntry {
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
    TResult Function(_CashbookEntry value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookEntry() when $default != null:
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
    TResult Function(_CashbookEntry value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntry():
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
    TResult? Function(_CashbookEntry value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntry() when $default != null:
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
      String accountId,
      String accountName,
      CashDirection direction,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      ReconciliationState reconciliationState,
      bool isReversed,
      String? projectId,
      String? reversesEntryId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashbookEntry() when $default != null:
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
      DateTime entryDate,
      String accountId,
      String accountName,
      CashDirection direction,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      ReconciliationState reconciliationState,
      bool isReversed,
      String? projectId,
      String? reversesEntryId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntry():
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
      DateTime entryDate,
      String accountId,
      String accountName,
      CashDirection direction,
      Decimal amount,
      String description,
      String sourceType,
      String sourceId,
      ReconciliationState reconciliationState,
      bool isReversed,
      String? projectId,
      String? reversesEntryId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashbookEntry() when $default != null:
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

class _CashbookEntry implements CashbookEntry {
  const _CashbookEntry({
    required this.id,
    required this.entryDate,
    required this.accountId,
    required this.accountName,
    required this.direction,
    required this.amount,
    required this.description,
    required this.sourceType,
    required this.sourceId,
    required this.reconciliationState,
    required this.isReversed,
    this.projectId,
    this.reversesEntryId,
  });

  @override
  final String id;
  @override
  final DateTime entryDate;
  @override
  final String accountId;
  @override
  final String accountName;
  @override
  final CashDirection direction;
  @override
  final Decimal amount;
  @override
  final String description;
  @override
  final String sourceType;
  @override
  final String sourceId;
  @override
  final ReconciliationState reconciliationState;
  @override
  final bool isReversed;
  @override
  final String? projectId;
  @override
  final String? reversesEntryId;

  /// Create a copy of CashbookEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashbookEntryCopyWith<_CashbookEntry> get copyWith =>
      __$CashbookEntryCopyWithImpl<_CashbookEntry>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashbookEntry &&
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
    return 'CashbookEntry(id: $id, entryDate: $entryDate, accountId: $accountId, accountName: $accountName, direction: $direction, amount: $amount, description: $description, sourceType: $sourceType, sourceId: $sourceId, reconciliationState: $reconciliationState, isReversed: $isReversed, projectId: $projectId, reversesEntryId: $reversesEntryId)';
  }
}

/// @nodoc
abstract mixin class _$CashbookEntryCopyWith<$Res>
    implements $CashbookEntryCopyWith<$Res> {
  factory _$CashbookEntryCopyWith(
    _CashbookEntry value,
    $Res Function(_CashbookEntry) _then,
  ) = __$CashbookEntryCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    DateTime entryDate,
    String accountId,
    String accountName,
    CashDirection direction,
    Decimal amount,
    String description,
    String sourceType,
    String sourceId,
    ReconciliationState reconciliationState,
    bool isReversed,
    String? projectId,
    String? reversesEntryId,
  });
}

/// @nodoc
class __$CashbookEntryCopyWithImpl<$Res>
    implements _$CashbookEntryCopyWith<$Res> {
  __$CashbookEntryCopyWithImpl(this._self, this._then);

  final _CashbookEntry _self;
  final $Res Function(_CashbookEntry) _then;

  /// Create a copy of CashbookEntry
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
      _CashbookEntry(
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
                  as CashDirection,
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
                  as ReconciliationState,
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
