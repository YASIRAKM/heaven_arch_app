// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_lookup_option_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportLookupOptionModel {
  String get id;
  String get label;
  String? get detail;
  bool get isArchived;

  /// Create a copy of ReportLookupOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportLookupOptionModelCopyWith<ReportLookupOptionModel> get copyWith =>
      _$ReportLookupOptionModelCopyWithImpl<ReportLookupOptionModel>(
        this as ReportLookupOptionModel,
        _$identity,
      );

  /// Serializes this ReportLookupOptionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportLookupOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, label, detail, isArchived);

  @override
  String toString() {
    return 'ReportLookupOptionModel(id: $id, label: $label, detail: $detail, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class $ReportLookupOptionModelCopyWith<$Res> {
  factory $ReportLookupOptionModelCopyWith(
    ReportLookupOptionModel value,
    $Res Function(ReportLookupOptionModel) _then,
  ) = _$ReportLookupOptionModelCopyWithImpl;
  @useResult
  $Res call({String id, String label, String? detail, bool isArchived});
}

/// @nodoc
class _$ReportLookupOptionModelCopyWithImpl<$Res>
    implements $ReportLookupOptionModelCopyWith<$Res> {
  _$ReportLookupOptionModelCopyWithImpl(this._self, this._then);

  final ReportLookupOptionModel _self;
  final $Res Function(ReportLookupOptionModel) _then;

  /// Create a copy of ReportLookupOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? detail = freezed,
    Object? isArchived = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        detail: freezed == detail
            ? _self.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportLookupOptionModel].
extension ReportLookupOptionModelPatterns on ReportLookupOptionModel {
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
    TResult Function(_ReportLookupOptionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOptionModel() when $default != null:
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
    TResult Function(_ReportLookupOptionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOptionModel():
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
    TResult? Function(_ReportLookupOptionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOptionModel() when $default != null:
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
    TResult Function(String id, String label, String? detail, bool isArchived)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOptionModel() when $default != null:
        return $default(_that.id, _that.label, _that.detail, _that.isArchived);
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
    TResult Function(String id, String label, String? detail, bool isArchived)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOptionModel():
        return $default(_that.id, _that.label, _that.detail, _that.isArchived);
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
    TResult? Function(String id, String label, String? detail, bool isArchived)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOptionModel() when $default != null:
        return $default(_that.id, _that.label, _that.detail, _that.isArchived);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ReportLookupOptionModel extends ReportLookupOptionModel {
  const _ReportLookupOptionModel({
    required this.id,
    required this.label,
    this.detail,
    this.isArchived = false,
  }) : super._();
  factory _ReportLookupOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ReportLookupOptionModelFromJson(json);

  @override
  final String id;
  @override
  final String label;
  @override
  final String? detail;
  @override
  @JsonKey()
  final bool isArchived;

  /// Create a copy of ReportLookupOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportLookupOptionModelCopyWith<_ReportLookupOptionModel> get copyWith =>
      __$ReportLookupOptionModelCopyWithImpl<_ReportLookupOptionModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$ReportLookupOptionModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportLookupOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, label, detail, isArchived);

  @override
  String toString() {
    return 'ReportLookupOptionModel(id: $id, label: $label, detail: $detail, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class _$ReportLookupOptionModelCopyWith<$Res>
    implements $ReportLookupOptionModelCopyWith<$Res> {
  factory _$ReportLookupOptionModelCopyWith(
    _ReportLookupOptionModel value,
    $Res Function(_ReportLookupOptionModel) _then,
  ) = __$ReportLookupOptionModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String label, String? detail, bool isArchived});
}

/// @nodoc
class __$ReportLookupOptionModelCopyWithImpl<$Res>
    implements _$ReportLookupOptionModelCopyWith<$Res> {
  __$ReportLookupOptionModelCopyWithImpl(this._self, this._then);

  final _ReportLookupOptionModel _self;
  final $Res Function(_ReportLookupOptionModel) _then;

  /// Create a copy of ReportLookupOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? detail = freezed,
    Object? isArchived = null,
  }) {
    return _then(
      _ReportLookupOptionModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        detail: freezed == detail
            ? _self.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
