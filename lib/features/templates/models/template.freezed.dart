// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'template.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SessionTemplate _$SessionTemplateFromJson(Map<String, dynamic> json) {
  return _SessionTemplate.fromJson(json);
}

/// @nodoc
mixin _$SessionTemplate {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  SessionType get type => throw _privateConstructorUsedError;
  bool get isFavorite => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get lastUsedAt => throw _privateConstructorUsedError;
  int get usageCount => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            DateTime createdAt,
            DateTime? lastUsedAt,
            int usageCount,
            String? description)
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            DateTime createdAt,
            DateTime? lastUsedAt,
            int usageCount,
            String? description)?
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            DateTime createdAt,
            DateTime? lastUsedAt,
            int usageCount,
            String? description)?
        $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SessionTemplate value) $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SessionTemplate value)? $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SessionTemplate value)? $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SessionTemplateCopyWith<SessionTemplate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionTemplateCopyWith<$Res> {
  factory $SessionTemplateCopyWith(
          SessionTemplate value, $Res Function(SessionTemplate) then) =
      _$SessionTemplateCopyWithImpl<$Res, SessionTemplate>;
  @useResult
  $Res call(
      {String id,
      String name,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      bool isFavorite,
      DateTime createdAt,
      DateTime? lastUsedAt,
      int usageCount,
      String? description});
}

/// @nodoc
class _$SessionTemplateCopyWithImpl<$Res, $Val extends SessionTemplate>
    implements $SessionTemplateCopyWith<$Res> {
  _$SessionTemplateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? isFavorite = null,
    Object? createdAt = null,
    Object? lastUsedAt = freezed,
    Object? usageCount = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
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
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsedAt: freezed == lastUsedAt
          ? _value.lastUsedAt
          : lastUsedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      usageCount: null == usageCount
          ? _value.usageCount
          : usageCount // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SessionTemplateImplCopyWith<$Res>
    implements $SessionTemplateCopyWith<$Res> {
  factory _$$SessionTemplateImplCopyWith(_$SessionTemplateImpl value,
          $Res Function(_$SessionTemplateImpl) then) =
      __$$SessionTemplateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      bool isFavorite,
      DateTime createdAt,
      DateTime? lastUsedAt,
      int usageCount,
      String? description});
}

/// @nodoc
class __$$SessionTemplateImplCopyWithImpl<$Res>
    extends _$SessionTemplateCopyWithImpl<$Res, _$SessionTemplateImpl>
    implements _$$SessionTemplateImplCopyWith<$Res> {
  __$$SessionTemplateImplCopyWithImpl(
      _$SessionTemplateImpl _value, $Res Function(_$SessionTemplateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? isFavorite = null,
    Object? createdAt = null,
    Object? lastUsedAt = freezed,
    Object? usageCount = null,
    Object? description = freezed,
  }) {
    return _then(_$SessionTemplateImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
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
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsedAt: freezed == lastUsedAt
          ? _value.lastUsedAt
          : lastUsedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      usageCount: null == usageCount
          ? _value.usageCount
          : usageCount // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionTemplateImpl implements _SessionTemplate {
  const _$SessionTemplateImpl(
      {required this.id,
      required this.name,
      required this.category,
      final List<String> tags = const [],
      required this.durationSeconds,
      required this.type,
      this.isFavorite = false,
      required this.createdAt,
      this.lastUsedAt,
      this.usageCount = 0,
      this.description})
      : _tags = tags;

  factory _$SessionTemplateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionTemplateImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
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
  @JsonKey()
  final bool isFavorite;
  @override
  final DateTime createdAt;
  @override
  final DateTime? lastUsedAt;
  @override
  @JsonKey()
  final int usageCount;
  @override
  final String? description;

  @override
  String toString() {
    return 'SessionTemplate(id: $id, name: $name, category: $category, tags: $tags, durationSeconds: $durationSeconds, type: $type, isFavorite: $isFavorite, createdAt: $createdAt, lastUsedAt: $lastUsedAt, usageCount: $usageCount, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionTemplateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                other.lastUsedAt == lastUsedAt) &&
            (identical(other.usageCount, usageCount) ||
                other.usageCount == usageCount) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      category,
      const DeepCollectionEquality().hash(_tags),
      durationSeconds,
      type,
      isFavorite,
      createdAt,
      lastUsedAt,
      usageCount,
      description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionTemplateImplCopyWith<_$SessionTemplateImpl> get copyWith =>
      __$$SessionTemplateImplCopyWithImpl<_$SessionTemplateImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            DateTime createdAt,
            DateTime? lastUsedAt,
            int usageCount,
            String? description)
        $default,
  ) {
    return $default(id, name, category, tags, durationSeconds, type, isFavorite,
        createdAt, lastUsedAt, usageCount, description);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            DateTime createdAt,
            DateTime? lastUsedAt,
            int usageCount,
            String? description)?
        $default,
  ) {
    return $default?.call(id, name, category, tags, durationSeconds, type,
        isFavorite, createdAt, lastUsedAt, usageCount, description);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            DateTime createdAt,
            DateTime? lastUsedAt,
            int usageCount,
            String? description)?
        $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(id, name, category, tags, durationSeconds, type,
          isFavorite, createdAt, lastUsedAt, usageCount, description);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SessionTemplate value) $default,
  ) {
    return $default(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SessionTemplate value)? $default,
  ) {
    return $default?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SessionTemplate value)? $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionTemplateImplToJson(
      this,
    );
  }
}

