// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectDetail {
  Project get project;
  ProjectBalance get balance;
  List<ProjectAttachment> get attachments;
  List<String> get assignedUserIds;

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectDetailCopyWith<ProjectDetail> get copyWith =>
      _$ProjectDetailCopyWithImpl<ProjectDetail>(
        this as ProjectDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectDetail &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            const DeepCollectionEquality().equals(
              other.assignedUserIds,
              assignedUserIds,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    project,
    balance,
    const DeepCollectionEquality().hash(attachments),
    const DeepCollectionEquality().hash(assignedUserIds),
  );

  @override
  String toString() {
    return 'ProjectDetail(project: $project, balance: $balance, attachments: $attachments, assignedUserIds: $assignedUserIds)';
  }
}

/// @nodoc
abstract mixin class $ProjectDetailCopyWith<$Res> {
  factory $ProjectDetailCopyWith(
    ProjectDetail value,
    $Res Function(ProjectDetail) _then,
  ) = _$ProjectDetailCopyWithImpl;
  @useResult
  $Res call({
    Project project,
    ProjectBalance balance,
    List<ProjectAttachment> attachments,
    List<String> assignedUserIds,
  });

  $ProjectCopyWith<$Res> get project;
  $ProjectBalanceCopyWith<$Res> get balance;
}

