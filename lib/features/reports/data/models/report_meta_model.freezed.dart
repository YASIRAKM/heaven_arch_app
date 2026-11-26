// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_meta_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportMetaModel {
  @DateOnlyConverter()
  DateTime get from;
  @DateOnlyConverter()
  DateTime get to;
  String get timeZoneId;
  String get currency;
  Map<String, String> get filters;
  List<String> get includes;
  @UtcDateTimeConverter()
  DateTime get generatedAtUtc;

  /// Create a copy of ReportMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<ReportMetaModel> get copyWith =>
      _$ReportMetaModelCopyWithImpl<ReportMetaModel>(
        this as ReportMetaModel,
        _$identity,
      );

  /// Serializes this ReportMetaModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportMetaModel &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.timeZoneId, timeZoneId) ||
                other.timeZoneId == timeZoneId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality().equals(other.filters, filters) &&
            const DeepCollectionEquality().equals(other.includes, includes) &&
            (identical(other.generatedAtUtc, generatedAtUtc) ||
                other.generatedAtUtc == generatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    timeZoneId,
    currency,
    const DeepCollectionEquality().hash(filters),
    const DeepCollectionEquality().hash(includes),
    generatedAtUtc,
  );

  @override
  String toString() {
    return 'ReportMetaModel(from: $from, to: $to, timeZoneId: $timeZoneId, currency: $currency, filters: $filters, includes: $includes, generatedAtUtc: $generatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ReportMetaModelCopyWith<$Res> {
  factory $ReportMetaModelCopyWith(
    ReportMetaModel value,
    $Res Function(ReportMetaModel) _then,
  ) = _$ReportMetaModelCopyWithImpl;
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime from,
    @DateOnlyConverter() DateTime to,
    String timeZoneId,
    String currency,
    Map<String, String> filters,
    List<String> includes,
    @UtcDateTimeConverter() DateTime generatedAtUtc,
  });
}

/// @nodoc
class _$ReportMetaModelCopyWithImpl<$Res>
    implements $ReportMetaModelCopyWith<$Res> {
  _$ReportMetaModelCopyWithImpl(this._self, this._then);

  final ReportMetaModel _self;
  final $Res Function(ReportMetaModel) _then;

  /// Create a copy of ReportMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? timeZoneId = null,
    Object? currency = null,
    Object? filters = null,
    Object? includes = null,
    Object? generatedAtUtc = null,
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
        timeZoneId: null == timeZoneId
            ? _self.timeZoneId
            : timeZoneId // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        filters: null == filters
            ? _self.filters
            : filters // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
        includes: null == includes
            ? _self.includes
            : includes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        generatedAtUtc: null == generatedAtUtc
            ? _self.generatedAtUtc
            : generatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportMetaModel].
extension ReportMetaModelPatterns on ReportMetaModel {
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
    TResult Function(_ReportMetaModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportMetaModel() when $default != null:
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
    TResult Function(_ReportMetaModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportMetaModel():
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
    TResult? Function(_ReportMetaModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportMetaModel() when $default != null:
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
      String timeZoneId,
      String currency,
      Map<String, String> filters,
      List<String> includes,
      @UtcDateTimeConverter() DateTime generatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportMetaModel() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.timeZoneId,
          _that.currency,
          _that.filters,
          _that.includes,
          _that.generatedAtUtc,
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
      String timeZoneId,
      String currency,
      Map<String, String> filters,
      List<String> includes,
      @UtcDateTimeConverter() DateTime generatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportMetaModel():
        return $default(
          _that.from,
          _that.to,
          _that.timeZoneId,
          _that.currency,
          _that.filters,
          _that.includes,
          _that.generatedAtUtc,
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
      String timeZoneId,
      String currency,
      Map<String, String> filters,
      List<String> includes,
      @UtcDateTimeConverter() DateTime generatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportMetaModel() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.timeZoneId,
          _that.currency,
          _that.filters,
          _that.includes,
          _that.generatedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ReportMetaModel extends ReportMetaModel {
  const _ReportMetaModel({
    @DateOnlyConverter() required this.from,
    @DateOnlyConverter() required this.to,
    required this.timeZoneId,
    required this.currency,
    required final Map<String, String> filters,
    required final List<String> includes,
    @UtcDateTimeConverter() required this.generatedAtUtc,
  }) : _filters = filters,
       _includes = includes,
       super._();
  factory _ReportMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ReportMetaModelFromJson(json);

  @override
  @DateOnlyConverter()
  final DateTime from;
  @override
  @DateOnlyConverter()
  final DateTime to;
  @override
  final String timeZoneId;
  @override
  final String currency;
  final Map<String, String> _filters;
  @override
  Map<String, String> get filters {
    if (_filters is EqualUnmodifiableMapView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_filters);
  }

  final List<String> _includes;
  @override
  List<String> get includes {
    if (_includes is EqualUnmodifiableListView) return _includes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_includes);
  }

  @override
  @UtcDateTimeConverter()
  final DateTime generatedAtUtc;

  /// Create a copy of ReportMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportMetaModelCopyWith<_ReportMetaModel> get copyWith =>
      __$ReportMetaModelCopyWithImpl<_ReportMetaModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ReportMetaModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportMetaModel &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.timeZoneId, timeZoneId) ||
                other.timeZoneId == timeZoneId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality().equals(other._filters, _filters) &&
            const DeepCollectionEquality().equals(other._includes, _includes) &&
            (identical(other.generatedAtUtc, generatedAtUtc) ||
                other.generatedAtUtc == generatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    timeZoneId,
    currency,
    const DeepCollectionEquality().hash(_filters),
    const DeepCollectionEquality().hash(_includes),
    generatedAtUtc,
  );

  @override
  String toString() {
    return 'ReportMetaModel(from: $from, to: $to, timeZoneId: $timeZoneId, currency: $currency, filters: $filters, includes: $includes, generatedAtUtc: $generatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ReportMetaModelCopyWith<$Res>
    implements $ReportMetaModelCopyWith<$Res> {
  factory _$ReportMetaModelCopyWith(
    _ReportMetaModel value,
    $Res Function(_ReportMetaModel) _then,
  ) = __$ReportMetaModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime from,
    @DateOnlyConverter() DateTime to,
    String timeZoneId,
    String currency,
    Map<String, String> filters,
    List<String> includes,
    @UtcDateTimeConverter() DateTime generatedAtUtc,
  });
}

/// @nodoc
class __$ReportMetaModelCopyWithImpl<$Res>
    implements _$ReportMetaModelCopyWith<$Res> {
  __$ReportMetaModelCopyWithImpl(this._self, this._then);

  final _ReportMetaModel _self;
  final $Res Function(_ReportMetaModel) _then;

  /// Create a copy of ReportMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? timeZoneId = null,
    Object? currency = null,
    Object? filters = null,
    Object? includes = null,
    Object? generatedAtUtc = null,
  }) {
    return _then(
      _ReportMetaModel(
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        timeZoneId: null == timeZoneId
            ? _self.timeZoneId
            : timeZoneId // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        filters: null == filters
            ? _self._filters
            : filters // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
        includes: null == includes
            ? _self._includes
            : includes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        generatedAtUtc: null == generatedAtUtc
            ? _self.generatedAtUtc
            : generatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
