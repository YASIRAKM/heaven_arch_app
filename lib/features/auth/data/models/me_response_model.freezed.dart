// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'me_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MeResponseModel {
  String get id;
  String get fullName;
  String get email;
  String? get phone;
  @JsonKey(unknownEnumValue: UserRoleModel.unknown)
  UserRoleModel get role;
  BusinessSummaryModel get business;
  List<MembershipModel> get memberships;

  /// Create a copy of MeResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MeResponseModelCopyWith<MeResponseModel> get copyWith =>
      _$MeResponseModelCopyWithImpl<MeResponseModel>(
        this as MeResponseModel,
        _$identity,
      );

  /// Serializes this MeResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MeResponseModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.business, business) ||
                other.business == business) &&
            const DeepCollectionEquality().equals(
              other.memberships,
              memberships,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fullName,
    email,
    phone,
    role,
    business,
    const DeepCollectionEquality().hash(memberships),
  );

  @override
  String toString() {
    return 'MeResponseModel(id: $id, fullName: $fullName, email: $email, phone: $phone, role: $role, business: $business, memberships: $memberships)';
  }
}

/// @nodoc
abstract mixin class $MeResponseModelCopyWith<$Res> {
  factory $MeResponseModelCopyWith(
    MeResponseModel value,
    $Res Function(MeResponseModel) _then,
  ) = _$MeResponseModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String fullName,
    String email,
    String? phone,
    @JsonKey(unknownEnumValue: UserRoleModel.unknown) UserRoleModel role,
    BusinessSummaryModel business,
    List<MembershipModel> memberships,
  });

  $BusinessSummaryModelCopyWith<$Res> get business;
}

/// @nodoc
class _$MeResponseModelCopyWithImpl<$Res>
    implements $MeResponseModelCopyWith<$Res> {
  _$MeResponseModelCopyWithImpl(this._self, this._then);

  final MeResponseModel _self;
  final $Res Function(MeResponseModel) _then;

  /// Create a copy of MeResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? email = null,
    Object? phone = freezed,
    Object? role = null,
    Object? business = null,
    Object? memberships = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRoleModel,
        business: null == business
            ? _self.business
            : business // ignore: cast_nullable_to_non_nullable
                  as BusinessSummaryModel,
        memberships: null == memberships
            ? _self.memberships
            : memberships // ignore: cast_nullable_to_non_nullable
                  as List<MembershipModel>,
      ),
    );
  }

  /// Create a copy of MeResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BusinessSummaryModelCopyWith<$Res> get business {
    return $BusinessSummaryModelCopyWith<$Res>(_self.business, (value) {
      return _then(_self.copyWith(business: value));
    });
  }
}

/// Adds pattern-matching-related methods to [MeResponseModel].
extension MeResponseModelPatterns on MeResponseModel {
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
    TResult Function(_MeResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MeResponseModel() when $default != null:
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
    TResult Function(_MeResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MeResponseModel():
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
    TResult? Function(_MeResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MeResponseModel() when $default != null:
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
      String fullName,
      String email,
      String? phone,
      @JsonKey(unknownEnumValue: UserRoleModel.unknown) UserRoleModel role,
      BusinessSummaryModel business,
      List<MembershipModel> memberships,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MeResponseModel() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.email,
          _that.phone,
          _that.role,
          _that.business,
          _that.memberships,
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
      String fullName,
      String email,
      String? phone,
      @JsonKey(unknownEnumValue: UserRoleModel.unknown) UserRoleModel role,
      BusinessSummaryModel business,
      List<MembershipModel> memberships,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MeResponseModel():
        return $default(
          _that.id,
          _that.fullName,
          _that.email,
          _that.phone,
          _that.role,
          _that.business,
          _that.memberships,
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
      String fullName,
      String email,
      String? phone,
      @JsonKey(unknownEnumValue: UserRoleModel.unknown) UserRoleModel role,
      BusinessSummaryModel business,
      List<MembershipModel> memberships,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MeResponseModel() when $default != null:
        return $default(
          _that.id,
          _that.fullName,
          _that.email,
          _that.phone,
          _that.role,
          _that.business,
          _that.memberships,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MeResponseModel extends MeResponseModel {
  const _MeResponseModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    @JsonKey(unknownEnumValue: UserRoleModel.unknown) required this.role,
    required this.business,
    required final List<MembershipModel> memberships,
  }) : _memberships = memberships,
       super._();
  factory _MeResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MeResponseModelFromJson(json);

  @override
  final String id;
  @override
  final String fullName;
  @override
  final String email;
  @override
  final String? phone;
  @override
  @JsonKey(unknownEnumValue: UserRoleModel.unknown)
  final UserRoleModel role;
  @override
  final BusinessSummaryModel business;
  final List<MembershipModel> _memberships;
  @override
  List<MembershipModel> get memberships {
    if (_memberships is EqualUnmodifiableListView) return _memberships;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_memberships);
  }

  /// Create a copy of MeResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MeResponseModelCopyWith<_MeResponseModel> get copyWith =>
      __$MeResponseModelCopyWithImpl<_MeResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MeResponseModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MeResponseModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.business, business) ||
                other.business == business) &&
            const DeepCollectionEquality().equals(
              other._memberships,
              _memberships,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fullName,
    email,
    phone,
    role,
    business,
    const DeepCollectionEquality().hash(_memberships),
  );

  @override
  String toString() {
    return 'MeResponseModel(id: $id, fullName: $fullName, email: $email, phone: $phone, role: $role, business: $business, memberships: $memberships)';
  }
}

/// @nodoc
abstract mixin class _$MeResponseModelCopyWith<$Res>
    implements $MeResponseModelCopyWith<$Res> {
  factory _$MeResponseModelCopyWith(
    _MeResponseModel value,
    $Res Function(_MeResponseModel) _then,
  ) = __$MeResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String fullName,
    String email,
    String? phone,
    @JsonKey(unknownEnumValue: UserRoleModel.unknown) UserRoleModel role,
    BusinessSummaryModel business,
    List<MembershipModel> memberships,
  });

  @override
  $BusinessSummaryModelCopyWith<$Res> get business;
}

/// @nodoc
class __$MeResponseModelCopyWithImpl<$Res>
    implements _$MeResponseModelCopyWith<$Res> {
  __$MeResponseModelCopyWithImpl(this._self, this._then);

  final _MeResponseModel _self;
  final $Res Function(_MeResponseModel) _then;

  /// Create a copy of MeResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? email = null,
    Object? phone = freezed,
    Object? role = null,
    Object? business = null,
    Object? memberships = null,
  }) {
    return _then(
      _MeResponseModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRoleModel,
        business: null == business
            ? _self.business
            : business // ignore: cast_nullable_to_non_nullable
                  as BusinessSummaryModel,
        memberships: null == memberships
            ? _self._memberships
            : memberships // ignore: cast_nullable_to_non_nullable
                  as List<MembershipModel>,
      ),
    );
  }

  /// Create a copy of MeResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BusinessSummaryModelCopyWith<$Res> get business {
    return $BusinessSummaryModelCopyWith<$Res>(_self.business, (value) {
      return _then(_self.copyWith(business: value));
    });
  }
}
