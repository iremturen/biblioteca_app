abstract class SettingsRepository {
  Future<void> signOut();

  Future<void> deleteAccount({required String password});
}
