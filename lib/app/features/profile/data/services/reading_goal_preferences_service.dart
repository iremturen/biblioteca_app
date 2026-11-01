import 'package:shared_preferences/shared_preferences.dart';
import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';

/// Profil tercihlerini yerel depolamada yönetir.
class ReadingGoalPreferencesService {
  const ReadingGoalPreferencesService(this._preferences);

  static const String _annualReadingGoalKey = 'annualReadingGoal';
  final SharedPreferences _preferences;

  int get annualReadingGoal =>
      _preferences.getInt(_annualReadingGoalKey) ??
      ReadingGoalConstants.defaultAnnualBookGoal;

  Future<void> setAnnualReadingGoal(int goal) =>
      _preferences.setInt(_annualReadingGoalKey, goal);

  int? readingGoalForUser(String userId) =>
      _preferences.getInt(_readingGoalKey(userId));

  Future<void> setReadingGoalForUser(String userId, int goal) =>
      _preferences.setInt(_readingGoalKey(userId), goal);

  Future<void> clearReadingGoalForUser(String userId) =>
      _preferences.remove(_readingGoalKey(userId));

  Future<void> resetAnnualReadingGoal() =>
      _preferences.remove(_annualReadingGoalKey);

  String _readingGoalKey(String userId) => '${_annualReadingGoalKey}_$userId';
}
