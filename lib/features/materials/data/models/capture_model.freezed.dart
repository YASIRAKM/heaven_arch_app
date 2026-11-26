// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CaptureModel {
  String get id;
  String get mode;
  String get target;
  String get state;
  String? get projectId;
  String? get vendorId;
  String? get transcript;
  String? get provider;
  @NullableDecimalConverter()
  Decimal? get confidence;
  String? get processingError;
  CaptureDraftModel? get original;
  CaptureDraftModel? get reviewed;
  @NullableDecimalConverter()
  Decimal? get reviewedNetAmount;
  List<FileAttachmentModel> get attachments;
  String? get reviewerUserId;
  @NullableUtcDateTimeConverter()
  DateTime? get reviewedAtUtc;
  @NullableUtcDateTimeConverter()
  DateTime? get confirmedAtUtc;
  @NullableUtcDateTimeConverter()
  DateTime? get rejectedAtUtc;
  String? get rejectReason;
  String? get resultMaterialBillId;
  String? get resultExpenseId;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;

  /// Create a copy of CaptureModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CaptureModelCopyWith<CaptureModel> get copyWith =>
      _$CaptureModelCopyWithImpl<CaptureModel>(
        this as CaptureModel,
        _$identity,
      );

  /// Serializes this CaptureModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CaptureModel &&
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
            (identical(other.reviewerUserId, reviewerUserId) ||
                other.reviewerUserId == reviewerUserId) &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    reviewerUserId,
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
    return 'CaptureModel(id: $id, mode: $mode, target: $target, state: $state, projectId: $projectId, vendorId: $vendorId, transcript: $transcript, provider: $provider, confidence: $confidence, processingError: $processingError, original: $original, reviewed: $reviewed, reviewedNetAmount: $reviewedNetAmount, attachments: $attachments, reviewerUserId: $reviewerUserId, reviewedAtUtc: $reviewedAtUtc, confirmedAtUtc: $confirmedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, resultMaterialBillId: $resultMaterialBillId, resultExpenseId: $resultExpenseId, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class $CaptureModelCopyWith<$Res> {
  factory $CaptureModelCopyWith(
    CaptureModel value,
    $Res Function(CaptureModel) _then,
  ) = _$CaptureModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String mode,
    String target,
    String state,
    String? projectId,
    String? vendorId,
    String? transcript,
    String? provider,
    @NullableDecimalConverter() Decimal? confidence,
    String? processingError,
    CaptureDraftModel? original,
    CaptureDraftModel? reviewed,
    @NullableDecimalConverter() Decimal? reviewedNetAmount,
    List<FileAttachmentModel> attachments,
    String? reviewerUserId,
    @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? confirmedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
    String? rejectReason,
    String? resultMaterialBillId,
    String? resultExpenseId,
    @UtcDateTimeConverter() DateTime createdAtUtc,
  });

  $CaptureDraftModelCopyWith<$Res>? get original;
  $CaptureDraftModelCopyWith<$Res>? get reviewed;
}

/// @nodoc
class _$CaptureModelCopyWithImpl<$Res> implements $CaptureModelCopyWith<$Res> {
  _$CaptureModelCopyWithImpl(this._self, this._then);

  final CaptureModel _self;
  final $Res Function(CaptureModel) _then;

  /// Create a copy of CaptureModel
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
    Object? reviewerUserId = freezed,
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
                  as String,
        target: null == target
            ? _self.target
            : target // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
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
                  as CaptureDraftModel?,
        reviewed: freezed == reviewed
            ? _self.reviewed
            : reviewed // ignore: cast_nullable_to_non_nullable
                  as CaptureDraftModel?,
        reviewedNetAmount: freezed == reviewedNetAmount
            ? _self.reviewedNetAmount
            : reviewedNetAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        attachments: null == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachmentModel>,
        reviewerUserId: freezed == reviewerUserId
            ? _self.reviewerUserId
            : reviewerUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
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

  /// Create a copy of CaptureModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftModelCopyWith<$Res>? get original {
    if (_self.original == null) {
      return null;
    }

