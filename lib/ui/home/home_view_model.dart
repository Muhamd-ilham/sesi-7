import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';
import '../core/day_utils.dart';

class HomeViewModel extends ChangeNotifier {
  final ScheduleRepository _scheduleRepository;
  final TaskRepository _taskRepository;

  bool _isLoading = false;
  String? _error;
  bool _disposed = false;

  late final String _todayName;
  List<Course> _todayCourses = [];
  List<Task> _pendingTasks = [];
  int _completedCount = 0;
  int _totalTasks = 0;

  HomeViewModel({
    required ScheduleRepository scheduleRepository,
    required TaskRepository taskRepository,
  })  : _scheduleRepository = scheduleRepository,
        _taskRepository = taskRepository {
    _todayName = DayUtils.todayIndonesian();
    _taskRepository.addListener(_onTasksChanged);
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get todayName => _todayName;
  List<Course> get todayCourses => _todayCourses;
  List<Task> get pendingTasks => _pendingTasks;
  int get completedCount => _completedCount;
  int get totalTasks => _totalTasks;

  Future<void> load({bool forceRefresh = false}) async {
    if (_disposed) return;

    _isLoading = true;
    _error = null;
    _safeNotify();

    try {
      final coursesFuture = _scheduleRepository.getCoursesByDay(
        _todayName,
        forceRefresh: forceRefresh,
      );
      final tasksFuture = _taskRepository.loadTasks(forceRefresh: forceRefresh);

      await Future.wait([coursesFuture, tasksFuture]);
      _todayCourses = await coursesFuture;
      _syncTasks();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      _safeNotify();
    }
  }

  void _onTasksChanged() {
    _syncTasks();
    _safeNotify();
  }

  void _syncTasks() {
    _pendingTasks = _taskRepository.pendingTasks;
    _completedCount = _taskRepository.completedTasks.length;
    _totalTasks = _taskRepository.tasks.length;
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
