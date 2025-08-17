import 'package:intl/intl.dart';

class TimeUtils {
  /// Duration을 포맷에 맞게 변환
  static String formatDuration(Duration duration) {
    if (duration.inMinutes >= 1) {
      final minutes = duration.inMinutes;
      final seconds = duration.inSeconds % 60;
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      final seconds = duration.inSeconds;
      final milliseconds = duration.inMilliseconds % 1000;
      return '${seconds.toString().padLeft(2, '0')}.${(milliseconds ~/ 10).toString().padLeft(2, '0')}';
    }
  }

  /// 초를 "1시간 30분" 같은 한국어 포맷으로 변환
  static String formatDurationKorean(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;

    if (hours > 0 && minutes > 0) {
      return '${hours}시간 ${minutes}분';
    } else if (hours > 0) {
      return '${hours}시간';
    } else if (minutes > 0) {
      return '${minutes}분';
    } else {
      return '${seconds}초';
    }
  }

  /// "mm:ss" 포맷을 초로 변환
  static int parseTimeString(String timeString) {
    final parts = timeString.split(':');
    if (parts.length == 2) {
      final minutes = int.tryParse(parts[0]) ?? 0;
      final seconds = int.tryParse(parts[1]) ?? 0;
      return minutes * 60 + seconds;
    } else if (parts.length == 3) {
      final hours = int.tryParse(parts[0]) ?? 0;
      final minutes = int.tryParse(parts[1]) ?? 0;
      final seconds = int.tryParse(parts[2]) ?? 0;
      return hours * 3600 + minutes * 60 + seconds;
    }
    return 0;
  }

  /// DateTime을 "MM월 dd일" 포맷으로 변환
  static String formatDate(DateTime date) {
    return DateFormat('MM월 dd일').format(date);
  }

  /// DateTime을 "yyyy-MM-dd" 포맷으로 변환
  static String formatDateISO(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// DateTime을 "HH:mm" 포맷으로 변환
  static String formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  /// 오늘 시작 시간 (00:00:00)
  static DateTime get todayStart {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// 오늘 끝 시간 (23:59:59)
  static DateTime get todayEnd {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, 23, 59, 59);
  }

  /// 이번 주 시작 (월요일)
  static DateTime get weekStart {
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));
    return DateTime(monday.year, monday.month, monday.day);
  }

  /// 이번 주 끝 (일요일)
  static DateTime get weekEnd {
    final weekStart = TimeUtils.weekStart;
    return weekStart
        .add(const Duration(days: 6, hours: 23, minutes: 59, seconds: 59));
  }

  /// 이번 달 시작
  static DateTime get monthStart {
    final now = DateTime.now();
    return DateTime(now.year, now.month, 1);
  }

  /// 이번 달 끝
  static DateTime get monthEnd {
    final now = DateTime.now();
    final nextMonth = DateTime(now.year, now.month + 1, 1);
    return nextMonth.subtract(const Duration(seconds: 1));
  }

  /// 두 날짜가 같은 날인지 확인
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  /// 두 날짜가 같은 주인지 확인
  static bool isSameWeek(DateTime date1, DateTime date2) {
    final weekStart1 = date1.subtract(Duration(days: date1.weekday - 1));
    final weekStart2 = date2.subtract(Duration(days: date2.weekday - 1));
    return isSameDay(weekStart1, weekStart2);
  }
}