import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../shared/models/enums.dart';

part 'template.freezed.dart';
part 'template.g.dart';

@freezed
class SessionTemplate with _$SessionTemplate {
  const factory SessionTemplate({
    required String id,
    required String name,
    required String category,
    @Default([]) List<String> tags,
    required int durationSeconds,
    required SessionType type,
    @Default(false) bool isFavorite,
    required DateTime createdAt,
    DateTime? lastUsedAt,
    @Default(0) int usageCount,
    String? description,
  }) = _SessionTemplate;

  factory SessionTemplate.fromJson(Map<String, dynamic> json) => 
      _$SessionTemplateFromJson(json);
}

// 템플릿 생성을 위한 헬퍼 클래스
@freezed
class CreateTemplateRequest with _$CreateTemplateRequest {
  const factory CreateTemplateRequest({
    required String name,
    required String category,
    @Default([]) List<String> tags,
    required int durationSeconds,
    required SessionType type,
    @Default(false) bool isFavorite,
    String? description,
  }) = _CreateTemplateRequest;

  factory CreateTemplateRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateTemplateRequestFromJson(json);
}