import '../../domain/models/course.dart';
import '../services/campus_service.dart';

class ScheduleRepository {
  final CampusService _service;
  List<Course>? _cache;

  ScheduleRepository(this._service);

  Future<List<Course>> getCourses({bool forceRefresh = false}) async {
    if (_cache != null && !forceRefresh) {
      return List.unmodifiable(_cache!);
    }

    final rawList = await _service.fetchCourses();
    _cache = rawList.map(Course.fromJson).toList();
    return List.unmodifiable(_cache!);
  }

  Future<List<Course>> getCoursesByDay(
    String day, {
    bool forceRefresh = false,
  }) async {
    final allCourses = await getCourses(forceRefresh: forceRefresh);
    return allCourses
        .where((course) => course.day.toLowerCase() == day.toLowerCase())
        .toList();
  }
}
