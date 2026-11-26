// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_week_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessWeekModel {
  String? get weekStartsOn;

  /// Create a copy of BusinessWeekModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BusinessWeekModelCopyWith<BusinessWeekModel> get copyWith =>
      _$BusinessWeekModelCopyWithImpl<BusinessWeekModel>(
        this as BusinessWeekModel,
        _$identity,
      );

  /// Serializes this BusinessWeekModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BusinessWeekModel &&
            (identical(other.weekStartsOn, weekStartsOn) ||
                other.weekStartsOn == weekStartsOn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, weekStartsOn);

  @override
  String toString() {
    return 'BusinessWeekModel(weekStartsOn: $weekStartsOn)';
  }
}

/// @nodoc
abstract mixin class $BusinessWeekModelCopyWith<$Res> {
  factory $BusinessWeekModelCopyWith(
    BusinessWeekModel value,
    $Res Function(BusinessWeekModel) _then,
  ) = _$BusinessWeekModelCopyWithImpl;
  @useResult
  $Res call({String? weekStartsOn});
}

/// @nodoc
class _$BusinessWeekModelCopyWithImpl<$Res>
    implements $BusinessWeekModelCopyWith<$Res> {
  _$BusinessWeekModelCopyWithImpl(this._self, this._then);

  final BusinessWeekModel _self;
  final $Res Function(BusinessWeekModel) _then;

  /// Create a copy of BusinessWeekModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? weekStartsOn = freezed}) {
    return _then(
      _self.copyWith(
        weekStartsOn: freezed == weekStartsOn
            ? _self.weekStartsOn
            : weekStartsOn // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BusinessWeekModel].
extension BusinessWeekModelPatterns on BusinessWeekModel {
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
    TResult Function(_BusinessWeekModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessWeekModel() when $default != null:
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
    TResult Function(_BusinessWeekModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessWeekModel():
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
    TResult? Function(_BusinessWeekModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessWeekModel() when $default != null:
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
    TResult Function(String? weekStartsOn)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessWeekModel() when $default != null:
        return $default(_that.weekStartsOn);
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
    TResult Function(String? weekStartsOn) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessWeekModel():
        return $default(_that.weekStartsOn);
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
    TResult? Function(String? weekStartsOn)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessWeekModel() when $default != null:
        return $default(_that.weekStartsOn);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BusinessWeekModel extends BusinessWeekModel {
  const _BusinessWeekModel({required this.weekStartsOn}) : super._();
  factory _BusinessWeekModel.fromJson(Map<String, dynamic> json) =>
      _$BusinessWeekModelFromJson(json);

  @override
  final String? weekStartsOn;

  /// Create a copy of BusinessWeekModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BusinessWeekModelCopyWith<_BusinessWeekModel> get copyWith =>
      __$BusinessWeekModelCopyWithImpl<_BusinessWeekModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BusinessWeekModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BusinessWeekModel &&
            (identical(other.weekStartsOn, weekStartsOn) ||
                other.weekStartsOn == weekStartsOn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, weekStartsOn);

  @override
  String toString() {
    return 'BusinessWeekModel(weekStartsOn: $weekStartsOn)';
  }
}

/// @nodoc
abstract mixin class _$BusinessWeekModelCopyWith<$Res>
    implements $BusinessWeekModelCopyWith<$Res> {
  factory _$BusinessWeekModelCopyWith(
    _BusinessWeekModel value,
    $Res Function(_BusinessWeekModel) _then,
  ) = __$BusinessWeekModelCopyWithImpl;
  @override
  @useResult
  $Res call({String? weekStartsOn});
}

/// @nodoc
class __$BusinessWeekModelCopyWithImpl<$Res>
    implements _$BusinessWeekModelCopyWith<$Res> {
  __$BusinessWeekModelCopyWithImpl(this._self, this._then);

  final _BusinessWeekModel _self;
  final $Res Function(_BusinessWeekModel) _then;

  /// Create a copy of BusinessWeekModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? weekStartsOn = freezed}) {
    return _then(
      _BusinessWeekModel(
        weekStartsOn: freezed == weekStartsOn
            ? _self.weekStartsOn
            : weekStartsOn // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
