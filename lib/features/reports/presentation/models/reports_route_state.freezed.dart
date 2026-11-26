// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_route_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportsRouteState {
  ReportsView get view;
  ReportFamily? get family;
  ReportGroup? get group;
  String get search;
  int get page;
  DateTime? get from;
  DateTime? get to;
  String? get clientId;
  String? get projectId;
  String? get vendorId;
  String? get employeeId;
  String? get vehicleId;
  String? get accountId;
  ReturnContext? get returnContext;

  /// Create a copy of ReportsRouteState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportsRouteStateCopyWith<ReportsRouteState> get copyWith =>
      _$ReportsRouteStateCopyWithImpl<ReportsRouteState>(
        this as ReportsRouteState,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportsRouteState &&
            (identical(other.view, view) || other.view == view) &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.group, group) || other.group == group) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.returnContext, returnContext) ||
                other.returnContext == returnContext));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    view,
    family,
    group,
    search,
    page,
    from,
    to,
    clientId,
    projectId,
    vendorId,
    employeeId,
    vehicleId,
    accountId,
    returnContext,
  );

  @override
  String toString() {
    return 'ReportsRouteState(view: $view, family: $family, group: $group, search: $search, page: $page, from: $from, to: $to, clientId: $clientId, projectId: $projectId, vendorId: $vendorId, employeeId: $employeeId, vehicleId: $vehicleId, accountId: $accountId, returnContext: $returnContext)';
  }
}

/// @nodoc
abstract mixin class $ReportsRouteStateCopyWith<$Res> {
  factory $ReportsRouteStateCopyWith(
    ReportsRouteState value,
    $Res Function(ReportsRouteState) _then,
  ) = _$ReportsRouteStateCopyWithImpl;
  @useResult
  $Res call({
    ReportsView view,
    ReportFamily? family,
    ReportGroup? group,
    String search,
    int page,
    DateTime? from,
    DateTime? to,
    String? clientId,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
    ReturnContext? returnContext,
  });
}

