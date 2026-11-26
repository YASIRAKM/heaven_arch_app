// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Capture {
  String get id;
  CaptureMode get mode;
  CaptureTarget get target;
  CaptureState get state;
  String? get projectId;
  String? get vendorId;
  String? get transcript;
  String? get provider;
  Decimal? get confidence;
  String? get processingError;
  CaptureDraft? get original;
  CaptureDraft? get reviewed;
  Decimal? get reviewedNetAmount;
  List<FileAttachment> get attachments;
  DateTime? get reviewedAtUtc;
  DateTime? get confirmedAtUtc;
  DateTime? get rejectedAtUtc;
  String? get rejectReason;
  String? get resultMaterialBillId;
  String? get resultExpenseId;
  DateTime get createdAtUtc;

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CaptureCopyWith<Capture> get copyWith =>
      _$CaptureCopyWithImpl<Capture>(this as Capture, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Capture &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.target, target) || other.target == target) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.transcript, transcript) ||
                other.transcript == transcript) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.processingError, processingError) ||
                other.processingError == processingError) &&
            (identical(other.original, original) ||
                other.original == original) &&
            (identical(other.reviewed, reviewed) ||
                other.reviewed == reviewed) &&
            (identical(other.reviewedNetAmount, reviewedNetAmount) ||
                other.reviewedNetAmount == reviewedNetAmount) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.reviewedAtUtc, reviewedAtUtc) ||
                other.reviewedAtUtc == reviewedAtUtc) &&
            (identical(other.confirmedAtUtc, confirmedAtUtc) ||
                other.confirmedAtUtc == confirmedAtUtc) &&
            (identical(other.rejectedAtUtc, rejectedAtUtc) ||
                other.rejectedAtUtc == rejectedAtUtc) &&
            (identical(other.rejectReason, rejectReason) ||
                other.rejectReason == rejectReason) &&
            (identical(other.resultMaterialBillId, resultMaterialBillId) ||
                other.resultMaterialBillId == resultMaterialBillId) &&
            (identical(other.resultExpenseId, resultExpenseId) ||
                other.resultExpenseId == resultExpenseId) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    mode,
    target,
    state,
    projectId,
    vendorId,
    transcript,
    provider,
    confidence,
    processingError,
    original,
    reviewed,
    reviewedNetAmount,
    const DeepCollectionEquality().hash(attachments),
    reviewedAtUtc,
    confirmedAtUtc,
    rejectedAtUtc,
    rejectReason,
    resultMaterialBillId,
    resultExpenseId,
    createdAtUtc,
  ]);

  @override
  String toString() {
    return 'Capture(id: $id, mode: $mode, target: $target, state: $state, projectId: $projectId, vendorId: $vendorId, transcript: $transcript, provider: $provider, confidence: $confidence, processingError: $processingError, original: $original, reviewed: $reviewed, reviewedNetAmount: $reviewedNetAmount, attachments: $attachments, reviewedAtUtc: $reviewedAtUtc, confirmedAtUtc: $confirmedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, resultMaterialBillId: $resultMaterialBillId, resultExpenseId: $resultExpenseId, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class $CaptureCopyWith<$Res> {
  factory $CaptureCopyWith(Capture value, $Res Function(Capture) _then) =
      _$CaptureCopyWithImpl;
  @useResult
  $Res call({
    String id,
    CaptureMode mode,
    CaptureTarget target,
    CaptureState state,
    String? projectId,
    String? vendorId,
    String? transcript,
    String? provider,
    Decimal? confidence,
    String? processingError,
    CaptureDraft? original,
    CaptureDraft? reviewed,
    Decimal? reviewedNetAmount,
    List<FileAttachment> attachments,
    DateTime? reviewedAtUtc,
    DateTime? confirmedAtUtc,
    DateTime? rejectedAtUtc,
    String? rejectReason,
    String? resultMaterialBillId,
    String? resultExpenseId,
    DateTime createdAtUtc,
  });

  $CaptureDraftCopyWith<$Res>? get original;
  $CaptureDraftCopyWith<$Res>? get reviewed;
}

/// @nodoc
class _$CaptureCopyWithImpl<$Res> implements $CaptureCopyWith<$Res> {
  _$CaptureCopyWithImpl(this._self, this._then);

