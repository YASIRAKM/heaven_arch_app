// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessSummaryModel {
  String get id;
  String get name;
  String get currency;
  String get timeZoneId;

  /// Create a copy of BusinessSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BusinessSummaryModelCopyWith<BusinessSummaryModel> get copyWith =>
      _$BusinessSummaryModelCopyWithImpl<BusinessSummaryModel>(
        this as BusinessSummaryModel,
        _$identity,
      );

  /// Serializes this BusinessSummaryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BusinessSummaryModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.timeZoneId, timeZoneId) ||
                other.timeZoneId == timeZoneId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, currency, timeZoneId);

  @override
  String toString() {
    return 'BusinessSummaryModel(id: $id, name: $name, currency: $currency, timeZoneId: $timeZoneId)';
  }
}

/// @nodoc
abstract mixin class $BusinessSummaryModelCopyWith<$Res> {
  factory $BusinessSummaryModelCopyWith(
    BusinessSummaryModel value,
    $Res Function(BusinessSummaryModel) _then,
  ) = _$BusinessSummaryModelCopyWithImpl;
  @useResult
  $Res call({String id, String name, String currency, String timeZoneId});
}

/// @nodoc
class _$BusinessSummaryModelCopyWithImpl<$Res>
    implements $BusinessSummaryModelCopyWith<$Res> {
  _$BusinessSummaryModelCopyWithImpl(this._self, this._then);

  final BusinessSummaryModel _self;
  final $Res Function(BusinessSummaryModel) _then;

  /// Create a copy of BusinessSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? timeZoneId = null,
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BusinessSummaryModel].
extension BusinessSummaryModelPatterns on BusinessSummaryModel {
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
    TResult Function(_BusinessSummaryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessSummaryModel() when $default != null:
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
    TResult Function(_BusinessSummaryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSummaryModel():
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
    TResult? Function(_BusinessSummaryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSummaryModel() when $default != null:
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
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessSummaryModel() when $default != null:
        return $default(_that.id, _that.name, _that.currency, _that.timeZoneId);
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
    TResult Function(String id, String name, String currency, String timeZoneId)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSummaryModel():
        return $default(_that.id, _that.name, _that.currency, _that.timeZoneId);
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
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessSummaryModel() when $default != null:
        return $default(_that.id, _that.name, _that.currency, _that.timeZoneId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BusinessSummaryModel extends BusinessSummaryModel {
  const _BusinessSummaryModel({
    required this.id,
    required this.name,
    required this.currency,
    required this.timeZoneId,
  }) : super._();
  factory _BusinessSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$BusinessSummaryModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String currency;
  @override
  final String timeZoneId;

  /// Create a copy of BusinessSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BusinessSummaryModelCopyWith<_BusinessSummaryModel> get copyWith =>
      __$BusinessSummaryModelCopyWithImpl<_BusinessSummaryModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$BusinessSummaryModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BusinessSummaryModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.timeZoneId, timeZoneId) ||
                other.timeZoneId == timeZoneId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, currency, timeZoneId);

  @override
  String toString() {
    return 'BusinessSummaryModel(id: $id, name: $name, currency: $currency, timeZoneId: $timeZoneId)';
  }
}

/// @nodoc
abstract mixin class _$BusinessSummaryModelCopyWith<$Res>
    implements $BusinessSummaryModelCopyWith<$Res> {
  factory _$BusinessSummaryModelCopyWith(
    _BusinessSummaryModel value,
    $Res Function(_BusinessSummaryModel) _then,
  ) = __$BusinessSummaryModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String currency, String timeZoneId});
}

/// @nodoc
class __$BusinessSummaryModelCopyWithImpl<$Res>
    implements _$BusinessSummaryModelCopyWith<$Res> {
  __$BusinessSummaryModelCopyWithImpl(this._self, this._then);

  final _BusinessSummaryModel _self;
  final $Res Function(_BusinessSummaryModel) _then;

  /// Create a copy of BusinessSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? timeZoneId = null,
  }) {
    return _then(
      _BusinessSummaryModel(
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
      ),
    );
  }
}
