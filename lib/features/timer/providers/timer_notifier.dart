import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/models/enums.dart';
import '../../sessions/models/session.dart';

part 'timer_notifier.g.dart';

// 타이머 상태 모델
class TimerState {
  final Duration totalDuration; // 총 설정 시간
  final Duration currentTime; // 현재 남은/경과 시간
  final SessionStatus status; // 타이머 상태
  final SessionType type; // 타이머 타입
  final String? sessionId; // 현재 세션 ID

  const TimerState({
    required this.totalDuration,
    required this.currentTime,
    required this.status,
    required this.type,
    this.sessionId,
  });

  TimerState copyWith({
    Duration? totalDuration,
    Duration? currentTime,
    SessionStatus? status,
    SessionType? type,
    String? sessionId,
  }) {
    return TimerState(
      totalDuration: totalDuration ?? this.totalDuration,
      currentTime: currentTime ?? this.currentTime,
      status: status ?? this.status,
      type: type ?? this.type,
      sessionId: sessionId ?? this.sessionId,
    );
  }
}

@riverpod
class TimerNotifier extends _$TimerNotifier {
  Timer? _timer;

  @override
  TimerState build() {
    ref.onDispose(() {
      _timer?.cancel();
    });

    return const TimerState(
      totalDuration: Duration.zero,
      currentTime: Duration.zero,
      status: SessionStatus.ready,
      type: SessionType.countdown,
    );
  }

  // 타이머 초기화
  void initialize({
    required Duration duration,
    required SessionType type,
  }) {
    _timer?.cancel();

    state = TimerState(
      totalDuration: duration,
      currentTime: type == SessionType.countdown ? duration : Duration.zero,
      status: SessionStatus.ready,
      type: type,
    );
  }

  // 타이머 시작
  void start() {
    if (state.status == SessionStatus.running) return;

    state = state.copyWith(status: SessionStatus.running);

    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (state.type == SessionType.countdown) {
        _handleCountdown();
      } else if (state.type == SessionType.stopwatch) {
        _handleStopwatch();
      } else if (state.type == SessionType.pomodoro) {
        _handlePomodoro();
      }
    });
  }

  // 타이머 일시정지
  void pause() {
    _timer?.cancel();
    state = state.copyWith(status: SessionStatus.paused);
  }

  // 타이머 재개
  void resume() {
    if (state.status == SessionStatus.paused) {
      start();
    }
  }

  // 타이머 정지
  void stop() {
    _timer?.cancel();
    state = state.copyWith(
      status: SessionStatus.cancelled,
      currentTime:
          state.type == SessionType.countdown ? state.totalDuration : Duration.zero,
    );
  }

  // 타이머 리셋
  void reset() {
    _timer?.cancel();
    state = TimerState(
      totalDuration: state.totalDuration,
      currentTime:
          state.type == SessionType.countdown ? state.totalDuration : Duration.zero,
      status: SessionStatus.ready,
      type: state.type,
    );
  }

  // 카운트다운 처리
  void _handleCountdown() {
    if (state.currentTime.inMilliseconds <= 0) {
      _timer?.cancel();
      state = state.copyWith(status: SessionStatus.completed);
      _onTimerCompleted();
      return;
    }

    state = state.copyWith(currentTime: state.currentTime - const Duration(milliseconds: 50));
  }

  // 스톱워치 처리
  void _handleStopwatch() {
    state = state.copyWith(currentTime: state.currentTime + const Duration(milliseconds: 50));
  }

  // 포모도로 처리 (기본적으로 카운트다운과 동일)
  void _handlePomodoro() {
    _handleCountdown();
  }

  // 타이머 완료 처리
  void _onTimerCompleted() {
    // TODO: 알림 발송
    print('타이머 완료!');
  }

  // 세션 저장을 위한 데이터 생성
  Session createSession({
    required String title,
    required String category,
    List<String> tags = const [],
    String? memo,
  }) {
    final now = DateTime.now();
    final actualDuration = state.type == SessionType.countdown
        ? state.totalDuration - state.currentTime
        : state.currentTime;

    return Session(
      id: const Uuid().v4(),
      title: title,
      category: category,
      tags: tags,
      durationSeconds: state.totalDuration.inSeconds,
      type: state.type,
      status: state.status,
      createdAt: now,
      startedAt: now,
      completedAt: state.status == SessionStatus.completed ? now : null,
      memo: memo,
      actualDurationSeconds: actualDuration.inSeconds,
    );
  }
}

// 타이머 프리셋 제공자
@riverpod
Map<String, int> timerPresets(TimerPresetsRef ref) {
  return {
    '5분': 5 * 60,
    '10분': 10 * 60,
    '15분': 15 * 60,
    '25분': 25 * 60, // 포모도로 기본
    '30분': 30 * 60,
    '45분': 45 * 60,
    '1시간': 60 * 60,
  };
}
