import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../shared/models/enums.dart';

part 'session.freezed.dart';
part 'session.g.dart';

@freezed
class Session with _$Session {
  const factory Session({
    required String id,
    required String title,
    required String category,
    @Default([]) List<String> tags,
    required int durationSeconds,
    required SessionType type,
    required SessionStatus status,
    required DateTime createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
    String? memo,
    @Default(0) int actualDurationSeconds, // 실제 진행된 시간
  }) = _Session;

  factory Session.fromJson(Map<String, dynamic> json) =>
      _$SessionFromJson(json);
}

// 세션 생성을 위한 헬퍼 클래스
@freezed
class CreateSessionRequest with _$CreateSessionRequest {
  const factory CreateSessionRequest({
    required String title,
    required String category,
    @Default([]) List<String> tags,
    required int durationSeconds,
    required SessionType type,
    String? memo,
  }) = _CreateSessionRequest;

  factory CreateSessionRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateSessionRequestFromJson(json);
}

// 세션 업데이트를 위한 헬퍼 클래스
@freezed
class UpdateSessionRequest with _$UpdateSessionRequest {
  const factory UpdateSessionRequest({
    String? title,
    String? category,
    List<String>? tags,
    int? durationSeconds,
    SessionType? type,
    SessionStatus? status,
    DateTime? startedAt,
    DateTime? completedAt,
    String? memo,
    int? actualDurationSeconds,
  }) = _UpdateSessionRequest;

  factory UpdateSessionRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateSessionRequestFromJson(json);
}
