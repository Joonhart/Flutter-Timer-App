import 'package:flutter/material.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/models/enums.dart';
import '../models/session.dart';

class SessionDetailDialog extends StatelessWidget {
  final Session session;

  const SessionDetailDialog({
    super.key,
    required this.session,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 헤더
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  Icon(
                    _getTypeIcon(session.type),
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          session.title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                        Text(
                          session.type.displayName,
                          style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            
            // 내용
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 상태
                    _buildInfoCard(
                      '상태',
                      Icons.info,
                      _buildStatusChip(session.status),
                    ),
                    const SizedBox(height: 16),
                    
                    // 시간 정보
                    _buildInfoCard(
                      '시간 정보',
                      Icons.schedule,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow('설정 시간', TimeUtils.formatDurationKorean(session.durationSeconds)),
                          _buildInfoRow('실제 시간', TimeUtils.formatDurationKorean(session.actualDurationSeconds)),
                          if (session.durationSeconds > 0)
                            _buildInfoRow('달성률', '${((session.actualDurationSeconds / session.durationSeconds) * 100).toInt()}%'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // 카테고리
                    _buildInfoCard(
                      '카테고리',
                      _getCategoryIcon(session.category),
                      Text(
                        session.category,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    
                    // 태그
                    if (session.tags.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _buildInfoCard(
                        '태그',
                        Icons.label,
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: session.tags.map((tag) => Chip(
                            label: Text(tag),
                            backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                            labelStyle: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).colorScheme.onSecondaryContainer,
                            ),
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          )).toList(),
                        ),
                      ),
                    ],
                    
                    // 날짜 정보
                    const SizedBox(height: 16),
                    _buildInfoCard(
                      '날짜 정보',
                      Icons.calendar_today,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow('생성일', TimeUtils.formatDate(session.createdAt)),
                          if (session.startedAt != null)
                            _buildInfoRow('시작일', '${TimeUtils.formatDate(session.startedAt!)} ${TimeUtils.formatTime(session.startedAt!)}'),
                          if (session.completedAt != null)
                            _buildInfoRow('완료일', '${TimeUtils.formatDate(session.completedAt!)} ${TimeUtils.formatTime(session.completedAt!)}'),
                        ],
                      ),
                    ),
                    
                    // 메모
                    if (session.memo != null && session.memo!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _buildInfoCard(
                        '메모',
                        Icons.note,
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            session.memo!,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            
            // 하단 버튼
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('닫기'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO: 세션 편집 기능
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('편집 기능은 추후 추가 예정입니다')),
                        );
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('편집'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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

  Widget _buildInfoCard(String title, IconData icon, Widget content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          content,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(SessionStatus status) {
    Color color;
    String text;
    switch (status) {
      case SessionStatus.completed:
        color = Colors.green;
        text = '완료';
        break;
      case SessionStatus.cancelled:
        color = Colors.red;
        text = '취소';
        break;
      case SessionStatus.paused:
        color = Colors.orange;
        text = '일시정지';
        break;
      case SessionStatus.running:
        color = Colors.blue;
        text = '진행중';
        break;
      default:
        color = Colors.grey;
        text = '대기';
    }

    return Chip(
      label: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
      backgroundColor: color,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}