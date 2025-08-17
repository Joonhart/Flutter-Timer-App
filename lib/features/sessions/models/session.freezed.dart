// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Session _$SessionFromJson(Map<String, dynamic> json) {
  return _Session.fromJson(json);
}

/// @nodoc
mixin _$Session {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  SessionType get type => throw _privateConstructorUsedError;
  SessionStatus get status => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  String? get memo => throw _privateConstructorUsedError;
  int get actualDurationSeconds => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            SessionStatus status,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int actualDurationSeconds)
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            SessionStatus status,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int actualDurationSeconds)?
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            SessionStatus status,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int actualDurationSeconds)?
        $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Session value) $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Session value)? $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Session value)? $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SessionCopyWith<Session> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionCopyWith<$Res> {
  factory $SessionCopyWith(Session value, $Res Function(Session) then) =
      _$SessionCopyWithImpl<$Res, Session>;
  @useResult
  $Res call(
      {String id,
      String title,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      SessionStatus status,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? completedAt,
      String? memo,
      int actualDurationSeconds});
}

/// @nodoc
class _$SessionCopyWithImpl<$Res, $Val extends Session>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? status = null,
    Object? createdAt = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? memo = freezed,
    Object? actualDurationSeconds = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SessionType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SessionStatus,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
      actualDurationSeconds: null == actualDurationSeconds
          ? _value.actualDurationSeconds
          : actualDurationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SessionImplCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$$SessionImplCopyWith(
          _$SessionImpl value, $Res Function(_$SessionImpl) then) =
      __$$SessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      SessionStatus status,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? completedAt,
      String? memo,
      int actualDurationSeconds});
}

/// @nodoc
class __$$SessionImplCopyWithImpl<$Res>
    extends _$SessionCopyWithImpl<$Res, _$SessionImpl>
    implements _$$SessionImplCopyWith<$Res> {
  __$$SessionImplCopyWithImpl(
      _$SessionImpl _value, $Res Function(_$SessionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? status = null,
    Object? createdAt = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? memo = freezed,
    Object? actualDurationSeconds = null,
  }) {
    return _then(_$SessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SessionType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SessionStatus,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
      actualDurationSeconds: null == actualDurationSeconds
          ? _value.actualDurationSeconds
          : actualDurationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionImpl implements _Session {
  const _$SessionImpl(
      {required this.id,
      required this.title,
      required this.category,
      final List<String> tags = const [],
      required this.durationSeconds,
      required this.type,
      required this.status,
      required this.createdAt,
      this.startedAt,
      this.completedAt,
      this.memo,
      this.actualDurationSeconds = 0})
      : _tags = tags;

  factory _$SessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String category;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final int durationSeconds;
  @override
  final SessionType type;
  @override
  final SessionStatus status;
  @override
  final DateTime createdAt;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final String? memo;
  @override
  @JsonKey()
  final int actualDurationSeconds;

  @override
  String toString() {
    return 'Session(id: $id, title: $title, category: $category, tags: $tags, durationSeconds: $durationSeconds, type: $type, status: $status, createdAt: $createdAt, startedAt: $startedAt, completedAt: $completedAt, memo: $memo, actualDurationSeconds: $actualDurationSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.memo, memo) || other.memo == memo) &&
            (identical(other.actualDurationSeconds, actualDurationSeconds) ||
                other.actualDurationSeconds == actualDurationSeconds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      category,
      const DeepCollectionEquality().hash(_tags),
      durationSeconds,
      type,
      status,
      createdAt,
      startedAt,
      completedAt,
      memo,
      actualDurationSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      __$$SessionImplCopyWithImpl<_$SessionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            SessionStatus status,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int actualDurationSeconds)
        $default,
  ) {
    return $default(id, title, category, tags, durationSeconds, type, status,
        createdAt, startedAt, completedAt, memo, actualDurationSeconds);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            SessionStatus status,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int actualDurationSeconds)?
        $default,
  ) {
    return $default?.call(id, title, category, tags, durationSeconds, type,
        status, createdAt, startedAt, completedAt, memo, actualDurationSeconds);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            SessionStatus status,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int actualDurationSeconds)?
        $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(id, title, category, tags, durationSeconds, type, status,
          createdAt, startedAt, completedAt, memo, actualDurationSeconds);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Session value) $default,
  ) {
    return $default(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Session value)? $default,
  ) {
    return $default?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Session value)? $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionImplToJson(
      this,
    );
  }
}

