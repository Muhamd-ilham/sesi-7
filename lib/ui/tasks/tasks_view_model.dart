import 'package:flutter/foundation.dart';

import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';

class TasksViewModel extends ChangeNotifier {
  final TaskRepository _taskRepository;

  bool _isLoading = false;
  String? _error;
  bool _disposed = false;

  List<Task> _pendingTasks = [];
  List<Task> _completedTasks = [];

  TasksViewModel({
    required TaskRepository taskRepository,
  }) : _taskRepository = taskRepository {
    _taskRepository.addListener(_onTasksChanged);
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Task> get pendingTasks => _pendingTasks;
  List<Task> get completedTasks => _completedTasks;

  Future<void> load({bool forceRefresh = false}) async {
    if (_disposed) return;

    _isLoading = true;
    _error = null;
    _safeNotify();

    try {
      await _taskRepository.loadTasks(forceRefresh: forceRefresh);
      _syncTasks();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      _safeNotify();
    }
  }

  void toggleTask(String taskId) {
    _taskRepository.toggleTask(taskId);
  }

  void _onTasksChanged() {
    _syncTasks();
    _safeNotify();
  }

  void _syncTasks() {
    _pendingTasks = _taskRepository.pendingTasks;
    _completedTasks = _taskRepository.completedTasks;
  }

  void _safeNotify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _taskRepository.removeListener(_onTasksChanged);
    super.dispose();
  }
}
