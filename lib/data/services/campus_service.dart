typedef JsonMap = Map<String, dynamic>;

class CampusService {
  Future<List<JsonMap>> fetchCourses() async {
    await Future.delayed(const Duration(milliseconds: 600));

    return [
      {
        'id': 'c1',
        'name': 'Pemrograman Perangkat Mobile',
        'lecturer': 'Dr. Andi Pratama, M.Kom.',
        'day': 'Senin',
        'startTime': '08:00',
        'endTime': '10:30',
        'room': 'Lab Komputer 2',
        'credits': 3,
      },
      {
        'id': 'c2',
        'name': 'Rekayasa Perangkat Lunak',
        'lecturer': 'Siti Rahmawati, M.T.',
        'day': 'Senin',
        'startTime': '13:00',
        'endTime': '15:30',
        'room': 'R. B302',
        'credits': 3,
      },
      {
        'id': 'c3',
        'name': 'Pengolahan Citra Digital',
        'lecturer': 'Budi Santoso, M.Kom.',
        'day': 'Selasa',
        'startTime': '09:00',
        'endTime': '11:30',
        'room': 'Lab Multimedia',
        'credits': 3,
      },
      {
        'id': 'c4',
        'name': 'Sistem Terdistribusi',
        'lecturer': 'Dedi Kurniawan, M.Cs.',
        'day': 'Selasa',
        'startTime': '14:00',
        'endTime': '15:40',
        'room': 'R. A204',
        'credits': 2,
      },
      {
        'id': 'c5',
        'name': 'Metodologi Penelitian',
        'lecturer': 'Dr. Rina Kusuma, M.Pd.',
        'day': 'Rabu',
        'startTime': '08:00',
        'endTime': '09:40',
        'room': 'R. C105',
        'credits': 2,
      },
      {
        'id': 'c6',
        'name': 'Keamanan Informasi',
        'lecturer': 'Fajar Hidayat, M.Kom.',
        'day': 'Rabu',
        'startTime': '10:30',
        'endTime': '13:00',
        'room': 'Lab Jaringan',
        'credits': 3,
      },
      {
        'id': 'c7',
        'name': 'Kecerdasan Buatan',
        'lecturer': 'Dr. Hendra Wijaya, M.T.',
        'day': 'Kamis',
        'startTime': '08:30',
        'endTime': '11:00',
        'room': 'Lab AI',
        'credits': 3,
      },
      {
        'id': 'c8',
        'name': 'Manajemen Proyek TI',
        'lecturer': 'Lestari Putri, M.M.',
        'day': 'Kamis',
        'startTime': '13:30',
        'endTime': '15:10',
        'room': 'R. B201',
        'credits': 2,
      },
      {
        'id': 'c9',
        'name': 'Sistem Informasi Geografis',
        'lecturer': 'Yusuf Maulana, M.Kom.',
        'day': 'Jumat',
        'startTime': '08:00',
        'endTime': '10:30',
        'room': 'Lab Komputer 1',
        'credits': 3,
      },
      {
        'id': 'c10',
        'name': 'Jaminan Kualitas Perangkat Lunak',
        'lecturer': 'Nadia Safitri, M.T.',
        'day': 'Jumat',
        'startTime': '13:30',
        'endTime': '15:10',
        'room': 'R. B304',
        'credits': 2,
      },
    ];
  }

  Future<List<JsonMap>> fetchTasks() async {
    await Future.delayed(const Duration(milliseconds: 550));

    return [
      {
        'id': 't1',
        'title': 'Push repository NusaKampus ke GitHub',
        'courseName': 'Pemrograman Perangkat Mobile',
        'dueDate': 'Besok, 23:59',
        'isDone': false,
      },
      {
        'id': 't2',
        'title': 'Resume materi operasi morfologi citra',
        'courseName': 'Pengolahan Citra Digital',
        'dueDate': '2 Jan 2027',
        'isDone': false,
      },
      {
        'id': 't3',
        'title': 'Revisi Bab 1 proposal penelitian',
        'courseName': 'Metodologi Penelitian',
        'dueDate': '4 Jan 2027',
        'isDone': false,
      },
      {
        'id': 't4',
        'title': 'Presentasi studi kasus OWASP Top 10',
        'courseName': 'Keamanan Informasi',
        'dueDate': '6 Jan 2027',
        'isDone': false,
      },
      {
        'id': 't5',
        'title': 'Kumpulkan diagram UML sprint 2',
        'courseName': 'Rekayasa Perangkat Lunak',
        'dueDate': '28 Des 2026',
        'isDone': true,
      },
      {
        'id': 't6',
        'title': 'Upload screenshot tugas API NusaInfo',
        'courseName': 'Pemrograman Perangkat Mobile',
        'dueDate': '29 Des 2026',
        'isDone': true,
      },
    ];
  }

  Future<List<JsonMap>> fetchAnnouncements() async {
    await Future.delayed(const Duration(milliseconds: 650));

    return [
      {
        'id': 'a1',
        'title': 'Jadwal Pengumpulan KRS Semester Genap',
        'content':
            'Pengisian dan validasi Kartu Rencana Studi (KRS) dibuka mulai 18 Januari hingga 25 Januari 2027 melalui portal SIAKAD. Pastikan seluruh tagihan administrasi telah diselesaikan sebelum jadwal pengisian berakhir.',
        'category': 'Akademik',
        'date': '30 Des 2026',
        'sender': 'Bagian Akademik',
      },
      {
        'id': 'a2',
        'title': 'Pemeliharaan Server SIAKAD & LMS',
        'content':
            'Akan dilakukan pemeliharaan rutin pada server akademik pada Sabtu, 2 Januari 2027 pukul 22:00 hingga 02:00 WIB. Selama periode tersebut akses SIAKAD dan portal kuliah sementara tidak tersedia.',
        'category': 'Sistem',
        'date': '29 Des 2026',
        'sender': 'UPT Teknologi Informasi',
      },
      {
        'id': 'a3',
        'title': 'Pendaftaran Beasiswa Prestasi Tahap 1',
        'content':
            'Mahasiswa aktif minimal semester 3 dengan IPK minimal 3,50 dipersilakan mengajukan berkas pendaftaran Beasiswa Prestasi melalui laman kemahasiswaan paling lambat 15 Januari 2027.',
        'category': 'Beasiswa',
        'date': '27 Des 2026',
        'sender': 'Kemahasiswaan',
      },
      {
        'id': 'a4',
        'title': 'Jadwal Ujian Akhir Semester (UAS)',
        'content':
            'Ujian Akhir Semester Ganjil dilaksanakan pada 11–16 Januari 2027. Kartu ujian wajib diunduh mulai H-3 sebelum ujian dimulai dan dibawa bersama KTM saat memasuki ruang ujian.',
        'category': 'Ujian',
        'date': '24 Des 2026',
        'sender': 'Panitia UAS',
      },
      {
        'id': 'a5',
        'title': 'Workshop Flutter & Clean Architecture',
        'content':
            'Himpunan Mahasiswa Teknik Informatika mengundang seluruh mahasiswa untuk mengikuti workshop implementasi MVVM pada Flutter pada 9 Januari 2027 di Aula Gedung B. Kuota terbatas 80 peserta.',
        'category': 'Kegiatan',
        'date': '22 Des 2026',
        'sender': 'HMTI',
      },
    ];
  }
}
