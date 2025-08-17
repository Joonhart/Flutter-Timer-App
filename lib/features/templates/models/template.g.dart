// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SessionTemplateImpl _$$SessionTemplateImplFromJson(
        Map<String, dynamic> json) =>
    _$SessionTemplateImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      type: $enumDecode(_$SessionTypeEnumMap, json['type']),
      isFavorite: json['is_favorite'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      lastUsedAt: json['last_used_at'] == null
          ? null
          : DateTime.parse(json['last_used_at'] as String),
      usageCount: (json['usage_count'] as num?)?.toInt() ?? 0,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$SessionTemplateImplToJson(
    _$SessionTemplateImpl instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'name': instance.name,
    'category': instance.category,
    'tags': instance.tags,
    'duration_seconds': instance.durationSeconds,
    'type': _$SessionTypeEnumMap[instance.type]!,
    'is_favorite': instance.isFavorite,
    'created_at': instance.createdAt.toIso8601String(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('last_used_at', instance.lastUsedAt?.toIso8601String());
  val['usage_count'] = instance.usageCount;
  writeNotNull('description', instance.description);
  return val;
}

const _$SessionTypeEnumMap = {
  SessionType.countdown: 'countdown',
  SessionType.stopwatch: 'stopwatch',
  SessionType.pomodoro: 'pomodoro',
};

_$CreateTemplateRequestImpl _$$CreateTemplateRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateTemplateRequestImpl(
      name: json['name'] as String,
      category: json['category'] as String,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      type: $enumDecode(_$SessionTypeEnumMap, json['type']),
      isFavorite: json['is_favorite'] as bool? ?? false,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$CreateTemplateRequestImplToJson(
    _$CreateTemplateRequestImpl instance) {
  final val = <String, dynamic>{
    'name': instance.name,
    'category': instance.category,
    'tags': instance.tags,
    'duration_seconds': instance.durationSeconds,
    'type': _$SessionTypeEnumMap[instance.type]!,
    'is_favorite': instance.isFavorite,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('description', instance.description);
  return val;
}
