// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bulk_attendance_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BulkAttendanceResultModel {
  int get created;
  int get updated;
  int get skipped;
  List<AttendanceRecordModel> get records;

  /// Create a copy of BulkAttendanceResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BulkAttendanceResultModelCopyWith<BulkAttendanceResultModel> get copyWith =>
      _$BulkAttendanceResultModelCopyWithImpl<BulkAttendanceResultModel>(
        this as BulkAttendanceResultModel,
        _$identity,
      );

  /// Serializes this BulkAttendanceResultModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BulkAttendanceResultModel &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other.records, records));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    created,
    updated,
    skipped,
    const DeepCollectionEquality().hash(records),
  );

  @override
  String toString() {
    return 'BulkAttendanceResultModel(created: $created, updated: $updated, skipped: $skipped, records: $records)';
  }
}

/// @nodoc
abstract mixin class $BulkAttendanceResultModelCopyWith<$Res> {
  factory $BulkAttendanceResultModelCopyWith(
    BulkAttendanceResultModel value,
    $Res Function(BulkAttendanceResultModel) _then,
  ) = _$BulkAttendanceResultModelCopyWithImpl;
  @useResult
  $Res call({
    int created,
    int updated,
    int skipped,
    List<AttendanceRecordModel> records,
  });
}

/// @nodoc
class _$BulkAttendanceResultModelCopyWithImpl<$Res>
    implements $BulkAttendanceResultModelCopyWith<$Res> {
  _$BulkAttendanceResultModelCopyWithImpl(this._self, this._then);

  final BulkAttendanceResultModel _self;
  final $Res Function(BulkAttendanceResultModel) _then;

  /// Create a copy of BulkAttendanceResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? created = null,
    Object? updated = null,
    Object? skipped = null,
    Object? records = null,
  }) {
    return _then(
      _self.copyWith(
        created: null == created
            ? _self.created
            : created // ignore: cast_nullable_to_non_nullable
                  as int,
        updated: null == updated
            ? _self.updated
            : updated // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _self.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        records: null == records
            ? _self.records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecordModel>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BulkAttendanceResultModel].
extension BulkAttendanceResultModelPatterns on BulkAttendanceResultModel {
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
    TResult Function(_BulkAttendanceResultModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceResultModel() when $default != null:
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
    TResult Function(_BulkAttendanceResultModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceResultModel():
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
    TResult? Function(_BulkAttendanceResultModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceResultModel() when $default != null:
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
      int created,
      int updated,
      int skipped,
      List<AttendanceRecordModel> records,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceResultModel() when $default != null:
        return $default(
          _that.created,
          _that.updated,
          _that.skipped,
          _that.records,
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
      int created,
      int updated,
      int skipped,
      List<AttendanceRecordModel> records,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceResultModel():
        return $default(
          _that.created,
          _that.updated,
          _that.skipped,
          _that.records,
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
      int created,
      int updated,
      int skipped,
      List<AttendanceRecordModel> records,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BulkAttendanceResultModel() when $default != null:
        return $default(
          _that.created,
          _that.updated,
          _that.skipped,
          _that.records,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BulkAttendanceResultModel extends BulkAttendanceResultModel {
  const _BulkAttendanceResultModel({
    required this.created,
    required this.updated,
    required this.skipped,
    required final List<AttendanceRecordModel> records,
  }) : _records = records,
       super._();
  factory _BulkAttendanceResultModel.fromJson(Map<String, dynamic> json) =>
      _$BulkAttendanceResultModelFromJson(json);

  @override
  final int created;
  @override
  final int updated;
  @override
  final int skipped;
  final List<AttendanceRecordModel> _records;
  @override
  List<AttendanceRecordModel> get records {
    if (_records is EqualUnmodifiableListView) return _records;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_records);
  }

  /// Create a copy of BulkAttendanceResultModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BulkAttendanceResultModelCopyWith<_BulkAttendanceResultModel>
  get copyWith =>
      __$BulkAttendanceResultModelCopyWithImpl<_BulkAttendanceResultModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$BulkAttendanceResultModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BulkAttendanceResultModel &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other._records, _records));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    created,
    updated,
    skipped,
    const DeepCollectionEquality().hash(_records),
  );

  @override
  String toString() {
    return 'BulkAttendanceResultModel(created: $created, updated: $updated, skipped: $skipped, records: $records)';
  }
}

/// @nodoc
abstract mixin class _$BulkAttendanceResultModelCopyWith<$Res>
    implements $BulkAttendanceResultModelCopyWith<$Res> {
  factory _$BulkAttendanceResultModelCopyWith(
    _BulkAttendanceResultModel value,
    $Res Function(_BulkAttendanceResultModel) _then,
  ) = __$BulkAttendanceResultModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    int created,
    int updated,
    int skipped,
    List<AttendanceRecordModel> records,
  });
}

/// @nodoc
class __$BulkAttendanceResultModelCopyWithImpl<$Res>
    implements _$BulkAttendanceResultModelCopyWith<$Res> {
  __$BulkAttendanceResultModelCopyWithImpl(this._self, this._then);

  final _BulkAttendanceResultModel _self;
  final $Res Function(_BulkAttendanceResultModel) _then;

  /// Create a copy of BulkAttendanceResultModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? created = null,
    Object? updated = null,
    Object? skipped = null,
    Object? records = null,
  }) {
    return _then(
      _BulkAttendanceResultModel(
        created: null == created
            ? _self.created
            : created // ignore: cast_nullable_to_non_nullable
                  as int,
        updated: null == updated
            ? _self.updated
            : updated // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _self.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        records: null == records
            ? _self._records
            : records // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecordModel>,
      ),
    );
  }
}