/// @nodoc
class _$ProjectDetailCopyWithImpl<$Res>
    implements $ProjectDetailCopyWith<$Res> {
  _$ProjectDetailCopyWithImpl(this._self, this._then);

  final ProjectDetail _self;
  final $Res Function(ProjectDetail) _then;

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? project = null,
    Object? balance = null,
    Object? attachments = null,
    Object? assignedUserIds = null,
  }) {
    return _then(
      _self.copyWith(
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as Project,
        balance: null == balance
            ? _self.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as ProjectBalance,
        attachments: null == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<ProjectAttachment>,
        assignedUserIds: null == assignedUserIds
            ? _self.assignedUserIds
            : assignedUserIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectCopyWith<$Res> get project {
    return $ProjectCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectBalanceCopyWith<$Res> get balance {
    return $ProjectBalanceCopyWith<$Res>(_self.balance, (value) {
      return _then(_self.copyWith(balance: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ProjectDetail].
extension ProjectDetailPatterns on ProjectDetail {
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
    TResult Function(_ProjectDetail value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectDetail() when $default != null:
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
    TResult Function(_ProjectDetail value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDetail():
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
    TResult? Function(_ProjectDetail value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDetail() when $default != null:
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
      Project project,
      ProjectBalance balance,
      List<ProjectAttachment> attachments,
      List<String> assignedUserIds,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectDetail() when $default != null:
        return $default(
          _that.project,
          _that.balance,
          _that.attachments,
          _that.assignedUserIds,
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
      Project project,
      ProjectBalance balance,
      List<ProjectAttachment> attachments,
      List<String> assignedUserIds,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDetail():
        return $default(
          _that.project,
          _that.balance,
          _that.attachments,
          _that.assignedUserIds,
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
      Project project,
      ProjectBalance balance,
      List<ProjectAttachment> attachments,
      List<String> assignedUserIds,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectDetail() when $default != null:
        return $default(
          _that.project,
          _that.balance,
          _that.attachments,
          _that.assignedUserIds,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectDetail implements ProjectDetail {
  const _ProjectDetail({
    required this.project,
    required this.balance,
    required final List<ProjectAttachment> attachments,
    required final List<String> assignedUserIds,
  }) : _attachments = attachments,
       _assignedUserIds = assignedUserIds;

  @override
  final Project project;
  @override
  final ProjectBalance balance;
  final List<ProjectAttachment> _attachments;
  @override
  List<ProjectAttachment> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  final List<String> _assignedUserIds;
  @override
  List<String> get assignedUserIds {
    if (_assignedUserIds is EqualUnmodifiableListView) return _assignedUserIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignedUserIds);
  }

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectDetailCopyWith<_ProjectDetail> get copyWith =>
      __$ProjectDetailCopyWithImpl<_ProjectDetail>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectDetail &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            const DeepCollectionEquality().equals(
              other._attachments,
              _attachments,
            ) &&
            const DeepCollectionEquality().equals(
              other._assignedUserIds,
              _assignedUserIds,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    project,
    balance,
    const DeepCollectionEquality().hash(_attachments),
    const DeepCollectionEquality().hash(_assignedUserIds),
  );

  @override
  String toString() {
    return 'ProjectDetail(project: $project, balance: $balance, attachments: $attachments, assignedUserIds: $assignedUserIds)';
  }
}

/// @nodoc
abstract mixin class _$ProjectDetailCopyWith<$Res>
    implements $ProjectDetailCopyWith<$Res> {
  factory _$ProjectDetailCopyWith(
    _ProjectDetail value,
    $Res Function(_ProjectDetail) _then,
  ) = __$ProjectDetailCopyWithImpl;
  @override
  @useResult
  $Res call({
    Project project,
    ProjectBalance balance,
    List<ProjectAttachment> attachments,
    List<String> assignedUserIds,
  });

  @override
  $ProjectCopyWith<$Res> get project;
  @override
  $ProjectBalanceCopyWith<$Res> get balance;
}

/// @nodoc
class __$ProjectDetailCopyWithImpl<$Res>
    implements _$ProjectDetailCopyWith<$Res> {
  __$ProjectDetailCopyWithImpl(this._self, this._then);

  final _ProjectDetail _self;
  final $Res Function(_ProjectDetail) _then;

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? project = null,
    Object? balance = null,
    Object? attachments = null,
    Object? assignedUserIds = null,
  }) {
    return _then(
      _ProjectDetail(
        project: null == project
            ? _self.project
            : project // ignore: cast_nullable_to_non_nullable
                  as Project,
        balance: null == balance
            ? _self.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as ProjectBalance,
        attachments: null == attachments
            ? _self._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<ProjectAttachment>,
        assignedUserIds: null == assignedUserIds
            ? _self._assignedUserIds
            : assignedUserIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectCopyWith<$Res> get project {
    return $ProjectCopyWith<$Res>(_self.project, (value) {
      return _then(_self.copyWith(project: value));
    });
  }

  /// Create a copy of ProjectDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectBalanceCopyWith<$Res> get balance {
    return $ProjectBalanceCopyWith<$Res>(_self.balance, (value) {
      return _then(_self.copyWith(balance: value));
    });
  }
}

/// @nodoc
mixin _$ProjectBalance {
  Decimal get credits;
  Decimal get debits;
  Decimal get balance;
  Decimal get approvedContractValue;
  Decimal get advancesReceived;

  /// Create a copy of ProjectBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectBalanceCopyWith<ProjectBalance> get copyWith =>
      _$ProjectBalanceCopyWithImpl<ProjectBalance>(
        this as ProjectBalance,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectBalance &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.approvedContractValue, approvedContractValue) ||
                other.approvedContractValue == approvedContractValue) &&
            (identical(other.advancesReceived, advancesReceived) ||
                other.advancesReceived == advancesReceived));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    credits,
    debits,
    balance,
    approvedContractValue,
    advancesReceived,
  );

  @override
  String toString() {
    return 'ProjectBalance(credits: $credits, debits: $debits, balance: $balance, approvedContractValue: $approvedContractValue, advancesReceived: $advancesReceived)';
  }
}

/// @nodoc
abstract mixin class $ProjectBalanceCopyWith<$Res> {
  factory $ProjectBalanceCopyWith(
    ProjectBalance value,
    $Res Function(ProjectBalance) _then,
  ) = _$ProjectBalanceCopyWithImpl;
  @useResult
  $Res call({
    Decimal credits,
    Decimal debits,
    Decimal balance,
    Decimal approvedContractValue,
    Decimal advancesReceived,
  });
}

/// @nodoc
class _$ProjectBalanceCopyWithImpl<$Res>
    implements $ProjectBalanceCopyWith<$Res> {
  _$ProjectBalanceCopyWithImpl(this._self, this._then);

  final ProjectBalance _self;
  final $Res Function(ProjectBalance) _then;

  /// Create a copy of ProjectBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? credits = null,
    Object? debits = null,
    Object? balance = null,
    Object? approvedContractValue = null,
    Object? advancesReceived = null,
  }) {
    return _then(
      _self.copyWith(
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        balance: null == balance
            ? _self.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedContractValue: null == approvedContractValue
            ? _self.approvedContractValue
            : approvedContractValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        advancesReceived: null == advancesReceived
            ? _self.advancesReceived
            : advancesReceived // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectBalance].
extension ProjectBalancePatterns on ProjectBalance {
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
    TResult Function(_ProjectBalance value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectBalance() when $default != null:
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
    TResult Function(_ProjectBalance value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBalance():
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
    TResult? Function(_ProjectBalance value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBalance() when $default != null:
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
      Decimal credits,
      Decimal debits,
      Decimal balance,
      Decimal approvedContractValue,
      Decimal advancesReceived,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectBalance() when $default != null:
        return $default(
          _that.credits,
          _that.debits,
          _that.balance,
          _that.approvedContractValue,
          _that.advancesReceived,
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
      Decimal credits,
      Decimal debits,
      Decimal balance,
      Decimal approvedContractValue,
      Decimal advancesReceived,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBalance():
        return $default(
          _that.credits,
          _that.debits,
          _that.balance,
          _that.approvedContractValue,
          _that.advancesReceived,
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
      Decimal credits,
      Decimal debits,
      Decimal balance,
      Decimal approvedContractValue,
      Decimal advancesReceived,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectBalance() when $default != null:
        return $default(
          _that.credits,
          _that.debits,
          _that.balance,
          _that.approvedContractValue,
          _that.advancesReceived,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectBalance implements ProjectBalance {
  const _ProjectBalance({
    required this.credits,
    required this.debits,
    required this.balance,
    required this.approvedContractValue,
    required this.advancesReceived,
  });

  @override
  final Decimal credits;
  @override
  final Decimal debits;
  @override
  final Decimal balance;
  @override
  final Decimal approvedContractValue;
  @override
  final Decimal advancesReceived;

  /// Create a copy of ProjectBalance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectBalanceCopyWith<_ProjectBalance> get copyWith =>
      __$ProjectBalanceCopyWithImpl<_ProjectBalance>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectBalance &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.debits, debits) || other.debits == debits) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.approvedContractValue, approvedContractValue) ||
                other.approvedContractValue == approvedContractValue) &&
            (identical(other.advancesReceived, advancesReceived) ||
                other.advancesReceived == advancesReceived));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    credits,
    debits,
    balance,
    approvedContractValue,
    advancesReceived,
  );

  @override
  String toString() {
    return 'ProjectBalance(credits: $credits, debits: $debits, balance: $balance, approvedContractValue: $approvedContractValue, advancesReceived: $advancesReceived)';
  }
}

/// @nodoc
abstract mixin class _$ProjectBalanceCopyWith<$Res>
    implements $ProjectBalanceCopyWith<$Res> {
  factory _$ProjectBalanceCopyWith(
    _ProjectBalance value,
    $Res Function(_ProjectBalance) _then,
  ) = __$ProjectBalanceCopyWithImpl;
  @override
  @useResult
  $Res call({
    Decimal credits,
    Decimal debits,
    Decimal balance,
    Decimal approvedContractValue,
    Decimal advancesReceived,
  });
}

/// @nodoc
class __$ProjectBalanceCopyWithImpl<$Res>
    implements _$ProjectBalanceCopyWith<$Res> {
  __$ProjectBalanceCopyWithImpl(this._self, this._then);

  final _ProjectBalance _self;
  final $Res Function(_ProjectBalance) _then;

  /// Create a copy of ProjectBalance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? credits = null,
    Object? debits = null,
    Object? balance = null,
    Object? approvedContractValue = null,
    Object? advancesReceived = null,
  }) {
    return _then(
      _ProjectBalance(
        credits: null == credits
            ? _self.credits
            : credits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        debits: null == debits
            ? _self.debits
            : debits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        balance: null == balance
            ? _self.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedContractValue: null == approvedContractValue
            ? _self.approvedContractValue
            : approvedContractValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        advancesReceived: null == advancesReceived
            ? _self.advancesReceived
            : advancesReceived // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// @nodoc
mixin _$ProjectAttachment {
  String get id;
  ProjectAttachmentType get type;
  ProjectFile get file;
  String? get title;

  /// Create a copy of ProjectAttachment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectAttachmentCopyWith<ProjectAttachment> get copyWith =>
      _$ProjectAttachmentCopyWithImpl<ProjectAttachment>(
        this as ProjectAttachment,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectAttachment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.title, title) || other.title == title));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, type, file, title);

  @override
  String toString() {
    return 'ProjectAttachment(id: $id, type: $type, file: $file, title: $title)';
  }
}

/// @nodoc
abstract mixin class $ProjectAttachmentCopyWith<$Res> {
  factory $ProjectAttachmentCopyWith(
    ProjectAttachment value,
    $Res Function(ProjectAttachment) _then,
  ) = _$ProjectAttachmentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    ProjectAttachmentType type,
    ProjectFile file,
    String? title,
  });

  $ProjectFileCopyWith<$Res> get file;
}

/// @nodoc
class _$ProjectAttachmentCopyWithImpl<$Res>
    implements $ProjectAttachmentCopyWith<$Res> {
  _$ProjectAttachmentCopyWithImpl(this._self, this._then);

  final ProjectAttachment _self;
  final $Res Function(ProjectAttachment) _then;

  /// Create a copy of ProjectAttachment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? file = null,
    Object? title = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ProjectAttachmentType,
        file: null == file
            ? _self.file
            : file // ignore: cast_nullable_to_non_nullable
                  as ProjectFile,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of ProjectAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectFileCopyWith<$Res> get file {
    return $ProjectFileCopyWith<$Res>(_self.file, (value) {
      return _then(_self.copyWith(file: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ProjectAttachment].
extension ProjectAttachmentPatterns on ProjectAttachment {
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
    TResult Function(_ProjectAttachment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectAttachment() when $default != null:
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
    TResult Function(_ProjectAttachment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAttachment():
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
    TResult? Function(_ProjectAttachment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAttachment() when $default != null:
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
      ProjectAttachmentType type,
      ProjectFile file,
      String? title,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectAttachment() when $default != null:
        return $default(_that.id, _that.type, _that.file, _that.title);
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
      ProjectAttachmentType type,
      ProjectFile file,
      String? title,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAttachment():
        return $default(_that.id, _that.type, _that.file, _that.title);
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
      ProjectAttachmentType type,
      ProjectFile file,
      String? title,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAttachment() when $default != null:
        return $default(_that.id, _that.type, _that.file, _that.title);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectAttachment implements ProjectAttachment {
  const _ProjectAttachment({
    required this.id,
    required this.type,
    required this.file,
    this.title,
  });

  @override
  final String id;
  @override
  final ProjectAttachmentType type;
  @override
  final ProjectFile file;
  @override
  final String? title;

  /// Create a copy of ProjectAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectAttachmentCopyWith<_ProjectAttachment> get copyWith =>
      __$ProjectAttachmentCopyWithImpl<_ProjectAttachment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectAttachment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.title, title) || other.title == title));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, type, file, title);

  @override
  String toString() {
    return 'ProjectAttachment(id: $id, type: $type, file: $file, title: $title)';
  }
}

/// @nodoc
abstract mixin class _$ProjectAttachmentCopyWith<$Res>
    implements $ProjectAttachmentCopyWith<$Res> {
  factory _$ProjectAttachmentCopyWith(
    _ProjectAttachment value,
    $Res Function(_ProjectAttachment) _then,
  ) = __$ProjectAttachmentCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    ProjectAttachmentType type,
    ProjectFile file,
    String? title,
  });

  @override
  $ProjectFileCopyWith<$Res> get file;
}

/// @nodoc
class __$ProjectAttachmentCopyWithImpl<$Res>
    implements _$ProjectAttachmentCopyWith<$Res> {
  __$ProjectAttachmentCopyWithImpl(this._self, this._then);

  final _ProjectAttachment _self;
  final $Res Function(_ProjectAttachment) _then;

  /// Create a copy of ProjectAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? file = null,
    Object? title = freezed,
  }) {
    return _then(
      _ProjectAttachment(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ProjectAttachmentType,
        file: null == file
            ? _self.file
            : file // ignore: cast_nullable_to_non_nullable
                  as ProjectFile,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of ProjectAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectFileCopyWith<$Res> get file {
    return $ProjectFileCopyWith<$Res>(_self.file, (value) {
      return _then(_self.copyWith(file: value));
    });
  }
}

/// @nodoc
mixin _$ProjectFile {
  String get id;
  String get originalFileName;
  String get contentType;
  int get sizeBytes;
  String get url;
  DateTime get createdAtUtc;
  int? get pageCount;

  /// Create a copy of ProjectFile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectFileCopyWith<ProjectFile> get copyWith =>
      _$ProjectFileCopyWithImpl<ProjectFile>(this as ProjectFile, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectFile &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    url,
    createdAtUtc,
    pageCount,
  );

  @override
  String toString() {
    return 'ProjectFile(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, url: $url, createdAtUtc: $createdAtUtc, pageCount: $pageCount)';
  }
}

/// @nodoc
abstract mixin class $ProjectFileCopyWith<$Res> {
  factory $ProjectFileCopyWith(
    ProjectFile value,
    $Res Function(ProjectFile) _then,
  ) = _$ProjectFileCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    String url,
    DateTime createdAtUtc,
    int? pageCount,
  });
}

/// @nodoc
class _$ProjectFileCopyWithImpl<$Res> implements $ProjectFileCopyWith<$Res> {
  _$ProjectFileCopyWithImpl(this._self, this._then);

  final ProjectFile _self;
  final $Res Function(ProjectFile) _then;

  /// Create a copy of ProjectFile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? url = null,
    Object? createdAtUtc = null,
    Object? pageCount = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        originalFileName: null == originalFileName
            ? _self.originalFileName
            : originalFileName // ignore: cast_nullable_to_non_nullable
                  as String,
        contentType: null == contentType
            ? _self.contentType
            : contentType // ignore: cast_nullable_to_non_nullable
                  as String,
        sizeBytes: null == sizeBytes
            ? _self.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        pageCount: freezed == pageCount
            ? _self.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectFile].
extension ProjectFilePatterns on ProjectFile {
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
    TResult Function(_ProjectFile value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectFile() when $default != null:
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
    TResult Function(_ProjectFile value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectFile():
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
    TResult? Function(_ProjectFile value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectFile() when $default != null:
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
      String originalFileName,
      String contentType,
      int sizeBytes,
      String url,
      DateTime createdAtUtc,
      int? pageCount,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectFile() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.url,
          _that.createdAtUtc,
          _that.pageCount,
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
      String originalFileName,
      String contentType,
      int sizeBytes,
      String url,
      DateTime createdAtUtc,
      int? pageCount,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectFile():
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.url,
          _that.createdAtUtc,
          _that.pageCount,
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
      String originalFileName,
      String contentType,
      int sizeBytes,
      String url,
      DateTime createdAtUtc,
      int? pageCount,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectFile() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.url,
          _that.createdAtUtc,
          _that.pageCount,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectFile implements ProjectFile {
  const _ProjectFile({
    required this.id,
    required this.originalFileName,
    required this.contentType,
    required this.sizeBytes,
    required this.url,
    required this.createdAtUtc,
    this.pageCount,
  });

  @override
  final String id;
  @override
  final String originalFileName;
  @override
  final String contentType;
  @override
  final int sizeBytes;
  @override
  final String url;
  @override
  final DateTime createdAtUtc;
  @override
  final int? pageCount;

  /// Create a copy of ProjectFile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectFileCopyWith<_ProjectFile> get copyWith =>
      __$ProjectFileCopyWithImpl<_ProjectFile>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectFile &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    url,
    createdAtUtc,
    pageCount,
  );

  @override
  String toString() {
    return 'ProjectFile(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, url: $url, createdAtUtc: $createdAtUtc, pageCount: $pageCount)';
  }
}

/// @nodoc
abstract mixin class _$ProjectFileCopyWith<$Res>
    implements $ProjectFileCopyWith<$Res> {
  factory _$ProjectFileCopyWith(
    _ProjectFile value,
    $Res Function(_ProjectFile) _then,
  ) = __$ProjectFileCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    String url,
    DateTime createdAtUtc,
    int? pageCount,
  });
}

/// @nodoc
class __$ProjectFileCopyWithImpl<$Res> implements _$ProjectFileCopyWith<$Res> {
  __$ProjectFileCopyWithImpl(this._self, this._then);

  final _ProjectFile _self;
  final $Res Function(_ProjectFile) _then;

  /// Create a copy of ProjectFile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? url = null,
    Object? createdAtUtc = null,
    Object? pageCount = freezed,
  }) {
    return _then(
      _ProjectFile(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        originalFileName: null == originalFileName
            ? _self.originalFileName
            : originalFileName // ignore: cast_nullable_to_non_nullable
                  as String,
        contentType: null == contentType
            ? _self.contentType
            : contentType // ignore: cast_nullable_to_non_nullable
                  as String,
        sizeBytes: null == sizeBytes
            ? _self.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        pageCount: freezed == pageCount
            ? _self.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}