abstract class _SessionTemplate implements SessionTemplate {
  const factory _SessionTemplate(
      {required final String id,
      required final String name,
      required final String category,
      final List<String> tags,
      required final int durationSeconds,
      required final SessionType type,
      final bool isFavorite,
      required final DateTime createdAt,
      final DateTime? lastUsedAt,
      final int usageCount,
      final String? description}) = _$SessionTemplateImpl;

  factory _SessionTemplate.fromJson(Map<String, dynamic> json) =
      _$SessionTemplateImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get category;
  @override
  List<String> get tags;
  @override
  int get durationSeconds;
  @override
  SessionType get type;
  @override
  bool get isFavorite;
  @override
  DateTime get createdAt;
  @override
  DateTime? get lastUsedAt;
  @override
  int get usageCount;
  @override
  String? get description;
  @override
  @JsonKey(ignore: true)
  _$$SessionTemplateImplCopyWith<_$SessionTemplateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateTemplateRequest _$CreateTemplateRequestFromJson(
    Map<String, dynamic> json) {
  return _CreateTemplateRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateTemplateRequest {
  String get name => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  SessionType get type => throw _privateConstructorUsedError;
  bool get isFavorite => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            String? description)
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            String? description)?
        $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            String? description)?
        $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CreateTemplateRequest value) $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CreateTemplateRequest value)? $default,
  ) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CreateTemplateRequest value)? $default, {
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateTemplateRequestCopyWith<CreateTemplateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateTemplateRequestCopyWith<$Res> {
  factory $CreateTemplateRequestCopyWith(CreateTemplateRequest value,
          $Res Function(CreateTemplateRequest) then) =
      _$CreateTemplateRequestCopyWithImpl<$Res, CreateTemplateRequest>;
  @useResult
  $Res call(
      {String name,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      bool isFavorite,
      String? description});
}

/// @nodoc
class _$CreateTemplateRequestCopyWithImpl<$Res,
        $Val extends CreateTemplateRequest>
    implements $CreateTemplateRequestCopyWith<$Res> {
  _$CreateTemplateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? isFavorite = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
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
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateTemplateRequestImplCopyWith<$Res>
    implements $CreateTemplateRequestCopyWith<$Res> {
  factory _$$CreateTemplateRequestImplCopyWith(
          _$CreateTemplateRequestImpl value,
          $Res Function(_$CreateTemplateRequestImpl) then) =
      __$$CreateTemplateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String category,
      List<String> tags,
      int durationSeconds,
      SessionType type,
      bool isFavorite,
      String? description});
}

/// @nodoc
class __$$CreateTemplateRequestImplCopyWithImpl<$Res>
    extends _$CreateTemplateRequestCopyWithImpl<$Res,
        _$CreateTemplateRequestImpl>
    implements _$$CreateTemplateRequestImplCopyWith<$Res> {
  __$$CreateTemplateRequestImplCopyWithImpl(_$CreateTemplateRequestImpl _value,
      $Res Function(_$CreateTemplateRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? category = null,
    Object? tags = null,
    Object? durationSeconds = null,
    Object? type = null,
    Object? isFavorite = null,
    Object? description = freezed,
  }) {
    return _then(_$CreateTemplateRequestImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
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
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateTemplateRequestImpl implements _CreateTemplateRequest {
  const _$CreateTemplateRequestImpl(
      {required this.name,
      required this.category,
      final List<String> tags = const [],
      required this.durationSeconds,
      required this.type,
      this.isFavorite = false,
      this.description})
      : _tags = tags;

  factory _$CreateTemplateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateTemplateRequestImplFromJson(json);

  @override
  final String name;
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
  @JsonKey()
  final bool isFavorite;
  @override
  final String? description;

  @override
  String toString() {
    return 'CreateTemplateRequest(name: $name, category: $category, tags: $tags, durationSeconds: $durationSeconds, type: $type, isFavorite: $isFavorite, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateTemplateRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      category,
      const DeepCollectionEquality().hash(_tags),
      durationSeconds,
      type,
      isFavorite,
      description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateTemplateRequestImplCopyWith<_$CreateTemplateRequestImpl>
      get copyWith => __$$CreateTemplateRequestImplCopyWithImpl<
          _$CreateTemplateRequestImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            String? description)
        $default,
  ) {
    return $default(
        name, category, tags, durationSeconds, type, isFavorite, description);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            String? description)?
        $default,
  ) {
    return $default?.call(
        name, category, tags, durationSeconds, type, isFavorite, description);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String name,
            String category,
            List<String> tags,
            int durationSeconds,
            SessionType type,
            bool isFavorite,
            String? description)?
        $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(
          name, category, tags, durationSeconds, type, isFavorite, description);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CreateTemplateRequest value) $default,
  ) {
    return $default(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CreateTemplateRequest value)? $default,
  ) {
    return $default?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CreateTemplateRequest value)? $default, {
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateTemplateRequestImplToJson(
      this,
    );
  }
}

abstract class _CreateTemplateRequest implements CreateTemplateRequest {
  const factory _CreateTemplateRequest(
      {required final String name,
      required final String category,
      final List<String> tags,
      required final int durationSeconds,
      required final SessionType type,
      final bool isFavorite,
      final String? description}) = _$CreateTemplateRequestImpl;

  factory _CreateTemplateRequest.fromJson(Map<String, dynamic> json) =
      _$CreateTemplateRequestImpl.fromJson;

  @override
  String get name;
  @override
  String get category;
  @override
  List<String> get tags;
  @override
  int get durationSeconds;
  @override
  SessionType get type;
  @override
  bool get isFavorite;
  @override
  String? get description;
  @override
  @JsonKey(ignore: true)
  _$$CreateTemplateRequestImplCopyWith<_$CreateTemplateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
