import 'package:shared_preferences/shared_preferences.dart';

import '../constants/reading_goal_constants.dart';

class PreferencesService {
  static const String _onboardingCompletedKey = 'onboardingCompleted';
  static const String _annualReadingGoalKey = 'annualReadingGoal';

  final SharedPreferences _preferences;

  PreferencesService(this._preferences);

  bool get onboardingCompleted {
    return _preferences.getBool(_onboardingCompletedKey) ?? false;
  }

  int get annualReadingGoal =>
      _preferences.getInt(_annualReadingGoalKey) ??
      ReadingGoalConstants.defaultAnnualBookGoal;

  Future<void> setAnnualReadingGoal(int goal) async {
    await _preferences.setInt(_annualReadingGoalKey, goal);
  }

  Future<void> resetAnnualReadingGoal() async {
    await _preferences.remove(_annualReadingGoalKey);
  }

  Future<void> setOnboardingCompleted(bool value) async {
    await _preferences.setBool(_onboardingCompletedKey, value);
  }
}
