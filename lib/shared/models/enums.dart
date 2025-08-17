// 세션 타입
enum SessionType {
  countdown('카운트다운'),
  stopwatch('스톱워치'),
  pomodoro('포모도로');

  const SessionType(this.displayName);
  final String displayName;
}

// 세션 상태
enum SessionStatus {
  ready('준비'),
  running('실행중'),
  paused('일시정지'),
  completed('완료'),
  cancelled('취소');

  const SessionStatus(this.displayName);
  final String displayName;
}

// 목표 타입
enum GoalType {
  daily('일간'),
  weekly('주간'),
  monthly('월간');

  const GoalType(this.displayName);
  final String displayName;
}

// 목표 상태
enum GoalStatus {
  active('활성'),
  achieved('달성'),
  failed('실패'),
  paused('일시정지');

  const GoalStatus(this.displayName);
  final String displayName;
}

// 통계 기간
enum StatisticsPeriod {
  today('오늘'),
  week('이번 주'),
  month('이번 달'),
  year('올해'),
  all('전체');

  const StatisticsPeriod(this.displayName);
  final String displayName;
}

// 테마 모드
enum AppThemeMode {
  system('시스템'),
  light('라이트'),
  dark('다크');

  const AppThemeMode(this.displayName);
  final String displayName;
}