abstract class _Session implements Session {
  const factory _Session(
      {required final String id,
      required final String title,
      required final String category,
      final List<String> tags,
      required final int durationSeconds,
      required final SessionType type,
      required final SessionStatus status,
      required final DateTime createdAt,
      final DateTime? startedAt,
      final DateTime? completedAt,
      final String? memo,
      final int actualDurationSeconds}) = _$SessionImpl;

  factory _Session.fromJson(Map<String, dynamic> json) = _$SessionImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get category;
  @override
  List<String> get tags;
  @override
  int get durationSeconds;
  @override
  SessionType get type;
  @override
  SessionStatus get status;
  @override
  DateTime get createdAt;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  String? get memo;
  @override
  int get actualDurationSeconds;
  @override
  @JsonKey(ignore: true)
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateSessionRequest _$CreateSessionRequestFromJson(Map<String, dynamic> json) {
  return _CreateSessionRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateSessionRequest {
  String get title => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  SessionType get type => throw _privateConstructorUsedError;
  String? get memo => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String title, String category, List<String> tags,
            int durationSeconds, SessionType type, String? memo)
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String title, String category, List<String> tags,
            int durationSeconds, SessionType type, String? memo)?
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String title, String category, List<String> tags,
            int durationSeconds, SessionType type, String? memo)?
        $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CreateSessionRequest value) $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CreateSessionRequest value)? $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CreateSessionRequest value)? $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateSessionRequestCopyWith<CreateSessionRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateSessionRequestCopyWith<$Res> {
  factory $CreateSessionRequestCopyWith(CreateSessionRequest value,
          $Res Function(CreateSessionRequest) then) =
      _$CreateSessionRequestCopyWithImpl<$Res, CreateSessionRequest>;
  @useResult
  $Res call(
      {String title,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      String? memo});
}

/// @nodoc
class _$CreateSessionRequestCopyWithImpl<$Res,
        $Val extends CreateSessionRequest>
    implements $CreateSessionRequestCopyWith<$Res> {
  _$CreateSessionRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? memo = freezed,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SessionType,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateSessionRequestImplCopyWith<$Res>
    implements $CreateSessionRequestCopyWith<$Res> {
  factory _$$CreateSessionRequestImplCopyWith(_$CreateSessionRequestImpl value,
          $Res Function(_$CreateSessionRequestImpl) then) =
      __$$CreateSessionRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      String? memo});
}

/// @nodoc
class __$$CreateSessionRequestImplCopyWithImpl<$Res>
    extends _$CreateSessionRequestCopyWithImpl<$Res, _$CreateSessionRequestImpl>
    implements _$$CreateSessionRequestImplCopyWith<$Res> {
  __$$CreateSessionRequestImplCopyWithImpl(_$CreateSessionRequestImpl _value,
      $Res Function(_$CreateSessionRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? memo = freezed,
  }) {
    return _then(_$CreateSessionRequestImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SessionType,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateSessionRequestImpl implements _CreateSessionRequest {
  const _$CreateSessionRequestImpl(
      {required this.title,
      required this.category,
      final List<String> tags = const [],
      required this.durationSeconds,
      required this.type,
      this.memo})
      : _tags = tags;

  factory _$CreateSessionRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateSessionRequestImplFromJson(json);

  @override
  final String title;
  @override
  final String category;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final int durationSeconds;
  @override
  final SessionType type;
  @override
  final String? memo;

  @override
  String toString() {
    return 'CreateSessionRequest(title: $title, category: $category, tags: $tags, durationSeconds: $durationSeconds, type: $type, memo: $memo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateSessionRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.memo, memo) || other.memo == memo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, title, category,
      const DeepCollectionEquality().hash(_tags), durationSeconds, type, memo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateSessionRequestImplCopyWith<_$CreateSessionRequestImpl>
      get copyWith =>
          __$$CreateSessionRequestImplCopyWithImpl<_$CreateSessionRequestImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String title, String category, List<String> tags,
            int durationSeconds, SessionType type, String? memo)
        $default,
  ) {
    return $default(title, category, tags, durationSeconds, type, memo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String title, String category, List<String> tags,
            int durationSeconds, SessionType type, String? memo)?
        $default,
  ) {
    return $default?.call(title, category, tags, durationSeconds, type, memo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String title, String category, List<String> tags,
            int durationSeconds, SessionType type, String? memo)?
        $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(title, category, tags, durationSeconds, type, memo);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CreateSessionRequest value) $default,
  ) {
    return $default(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CreateSessionRequest value)? $default,
  ) {
    return $default?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CreateSessionRequest value)? $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateSessionRequestImplToJson(
      this,
    );
  }
}

