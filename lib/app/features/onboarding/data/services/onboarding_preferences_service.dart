import 'package:shared_preferences/shared_preferences.dart';

/// Onboarding tercihlerini yerel depolamada yönetir.
class OnboardingPreferencesService {
  const OnboardingPreferencesService(this._preferences);

  static const String _onboardingCompletedKey = 'onboardingCompleted';
  final SharedPreferences _preferences;

  bool get onboardingCompleted =>
      _preferences.getBool(_onboardingCompletedKey) ?? false;

  Future<void> setOnboardingCompleted(bool value) =>
      _preferences.setBool(_onboardingCompletedKey, value);
}
