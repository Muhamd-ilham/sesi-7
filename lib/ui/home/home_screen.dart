import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../core/state_views.dart';
import 'home_view_model.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onOpenSchedule;
  final VoidCallback? onOpenTasks;

  const HomeScreen({
    super.key,
    this.onOpenSchedule,
    this.onOpenTasks,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel(
      scheduleRepository: context.read<ScheduleRepository>(),
      taskRepository: context.read<TaskRepository>(),
    );
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NusaKampus',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            return const LoadingView(message: 'Memuat ringkasan kampus...');
          }

          if (_viewModel.error != null) {
            return ErrorView(
              message: _viewModel.error!,
              onRetry: () => _viewModel.load(forceRefresh: true),
            );
          }

          return RefreshIndicator(
            onRefresh: () => _viewModel.load(forceRefresh: true),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  elevation: 0,
                  color: colorScheme.primaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, Selamat Datang!',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.onPrimaryContainer,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Hari ini: ${_viewModel.todayName}',
                          style: TextStyle(
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: _SummaryPill(
                                label: 'Kuliah Hari Ini',
                                value: '${_viewModel.todayCourses.length}',
                                icon: Icons.class_outlined,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _SummaryPill(
                                label: 'Tugas Aktif',
                                value: '${_viewModel.pendingTasks.length}',
                                icon: Icons.pending_actions_outlined,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SectionHeader(
                  title: 'Kuliah Hari Ini (${_viewModel.todayName})',
                  actionLabel: 'Semua Jadwal',
                  onAction: widget.onOpenSchedule,
                ),
                const SizedBox(height: 6),
                if (_viewModel.todayCourses.isEmpty)
                  EmptyStateCard(
                    icon: Icons.event_available_outlined,
                    message:
                        'Tidak ada perkuliahan hari ${_viewModel.todayName}.',
                  )
                else
                  ..._viewModel.todayCourses.map(
                    (course) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: colorScheme.secondaryContainer,
                          foregroundColor: colorScheme.onSecondaryContainer,
                          child: const Icon(Icons.book_outlined, size: 20),
                        ),
                        title: Text(
                          course.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${course.startTime} - ${course.endTime} • ${course.room}',
                        ),
                        trailing: Text(
                          '${course.credits} SKS',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                SectionHeader(
                  title:
                      'Tugas Belum Selesai (${_viewModel.pendingTasks.length}/${_viewModel.totalTasks})',
                  actionLabel: 'Kelola Tugas',
                  onAction: widget.onOpenTasks,
                ),
                const SizedBox(height: 6),
                if (_viewModel.pendingTasks.isEmpty)
                  const EmptyStateCard(
                    icon: Icons.check_circle_outline,
                    message: 'Semua tugas sudah selesai. Kerja bagus!',
                  )
                else
                  ..._viewModel.pendingTasks.map(
                    (task) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: ListTile(
                        onTap: widget.onOpenTasks,
                        leading: Icon(
                          Icons.radio_button_unchecked,
                          color: colorScheme.primary,
                        ),
                        title: Text(
                          task.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${task.courseName} • Tenggat: ${task.dueDate}',
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                if (_viewModel.completedCount > 0) ...[
                  const SizedBox(height: 4),
                  Text(
                    '${_viewModel.completedCount} tugas lainnya sudah ditandai selesai.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _SummaryPill({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(fontSize: 11),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