    return $CaptureDraftModelCopyWith<$Res>(_self.original!, (value) {
      return _then(_self.copyWith(original: value));
    });
  }

  /// Create a copy of CaptureModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftModelCopyWith<$Res>? get reviewed {
    if (_self.reviewed == null) {
      return null;
    }

    return $CaptureDraftModelCopyWith<$Res>(_self.reviewed!, (value) {
      return _then(_self.copyWith(reviewed: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CaptureModel].
extension CaptureModelPatterns on CaptureModel {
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
    TResult Function(_CaptureModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureModel() when $default != null:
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
    TResult Function(_CaptureModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureModel():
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
    TResult? Function(_CaptureModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureModel() when $default != null:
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
      String mode,
      String target,
      String state,
      String? projectId,
      String? vendorId,
      String? transcript,
      String? provider,
      @NullableDecimalConverter() Decimal? confidence,
      String? processingError,
      CaptureDraftModel? original,
      CaptureDraftModel? reviewed,
      @NullableDecimalConverter() Decimal? reviewedNetAmount,
      List<FileAttachmentModel> attachments,
      String? reviewerUserId,
      @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? confirmedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
      String? rejectReason,
      String? resultMaterialBillId,
      String? resultExpenseId,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureModel() when $default != null:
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
          _that.reviewerUserId,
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
      String mode,
      String target,
      String state,
      String? projectId,
      String? vendorId,
      String? transcript,
      String? provider,
      @NullableDecimalConverter() Decimal? confidence,
      String? processingError,
      CaptureDraftModel? original,
      CaptureDraftModel? reviewed,
      @NullableDecimalConverter() Decimal? reviewedNetAmount,
      List<FileAttachmentModel> attachments,
      String? reviewerUserId,
      @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? confirmedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
      String? rejectReason,
      String? resultMaterialBillId,
      String? resultExpenseId,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureModel():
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
          _that.reviewerUserId,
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
      String mode,
      String target,
      String state,
      String? projectId,
      String? vendorId,
      String? transcript,
      String? provider,
      @NullableDecimalConverter() Decimal? confidence,
      String? processingError,
      CaptureDraftModel? original,
      CaptureDraftModel? reviewed,
      @NullableDecimalConverter() Decimal? reviewedNetAmount,
      List<FileAttachmentModel> attachments,
      String? reviewerUserId,
      @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? confirmedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
      String? rejectReason,
      String? resultMaterialBillId,
      String? resultExpenseId,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureModel() when $default != null:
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
          _that.reviewerUserId,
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
@JsonSerializable()
class _CaptureModel extends CaptureModel {
  const _CaptureModel({
    required this.id,
    required this.mode,
    required this.target,
    required this.state,
    required this.projectId,
    required this.vendorId,
    required this.transcript,
    required this.provider,
    @NullableDecimalConverter() required this.confidence,
    required this.processingError,
    required this.original,
    required this.reviewed,
    @NullableDecimalConverter() required this.reviewedNetAmount,
    required final List<FileAttachmentModel> attachments,
    required this.reviewerUserId,
    @NullableUtcDateTimeConverter() required this.reviewedAtUtc,
    @NullableUtcDateTimeConverter() required this.confirmedAtUtc,
    @NullableUtcDateTimeConverter() required this.rejectedAtUtc,
    required this.rejectReason,
    required this.resultMaterialBillId,
    required this.resultExpenseId,
    @UtcDateTimeConverter() required this.createdAtUtc,
  }) : _attachments = attachments,
       super._();
  factory _CaptureModel.fromJson(Map<String, dynamic> json) =>
      _$CaptureModelFromJson(json);

  @override
  final String id;
  @override
  final String mode;
  @override
  final String target;
  @override
  final String state;
  @override
  final String? projectId;
  @override
  final String? vendorId;
  @override
  final String? transcript;
  @override
  final String? provider;
  @override
  @NullableDecimalConverter()
  final Decimal? confidence;
  @override
  final String? processingError;
  @override
  final CaptureDraftModel? original;
  @override
  final CaptureDraftModel? reviewed;
  @override
  @NullableDecimalConverter()
  final Decimal? reviewedNetAmount;
  final List<FileAttachmentModel> _attachments;
  @override
  List<FileAttachmentModel> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  final String? reviewerUserId;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? reviewedAtUtc;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? confirmedAtUtc;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? rejectedAtUtc;
  @override
  final String? rejectReason;
  @override
  final String? resultMaterialBillId;
  @override
  final String? resultExpenseId;
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;

  /// Create a copy of CaptureModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CaptureModelCopyWith<_CaptureModel> get copyWith =>
      __$CaptureModelCopyWithImpl<_CaptureModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CaptureModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CaptureModel &&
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
            (identical(other.reviewerUserId, reviewerUserId) ||
                other.reviewerUserId == reviewerUserId) &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    reviewerUserId,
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
    return 'CaptureModel(id: $id, mode: $mode, target: $target, state: $state, projectId: $projectId, vendorId: $vendorId, transcript: $transcript, provider: $provider, confidence: $confidence, processingError: $processingError, original: $original, reviewed: $reviewed, reviewedNetAmount: $reviewedNetAmount, attachments: $attachments, reviewerUserId: $reviewerUserId, reviewedAtUtc: $reviewedAtUtc, confirmedAtUtc: $confirmedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, resultMaterialBillId: $resultMaterialBillId, resultExpenseId: $resultExpenseId, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$CaptureModelCopyWith<$Res>
    implements $CaptureModelCopyWith<$Res> {
  factory _$CaptureModelCopyWith(
    _CaptureModel value,
    $Res Function(_CaptureModel) _then,
  ) = __$CaptureModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String mode,
    String target,
    String state,
    String? projectId,
    String? vendorId,
    String? transcript,
    String? provider,
    @NullableDecimalConverter() Decimal? confidence,
    String? processingError,
    CaptureDraftModel? original,
    CaptureDraftModel? reviewed,
    @NullableDecimalConverter() Decimal? reviewedNetAmount,
    List<FileAttachmentModel> attachments,
    String? reviewerUserId,
    @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? confirmedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
    String? rejectReason,
    String? resultMaterialBillId,
    String? resultExpenseId,
    @UtcDateTimeConverter() DateTime createdAtUtc,
  });

  @override
  $CaptureDraftModelCopyWith<$Res>? get original;
  @override
  $CaptureDraftModelCopyWith<$Res>? get reviewed;
}

/// @nodoc
class __$CaptureModelCopyWithImpl<$Res>
    implements _$CaptureModelCopyWith<$Res> {
  __$CaptureModelCopyWithImpl(this._self, this._then);

  final _CaptureModel _self;
  final $Res Function(_CaptureModel) _then;

  /// Create a copy of CaptureModel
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
    Object? reviewerUserId = freezed,
    Object? reviewedAtUtc = freezed,
    Object? confirmedAtUtc = freezed,
    Object? rejectedAtUtc = freezed,
    Object? rejectReason = freezed,
    Object? resultMaterialBillId = freezed,
    Object? resultExpenseId = freezed,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _CaptureModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        target: null == target
            ? _self.target
            : target // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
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
                  as CaptureDraftModel?,
        reviewed: freezed == reviewed
            ? _self.reviewed
            : reviewed // ignore: cast_nullable_to_non_nullable
                  as CaptureDraftModel?,
        reviewedNetAmount: freezed == reviewedNetAmount
            ? _self.reviewedNetAmount
            : reviewedNetAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        attachments: null == attachments
            ? _self._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachmentModel>,
        reviewerUserId: freezed == reviewerUserId
            ? _self.reviewerUserId
            : reviewerUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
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

  /// Create a copy of CaptureModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftModelCopyWith<$Res>? get original {
    if (_self.original == null) {
      return null;
    }

    return $CaptureDraftModelCopyWith<$Res>(_self.original!, (value) {
      return _then(_self.copyWith(original: value));
    });
  }

  /// Create a copy of CaptureModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CaptureDraftModelCopyWith<$Res>? get reviewed {
    if (_self.reviewed == null) {
      return null;
    }

    return $CaptureDraftModelCopyWith<$Res>(_self.reviewed!, (value) {
      return _then(_self.copyWith(reviewed: value));
    });
  }
}
