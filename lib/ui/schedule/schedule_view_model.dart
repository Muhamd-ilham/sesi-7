import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';
import '../core/day_utils.dart';

class ScheduleViewModel extends ChangeNotifier {
  final ScheduleRepository _scheduleRepository;

  bool _isLoading = false;
  String? _error;
  bool _disposed = false;

  String _selectedDay = DayUtils.defaultScheduleDay();
  List<Course> _allCourses = [];

  ScheduleViewModel({
    required ScheduleRepository scheduleRepository,
  }) : _scheduleRepository = scheduleRepository;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedDay => _selectedDay;

  List<Course> get courses => _allCourses
      .where(
        (course) => course.day.toLowerCase() == _selectedDay.toLowerCase(),
      )
      .toList();

  Future<void> load({bool forceRefresh = false}) async {
    if (_disposed) return;

    _isLoading = true;
    _error = null;
    _safeNotify();

    try {
      _allCourses = await _scheduleRepository.getCourses(
        forceRefresh: forceRefresh,
      );
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      _safeNotify();
    }
  }

  void selectDay(String day) {
    if (_selectedDay == day) return;
    _selectedDay = day;
    _safeNotify();
  }

  void _safeNotify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