abstract class _CreateSessionRequest implements CreateSessionRequest {
  const factory _CreateSessionRequest(
      {required final String title,
      required final String category,
      final List<String> tags,
      required final int durationSeconds,
      required final SessionType type,
      final String? memo}) = _$CreateSessionRequestImpl;

  factory _CreateSessionRequest.fromJson(Map<String, dynamic> json) =
      _$CreateSessionRequestImpl.fromJson;

  @override
  String get title;
  @override
  String get category;
  @override
  List<String> get tags;
  @override
  int get durationSeconds;
  @override
  SessionType get type;
  @override
  String? get memo;
  @override
  @JsonKey(ignore: true)
  _$$CreateSessionRequestImplCopyWith<_$CreateSessionRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UpdateSessionRequest _$UpdateSessionRequestFromJson(Map<String, dynamic> json) {
  return _UpdateSessionRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateSessionRequest {
  String? get title => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;
  int? get durationSeconds => throw _privateConstructorUsedError;
  SessionType? get type => throw _privateConstructorUsedError;
  SessionStatus? get status => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  String? get memo => throw _privateConstructorUsedError;
  int? get actualDurationSeconds => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String? title,
            String? category,
            List<String>? tags,
            int? durationSeconds,
            SessionType? type,
            SessionStatus? status,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int? actualDurationSeconds)
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String? title,
            String? category,
            List<String>? tags,
            int? durationSeconds,
            SessionType? type,
            SessionStatus? status,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int? actualDurationSeconds)?
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String? title,
            String? category,
            List<String>? tags,
            int? durationSeconds,
            SessionType? type,
            SessionStatus? status,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int? actualDurationSeconds)?
        $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_UpdateSessionRequest value) $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_UpdateSessionRequest value)? $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_UpdateSessionRequest value)? $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateSessionRequestCopyWith<UpdateSessionRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateSessionRequestCopyWith<$Res> {
  factory $UpdateSessionRequestCopyWith(UpdateSessionRequest value,
          $Res Function(UpdateSessionRequest) then) =
      _$UpdateSessionRequestCopyWithImpl<$Res, UpdateSessionRequest>;
  @useResult
  $Res call(
      {String? title,
      String? category,
      List<String>? tags,
      int? durationSeconds,
      SessionType? type,
      SessionStatus? status,
      DateTime? startedAt,
      DateTime? completedAt,
      String? memo,
      int? actualDurationSeconds});
}

