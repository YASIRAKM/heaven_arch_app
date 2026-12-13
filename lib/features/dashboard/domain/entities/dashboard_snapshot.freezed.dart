// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardSnapshot {
  DashboardReport? get report;
  List<Project> get activeProjects;
  int get totalProjectsCount;
  bool get canViewFinancialReport;
  String? get reportWarning;
  String? get projectsWarning;

  /// Create a copy of DashboardSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DashboardSnapshotCopyWith<DashboardSnapshot> get copyWith =>
      _$DashboardSnapshotCopyWithImpl<DashboardSnapshot>(
        this as DashboardSnapshot,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DashboardSnapshot &&
            (identical(other.report, report) || other.report == report) &&
            const DeepCollectionEquality().equals(
              other.activeProjects,
              activeProjects,
            ) &&
            (identical(other.totalProjectsCount, totalProjectsCount) ||
                other.totalProjectsCount == totalProjectsCount) &&
            (identical(other.canViewFinancialReport, canViewFinancialReport) ||
                other.canViewFinancialReport == canViewFinancialReport) &&
            (identical(other.reportWarning, reportWarning) ||
                other.reportWarning == reportWarning) &&
            (identical(other.projectsWarning, projectsWarning) ||
                other.projectsWarning == projectsWarning));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    report,
    const DeepCollectionEquality().hash(activeProjects),
    totalProjectsCount,
    canViewFinancialReport,
    reportWarning,
    projectsWarning,
  );

  @override
  String toString() {
    return 'DashboardSnapshot(report: $report, activeProjects: $activeProjects, totalProjectsCount: $totalProjectsCount, canViewFinancialReport: $canViewFinancialReport, reportWarning: $reportWarning, projectsWarning: $projectsWarning)';
  }
}

/// @nodoc
abstract mixin class $DashboardSnapshotCopyWith<$Res> {
  factory $DashboardSnapshotCopyWith(
    DashboardSnapshot value,
    $Res Function(DashboardSnapshot) _then,
  ) = _$DashboardSnapshotCopyWithImpl;
  @useResult
  $Res call({
    DashboardReport? report,
    List<Project> activeProjects,
    int totalProjectsCount,
    bool canViewFinancialReport,
    String? reportWarning,
    String? projectsWarning,
  });

  $DashboardReportCopyWith<$Res>? get report;
}

