import 'package:flutter/foundation.dart';

import '../../domain/models/task.dart';
import '../services/campus_service.dart';

class TaskRepository extends ChangeNotifier {
  final CampusService _service;
  List<Task> _tasks = [];
  bool _isLoaded = false;
  Future<void>? _ongoingLoad;

  TaskRepository(this._service);

  List<Task> get tasks => List.unmodifiable(_tasks);

  List<Task> get pendingTasks =>
      _tasks.where((task) => !task.isDone).toList();

  List<Task> get completedTasks =>
      _tasks.where((task) => task.isDone).toList();

  int get pendingCount => _tasks.where((task) => !task.isDone).length;

  bool get isLoaded => _isLoaded;

  Future<void> loadTasks({bool forceRefresh = false}) async {
    if (_isLoaded && !forceRefresh) return;
    if (_ongoingLoad != null && !forceRefresh) {
      return _ongoingLoad!;
    }

    final loadFuture = _fetchAndStore();
    _ongoingLoad = loadFuture;

    try {
      await loadFuture;
    } finally {
      if (_ongoingLoad == loadFuture) {
        _ongoingLoad = null;
      }
    }
  }

  Future<void> _fetchAndStore() async {
    final rawList = await _service.fetchTasks();
    _tasks = rawList.map(Task.fromJson).toList();
    _isLoaded = true;
    notifyListeners();
  }

  void toggleTask(String taskId) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) return;

    final updated = List<Task>.from(_tasks);
    final current = updated[index];
    updated[index] = current.copyWith(isDone: !current.isDone);
    _tasks = updated;
    notifyListeners();
  }
}