/// @nodoc
class _$UpdateSessionRequestCopyWithImpl<$Res,
        $Val extends UpdateSessionRequest>
    implements $UpdateSessionRequestCopyWith<$Res> {
  _$UpdateSessionRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? category = freezed,
    Object? tags = freezed,
    Object? durationSeconds = freezed,
    Object? type = freezed,
    Object? status = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? memo = freezed,
    Object? actualDurationSeconds = freezed,
  }) {
    return _then(_value.copyWith(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: freezed == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      durationSeconds: freezed == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SessionType?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SessionStatus?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
      actualDurationSeconds: freezed == actualDurationSeconds
          ? _value.actualDurationSeconds
          : actualDurationSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateSessionRequestImplCopyWith<$Res>
    implements $UpdateSessionRequestCopyWith<$Res> {
  factory _$$UpdateSessionRequestImplCopyWith(_$UpdateSessionRequestImpl value,
          $Res Function(_$UpdateSessionRequestImpl) then) =
      __$$UpdateSessionRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? title,
      String? category,
      List<String>? tags,
      int? durationSeconds,
      SessionType? type,
      SessionStatus? status,
      DateTime? startedAt,
      DateTime? completedAt,
      String? memo,
      int? actualDurationSeconds});
}

/// @nodoc
class __$$UpdateSessionRequestImplCopyWithImpl<$Res>
    extends _$UpdateSessionRequestCopyWithImpl<$Res, _$UpdateSessionRequestImpl>
    implements _$$UpdateSessionRequestImplCopyWith<$Res> {
  __$$UpdateSessionRequestImplCopyWithImpl(_$UpdateSessionRequestImpl _value,
      $Res Function(_$UpdateSessionRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? category = freezed,
    Object? tags = freezed,
    Object? durationSeconds = freezed,
    Object? type = freezed,
    Object? status = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? memo = freezed,
    Object? actualDurationSeconds = freezed,
  }) {
    return _then(_$UpdateSessionRequestImpl(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: freezed == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      durationSeconds: freezed == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SessionType?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SessionStatus?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
      actualDurationSeconds: freezed == actualDurationSeconds
          ? _value.actualDurationSeconds
          : actualDurationSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateSessionRequestImpl implements _UpdateSessionRequest {
  const _$UpdateSessionRequestImpl(
      {this.title,
      this.category,
      final List<String>? tags,
      this.durationSeconds,
      this.type,
      this.status,
      this.startedAt,
      this.completedAt,
      this.memo,
      this.actualDurationSeconds})
      : _tags = tags;

  factory _$UpdateSessionRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateSessionRequestImplFromJson(json);

  @override
  final String? title;
  @override
  final String? category;
  final List<String>? _tags;
  @override
  List<String>? get tags {
    final value = _tags;
    if (value == null) return null;
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final int? durationSeconds;
  @override
  final SessionType? type;
  @override
  final SessionStatus? status;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final String? memo;
  @override
  final int? actualDurationSeconds;

  @override
  String toString() {
    return 'UpdateSessionRequest(title: $title, category: $category, tags: $tags, durationSeconds: $durationSeconds, type: $type, status: $status, startedAt: $startedAt, completedAt: $completedAt, memo: $memo, actualDurationSeconds: $actualDurationSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateSessionRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.memo, memo) || other.memo == memo) &&
            (identical(other.actualDurationSeconds, actualDurationSeconds) ||
                other.actualDurationSeconds == actualDurationSeconds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      title,
      category,
      const DeepCollectionEquality().hash(_tags),
      durationSeconds,
      type,
      status,
      startedAt,
      completedAt,
      memo,
      actualDurationSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateSessionRequestImplCopyWith<_$UpdateSessionRequestImpl>
      get copyWith =>
          __$$UpdateSessionRequestImplCopyWithImpl<_$UpdateSessionRequestImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String? title,
            String? category,
            List<String>? tags,
            int? durationSeconds,
            SessionType? type,
            SessionStatus? status,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int? actualDurationSeconds)
        $default,
  ) {
    return $default(title, category, tags, durationSeconds, type, status,
        startedAt, completedAt, memo, actualDurationSeconds);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String? title,
            String? category,
            List<String>? tags,
            int? durationSeconds,
            SessionType? type,
            SessionStatus? status,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int? actualDurationSeconds)?
        $default,
  ) {
    return $default?.call(title, category, tags, durationSeconds, type, status,
        startedAt, completedAt, memo, actualDurationSeconds);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String? title,
            String? category,
            List<String>? tags,
            int? durationSeconds,
            SessionType? type,
            SessionStatus? status,
            DateTime? startedAt,
            DateTime? completedAt,
            String? memo,
            int? actualDurationSeconds)?
        $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(title, category, tags, durationSeconds, type, status,
          startedAt, completedAt, memo, actualDurationSeconds);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_UpdateSessionRequest value) $default,
  ) {
    return $default(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_UpdateSessionRequest value)? $default,
  ) {
    return $default?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_UpdateSessionRequest value)? $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateSessionRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateSessionRequest implements UpdateSessionRequest {
  const factory _UpdateSessionRequest(
      {final String? title,
      final String? category,
      final List<String>? tags,
      final int? durationSeconds,
      final SessionType? type,
      final SessionStatus? status,
      final DateTime? startedAt,
      final DateTime? completedAt,
      final String? memo,
      final int? actualDurationSeconds}) = _$UpdateSessionRequestImpl;

  factory _UpdateSessionRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateSessionRequestImpl.fromJson;

  @override
  String? get title;
  @override
  String? get category;
  @override
  List<String>? get tags;
  @override
  int? get durationSeconds;
  @override
  SessionType? get type;
  @override
  SessionStatus? get status;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  String? get memo;
  @override
  int? get actualDurationSeconds;
  @override
  @JsonKey(ignore: true)
  _$$UpdateSessionRequestImplCopyWith<_$UpdateSessionRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