/// @nodoc
class _$DashboardSnapshotCopyWithImpl<$Res>
    implements $DashboardSnapshotCopyWith<$Res> {
  _$DashboardSnapshotCopyWithImpl(this._self, this._then);

  final DashboardSnapshot _self;
  final $Res Function(DashboardSnapshot) _then;

  /// Create a copy of DashboardSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? report = freezed,
    Object? activeProjects = null,
    Object? totalProjectsCount = null,
    Object? canViewFinancialReport = null,
    Object? reportWarning = freezed,
    Object? projectsWarning = freezed,
  }) {
    return _then(
      _self.copyWith(
        report: freezed == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as DashboardReport?,
        activeProjects: null == activeProjects
            ? _self.activeProjects
            : activeProjects // ignore: cast_nullable_to_non_nullable
                  as List<Project>,
        totalProjectsCount: null == totalProjectsCount
            ? _self.totalProjectsCount
            : totalProjectsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        canViewFinancialReport: null == canViewFinancialReport
            ? _self.canViewFinancialReport
            : canViewFinancialReport // ignore: cast_nullable_to_non_nullable
                  as bool,
        reportWarning: freezed == reportWarning
            ? _self.reportWarning
            : reportWarning // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectsWarning: freezed == projectsWarning
            ? _self.projectsWarning
            : projectsWarning // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of DashboardSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DashboardReportCopyWith<$Res>? get report {
    if (_self.report == null) {
      return null;
    }

    return $DashboardReportCopyWith<$Res>(_self.report!, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}

/// Adds pattern-matching-related methods to [DashboardSnapshot].
extension DashboardSnapshotPatterns on DashboardSnapshot {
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
    TResult Function(_DashboardSnapshot value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardSnapshot() when $default != null:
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
    TResult Function(_DashboardSnapshot value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardSnapshot():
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
    TResult? Function(_DashboardSnapshot value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardSnapshot() when $default != null:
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
      DashboardReport? report,
      List<Project> activeProjects,
      int totalProjectsCount,
      bool canViewFinancialReport,
      String? reportWarning,
      String? projectsWarning,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardSnapshot() when $default != null:
        return $default(
          _that.report,
          _that.activeProjects,
          _that.totalProjectsCount,
          _that.canViewFinancialReport,
          _that.reportWarning,
          _that.projectsWarning,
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
      DashboardReport? report,
      List<Project> activeProjects,
      int totalProjectsCount,
      bool canViewFinancialReport,
      String? reportWarning,
      String? projectsWarning,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardSnapshot():
        return $default(
          _that.report,
          _that.activeProjects,
          _that.totalProjectsCount,
          _that.canViewFinancialReport,
          _that.reportWarning,
          _that.projectsWarning,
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
      DashboardReport? report,
      List<Project> activeProjects,
      int totalProjectsCount,
      bool canViewFinancialReport,
      String? reportWarning,
      String? projectsWarning,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardSnapshot() when $default != null:
        return $default(
          _that.report,
          _that.activeProjects,
          _that.totalProjectsCount,
          _that.canViewFinancialReport,
          _that.reportWarning,
          _that.projectsWarning,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DashboardSnapshot implements DashboardSnapshot {
  const _DashboardSnapshot({
    this.report,
    final List<Project> activeProjects = const <Project>[],
    this.totalProjectsCount = 0,
    this.canViewFinancialReport = false,
    this.reportWarning,
    this.projectsWarning,
  }) : _activeProjects = activeProjects;

  @override
  final DashboardReport? report;
  final List<Project> _activeProjects;
  @override
  @JsonKey()
  List<Project> get activeProjects {
    if (_activeProjects is EqualUnmodifiableListView) return _activeProjects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeProjects);
  }

  @override
  @JsonKey()
  final int totalProjectsCount;
  @override
  @JsonKey()
  final bool canViewFinancialReport;
  @override
  final String? reportWarning;
  @override
  final String? projectsWarning;

  /// Create a copy of DashboardSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DashboardSnapshotCopyWith<_DashboardSnapshot> get copyWith =>
      __$DashboardSnapshotCopyWithImpl<_DashboardSnapshot>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DashboardSnapshot &&
            (identical(other.report, report) || other.report == report) &&
            const DeepCollectionEquality().equals(
              other._activeProjects,
              _activeProjects,
            ) &&
            (identical(other.totalProjectsCount, totalProjectsCount) ||
                other.totalProjectsCount == totalProjectsCount) &&
            (identical(other.canViewFinancialReport, canViewFinancialReport) ||
                other.canViewFinancialReport == canViewFinancialReport) &&
            (identical(other.reportWarning, reportWarning) ||
                other.reportWarning == reportWarning) &&
            (identical(other.projectsWarning, projectsWarning) ||
                other.projectsWarning == projectsWarning));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    report,
    const DeepCollectionEquality().hash(_activeProjects),
    totalProjectsCount,
    canViewFinancialReport,
    reportWarning,
    projectsWarning,
  );

  @override
  String toString() {
    return 'DashboardSnapshot(report: $report, activeProjects: $activeProjects, totalProjectsCount: $totalProjectsCount, canViewFinancialReport: $canViewFinancialReport, reportWarning: $reportWarning, projectsWarning: $projectsWarning)';
  }
}

/// @nodoc
abstract mixin class _$DashboardSnapshotCopyWith<$Res>
    implements $DashboardSnapshotCopyWith<$Res> {
  factory _$DashboardSnapshotCopyWith(
    _DashboardSnapshot value,
    $Res Function(_DashboardSnapshot) _then,
  ) = __$DashboardSnapshotCopyWithImpl;
  @override
  @useResult
  $Res call({
    DashboardReport? report,
    List<Project> activeProjects,
    int totalProjectsCount,
    bool canViewFinancialReport,
    String? reportWarning,
    String? projectsWarning,
  });

  @override
  $DashboardReportCopyWith<$Res>? get report;
}

/// @nodoc
class __$DashboardSnapshotCopyWithImpl<$Res>
    implements _$DashboardSnapshotCopyWith<$Res> {
  __$DashboardSnapshotCopyWithImpl(this._self, this._then);

  final _DashboardSnapshot _self;
  final $Res Function(_DashboardSnapshot) _then;

  /// Create a copy of DashboardSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? report = freezed,
    Object? activeProjects = null,
    Object? totalProjectsCount = null,
    Object? canViewFinancialReport = null,
    Object? reportWarning = freezed,
    Object? projectsWarning = freezed,
  }) {
    return _then(
      _DashboardSnapshot(
        report: freezed == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as DashboardReport?,
        activeProjects: null == activeProjects
            ? _self._activeProjects
            : activeProjects // ignore: cast_nullable_to_non_nullable
                  as List<Project>,
        totalProjectsCount: null == totalProjectsCount
            ? _self.totalProjectsCount
            : totalProjectsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        canViewFinancialReport: null == canViewFinancialReport
            ? _self.canViewFinancialReport
            : canViewFinancialReport // ignore: cast_nullable_to_non_nullable
                  as bool,
        reportWarning: freezed == reportWarning
            ? _self.reportWarning
            : reportWarning // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectsWarning: freezed == projectsWarning
            ? _self.projectsWarning
            : projectsWarning // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of DashboardSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DashboardReportCopyWith<$Res>? get report {
    if (_self.report == null) {
      return null;
    }

    return $DashboardReportCopyWith<$Res>(_self.report!, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}
