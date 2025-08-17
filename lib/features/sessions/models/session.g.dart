// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SessionImpl _$$SessionImplFromJson(Map<String, dynamic> json) =>
    _$SessionImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      type: $enumDecode(_$SessionTypeEnumMap, json['type']),
      status: $enumDecode(_$SessionStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['created_at'] as String),
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      memo: json['memo'] as String?,
      actualDurationSeconds:
          (json['actual_duration_seconds'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SessionImplToJson(_$SessionImpl instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'title': instance.title,
    'category': instance.category,
    'tags': instance.tags,
    'duration_seconds': instance.durationSeconds,
    'type': _$SessionTypeEnumMap[instance.type]!,
    'status': _$SessionStatusEnumMap[instance.status]!,
    'created_at': instance.createdAt.toIso8601String(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('started_at', instance.startedAt?.toIso8601String());
  writeNotNull('completed_at', instance.completedAt?.toIso8601String());
  writeNotNull('memo', instance.memo);
  val['actual_duration_seconds'] = instance.actualDurationSeconds;
  return val;
}

const _$SessionTypeEnumMap = {
  SessionType.countdown: 'countdown',
  SessionType.stopwatch: 'stopwatch',
  SessionType.pomodoro: 'pomodoro',
};

const _$SessionStatusEnumMap = {
  SessionStatus.ready: 'ready',
  SessionStatus.running: 'running',
  SessionStatus.paused: 'paused',
  SessionStatus.completed: 'completed',
  SessionStatus.cancelled: 'cancelled',
};

_$CreateSessionRequestImpl _$$CreateSessionRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateSessionRequestImpl(
      title: json['title'] as String,
      category: json['category'] as String,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      type: $enumDecode(_$SessionTypeEnumMap, json['type']),
      memo: json['memo'] as String?,
    );

Map<String, dynamic> _$$CreateSessionRequestImplToJson(
    _$CreateSessionRequestImpl instance) {
  final val = <String, dynamic>{
    'title': instance.title,
    'category': instance.category,
    'tags': instance.tags,
    'duration_seconds': instance.durationSeconds,
    'type': _$SessionTypeEnumMap[instance.type]!,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('memo', instance.memo);
  return val;
}

_$UpdateSessionRequestImpl _$$UpdateSessionRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateSessionRequestImpl(
      title: json['title'] as String?,
      category: json['category'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      type: $enumDecodeNullable(_$SessionTypeEnumMap, json['type']),
      status: $enumDecodeNullable(_$SessionStatusEnumMap, json['status']),
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      memo: json['memo'] as String?,
      actualDurationSeconds: (json['actual_duration_seconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UpdateSessionRequestImplToJson(
    _$UpdateSessionRequestImpl instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('title', instance.title);
  writeNotNull('category', instance.category);
  writeNotNull('tags', instance.tags);
  writeNotNull('duration_seconds', instance.durationSeconds);
  writeNotNull('type', _$SessionTypeEnumMap[instance.type]);
  writeNotNull('status', _$SessionStatusEnumMap[instance.status]);
  writeNotNull('started_at', instance.startedAt?.toIso8601String());
  writeNotNull('completed_at', instance.completedAt?.toIso8601String());
  writeNotNull('memo', instance.memo);
  writeNotNull('actual_duration_seconds', instance.actualDurationSeconds);
  return val;
}
