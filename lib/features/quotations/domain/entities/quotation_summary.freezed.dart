// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationSummary {
  String get id;
  String get quotationNumber;
  int get version;
  QuotationKind get kind;
  String get title;
  DateTime get quotationDate;
  QuotationStatus get status;
  Decimal get grandTotal;
  DateTime? get approvedAtUtc;

  /// Create a copy of QuotationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationSummaryCopyWith<QuotationSummary> get copyWith =>
      _$QuotationSummaryCopyWithImpl<QuotationSummary>(
        this as QuotationSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.quotationNumber, quotationNumber) ||
                other.quotationNumber == quotationNumber) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    quotationNumber,
    version,
    kind,
    title,
    quotationDate,
    status,
    grandTotal,
    approvedAtUtc,
  );

  @override
  String toString() {
    return 'QuotationSummary(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $QuotationSummaryCopyWith<$Res> {
  factory $QuotationSummaryCopyWith(
    QuotationSummary value,
    $Res Function(QuotationSummary) _then,
  ) = _$QuotationSummaryCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String quotationNumber,
    int version,
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    QuotationStatus status,
    Decimal grandTotal,
    DateTime? approvedAtUtc,
  });
}

/// @nodoc
class _$QuotationSummaryCopyWithImpl<$Res>
    implements $QuotationSummaryCopyWith<$Res> {
  _$QuotationSummaryCopyWithImpl(this._self, this._then);

  final QuotationSummary _self;
  final $Res Function(QuotationSummary) _then;

  /// Create a copy of QuotationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quotationNumber = null,
    Object? version = null,
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? status = null,
    Object? grandTotal = null,
    Object? approvedAtUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationNumber: null == quotationNumber
            ? _self.quotationNumber
            : quotationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationDate: null == quotationDate
            ? _self.quotationDate
            : quotationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as QuotationStatus,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationSummary].
extension QuotationSummaryPatterns on QuotationSummary {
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
    TResult Function(_QuotationSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationSummary() when $default != null:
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
    TResult Function(_QuotationSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummary():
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
    TResult? Function(_QuotationSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummary() when $default != null:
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
      String quotationNumber,
      int version,
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      QuotationStatus status,
      Decimal grandTotal,
      DateTime? approvedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationSummary() when $default != null:
        return $default(
          _that.id,
          _that.quotationNumber,
          _that.version,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.status,
          _that.grandTotal,
          _that.approvedAtUtc,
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
      String quotationNumber,
      int version,
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      QuotationStatus status,
      Decimal grandTotal,
      DateTime? approvedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummary():
        return $default(
          _that.id,
          _that.quotationNumber,
          _that.version,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.status,
          _that.grandTotal,
          _that.approvedAtUtc,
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
      String quotationNumber,
      int version,
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      QuotationStatus status,
      Decimal grandTotal,
      DateTime? approvedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummary() when $default != null:
        return $default(
          _that.id,
          _that.quotationNumber,
          _that.version,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.status,
          _that.grandTotal,
          _that.approvedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _QuotationSummary implements QuotationSummary {
  const _QuotationSummary({
    required this.id,
    required this.quotationNumber,
    required this.version,
    required this.kind,
    required this.title,
    required this.quotationDate,
    required this.status,
    required this.grandTotal,
    required this.approvedAtUtc,
  });

  @override
  final String id;
  @override
  final String quotationNumber;
  @override
  final int version;
  @override
  final QuotationKind kind;
  @override
  final String title;
  @override
  final DateTime quotationDate;
  @override
  final QuotationStatus status;
  @override
  final Decimal grandTotal;
  @override
  final DateTime? approvedAtUtc;

  /// Create a copy of QuotationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationSummaryCopyWith<_QuotationSummary> get copyWith =>
      __$QuotationSummaryCopyWithImpl<_QuotationSummary>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.quotationNumber, quotationNumber) ||
                other.quotationNumber == quotationNumber) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    quotationNumber,
    version,
    kind,
    title,
    quotationDate,
    status,
    grandTotal,
    approvedAtUtc,
  );

  @override
  String toString() {
    return 'QuotationSummary(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$QuotationSummaryCopyWith<$Res>
    implements $QuotationSummaryCopyWith<$Res> {
  factory _$QuotationSummaryCopyWith(
    _QuotationSummary value,
    $Res Function(_QuotationSummary) _then,
  ) = __$QuotationSummaryCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String quotationNumber,
    int version,
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    QuotationStatus status,
    Decimal grandTotal,
    DateTime? approvedAtUtc,
  });
}

/// @nodoc
class __$QuotationSummaryCopyWithImpl<$Res>
    implements _$QuotationSummaryCopyWith<$Res> {
  __$QuotationSummaryCopyWithImpl(this._self, this._then);

  final _QuotationSummary _self;
  final $Res Function(_QuotationSummary) _then;

  /// Create a copy of QuotationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? quotationNumber = null,
    Object? version = null,
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? status = null,
    Object? grandTotal = null,
    Object? approvedAtUtc = freezed,
  }) {
    return _then(
      _QuotationSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationNumber: null == quotationNumber
            ? _self.quotationNumber
            : quotationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationDate: null == quotationDate
            ? _self.quotationDate
            : quotationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as QuotationStatus,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}
