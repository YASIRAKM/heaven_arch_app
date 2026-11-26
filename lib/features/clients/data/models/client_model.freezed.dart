// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientModel {
  String get id;
  String get name;
  String? get place;
  String? get phone;
  String? get email;
  String? get notes;
  bool get isArchived;
  int get projectCount;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  @UtcDateTimeConverter()
  DateTime get updatedAtUtc;

  /// Create a copy of ClientModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientModelCopyWith<ClientModel> get copyWith =>
      _$ClientModelCopyWithImpl<ClientModel>(this as ClientModel, _$identity);

  /// Serializes this ClientModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClientModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.projectCount, projectCount) ||
                other.projectCount == projectCount) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    place,
    phone,
    email,
    notes,
    isArchived,
    projectCount,
    createdAtUtc,
    updatedAtUtc,
  );

  @override
  String toString() {
    return 'ClientModel(id: $id, name: $name, place: $place, phone: $phone, email: $email, notes: $notes, isArchived: $isArchived, projectCount: $projectCount, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ClientModelCopyWith<$Res> {
  factory $ClientModelCopyWith(
    ClientModel value,
    $Res Function(ClientModel) _then,
  ) = _$ClientModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String? place,
    String? phone,
    String? email,
    String? notes,
    bool isArchived,
    int projectCount,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class _$ClientModelCopyWithImpl<$Res> implements $ClientModelCopyWith<$Res> {
  _$ClientModelCopyWithImpl(this._self, this._then);

  final ClientModel _self;
  final $Res Function(ClientModel) _then;

  /// Create a copy of ClientModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? place = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? notes = freezed,
    Object? isArchived = null,
    Object? projectCount = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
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
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        projectCount: null == projectCount
            ? _self.projectCount
            : projectCount // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClientModel].
extension ClientModelPatterns on ClientModel {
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
    TResult Function(_ClientModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientModel() when $default != null:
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
    TResult Function(_ClientModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientModel():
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
    TResult? Function(_ClientModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientModel() when $default != null:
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
      String? place,
      String? phone,
      String? email,
      String? notes,
      bool isArchived,
      int projectCount,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.place,
          _that.phone,
          _that.email,
          _that.notes,
          _that.isArchived,
          _that.projectCount,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String name,
      String? place,
      String? phone,
      String? email,
      String? notes,
      bool isArchived,
      int projectCount,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientModel():
        return $default(
          _that.id,
          _that.name,
          _that.place,
          _that.phone,
          _that.email,
          _that.notes,
          _that.isArchived,
          _that.projectCount,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String name,
      String? place,
      String? phone,
      String? email,
      String? notes,
      bool isArchived,
      int projectCount,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.place,
          _that.phone,
          _that.email,
          _that.notes,
          _that.isArchived,
          _that.projectCount,
          _that.createdAtUtc,
          _that.updatedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ClientModel extends ClientModel {
  const _ClientModel({
    required this.id,
    required this.name,
    required this.place,
    required this.phone,
    required this.email,
    required this.notes,
    required this.isArchived,
    required this.projectCount,
    @UtcDateTimeConverter() required this.createdAtUtc,
    @UtcDateTimeConverter() required this.updatedAtUtc,
  }) : super._();
  factory _ClientModel.fromJson(Map<String, dynamic> json) =>
      _$ClientModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? place;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  final String? notes;
  @override
  final bool isArchived;
  @override
  final int projectCount;
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @override
  @UtcDateTimeConverter()
  final DateTime updatedAtUtc;

  /// Create a copy of ClientModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientModelCopyWith<_ClientModel> get copyWith =>
      __$ClientModelCopyWithImpl<_ClientModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClientModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClientModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.projectCount, projectCount) ||
                other.projectCount == projectCount) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    place,
    phone,
    email,
    notes,
    isArchived,
    projectCount,
    createdAtUtc,
    updatedAtUtc,
  );

  @override
  String toString() {
    return 'ClientModel(id: $id, name: $name, place: $place, phone: $phone, email: $email, notes: $notes, isArchived: $isArchived, projectCount: $projectCount, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ClientModelCopyWith<$Res>
    implements $ClientModelCopyWith<$Res> {
  factory _$ClientModelCopyWith(
    _ClientModel value,
    $Res Function(_ClientModel) _then,
  ) = __$ClientModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? place,
    String? phone,
    String? email,
    String? notes,
    bool isArchived,
    int projectCount,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class __$ClientModelCopyWithImpl<$Res> implements _$ClientModelCopyWith<$Res> {
  __$ClientModelCopyWithImpl(this._self, this._then);

  final _ClientModel _self;
  final $Res Function(_ClientModel) _then;

  /// Create a copy of ClientModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? place = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? notes = freezed,
    Object? isArchived = null,
    Object? projectCount = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
  }) {
    return _then(
      _ClientModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        projectCount: null == projectCount
            ? _self.projectCount
            : projectCount // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
