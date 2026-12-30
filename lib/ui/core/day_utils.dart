class DayUtils {
  static const List<String> weekdays = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
  ];

  static String todayIndonesian([DateTime? date]) {
    final now = date ?? DateTime.now();
    switch (now.weekday) {
      case DateTime.monday:
        return 'Senin';
      case DateTime.tuesday:
        return 'Selasa';
      case DateTime.wednesday:
        return 'Rabu';
      case DateTime.thursday:
        return 'Kamis';
      case DateTime.friday:
        return 'Jumat';
      case DateTime.saturday:
        return 'Sabtu';
      case DateTime.sunday:
        return 'Minggu';
      default:
        return 'Senin';
    }
  }

  static String defaultScheduleDay([DateTime? date]) {
    final today = todayIndonesian(date);
    return weekdays.contains(today) ? today : 'Senin';
  }

  static String shortLabel(String day) {
    switch (day) {
      case 'Senin':
        return 'Sen';
      case 'Selasa':
        return 'Sel';
      case 'Rabu':
        return 'Rab';
      case 'Kamis':
        return 'Kam';
      case 'Jumat':
        return 'Jum';
      default:
        return day;
    }
  }
}
