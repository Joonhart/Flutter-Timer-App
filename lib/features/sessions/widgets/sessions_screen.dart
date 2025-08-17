import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/models/enums.dart';
import '../models/session.dart';
import '../models/providers/sessions_provider.dart';
import 'session_detail_dialog.dart';

class SessionsScreen extends ConsumerStatefulWidget {
  const SessionsScreen({super.key});

  @override
  ConsumerState<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends ConsumerState<SessionsScreen> {
  SessionType? _filterType;
  String? _filterCategory;

  @override
  Widget build(BuildContext context) {
    final sessionsAsync = ref.watch(sessionsProvider);
    final todayTotalAsync = ref.watch(todayTotalDurationProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('세션 기록'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            onSelected: _handleFilterSelection,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'all',
                child: Text('전체 보기'),
              ),
              const PopupMenuDivider(),
              ...SessionType.values.map((type) => PopupMenuItem(
                    value: 'type_${type.name}',
                    child: Text('${type.displayName}만 보기'),
                  )),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'today',
                child: Text('오늘 세션만 보기'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // 오늘 통계 카드
          _buildTodayStatsCard(todayTotalAsync),

          // 필터 표시
          if (_filterType != null || _filterCategory != null)
            _buildFilterChips(),

          // 세션 목록
          Expanded(
            child: sessionsAsync.when(
              data: (sessions) => _buildSessionsList(sessions),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text('오류가 발생했습니다: $error'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => ref.refresh(sessionsProvider),
                      child: const Text('다시 시도'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayStatsCard(AsyncValue<int> todayTotalAsync) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.today, size: 32, color: Colors.blue),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '오늘 총 작업 시간',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    todayTotalAsync.when(
                      data: (total) => Text(
                        TimeUtils.formatDurationKorean(total),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      loading: () => const Text('계산 중...'),
                      error: (_, __) => const Text('오류'),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => ref.refresh(todayTotalDurationProvider),
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (_filterType != null)
            Chip(
              label: Text(_filterType!.displayName),
              onDeleted: () => setState(() => _filterType = null),
              deleteIcon: const Icon(Icons.close, size: 18),
            ),
          if (_filterCategory != null) ...[
            const SizedBox(width: 8),
            Chip(
              label: Text(_filterCategory!),
              onDeleted: () => setState(() => _filterCategory = null),
              deleteIcon: const Icon(Icons.close, size: 18),
            ),
          ],
          const Spacer(),
          TextButton(
            onPressed: () => setState(() {
              _filterType = null;
              _filterCategory = null;
            }),
            child: const Text('전체 보기'),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionsList(List<Session> allSessions) {
    // 필터링 적용
    final filteredSessions = allSessions.where((session) {
      if (_filterType != null && session.type != _filterType) return false;
      if (_filterCategory != null && session.category != _filterCategory)
        return false;
      return true;
    }).toList();

    // 최신순 정렬
    filteredSessions.sort((a, b) =>
        (b.startedAt ?? b.createdAt).compareTo(a.startedAt ?? a.createdAt));

    if (filteredSessions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inbox, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              _filterType != null || _filterCategory != null
                  ? '필터에 맞는 세션이 없습니다'
                  : '아직 저장된 세션이 없습니다',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('타이머 시작하기'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.refresh(sessionsProvider);
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredSessions.length,
        itemBuilder: (context, index) {
          final session = filteredSessions[index];
          return _buildSessionCard(session);
        },
      ),
    );
  }

  Widget _buildSessionCard(Session session) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Slidable(
        key: ValueKey(session.id),
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          children: [
            SlidableAction(
              onPressed: (_) => _showSessionDetail(session),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              icon: Icons.info,
              label: '상세',
            ),
            SlidableAction(
              onPressed: (_) => _deleteSession(session),
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: '삭제',
            ),
          ],
        ),
        child: Card(
          child: InkWell(
            onTap: () => _showSessionDetail(session),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 제목과 상태
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          session.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _buildStatusChip(session.status),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // 카테고리와 타입
                  Row(
                    children: [
                      Icon(_getCategoryIcon(session.category), size: 16),
                      const SizedBox(width: 4),
                      Text(session.category),
                      const SizedBox(width: 16),
                      Icon(_getTypeIcon(session.type), size: 16),
                      const SizedBox(width: 4),
                      Text(session.type.displayName),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // 시간 정보
                  Row(
                    children: [
                      const Icon(Icons.schedule, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        '${TimeUtils.formatDurationKorean(session.actualDurationSeconds)} / ${TimeUtils.formatDurationKorean(session.durationSeconds)}',
                      ),
                      const Spacer(),
                      if (session.startedAt != null)
                        Text(
                          TimeUtils.formatDate(session.startedAt!),
                          style: TextStyle(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.6),
                          ),
                        ),
                    ],
                  ),

                  // 태그
                  if (session.tags.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: session.tags
                          .map((tag) => Chip(
                                label: Text(tag),
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .secondaryContainer,
                                labelStyle: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSecondaryContainer,
                                ),
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(SessionStatus status) {
    Color color;
    switch (status) {
      case SessionStatus.completed:
        color = Colors.green;
        break;
      case SessionStatus.cancelled:
        color = Colors.red;
        break;
      case SessionStatus.paused:
        color = Colors.orange;
        break;
      default:
        color = Colors.grey;
    }

    return Chip(
      label: Text(
        status.displayName,
        style: const TextStyle(fontSize: 12, color: Colors.white),
      ),
      backgroundColor: color,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case '업무':
        return Icons.work;
      case '공부':
        return Icons.school;
      case '운동':
        return Icons.fitness_center;
      case '독서':
        return Icons.book;
      case '개인프로젝트':
        return Icons.code;
      case '휴식':
        return Icons.spa;
      case '기타':
      default:
        return Icons.category;
    }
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

  void _handleFilterSelection(String value) {
    setState(() {
      if (value == 'all') {
        _filterType = null;
        _filterCategory = null;
      } else if (value.startsWith('type_')) {
        final typeName = value.substring(5);
        _filterType =
            SessionType.values.firstWhere((type) => type.name == typeName);
      } else if (value == 'today') {
        // 오늘 필터는 별도 구현 필요
      }
    });
  }

  void _showSessionDetail(Session session) {
    showDialog(
      context: context,
      builder: (context) => SessionDetailDialog(session: session),
    );
  }

  void _deleteSession(Session session) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('세션 삭제'),
        content: Text('${session.title} 세션을 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () {
              ref.read(sessionsProvider.notifier).deleteSession(session.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('세션이 삭제되었습니다'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('삭제'),
          ),
        ],
      ),
    );
  }
}