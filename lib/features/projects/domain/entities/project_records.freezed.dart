// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_records.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectQuotation {
  String get id;
  String get quotationNumber;
  int get version;
  QuotationKind get kind;
  String get title;
  DateTime get quotationDate;
  QuotationStatus get status;
  Decimal get grandTotal;
  DateTime? get approvedAtUtc;

  /// Create a copy of ProjectQuotation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectQuotationCopyWith<ProjectQuotation> get copyWith =>
      _$ProjectQuotationCopyWithImpl<ProjectQuotation>(
        this as ProjectQuotation,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectQuotation &&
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
    return 'ProjectQuotation(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ProjectQuotationCopyWith<$Res> {
  factory $ProjectQuotationCopyWith(
    ProjectQuotation value,
    $Res Function(ProjectQuotation) _then,
  ) = _$ProjectQuotationCopyWithImpl;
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
class _$ProjectQuotationCopyWithImpl<$Res>
    implements $ProjectQuotationCopyWith<$Res> {
  _$ProjectQuotationCopyWithImpl(this._self, this._then);

  final ProjectQuotation _self;
  final $Res Function(ProjectQuotation) _then;

  /// Create a copy of ProjectQuotation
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

/// Adds pattern-matching-related methods to [ProjectQuotation].
extension ProjectQuotationPatterns on ProjectQuotation {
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
    TResult Function(_ProjectQuotation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectQuotation() when $default != null:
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
    TResult Function(_ProjectQuotation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectQuotation():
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
    TResult? Function(_ProjectQuotation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectQuotation() when $default != null:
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
      case _ProjectQuotation() when $default != null:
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
      case _ProjectQuotation():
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
      case _ProjectQuotation() when $default != null:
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

class _ProjectQuotation implements ProjectQuotation {
  const _ProjectQuotation({
    required this.id,
    required this.quotationNumber,
    required this.version,
    required this.kind,
    required this.title,
    required this.quotationDate,
    required this.status,
    required this.grandTotal,
    this.approvedAtUtc,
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

  /// Create a copy of ProjectQuotation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectQuotationCopyWith<_ProjectQuotation> get copyWith =>
      __$ProjectQuotationCopyWithImpl<_ProjectQuotation>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectQuotation &&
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
    return 'ProjectQuotation(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ProjectQuotationCopyWith<$Res>
    implements $ProjectQuotationCopyWith<$Res> {
  factory _$ProjectQuotationCopyWith(
    _ProjectQuotation value,
    $Res Function(_ProjectQuotation) _then,
  ) = __$ProjectQuotationCopyWithImpl;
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
class __$ProjectQuotationCopyWithImpl<$Res>
    implements _$ProjectQuotationCopyWith<$Res> {
  __$ProjectQuotationCopyWithImpl(this._self, this._then);

  final _ProjectQuotation _self;
  final $Res Function(_ProjectQuotation) _then;

  /// Create a copy of ProjectQuotation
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
      _ProjectQuotation(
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

/// @nodoc
mixin _$ProjectBill {
  String get id;
  String get vendorName;
  String get billNumber;
  DateTime get billDate;
  MaterialBillStatus get status;
  Decimal get netAmount;
  Decimal get netAfterReturns;
  String? get category;

  /// Create a copy of ProjectBill
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectBillCopyWith<ProjectBill> get copyWith =>
      _$ProjectBillCopyWithImpl<ProjectBill>(this as ProjectBill, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectBill &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.netAfterReturns, netAfterReturns) ||
                other.netAfterReturns == netAfterReturns) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vendorName,
    billNumber,
    billDate,
    status,
    netAmount,
    netAfterReturns,
    category,
  );

  @override
  String toString() {
    return 'ProjectBill(id: $id, vendorName: $vendorName, billNumber: $billNumber, billDate: $billDate, status: $status, netAmount: $netAmount, netAfterReturns: $netAfterReturns, category: $category)';
  }
}

/// @nodoc
abstract mixin class $ProjectBillCopyWith<$Res> {
  factory $ProjectBillCopyWith(
    ProjectBill value,
    $Res Function(ProjectBill) _then,
  ) = _$ProjectBillCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String vendorName,
    String billNumber,
    DateTime billDate,
    MaterialBillStatus status,
    Decimal netAmount,
    Decimal netAfterReturns,
    String? category,
  });
}

/// @nodoc
class _$ProjectBillCopyWithImpl<$Res> implements $ProjectBillCopyWith<$Res> {
  _$ProjectBillCopyWithImpl(this._self, this._then);

  final ProjectBill _self;
  final $Res Function(ProjectBill) _then;

  /// Create a copy of ProjectBill
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vendorName = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? status = null,
    Object? netAmount = null,
    Object? netAfterReturns = null,
    Object? category = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorName: null == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String,
        billNumber: null == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        billDate: null == billDate
            ? _self.billDate
            : billDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MaterialBillStatus,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAfterReturns: null == netAfterReturns
            ? _self.netAfterReturns
            : netAfterReturns // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectBill].
extension ProjectBillPatterns on ProjectBill {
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
    TResult Function(_ProjectBill value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectBill() when $default != null:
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
    TResult Function(_ProjectBill value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBill():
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
    TResult? Function(_ProjectBill value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBill() when $default != null:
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
      String vendorName,
      String billNumber,
      DateTime billDate,
      MaterialBillStatus status,
      Decimal netAmount,
      Decimal netAfterReturns,
      String? category,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectBill() when $default != null:
        return $default(
          _that.id,
          _that.vendorName,
          _that.billNumber,
          _that.billDate,
          _that.status,
          _that.netAmount,
          _that.netAfterReturns,
          _that.category,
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
      String vendorName,
      String billNumber,
      DateTime billDate,
      MaterialBillStatus status,
      Decimal netAmount,
      Decimal netAfterReturns,
      String? category,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBill():
        return $default(
          _that.id,
          _that.vendorName,
          _that.billNumber,
          _that.billDate,
          _that.status,
          _that.netAmount,
          _that.netAfterReturns,
          _that.category,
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
      String vendorName,
      String billNumber,
      DateTime billDate,
      MaterialBillStatus status,
      Decimal netAmount,
      Decimal netAfterReturns,
      String? category,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBill() when $default != null:
        return $default(
          _that.id,
          _that.vendorName,
          _that.billNumber,
          _that.billDate,
          _that.status,
          _that.netAmount,
          _that.netAfterReturns,
          _that.category,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectBill implements ProjectBill {
  const _ProjectBill({
    required this.id,
    required this.vendorName,
    required this.billNumber,
    required this.billDate,
    required this.status,
    required this.netAmount,
    required this.netAfterReturns,
    this.category,
  });

  @override
  final String id;
  @override
  final String vendorName;
  @override
  final String billNumber;
  @override
  final DateTime billDate;
  @override
  final MaterialBillStatus status;
  @override
  final Decimal netAmount;
  @override
  final Decimal netAfterReturns;
  @override
  final String? category;

  /// Create a copy of ProjectBill
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectBillCopyWith<_ProjectBill> get copyWith =>
      __$ProjectBillCopyWithImpl<_ProjectBill>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectBill &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.netAfterReturns, netAfterReturns) ||
                other.netAfterReturns == netAfterReturns) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vendorName,
    billNumber,
    billDate,
    status,
    netAmount,
    netAfterReturns,
    category,
  );

  @override
  String toString() {
    return 'ProjectBill(id: $id, vendorName: $vendorName, billNumber: $billNumber, billDate: $billDate, status: $status, netAmount: $netAmount, netAfterReturns: $netAfterReturns, category: $category)';
  }
}

/// @nodoc
abstract mixin class _$ProjectBillCopyWith<$Res>
    implements $ProjectBillCopyWith<$Res> {
  factory _$ProjectBillCopyWith(
    _ProjectBill value,
    $Res Function(_ProjectBill) _then,
  ) = __$ProjectBillCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String vendorName,
    String billNumber,
    DateTime billDate,
    MaterialBillStatus status,
    Decimal netAmount,
    Decimal netAfterReturns,
    String? category,
  });
}

/// @nodoc
class __$ProjectBillCopyWithImpl<$Res> implements _$ProjectBillCopyWith<$Res> {
  __$ProjectBillCopyWithImpl(this._self, this._then);

  final _ProjectBill _self;
  final $Res Function(_ProjectBill) _then;

  /// Create a copy of ProjectBill
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? vendorName = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? status = null,
    Object? netAmount = null,
    Object? netAfterReturns = null,
    Object? category = freezed,
  }) {
    return _then(
      _ProjectBill(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorName: null == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String,
        billNumber: null == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        billDate: null == billDate
            ? _self.billDate
            : billDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MaterialBillStatus,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAfterReturns: null == netAfterReturns
            ? _self.netAfterReturns
            : netAfterReturns // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$ProjectSettlement {
  String get projectId;
  int get version;
  SettlementStatus get status;
  DateTime get settlementDate;
  Decimal get contractValue;
  Decimal get clientAdvances;
  Decimal get totalProjectCost;
  Decimal get priorSettlements;
  Decimal get netAmount;
  SettlementDirection get direction;
  String get rule;
  String? get id;
  String? get settlementNumber;
  DateTime? get finalizedAtUtc;

  /// Create a copy of ProjectSettlement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectSettlementCopyWith<ProjectSettlement> get copyWith =>
      _$ProjectSettlementCopyWithImpl<ProjectSettlement>(
        this as ProjectSettlement,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectSettlement &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.settlementDate, settlementDate) ||
                other.settlementDate == settlementDate) &&
            (identical(other.contractValue, contractValue) ||
                other.contractValue == contractValue) &&
            (identical(other.clientAdvances, clientAdvances) ||
                other.clientAdvances == clientAdvances) &&
            (identical(other.totalProjectCost, totalProjectCost) ||
                other.totalProjectCost == totalProjectCost) &&
            (identical(other.priorSettlements, priorSettlements) ||
                other.priorSettlements == priorSettlements) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.rule, rule) || other.rule == rule) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.settlementNumber, settlementNumber) ||
                other.settlementNumber == settlementNumber) &&
            (identical(other.finalizedAtUtc, finalizedAtUtc) ||
                other.finalizedAtUtc == finalizedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    projectId,
    version,
    status,
    settlementDate,
    contractValue,
    clientAdvances,
    totalProjectCost,
    priorSettlements,
    netAmount,
    direction,
    rule,
    id,
    settlementNumber,
    finalizedAtUtc,
  );

  @override
  String toString() {
    return 'ProjectSettlement(projectId: $projectId, version: $version, status: $status, settlementDate: $settlementDate, contractValue: $contractValue, clientAdvances: $clientAdvances, totalProjectCost: $totalProjectCost, priorSettlements: $priorSettlements, netAmount: $netAmount, direction: $direction, rule: $rule, id: $id, settlementNumber: $settlementNumber, finalizedAtUtc: $finalizedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ProjectSettlementCopyWith<$Res> {
  factory $ProjectSettlementCopyWith(
    ProjectSettlement value,
    $Res Function(ProjectSettlement) _then,
  ) = _$ProjectSettlementCopyWithImpl;
  @useResult
  $Res call({
    String projectId,
    int version,
    SettlementStatus status,
    DateTime settlementDate,
    Decimal contractValue,
    Decimal clientAdvances,
    Decimal totalProjectCost,
    Decimal priorSettlements,
    Decimal netAmount,
    SettlementDirection direction,
    String rule,
    String? id,
    String? settlementNumber,
    DateTime? finalizedAtUtc,
  });
}

/// @nodoc
class _$ProjectSettlementCopyWithImpl<$Res>
    implements $ProjectSettlementCopyWith<$Res> {
  _$ProjectSettlementCopyWithImpl(this._self, this._then);

  final ProjectSettlement _self;
  final $Res Function(ProjectSettlement) _then;

  /// Create a copy of ProjectSettlement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectId = null,
    Object? version = null,
    Object? status = null,
    Object? settlementDate = null,
    Object? contractValue = null,
    Object? clientAdvances = null,
    Object? totalProjectCost = null,
    Object? priorSettlements = null,
    Object? netAmount = null,
    Object? direction = null,
    Object? rule = null,
    Object? id = freezed,
    Object? settlementNumber = freezed,
    Object? finalizedAtUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SettlementStatus,
        settlementDate: null == settlementDate
            ? _self.settlementDate
            : settlementDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        contractValue: null == contractValue
            ? _self.contractValue
            : contractValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        clientAdvances: null == clientAdvances
            ? _self.clientAdvances
            : clientAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalProjectCost: null == totalProjectCost
            ? _self.totalProjectCost
            : totalProjectCost // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        priorSettlements: null == priorSettlements
            ? _self.priorSettlements
            : priorSettlements // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as SettlementDirection,
        rule: null == rule
            ? _self.rule
            : rule // ignore: cast_nullable_to_non_nullable
                  as String,
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        settlementNumber: freezed == settlementNumber
            ? _self.settlementNumber
            : settlementNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalizedAtUtc: freezed == finalizedAtUtc
            ? _self.finalizedAtUtc
            : finalizedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectSettlement].
extension ProjectSettlementPatterns on ProjectSettlement {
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
    TResult Function(_ProjectSettlement value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectSettlement() when $default != null:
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
    TResult Function(_ProjectSettlement value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectSettlement():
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
    TResult? Function(_ProjectSettlement value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectSettlement() when $default != null:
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
      String projectId,
      int version,
      SettlementStatus status,
      DateTime settlementDate,
      Decimal contractValue,
      Decimal clientAdvances,
      Decimal totalProjectCost,
      Decimal priorSettlements,
      Decimal netAmount,
      SettlementDirection direction,
      String rule,
      String? id,
      String? settlementNumber,
      DateTime? finalizedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectSettlement() when $default != null:
        return $default(
          _that.projectId,
          _that.version,
          _that.status,
          _that.settlementDate,
          _that.contractValue,
          _that.clientAdvances,
          _that.totalProjectCost,
          _that.priorSettlements,
          _that.netAmount,
          _that.direction,
          _that.rule,
          _that.id,
          _that.settlementNumber,
          _that.finalizedAtUtc,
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
      String projectId,
      int version,
      SettlementStatus status,
      DateTime settlementDate,
      Decimal contractValue,
      Decimal clientAdvances,
      Decimal totalProjectCost,
      Decimal priorSettlements,
      Decimal netAmount,
      SettlementDirection direction,
      String rule,
      String? id,
      String? settlementNumber,
      DateTime? finalizedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectSettlement():
        return $default(
          _that.projectId,
          _that.version,
          _that.status,
          _that.settlementDate,
          _that.contractValue,
          _that.clientAdvances,
          _that.totalProjectCost,
          _that.priorSettlements,
          _that.netAmount,
          _that.direction,
          _that.rule,
          _that.id,
          _that.settlementNumber,
          _that.finalizedAtUtc,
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
      String projectId,
      int version,
      SettlementStatus status,
      DateTime settlementDate,
      Decimal contractValue,
      Decimal clientAdvances,
      Decimal totalProjectCost,
      Decimal priorSettlements,
      Decimal netAmount,
      SettlementDirection direction,
      String rule,
      String? id,
      String? settlementNumber,
      DateTime? finalizedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectSettlement() when $default != null:
        return $default(
          _that.projectId,
          _that.version,
          _that.status,
          _that.settlementDate,
          _that.contractValue,
          _that.clientAdvances,
          _that.totalProjectCost,
          _that.priorSettlements,
          _that.netAmount,
          _that.direction,
          _that.rule,
          _that.id,
          _that.settlementNumber,
          _that.finalizedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectSettlement implements ProjectSettlement {
  const _ProjectSettlement({
    required this.projectId,
    required this.version,
    required this.status,
    required this.settlementDate,
    required this.contractValue,
    required this.clientAdvances,
    required this.totalProjectCost,
    required this.priorSettlements,
    required this.netAmount,
    required this.direction,
    required this.rule,
    this.id,
    this.settlementNumber,
    this.finalizedAtUtc,
  });

  @override
  final String projectId;
  @override
  final int version;
  @override
  final SettlementStatus status;
  @override
  final DateTime settlementDate;
  @override
  final Decimal contractValue;
  @override
  final Decimal clientAdvances;
  @override
  final Decimal totalProjectCost;
  @override
  final Decimal priorSettlements;
  @override
  final Decimal netAmount;
  @override
  final SettlementDirection direction;
  @override
  final String rule;
  @override
  final String? id;
  @override
  final String? settlementNumber;
  @override
  final DateTime? finalizedAtUtc;

  /// Create a copy of ProjectSettlement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectSettlementCopyWith<_ProjectSettlement> get copyWith =>
      __$ProjectSettlementCopyWithImpl<_ProjectSettlement>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectSettlement &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.settlementDate, settlementDate) ||
                other.settlementDate == settlementDate) &&
            (identical(other.contractValue, contractValue) ||
                other.contractValue == contractValue) &&
            (identical(other.clientAdvances, clientAdvances) ||
                other.clientAdvances == clientAdvances) &&
            (identical(other.totalProjectCost, totalProjectCost) ||
                other.totalProjectCost == totalProjectCost) &&
            (identical(other.priorSettlements, priorSettlements) ||
                other.priorSettlements == priorSettlements) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.rule, rule) || other.rule == rule) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.settlementNumber, settlementNumber) ||
                other.settlementNumber == settlementNumber) &&
            (identical(other.finalizedAtUtc, finalizedAtUtc) ||
                other.finalizedAtUtc == finalizedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    projectId,
    version,
    status,
    settlementDate,
    contractValue,
    clientAdvances,
    totalProjectCost,
    priorSettlements,
    netAmount,
    direction,
    rule,
    id,
    settlementNumber,
    finalizedAtUtc,
  );

  @override
  String toString() {
    return 'ProjectSettlement(projectId: $projectId, version: $version, status: $status, settlementDate: $settlementDate, contractValue: $contractValue, clientAdvances: $clientAdvances, totalProjectCost: $totalProjectCost, priorSettlements: $priorSettlements, netAmount: $netAmount, direction: $direction, rule: $rule, id: $id, settlementNumber: $settlementNumber, finalizedAtUtc: $finalizedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ProjectSettlementCopyWith<$Res>
    implements $ProjectSettlementCopyWith<$Res> {
  factory _$ProjectSettlementCopyWith(
    _ProjectSettlement value,
    $Res Function(_ProjectSettlement) _then,
  ) = __$ProjectSettlementCopyWithImpl;
  @override
  @useResult
  $Res call({
    String projectId,
    int version,
    SettlementStatus status,
    DateTime settlementDate,
    Decimal contractValue,
    Decimal clientAdvances,
    Decimal totalProjectCost,
    Decimal priorSettlements,
    Decimal netAmount,
    SettlementDirection direction,
    String rule,
    String? id,
    String? settlementNumber,
    DateTime? finalizedAtUtc,
  });
}

/// @nodoc
class __$ProjectSettlementCopyWithImpl<$Res>
    implements _$ProjectSettlementCopyWith<$Res> {
  __$ProjectSettlementCopyWithImpl(this._self, this._then);

  final _ProjectSettlement _self;
  final $Res Function(_ProjectSettlement) _then;

  /// Create a copy of ProjectSettlement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? projectId = null,
    Object? version = null,
    Object? status = null,
    Object? settlementDate = null,
    Object? contractValue = null,
    Object? clientAdvances = null,
    Object? totalProjectCost = null,
    Object? priorSettlements = null,
    Object? netAmount = null,
    Object? direction = null,
    Object? rule = null,
    Object? id = freezed,
    Object? settlementNumber = freezed,
    Object? finalizedAtUtc = freezed,
  }) {
    return _then(
      _ProjectSettlement(
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SettlementStatus,
        settlementDate: null == settlementDate
            ? _self.settlementDate
            : settlementDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        contractValue: null == contractValue
            ? _self.contractValue
            : contractValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        clientAdvances: null == clientAdvances
            ? _self.clientAdvances
            : clientAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalProjectCost: null == totalProjectCost
            ? _self.totalProjectCost
            : totalProjectCost // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        priorSettlements: null == priorSettlements
            ? _self.priorSettlements
            : priorSettlements // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as SettlementDirection,
        rule: null == rule
            ? _self.rule
            : rule // ignore: cast_nullable_to_non_nullable
                  as String,
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        settlementNumber: freezed == settlementNumber
            ? _self.settlementNumber
            : settlementNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalizedAtUtc: freezed == finalizedAtUtc
            ? _self.finalizedAtUtc
            : finalizedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}
