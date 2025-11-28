import 'package:shared_preferences/shared_preferences.dart';

class StreakHistoryService {
  static const String streakHistoryKey = "streak_history";

  Future<List<DateTime>> getStreakHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? storedDates = prefs.getStringList(streakHistoryKey);

    if (storedDates == null) return [];

    return storedDates.map((e) => DateTime.parse(e)).toList();
  }

  Future<void> addToStreakHistory(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> stored = prefs.getStringList(streakHistoryKey) ?? [];
    stored.add(date.toIso8601String());

    await prefs.setStringList(streakHistoryKey, stored);
  }
}
