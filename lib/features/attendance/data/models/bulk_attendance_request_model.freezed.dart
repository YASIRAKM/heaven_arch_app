// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bulk_attendance_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BulkAttendanceRequestModel {
  List<AttendanceRequestModel> get records;
  bool get overwriteExisting;

  /// Create a copy of BulkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BulkAttendanceRequestModelCopyWith<BulkAttendanceRequestModel>
  get copyWith =>
      _$BulkAttendanceRequestModelCopyWithImpl<BulkAttendanceRequestModel>(
        this as BulkAttendanceRequestModel,
        _$identity,
      );

  /// Serializes this BulkAttendanceRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BulkAttendanceRequestModel &&
            const DeepCollectionEquality().equals(other.records, records) &&
            (identical(other.overwriteExisting, overwriteExisting) ||
                other.overwriteExisting == overwriteExisting));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(records),
    overwriteExisting,
  );

  @override
  String toString() {
    return 'BulkAttendanceRequestModel(records: $records, overwriteExisting: $overwriteExisting)';
  }
}

/// @nodoc
abstract mixin class $BulkAttendanceRequestModelCopyWith<$Res> {
  factory $BulkAttendanceRequestModelCopyWith(
    BulkAttendanceRequestModel value,
    $Res Function(BulkAttendanceRequestModel) _then,
  ) = _$BulkAttendanceRequestModelCopyWithImpl;
  @useResult
  $Res call({List<AttendanceRequestModel> records, bool overwriteExisting});
}

/// @nodoc
class _$BulkAttendanceRequestModelCopyWithImpl<$Res>
    implements $BulkAttendanceRequestModelCopyWith<$Res> {
  _$BulkAttendanceRequestModelCopyWithImpl(this._self, this._then);

  final BulkAttendanceRequestModel _self;
  final $Res Function(BulkAttendanceRequestModel) _then;

  /// Create a copy of BulkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? records = null, Object? overwriteExisting = null}) {
    return _then(
      _self.copyWith(
        records: null == records
            ? _self.records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRequestModel>,
        overwriteExisting: null == overwriteExisting
            ? _self.overwriteExisting
            : overwriteExisting // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BulkAttendanceRequestModel].
extension BulkAttendanceRequestModelPatterns on BulkAttendanceRequestModel {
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
    TResult Function(_BulkAttendanceRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceRequestModel() when $default != null:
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
    TResult Function(_BulkAttendanceRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceRequestModel():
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
    TResult? Function(_BulkAttendanceRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceRequestModel() when $default != null:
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
      List<AttendanceRequestModel> records,
      bool overwriteExisting,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceRequestModel() when $default != null:
        return $default(_that.records, _that.overwriteExisting);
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
      List<AttendanceRequestModel> records,
      bool overwriteExisting,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceRequestModel():
        return $default(_that.records, _that.overwriteExisting);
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
      List<AttendanceRequestModel> records,
      bool overwriteExisting,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceRequestModel() when $default != null:
        return $default(_that.records, _that.overwriteExisting);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BulkAttendanceRequestModel extends BulkAttendanceRequestModel {
  const _BulkAttendanceRequestModel({
    required final List<AttendanceRequestModel> records,
    required this.overwriteExisting,
  }) : _records = records,
       super._();
  factory _BulkAttendanceRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BulkAttendanceRequestModelFromJson(json);

  final List<AttendanceRequestModel> _records;
  @override
  List<AttendanceRequestModel> get records {
    if (_records is EqualUnmodifiableListView) return _records;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_records);
  }

  @override
  final bool overwriteExisting;

  /// Create a copy of BulkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BulkAttendanceRequestModelCopyWith<_BulkAttendanceRequestModel>
  get copyWith =>
      __$BulkAttendanceRequestModelCopyWithImpl<_BulkAttendanceRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$BulkAttendanceRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BulkAttendanceRequestModel &&
            const DeepCollectionEquality().equals(other._records, _records) &&
            (identical(other.overwriteExisting, overwriteExisting) ||
                other.overwriteExisting == overwriteExisting));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_records),
    overwriteExisting,
  );

  @override
  String toString() {
    return 'BulkAttendanceRequestModel(records: $records, overwriteExisting: $overwriteExisting)';
  }
}

/// @nodoc
abstract mixin class _$BulkAttendanceRequestModelCopyWith<$Res>
    implements $BulkAttendanceRequestModelCopyWith<$Res> {
  factory _$BulkAttendanceRequestModelCopyWith(
    _BulkAttendanceRequestModel value,
    $Res Function(_BulkAttendanceRequestModel) _then,
  ) = __$BulkAttendanceRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({List<AttendanceRequestModel> records, bool overwriteExisting});
}

/// @nodoc
class __$BulkAttendanceRequestModelCopyWithImpl<$Res>
    implements _$BulkAttendanceRequestModelCopyWith<$Res> {
  __$BulkAttendanceRequestModelCopyWithImpl(this._self, this._then);

  final _BulkAttendanceRequestModel _self;
  final $Res Function(_BulkAttendanceRequestModel) _then;

  /// Create a copy of BulkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? records = null, Object? overwriteExisting = null}) {
    return _then(
      _BulkAttendanceRequestModel(
        records: null == records
            ? _self._records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRequestModel>,
        overwriteExisting: null == overwriteExisting
            ? _self.overwriteExisting
            : overwriteExisting // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
