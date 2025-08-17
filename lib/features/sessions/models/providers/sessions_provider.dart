import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../models/session.dart';
import '../../../../core/utils/storage/local_storage_service.dart';
import '../../../../shared/models/enums.dart';

part 'sessions_provider.g.dart';

// 로컬 저장소 서비스 제공자
@riverpod
LocalStorageService localStorageService(LocalStorageServiceRef ref) {
  return LocalStorageService.instance;
}

// 세션 목록 관리 제공자
@riverpod
class Sessions extends _$Sessions {
  @override
  Future<List<Session>> build() async {
    final storage = ref.read(localStorageServiceProvider);
    return await storage.loadSessions();
  }

  // 새 세션 추가
  Future<void> addSession(Session session) async {
    final storage = ref.read(localStorageServiceProvider);

    try {
      await storage.addSession(session);

      // 상태 업데이트
      final currentSessions = await future;
      state = AsyncValue.data([...currentSessions, session]);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  // 세션 업데이트
  Future<void> updateSession(Session updatedSession) async {
    final storage = ref.read(localStorageServiceProvider);

    try {
      await storage.updateSession(updatedSession);

      // 상태 업데이트
      final currentSessions = await future;
      final updatedSessions = currentSessions.map((session) {
        return session.id == updatedSession.id ? updatedSession : session;
      }).toList();

      state = AsyncValue.data(updatedSessions);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  // 세션 삭제
  Future<void> deleteSession(String sessionId) async {
    final storage = ref.read(localStorageServiceProvider);

    try {
      await storage.deleteSession(sessionId);

      // 상태 업데이트
      final currentSessions = await future;
      final filteredSessions =
          currentSessions.where((session) => session.id != sessionId).toList();

      state = AsyncValue.data(filteredSessions);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  // 세션 목록 새로고침
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final storage = ref.read(localStorageServiceProvider);
      return await storage.loadSessions();
    });
  }
}

// 오늘의 세션들만 필터링
@riverpod
Future<List<Session>> todaySessions(TodaySessionsRef ref) async {
  final sessions = await ref.watch(sessionsProvider.future);
  final today = DateTime.now();

  return sessions.where((session) {
    if (session.startedAt == null) return false;
    final sessionDate = session.startedAt!;
    return sessionDate.year == today.year &&
        sessionDate.month == today.month &&
        sessionDate.day == today.day;
  }).toList();
}

// 완료된 세션들만 필터링
@riverpod
Future<List<Session>> completedSessions(CompletedSessionsRef ref) async {
  final sessions = await ref.watch(sessionsProvider.future);
  return sessions
      .where((session) => session.status == SessionStatus.completed)
      .toList();
}

// 카테고리별 세션 통계
@riverpod
Future<Map<String, int>> sessionsByCategory(SessionsByCategoryRef ref) async {
  final sessions = await ref.watch(completedSessionsProvider.future);
  return sessions.fold<Map<String, int>>({}, (map, session) {
    final category = session.category;
    final duration = session.actualDurationSeconds;
    map[category] = (map[category] ?? 0) + duration;
    return map;
  });
}

// 오늘 총 작업 시간
@riverpod
Future<int> todayTotalDuration(TodayTotalDurationRef ref) async {
  final todaySessions = await ref.watch(todaySessionsProvider.future);
  var totalDuration = 0;
  for (var session in todaySessions) {
    if (session.status == SessionStatus.completed) {
      totalDuration += session.actualDurationSeconds;
    }
  }
  return totalDuration;
}
