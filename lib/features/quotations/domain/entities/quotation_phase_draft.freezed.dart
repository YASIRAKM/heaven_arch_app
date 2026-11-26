// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_phase_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationPhaseDraft {
  String get name;
  QuotationPhaseKind get kind;
  int get sortOrder;
  List<QuotationLineDraft> get lines;

  /// Create a copy of QuotationPhaseDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationPhaseDraftCopyWith<QuotationPhaseDraft> get copyWith =>
      _$QuotationPhaseDraftCopyWithImpl<QuotationPhaseDraft>(
        this as QuotationPhaseDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationPhaseDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            const DeepCollectionEquality().equals(other.lines, lines));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    kind,
    sortOrder,
    const DeepCollectionEquality().hash(lines),
  );

  @override
  String toString() {
    return 'QuotationPhaseDraft(name: $name, kind: $kind, sortOrder: $sortOrder, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $QuotationPhaseDraftCopyWith<$Res> {
  factory $QuotationPhaseDraftCopyWith(
    QuotationPhaseDraft value,
    $Res Function(QuotationPhaseDraft) _then,
  ) = _$QuotationPhaseDraftCopyWithImpl;
  @useResult
  $Res call({
    String name,
    QuotationPhaseKind kind,
    int sortOrder,
    List<QuotationLineDraft> lines,
  });
}

/// @nodoc
class _$QuotationPhaseDraftCopyWithImpl<$Res>
    implements $QuotationPhaseDraftCopyWith<$Res> {
  _$QuotationPhaseDraftCopyWithImpl(this._self, this._then);

  final QuotationPhaseDraft _self;
  final $Res Function(QuotationPhaseDraft) _then;

  /// Create a copy of QuotationPhaseDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? sortOrder = null,
    Object? lines = null,
  }) {
    return _then(
      _self.copyWith(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationPhaseKind,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<QuotationLineDraft>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationPhaseDraft].
extension QuotationPhaseDraftPatterns on QuotationPhaseDraft {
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
    TResult Function(_QuotationPhaseDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseDraft() when $default != null:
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
    TResult Function(_QuotationPhaseDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseDraft():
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
    TResult? Function(_QuotationPhaseDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseDraft() when $default != null:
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
      String name,
      QuotationPhaseKind kind,
      int sortOrder,
      List<QuotationLineDraft> lines,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseDraft() when $default != null:
        return $default(_that.name, _that.kind, _that.sortOrder, _that.lines);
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
      String name,
      QuotationPhaseKind kind,
      int sortOrder,
      List<QuotationLineDraft> lines,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseDraft():
        return $default(_that.name, _that.kind, _that.sortOrder, _that.lines);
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
      String name,
      QuotationPhaseKind kind,
      int sortOrder,
      List<QuotationLineDraft> lines,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseDraft() when $default != null:
        return $default(_that.name, _that.kind, _that.sortOrder, _that.lines);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _QuotationPhaseDraft implements QuotationPhaseDraft {
  const _QuotationPhaseDraft({
    required this.name,
    required this.kind,
    required this.sortOrder,
    required final List<QuotationLineDraft> lines,
  }) : _lines = lines;

  @override
  final String name;
  @override
  final QuotationPhaseKind kind;
  @override
  final int sortOrder;
  final List<QuotationLineDraft> _lines;
  @override
  List<QuotationLineDraft> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of QuotationPhaseDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationPhaseDraftCopyWith<_QuotationPhaseDraft> get copyWith =>
      __$QuotationPhaseDraftCopyWithImpl<_QuotationPhaseDraft>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationPhaseDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    kind,
    sortOrder,
    const DeepCollectionEquality().hash(_lines),
  );

  @override
  String toString() {
    return 'QuotationPhaseDraft(name: $name, kind: $kind, sortOrder: $sortOrder, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class _$QuotationPhaseDraftCopyWith<$Res>
    implements $QuotationPhaseDraftCopyWith<$Res> {
  factory _$QuotationPhaseDraftCopyWith(
    _QuotationPhaseDraft value,
    $Res Function(_QuotationPhaseDraft) _then,
  ) = __$QuotationPhaseDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String name,
    QuotationPhaseKind kind,
    int sortOrder,
    List<QuotationLineDraft> lines,
  });
}

/// @nodoc
class __$QuotationPhaseDraftCopyWithImpl<$Res>
    implements _$QuotationPhaseDraftCopyWith<$Res> {
  __$QuotationPhaseDraftCopyWithImpl(this._self, this._then);

  final _QuotationPhaseDraft _self;
  final $Res Function(_QuotationPhaseDraft) _then;

  /// Create a copy of QuotationPhaseDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? sortOrder = null,
    Object? lines = null,
  }) {
    return _then(
      _QuotationPhaseDraft(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationPhaseKind,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<QuotationLineDraft>,
      ),
    );
  }
}
