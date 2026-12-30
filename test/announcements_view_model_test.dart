import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/domain/models/announcement.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

class FakeAnnouncementRepository extends AnnouncementRepository {
  final bool shouldFail;
  final List<Announcement> stubData;

  FakeAnnouncementRepository({
    this.shouldFail = false,
    this.stubData = const [],
  }) : super(CampusService());

  @override
  Future<List<Announcement>> getAnnouncements({
    bool forceRefresh = false,
  }) async {
    if (shouldFail) {
      throw Exception('Gagal memuat pengumuman');
    }
    return stubData;
  }
}

void main() {
  group('AnnouncementsViewModel', () {
    test('load() berhasil mengisi daftar pengumuman dan mematikan loading',
        () async {
      final sample = [
        const Announcement(
          id: 'a1',
          title: 'Pengumuman Ujian',
          content: 'UAS dilaksanakan minggu depan.',
          category: 'Ujian',
          date: '30 Des 2026',
          sender: 'Panitia UAS',
        ),
      ];

      final viewModel = AnnouncementsViewModel(
        announcementRepository: FakeAnnouncementRepository(stubData: sample),
      );

      final loadingStates = <bool>[];
      viewModel.addListener(() {
        loadingStates.add(viewModel.isLoading);
      });

      await viewModel.load();

      expect(viewModel.isLoading, false);
      expect(viewModel.error, isNull);
      expect(viewModel.announcements.length, 1);
      expect(viewModel.announcements.first.title, 'Pengumuman Ujian');
      expect(loadingStates, [true, false]);
    });

    test('load() menyimpan pesan error saat repository gagal', () async {
      final viewModel = AnnouncementsViewModel(
        announcementRepository: FakeAnnouncementRepository(shouldFail: true),
      );

      await viewModel.load();

      expect(viewModel.isLoading, false);
      expect(viewModel.announcements, isEmpty);
      expect(viewModel.error, 'Gagal memuat pengumuman');
    });
  });
}
