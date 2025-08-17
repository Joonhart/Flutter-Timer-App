class AppConstants {
  // 파일 이름
  static const String sessionsFileName = 'sessions.json';
  static const String templatesFileName = 'templates.json';
  static const String goalsFileName = 'goals.json';
  static const String settingsFileName = 'app_settings.json';

  // 디렉토리 이름
  static const String dataDirectory = 'data';
  static const String exportsDirectory = 'exports';

  // SharedPreferences 키
  static const String pomodoroDefaultDurationKey = 'pomodoro_default_duration';
  static const String shortBreakDurationKey = 'short_break_duration';
  static const String longBreakDurationKey = 'long_break_duration';
  static const String notificationEnabledKey = 'notification_enabled';
  static const String themeKey = 'theme_mode';

  // 기본값
  static const int defaultPomodoroDuration = 25 * 60; // 25분 (초)
  static const int defaultShortBreakDuration = 5 * 60; // 5분 (초)
  static const int defaultLongBreakDuration = 15 * 60; // 15분 (초)

  // 카테고리 기본값
  static const List<String> defaultCategories = [
    '업무',
    '공부',
    '운동',
    '독서',
    '개인프로젝트',
    '휴식',
    '기타'
  ];

  // 태그 기본값
  static const List<String> defaultTags = [
    '집중',
    '중요',
    '긴급',
    '창의적',
    '반복작업',
    '학습',
    '연습'
  ];

  // 앱 정보
  static const String appName = 'Timer App';
  static const String appVersion = '1.0.0';

  // 날짜 포맷
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String timeFormat = 'HH:mm:ss';
}
