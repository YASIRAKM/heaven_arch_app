// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationDraft {
  QuotationKind get kind;
  String get title;
  DateTime get quotationDate;
  List<QuotationPhaseDraft> get phases;
  DateTime? get validUntil;
  String? get notes;
  bool get useDefaultTemplate;

  /// Create a copy of QuotationDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationDraftCopyWith<QuotationDraft> get copyWith =>
      _$QuotationDraftCopyWithImpl<QuotationDraft>(
        this as QuotationDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationDraft &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            const DeepCollectionEquality().equals(other.phases, phases) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.useDefaultTemplate, useDefaultTemplate) ||
                other.useDefaultTemplate == useDefaultTemplate));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    title,
    quotationDate,
    const DeepCollectionEquality().hash(phases),
    validUntil,
    notes,
    useDefaultTemplate,
  );

  @override
  String toString() {
    return 'QuotationDraft(kind: $kind, title: $title, quotationDate: $quotationDate, phases: $phases, validUntil: $validUntil, notes: $notes, useDefaultTemplate: $useDefaultTemplate)';
  }
}

/// @nodoc
abstract mixin class $QuotationDraftCopyWith<$Res> {
  factory $QuotationDraftCopyWith(
    QuotationDraft value,
    $Res Function(QuotationDraft) _then,
  ) = _$QuotationDraftCopyWithImpl;
  @useResult
  $Res call({
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    List<QuotationPhaseDraft> phases,
    DateTime? validUntil,
    String? notes,
    bool useDefaultTemplate,
  });
}

/// @nodoc
class _$QuotationDraftCopyWithImpl<$Res>
    implements $QuotationDraftCopyWith<$Res> {
  _$QuotationDraftCopyWithImpl(this._self, this._then);

  final QuotationDraft _self;
  final $Res Function(QuotationDraft) _then;

  /// Create a copy of QuotationDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? phases = null,
    Object? validUntil = freezed,
    Object? notes = freezed,
    Object? useDefaultTemplate = null,
  }) {
    return _then(
      _self.copyWith(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationDate: null == quotationDate
            ? _self.quotationDate
            : quotationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        phases: null == phases
            ? _self.phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseDraft>,
        validUntil: freezed == validUntil
            ? _self.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        useDefaultTemplate: null == useDefaultTemplate
            ? _self.useDefaultTemplate
            : useDefaultTemplate // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationDraft].
extension QuotationDraftPatterns on QuotationDraft {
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
    TResult Function(_QuotationDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationDraft() when $default != null:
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
    TResult Function(_QuotationDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationDraft():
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
    TResult? Function(_QuotationDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationDraft() when $default != null:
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
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      List<QuotationPhaseDraft> phases,
      DateTime? validUntil,
      String? notes,
      bool useDefaultTemplate,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationDraft() when $default != null:
        return $default(
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.phases,
          _that.validUntil,
          _that.notes,
          _that.useDefaultTemplate,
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
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      List<QuotationPhaseDraft> phases,
      DateTime? validUntil,
      String? notes,
      bool useDefaultTemplate,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationDraft():
        return $default(
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.phases,
          _that.validUntil,
          _that.notes,
          _that.useDefaultTemplate,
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
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      List<QuotationPhaseDraft> phases,
      DateTime? validUntil,
      String? notes,
      bool useDefaultTemplate,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationDraft() when $default != null:
        return $default(
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.phases,
          _that.validUntil,
          _that.notes,
          _that.useDefaultTemplate,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _QuotationDraft implements QuotationDraft {
  const _QuotationDraft({
    required this.kind,
    required this.title,
    required this.quotationDate,
    required final List<QuotationPhaseDraft> phases,
    this.validUntil,
    this.notes,
    this.useDefaultTemplate = false,
  }) : _phases = phases;

  @override
  final QuotationKind kind;
  @override
  final String title;
  @override
  final DateTime quotationDate;
  final List<QuotationPhaseDraft> _phases;
  @override
  List<QuotationPhaseDraft> get phases {
    if (_phases is EqualUnmodifiableListView) return _phases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_phases);
  }

  @override
  final DateTime? validUntil;
  @override
  final String? notes;
  @override
  @JsonKey()
  final bool useDefaultTemplate;

  /// Create a copy of QuotationDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationDraftCopyWith<_QuotationDraft> get copyWith =>
      __$QuotationDraftCopyWithImpl<_QuotationDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationDraft &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            const DeepCollectionEquality().equals(other._phases, _phases) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.useDefaultTemplate, useDefaultTemplate) ||
                other.useDefaultTemplate == useDefaultTemplate));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    title,
    quotationDate,
    const DeepCollectionEquality().hash(_phases),
    validUntil,
    notes,
    useDefaultTemplate,
  );

  @override
  String toString() {
    return 'QuotationDraft(kind: $kind, title: $title, quotationDate: $quotationDate, phases: $phases, validUntil: $validUntil, notes: $notes, useDefaultTemplate: $useDefaultTemplate)';
  }
}

/// @nodoc
abstract mixin class _$QuotationDraftCopyWith<$Res>
    implements $QuotationDraftCopyWith<$Res> {
  factory _$QuotationDraftCopyWith(
    _QuotationDraft value,
    $Res Function(_QuotationDraft) _then,
  ) = __$QuotationDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    List<QuotationPhaseDraft> phases,
    DateTime? validUntil,
    String? notes,
    bool useDefaultTemplate,
  });
}

/// @nodoc
class __$QuotationDraftCopyWithImpl<$Res>
    implements _$QuotationDraftCopyWith<$Res> {
  __$QuotationDraftCopyWithImpl(this._self, this._then);

  final _QuotationDraft _self;
  final $Res Function(_QuotationDraft) _then;

  /// Create a copy of QuotationDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? phases = null,
    Object? validUntil = freezed,
    Object? notes = freezed,
    Object? useDefaultTemplate = null,
  }) {
    return _then(
      _QuotationDraft(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationDate: null == quotationDate
            ? _self.quotationDate
            : quotationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        phases: null == phases
            ? _self._phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseDraft>,
        validUntil: freezed == validUntil
            ? _self.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        useDefaultTemplate: null == useDefaultTemplate
            ? _self.useDefaultTemplate
            : useDefaultTemplate // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
