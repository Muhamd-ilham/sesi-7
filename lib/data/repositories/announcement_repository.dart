import '../../domain/models/announcement.dart';
import '../services/campus_service.dart';

class AnnouncementRepository {
  final CampusService _service;
  List<Announcement>? _cache;

  AnnouncementRepository(this._service);

  Future<List<Announcement>> getAnnouncements({
    bool forceRefresh = false,
  }) async {
    if (_cache != null && !forceRefresh) {
      return List.unmodifiable(_cache!);
    }

    final rawList = await _service.fetchAnnouncements();
    _cache = rawList.map(Announcement.fromJson).toList();
    return List.unmodifiable(_cache!);
  }
}
