/// Ayarlar verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class SettingsRepository {
  Future<void> signOut();

  Future<void> deleteAccount({required String password});
}
