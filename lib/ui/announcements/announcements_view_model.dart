import 'package:flutter/foundation.dart';

import '../../data/repositories/announcement_repository.dart';
import '../../domain/models/announcement.dart';

class AnnouncementsViewModel extends ChangeNotifier {
  final AnnouncementRepository _announcementRepository;

  bool _isLoading = false;
  String? _error;
  bool _disposed = false;
  List<Announcement> _announcements = [];

  AnnouncementsViewModel({
    required AnnouncementRepository announcementRepository,
  }) : _announcementRepository = announcementRepository;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Announcement> get announcements => List.unmodifiable(_announcements);

  Future<void> load({bool forceRefresh = false}) async {
    if (_disposed) return;

    _isLoading = true;
    _error = null;
    _safeNotify();

    try {
      _announcements = await _announcementRepository.getAnnouncements(
        forceRefresh: forceRefresh,
      );
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      _safeNotify();
    }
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
