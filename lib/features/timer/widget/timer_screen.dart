import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/enums.dart';
import '../../../core/utils/time_utils.dart';
import '../providers/timer_notifier.dart';
import '../../sessions/models/providers/sessions_provider.dart';
import 'session_meta_bottom_sheet.dart';

class TimerScreen extends ConsumerStatefulWidget {
  const TimerScreen({super.key});

  @override
  ConsumerState<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends ConsumerState<TimerScreen> {
  SessionType _selectedType = SessionType.countdown;
  Duration _selectedDuration = const Duration(minutes: 25);

  @override
  void initState() {
    super.initState();
    // 초기 타이머 설정
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(timerNotifierProvider.notifier).initialize(
            duration: _selectedDuration,
            type: _selectedType,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final timerState = ref.watch(timerNotifierProvider);
    final timerPresets = ref.watch(timerPresetsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedType.displayName),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          PopupMenuButton<SessionType>(
            icon: const Icon(Icons.timer),
            onSelected: (SessionType type) {
              setState(() {
                _selectedType = type;
              });
              _resetTimer();
            },
            itemBuilder: (context) => SessionType.values.map((type) {
              return PopupMenuItem(
                value: type,
                child: Row(
                  children: [
                    Icon(_getTypeIcon(type)),
                    const SizedBox(width: 8),
                    Text(type.displayName),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          // 타이머 타입 선택
          _buildTypeSelector(),

          // 시간 설정 (준비 상태일 때만)
          if (timerState.status == SessionStatus.ready)
            _buildDurationSelector(timerPresets),

          // 타이머 디스플레이
          Expanded(
            child: _buildTimerDisplay(timerState),
          ),

          // 컨트롤 버튼들
          _buildControlButtons(timerState),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Row(
        children: SessionType.values.map((type) {
          final isSelected = _selectedType == type;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _selectedType = type;
                  });
                  _resetTimer();
                },
                icon: Icon(_getTypeIcon(type)),
                label: Text(type.displayName),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.surface,
                  foregroundColor: isSelected
                      ? Theme.of(context).colorScheme.onPrimary
                      : Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDurationSelector(Map<String, int> presets) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '시간 설정',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: presets.entries.map((entry) {
              final isSelected = _selectedDuration.inSeconds == entry.value;
              return ChoiceChip(
                label: Text(entry.key),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedDuration = Duration(seconds: entry.value);
                    });
                    ref.read(timerNotifierProvider.notifier).initialize(
                          duration: _selectedDuration,
                          type: _selectedType,
                        );
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildTimerDisplay(TimerState timerState) {
    return Container(
      margin: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 원형 진행 표시기
          SizedBox(
            width: 250,
            height: 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 배경 원
                SizedBox(
                  width: 250,
                  height: 250,
                  child: CircularProgressIndicator(
                    value: 1.0,
                    strokeWidth: 8,
                    backgroundColor: Theme.of(context).colorScheme.outline,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).colorScheme.outline.withOpacity(0.3),
                    ),
                  ),
                ),
                // 진행 원
                SizedBox(
                  width: 250,
                  height: 250,
                  child: CircularProgressIndicator(
                    value: _getProgress(timerState),
                    strokeWidth: 8,
                    backgroundColor: Colors.transparent,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _getProgressColor(timerState.status),
                    ),
                  ),
                ),
                // 시간 표시
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      TimeUtils.formatDuration(timerState.currentTime),
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _getStatusText(timerState.status),
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButtons(TimerState timerState) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 리셋 버튼
          ElevatedButton.icon(
            onPressed:
                timerState.status != SessionStatus.ready ? _resetTimer : null,
            icon: const Icon(Icons.refresh),
            label: const Text('리셋'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),

          // 메인 컨트롤 버튼
          SizedBox(
            width: 120,
            height: 120,
            child: ElevatedButton(
              onPressed: _handleMainButton,
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: _getMainButtonColor(timerState.status),
                foregroundColor: Colors.white,
              ),
              child: Icon(
                _getMainButtonIcon(timerState.status),
                size: 48,
              ),
            ),
          ),

          // 완료 버튼 (실행 중이거나 일시정지 상태일 때)
          ElevatedButton.icon(
            onPressed: (timerState.status == SessionStatus.running ||
                    timerState.status == SessionStatus.paused)
                ? _completeSession
                : null,
            icon: const Icon(Icons.check),
            label: const Text('완료'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getTypeIcon(SessionType type) {
    switch (type) {
      case SessionType.countdown:
        return Icons.hourglass_bottom;
      case SessionType.stopwatch:
        return Icons.timer;
      case SessionType.pomodoro:
        return Icons.spa;
    }
  }

  double _getProgress(TimerState timerState) {
    if (timerState.totalDuration.inMilliseconds == 0) return 0.0;

    switch (timerState.type) {
      case SessionType.countdown:
      case SessionType.pomodoro:
        return (timerState.totalDuration.inMilliseconds - timerState.currentTime.inMilliseconds) /
            timerState.totalDuration.inMilliseconds;
      case SessionType.stopwatch:
        return timerState.currentTime.inMilliseconds / (3600 * 1000); // 1시간을 최대로 가정
    }
  }

  Color _getProgressColor(SessionStatus status) {
    switch (status) {
      case SessionStatus.ready:
        return Colors.grey;
      case SessionStatus.running:
        return Colors.blue;
      case SessionStatus.paused:
        return Colors.orange;
      case SessionStatus.completed:
        return Colors.green;
      case SessionStatus.cancelled:
        return Colors.red;
    }
  }

  String _getStatusText(SessionStatus status) {
    switch (status) {
      case SessionStatus.ready:
        return '준비';
      case SessionStatus.running:
        return '실행 중';
      case SessionStatus.paused:
        return '일시정지';
      case SessionStatus.completed:
        return '완료';
      case SessionStatus.cancelled:
        return '취소됨';
    }
  }

  IconData _getMainButtonIcon(SessionStatus status) {
    switch (status) {
      case SessionStatus.ready:
      case SessionStatus.paused:
        return Icons.play_arrow;
      case SessionStatus.running:
        return Icons.pause;
      case SessionStatus.completed:
      case SessionStatus.cancelled:
        return Icons.refresh;
    }
  }

  Color _getMainButtonColor(SessionStatus status) {
    switch (status) {
      case SessionStatus.ready:
      case SessionStatus.paused:
        return Colors.green;
      case SessionStatus.running:
        return Colors.orange;
      case SessionStatus.completed:
        return Colors.blue;
      case SessionStatus.cancelled:
        return Colors.grey;
    }
  }

  void _handleMainButton() {
    final timerState = ref.read(timerNotifierProvider);
    final timerNotifier = ref.read(timerNotifierProvider.notifier);

    switch (timerState.status) {
      case SessionStatus.ready:
      case SessionStatus.paused:
        timerNotifier.start();
        break;
      case SessionStatus.running:
        timerNotifier.pause();
        break;
      case SessionStatus.completed:
      case SessionStatus.cancelled:
        _resetTimer();
        break;
    }
  }

  void _resetTimer() {
    ref.read(timerNotifierProvider.notifier).initialize(
          duration: _selectedDuration,
          type: _selectedType,
        );
  }

  void _completeSession() {
    final timerNotifier = ref.read(timerNotifierProvider.notifier);
    timerNotifier.stop();

    // 세션 메타 입력 바텀시트 표시
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => SessionMetaBottomSheet(
        onSave: (title, category, tags, memo) {
          _saveSession(title, category, tags, memo);
        },
      ),
    );
  }

  void _saveSession(
      String title, String category, List<String> tags, String? memo) {
    final timerNotifier = ref.read(timerNotifierProvider.notifier);
    final session = timerNotifier.createSession(
      title: title,
      category: category,
      tags: tags,
      memo: memo,
    );

    ref.read(sessionsProvider.notifier).addSession(session);

    // 성공 메시지 표시
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('세션이 저장되었습니다!'),
        backgroundColor: Colors.green,
      ),
    );
  }
}
