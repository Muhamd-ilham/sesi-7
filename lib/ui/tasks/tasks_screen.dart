import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';
import '../core/state_views.dart';
import 'tasks_view_model.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  late final TasksViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = TasksViewModel(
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
          'Daftar Tugas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            return const LoadingView(message: 'Memuat daftar tugas...');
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
                SectionHeader(
                  title: 'Belum Selesai (${_viewModel.pendingTasks.length})',
                ),
                const SizedBox(height: 8),
                if (_viewModel.pendingTasks.isEmpty)
                  const EmptyStateCard(
                    icon: Icons.task_alt,
                    message: 'Tidak ada tugas yang belum selesai.',
                  )
                else
                  ..._viewModel.pendingTasks.map(
                    (task) => _buildTaskCard(task),
                  ),
                const SizedBox(height: 20),
                SectionHeader(
                  title: 'Selesai (${_viewModel.completedTasks.length})',
                ),
                const SizedBox(height: 8),
                if (_viewModel.completedTasks.isEmpty)
                  const EmptyStateCard(
                    icon: Icons.hourglass_empty,
                    message: 'Belum ada tugas yang selesai.',
                  )
                else
                  ..._viewModel.completedTasks.map(
                    (task) => _buildTaskCard(task),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: CheckboxListTile(
        value: task.isDone,
        onChanged: (_) => _viewModel.toggleTask(task.id),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(
          task.title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: task.isDone ? TextDecoration.lineThrough : null,
            color: task.isDone ? Colors.grey.shade600 : null,
          ),
        ),
        subtitle: Text(
          '${task.courseName}\nTenggat: ${task.dueDate}',
          style: TextStyle(
            fontSize: 12,
            color: task.isDone ? Colors.grey.shade500 : Colors.grey.shade700,
          ),
        ),
        isThreeLine: true,
      ),
    );
  }
}
