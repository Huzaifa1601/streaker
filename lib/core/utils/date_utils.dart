// lib/core/utils/date_utils.dart
class DateUtilsApp {
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static DateTime startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);
}