  final Capture _self;
  final $Res Function(Capture) _then;

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mode = null,
    Object? target = null,
    Object? state = null,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? transcript = freezed,
    Object? provider = freezed,
    Object? confidence = freezed,
    Object? processingError = freezed,
    Object? original = freezed,
    Object? reviewed = freezed,
    Object? reviewedNetAmount = freezed,
    Object? attachments = null,
    Object? reviewedAtUtc = freezed,
    Object? confirmedAtUtc = freezed,
    Object? rejectedAtUtc = freezed,
    Object? rejectReason = freezed,
    Object? resultMaterialBillId = freezed,
    Object? resultExpenseId = freezed,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as CaptureMode,
        target: null == target
            ? _self.target
            : target // ignore: cast_nullable_to_non_nullable
                  as CaptureTarget,
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as CaptureState,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        transcript: freezed == transcript
            ? _self.transcript
            : transcript // ignore: cast_nullable_to_non_nullable
                  as String?,
        provider: freezed == provider
            ? _self.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String?,
        confidence: freezed == confidence
            ? _self.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        processingError: freezed == processingError
            ? _self.processingError
            : processingError // ignore: cast_nullable_to_non_nullable
                  as String?,
        original: freezed == original
            ? _self.original
            : original // ignore: cast_nullable_to_non_nullable
                  as CaptureDraft?,
        reviewed: freezed == reviewed
            ? _self.reviewed
            : reviewed // ignore: cast_nullable_to_non_nullable
                  as CaptureDraft?,
        reviewedNetAmount: freezed == reviewedNetAmount
            ? _self.reviewedNetAmount
            : reviewedNetAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        attachments: null == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachment>,
        reviewedAtUtc: freezed == reviewedAtUtc
            ? _self.reviewedAtUtc
            : reviewedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        confirmedAtUtc: freezed == confirmedAtUtc
            ? _self.confirmedAtUtc
            : confirmedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectedAtUtc: freezed == rejectedAtUtc
            ? _self.rejectedAtUtc
            : rejectedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectReason: freezed == rejectReason
            ? _self.rejectReason
            : rejectReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        resultMaterialBillId: freezed == resultMaterialBillId
            ? _self.resultMaterialBillId
            : resultMaterialBillId // ignore: cast_nullable_to_non_nullable
                  as String?,
        resultExpenseId: freezed == resultExpenseId
            ? _self.resultExpenseId
            : resultExpenseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftCopyWith<$Res>? get original {
    if (_self.original == null) {
      return null;
    }

    return $CaptureDraftCopyWith<$Res>(_self.original!, (value) {
      return _then(_self.copyWith(original: value));
    });
  }

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftCopyWith<$Res>? get reviewed {
    if (_self.reviewed == null) {
      return null;
    }

    return $CaptureDraftCopyWith<$Res>(_self.reviewed!, (value) {
      return _then(_self.copyWith(reviewed: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Capture].
extension CapturePatterns on Capture {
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
    TResult Function(_Capture value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Capture() when $default != null:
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
    TResult Function(_Capture value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Capture():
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
    TResult? Function(_Capture value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Capture() when $default != null:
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
      CaptureMode mode,
      CaptureTarget target,
      CaptureState state,
      String? projectId,
      String? vendorId,
      String? transcript,
      String? provider,
      Decimal? confidence,
      String? processingError,
      CaptureDraft? original,
      CaptureDraft? reviewed,
      Decimal? reviewedNetAmount,
      List<FileAttachment> attachments,
      DateTime? reviewedAtUtc,
      DateTime? confirmedAtUtc,
      DateTime? rejectedAtUtc,
      String? rejectReason,
      String? resultMaterialBillId,
      String? resultExpenseId,
      DateTime createdAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Capture() when $default != null:
        return $default(
          _that.id,
          _that.mode,
          _that.target,
          _that.state,
          _that.projectId,
          _that.vendorId,
          _that.transcript,
          _that.provider,
          _that.confidence,
          _that.processingError,
          _that.original,
          _that.reviewed,
          _that.reviewedNetAmount,
          _that.attachments,
          _that.reviewedAtUtc,
          _that.confirmedAtUtc,
          _that.rejectedAtUtc,
          _that.rejectReason,
          _that.resultMaterialBillId,
          _that.resultExpenseId,
          _that.createdAtUtc,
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
      CaptureMode mode,
      CaptureTarget target,
      CaptureState state,
      String? projectId,
      String? vendorId,
      String? transcript,
      String? provider,
      Decimal? confidence,
      String? processingError,
      CaptureDraft? original,
      CaptureDraft? reviewed,
      Decimal? reviewedNetAmount,
      List<FileAttachment> attachments,
      DateTime? reviewedAtUtc,
      DateTime? confirmedAtUtc,
      DateTime? rejectedAtUtc,
      String? rejectReason,
      String? resultMaterialBillId,
      String? resultExpenseId,
      DateTime createdAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Capture():
        return $default(
          _that.id,
          _that.mode,
          _that.target,
          _that.state,
          _that.projectId,
          _that.vendorId,
          _that.transcript,
          _that.provider,
          _that.confidence,
          _that.processingError,
          _that.original,
          _that.reviewed,
          _that.reviewedNetAmount,
          _that.attachments,
          _that.reviewedAtUtc,
          _that.confirmedAtUtc,
          _that.rejectedAtUtc,
          _that.rejectReason,
          _that.resultMaterialBillId,
          _that.resultExpenseId,
          _that.createdAtUtc,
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
      CaptureMode mode,
      CaptureTarget target,
      CaptureState state,
      String? projectId,
      String? vendorId,
      String? transcript,
      String? provider,
      Decimal? confidence,
      String? processingError,
      CaptureDraft? original,
      CaptureDraft? reviewed,
      Decimal? reviewedNetAmount,
      List<FileAttachment> attachments,
      DateTime? reviewedAtUtc,
      DateTime? confirmedAtUtc,
      DateTime? rejectedAtUtc,
      String? rejectReason,
      String? resultMaterialBillId,
      String? resultExpenseId,
      DateTime createdAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Capture() when $default != null:
        return $default(
          _that.id,
          _that.mode,
          _that.target,
          _that.state,
          _that.projectId,
          _that.vendorId,
          _that.transcript,
          _that.provider,
          _that.confidence,
          _that.processingError,
          _that.original,
          _that.reviewed,
          _that.reviewedNetAmount,
          _that.attachments,
          _that.reviewedAtUtc,
          _that.confirmedAtUtc,
          _that.rejectedAtUtc,
          _that.rejectReason,
          _that.resultMaterialBillId,
          _that.resultExpenseId,
          _that.createdAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Capture implements Capture {
  const _Capture({
    required this.id,
    required this.mode,
    required this.target,
    required this.state,
    required this.projectId,
    required this.vendorId,
    required this.transcript,
    required this.provider,
    required this.confidence,
    required this.processingError,
    required this.original,
    required this.reviewed,
    required this.reviewedNetAmount,
    required final List<FileAttachment> attachments,
    required this.reviewedAtUtc,
    required this.confirmedAtUtc,
    required this.rejectedAtUtc,
    required this.rejectReason,
    required this.resultMaterialBillId,
    required this.resultExpenseId,
    required this.createdAtUtc,
  }) : _attachments = attachments;

  @override
  final String id;
  @override
  final CaptureMode mode;
  @override
  final CaptureTarget target;
  @override
  final CaptureState state;
  @override
  final String? projectId;
  @override
  final String? vendorId;
  @override
  final String? transcript;
  @override
  final String? provider;
  @override
  final Decimal? confidence;
  @override
  final String? processingError;
  @override
  final CaptureDraft? original;
  @override
  final CaptureDraft? reviewed;
  @override
  final Decimal? reviewedNetAmount;
  final List<FileAttachment> _attachments;
  @override
  List<FileAttachment> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  final DateTime? reviewedAtUtc;
  @override
  final DateTime? confirmedAtUtc;
  @override
  final DateTime? rejectedAtUtc;
  @override
  final String? rejectReason;
  @override
  final String? resultMaterialBillId;
  @override
  final String? resultExpenseId;
  @override
  final DateTime createdAtUtc;

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CaptureCopyWith<_Capture> get copyWith =>
      __$CaptureCopyWithImpl<_Capture>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Capture &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.target, target) || other.target == target) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.transcript, transcript) ||
                other.transcript == transcript) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.processingError, processingError) ||
                other.processingError == processingError) &&
            (identical(other.original, original) ||
                other.original == original) &&
            (identical(other.reviewed, reviewed) ||
                other.reviewed == reviewed) &&
            (identical(other.reviewedNetAmount, reviewedNetAmount) ||
                other.reviewedNetAmount == reviewedNetAmount) &&
            const DeepCollectionEquality().equals(
              other._attachments,
              _attachments,
            ) &&
            (identical(other.reviewedAtUtc, reviewedAtUtc) ||
                other.reviewedAtUtc == reviewedAtUtc) &&
            (identical(other.confirmedAtUtc, confirmedAtUtc) ||
                other.confirmedAtUtc == confirmedAtUtc) &&
            (identical(other.rejectedAtUtc, rejectedAtUtc) ||
                other.rejectedAtUtc == rejectedAtUtc) &&
            (identical(other.rejectReason, rejectReason) ||
                other.rejectReason == rejectReason) &&
            (identical(other.resultMaterialBillId, resultMaterialBillId) ||
                other.resultMaterialBillId == resultMaterialBillId) &&
            (identical(other.resultExpenseId, resultExpenseId) ||
                other.resultExpenseId == resultExpenseId) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    mode,
    target,
    state,
    projectId,
    vendorId,
    transcript,
    provider,
    confidence,
    processingError,
    original,
    reviewed,
    reviewedNetAmount,
    const DeepCollectionEquality().hash(_attachments),
    reviewedAtUtc,
    confirmedAtUtc,
    rejectedAtUtc,
    rejectReason,
    resultMaterialBillId,
    resultExpenseId,
    createdAtUtc,
  ]);

  @override
  String toString() {
    return 'Capture(id: $id, mode: $mode, target: $target, state: $state, projectId: $projectId, vendorId: $vendorId, transcript: $transcript, provider: $provider, confidence: $confidence, processingError: $processingError, original: $original, reviewed: $reviewed, reviewedNetAmount: $reviewedNetAmount, attachments: $attachments, reviewedAtUtc: $reviewedAtUtc, confirmedAtUtc: $confirmedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, resultMaterialBillId: $resultMaterialBillId, resultExpenseId: $resultExpenseId, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$CaptureCopyWith<$Res> implements $CaptureCopyWith<$Res> {
  factory _$CaptureCopyWith(_Capture value, $Res Function(_Capture) _then) =
      __$CaptureCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    CaptureMode mode,
    CaptureTarget target,
    CaptureState state,
    String? projectId,
    String? vendorId,
    String? transcript,
    String? provider,
    Decimal? confidence,
    String? processingError,
    CaptureDraft? original,
    CaptureDraft? reviewed,
    Decimal? reviewedNetAmount,
    List<FileAttachment> attachments,
    DateTime? reviewedAtUtc,
    DateTime? confirmedAtUtc,
    DateTime? rejectedAtUtc,
    String? rejectReason,
    String? resultMaterialBillId,
    String? resultExpenseId,
    DateTime createdAtUtc,
  });

  @override
  $CaptureDraftCopyWith<$Res>? get original;
  @override
  $CaptureDraftCopyWith<$Res>? get reviewed;
}

/// @nodoc
class __$CaptureCopyWithImpl<$Res> implements _$CaptureCopyWith<$Res> {
  __$CaptureCopyWithImpl(this._self, this._then);

  final _Capture _self;
  final $Res Function(_Capture) _then;

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? mode = null,
    Object? target = null,
    Object? state = null,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? transcript = freezed,
    Object? provider = freezed,
    Object? confidence = freezed,
    Object? processingError = freezed,
    Object? original = freezed,
    Object? reviewed = freezed,
    Object? reviewedNetAmount = freezed,
    Object? attachments = null,
    Object? reviewedAtUtc = freezed,
    Object? confirmedAtUtc = freezed,
    Object? rejectedAtUtc = freezed,
    Object? rejectReason = freezed,
    Object? resultMaterialBillId = freezed,
    Object? resultExpenseId = freezed,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _Capture(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as CaptureMode,
        target: null == target
            ? _self.target
            : target // ignore: cast_nullable_to_non_nullable
                  as CaptureTarget,
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as CaptureState,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        transcript: freezed == transcript
            ? _self.transcript
            : transcript // ignore: cast_nullable_to_non_nullable
                  as String?,
        provider: freezed == provider
            ? _self.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String?,
        confidence: freezed == confidence
            ? _self.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        processingError: freezed == processingError
            ? _self.processingError
            : processingError // ignore: cast_nullable_to_non_nullable
                  as String?,
        original: freezed == original
            ? _self.original
            : original // ignore: cast_nullable_to_non_nullable
                  as CaptureDraft?,
        reviewed: freezed == reviewed
            ? _self.reviewed
            : reviewed // ignore: cast_nullable_to_non_nullable
                  as CaptureDraft?,
        reviewedNetAmount: freezed == reviewedNetAmount
            ? _self.reviewedNetAmount
            : reviewedNetAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        attachments: null == attachments
            ? _self._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachment>,
        reviewedAtUtc: freezed == reviewedAtUtc
            ? _self.reviewedAtUtc
            : reviewedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        confirmedAtUtc: freezed == confirmedAtUtc
            ? _self.confirmedAtUtc
            : confirmedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectedAtUtc: freezed == rejectedAtUtc
            ? _self.rejectedAtUtc
            : rejectedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectReason: freezed == rejectReason
            ? _self.rejectReason
            : rejectReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        resultMaterialBillId: freezed == resultMaterialBillId
            ? _self.resultMaterialBillId
            : resultMaterialBillId // ignore: cast_nullable_to_non_nullable
                  as String?,
        resultExpenseId: freezed == resultExpenseId
            ? _self.resultExpenseId
            : resultExpenseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftCopyWith<$Res>? get original {
    if (_self.original == null) {
      return null;
    }

    return $CaptureDraftCopyWith<$Res>(_self.original!, (value) {
      return _then(_self.copyWith(original: value));
    });
  }

  /// Create a copy of Capture
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftCopyWith<$Res>? get reviewed {
    if (_self.reviewed == null) {
      return null;
    }

    return $CaptureDraftCopyWith<$Res>(_self.reviewed!, (value) {
      return _then(_self.copyWith(reviewed: value));
    });
  }
}