/// @nodoc
class _$ReportsRouteStateCopyWithImpl<$Res>
    implements $ReportsRouteStateCopyWith<$Res> {
  _$ReportsRouteStateCopyWithImpl(this._self, this._then);

  final ReportsRouteState _self;
  final $Res Function(ReportsRouteState) _then;

  /// Create a copy of ReportsRouteState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? view = null,
    Object? family = freezed,
    Object? group = freezed,
    Object? search = null,
    Object? page = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? clientId = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? employeeId = freezed,
    Object? vehicleId = freezed,
    Object? accountId = freezed,
    Object? returnContext = freezed,
  }) {
    return _then(
      _self.copyWith(
        view: null == view
            ? _self.view
            : view // ignore: cast_nullable_to_non_nullable
                  as ReportsView,
        family: freezed == family
            ? _self.family
            : family // ignore: cast_nullable_to_non_nullable
                  as ReportFamily?,
        group: freezed == group
            ? _self.group
            : group // ignore: cast_nullable_to_non_nullable
                  as ReportGroup?,
        search: null == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        clientId: freezed == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        returnContext: freezed == returnContext
            ? _self.returnContext
            : returnContext // ignore: cast_nullable_to_non_nullable
                  as ReturnContext?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportsRouteState].
extension ReportsRouteStatePatterns on ReportsRouteState {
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
    TResult Function(_ReportsRouteState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportsRouteState() when $default != null:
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
    TResult Function(_ReportsRouteState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsRouteState():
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
    TResult? Function(_ReportsRouteState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsRouteState() when $default != null:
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
      ReportsView view,
      ReportFamily? family,
      ReportGroup? group,
      String search,
      int page,
      DateTime? from,
      DateTime? to,
      String? clientId,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
      ReturnContext? returnContext,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportsRouteState() when $default != null:
        return $default(
          _that.view,
          _that.family,
          _that.group,
          _that.search,
          _that.page,
          _that.from,
          _that.to,
          _that.clientId,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
          _that.returnContext,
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
      ReportsView view,
      ReportFamily? family,
      ReportGroup? group,
      String search,
      int page,
      DateTime? from,
      DateTime? to,
      String? clientId,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
      ReturnContext? returnContext,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsRouteState():
        return $default(
          _that.view,
          _that.family,
          _that.group,
          _that.search,
          _that.page,
          _that.from,
          _that.to,
          _that.clientId,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
          _that.returnContext,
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
      ReportsView view,
      ReportFamily? family,
      ReportGroup? group,
      String search,
      int page,
      DateTime? from,
      DateTime? to,
      String? clientId,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
      ReturnContext? returnContext,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsRouteState() when $default != null:
        return $default(
          _that.view,
          _that.family,
          _that.group,
          _that.search,
          _that.page,
          _that.from,
          _that.to,
          _that.clientId,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
          _that.returnContext,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReportsRouteState extends ReportsRouteState {
  const _ReportsRouteState({
    this.view = ReportsView.catalogue,
    this.family,
    this.group,
    this.search = '',
    this.page = 1,
    this.from,
    this.to,
    this.clientId,
    this.projectId,
    this.vendorId,
    this.employeeId,
    this.vehicleId,
    this.accountId,
    this.returnContext,
  }) : super._();

  @override
  @JsonKey()
  final ReportsView view;
  @override
  final ReportFamily? family;
  @override
  final ReportGroup? group;
  @override
  @JsonKey()
  final String search;
  @override
  @JsonKey()
  final int page;
  @override
  final DateTime? from;
  @override
  final DateTime? to;
  @override
  final String? clientId;
  @override
  final String? projectId;
  @override
  final String? vendorId;
  @override
  final String? employeeId;
  @override
  final String? vehicleId;
  @override
  final String? accountId;
  @override
  final ReturnContext? returnContext;

  /// Create a copy of ReportsRouteState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportsRouteStateCopyWith<_ReportsRouteState> get copyWith =>
      __$ReportsRouteStateCopyWithImpl<_ReportsRouteState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportsRouteState &&
            (identical(other.view, view) || other.view == view) &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.group, group) || other.group == group) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.returnContext, returnContext) ||
                other.returnContext == returnContext));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    view,
    family,
    group,
    search,
    page,
    from,
    to,
    clientId,
    projectId,
    vendorId,
    employeeId,
    vehicleId,
    accountId,
    returnContext,
  );

  @override
  String toString() {
    return 'ReportsRouteState(view: $view, family: $family, group: $group, search: $search, page: $page, from: $from, to: $to, clientId: $clientId, projectId: $projectId, vendorId: $vendorId, employeeId: $employeeId, vehicleId: $vehicleId, accountId: $accountId, returnContext: $returnContext)';
  }
}

/// @nodoc
abstract mixin class _$ReportsRouteStateCopyWith<$Res>
    implements $ReportsRouteStateCopyWith<$Res> {
  factory _$ReportsRouteStateCopyWith(
    _ReportsRouteState value,
    $Res Function(_ReportsRouteState) _then,
  ) = __$ReportsRouteStateCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportsView view,
    ReportFamily? family,
    ReportGroup? group,
    String search,
    int page,
    DateTime? from,
    DateTime? to,
    String? clientId,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
    ReturnContext? returnContext,
  });
}

/// @nodoc
class __$ReportsRouteStateCopyWithImpl<$Res>
    implements _$ReportsRouteStateCopyWith<$Res> {
  __$ReportsRouteStateCopyWithImpl(this._self, this._then);

  final _ReportsRouteState _self;
  final $Res Function(_ReportsRouteState) _then;

  /// Create a copy of ReportsRouteState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? view = null,
    Object? family = freezed,
    Object? group = freezed,
    Object? search = null,
    Object? page = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? clientId = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? employeeId = freezed,
    Object? vehicleId = freezed,
    Object? accountId = freezed,
    Object? returnContext = freezed,
  }) {
    return _then(
      _ReportsRouteState(
        view: null == view
            ? _self.view
            : view // ignore: cast_nullable_to_non_nullable
                  as ReportsView,
        family: freezed == family
            ? _self.family
            : family // ignore: cast_nullable_to_non_nullable
                  as ReportFamily?,
        group: freezed == group
            ? _self.group
            : group // ignore: cast_nullable_to_non_nullable
                  as ReportGroup?,
        search: null == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        clientId: freezed == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        returnContext: freezed == returnContext
            ? _self.returnContext
            : returnContext // ignore: cast_nullable_to_non_nullable
                  as ReturnContext?,
      ),
    );
  }
}
