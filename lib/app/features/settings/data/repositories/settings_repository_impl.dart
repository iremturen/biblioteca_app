import '../../../../../core/errors/result.dart';
import 'package:biblioteca/app/features/profile/data/services/reading_goal_preferences_service.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../../library/domain/repositories/library_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_data_source.dart';

/// Ayarlar verilerini data source katmanından alıp domain sonucuna dönüştürür.
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(
    this._dataSource,
    this._profileRepository,
    this._preferences, {
    this.libraryRepository,
  });

  final SettingsDataSource _dataSource;
  final ProfileRepository _profileRepository;
  final ReadingGoalPreferencesService _preferences;
  final LibraryRepository? libraryRepository;

  @override
  Future<void> signOut() async {
    final userId = _dataSource.currentUserId;
    await _dataSource.signOut();
    if (userId != null) {
      await _profileRepository.clearCachedProfile(userId);
      await libraryRepository?.clearCachedBooks(userId);
    }
  }

  @override
  Future<void> deleteAccount({required String password}) async {
    await _dataSource.reauthenticateForAccountDeletion(password);
    final userId = _dataSource.currentUserId;
    final deleted = await _profileRepository.deleteAccountData();
    if (deleted case Error(:final failure)) throw failure;
    await _dataSource.deleteAccount();
    if (userId != null) {
      await _preferences.clearReadingGoalForUser(userId);
      await _profileRepository.clearCachedProfile(userId);
      await libraryRepository?.clearCachedBooks(userId);
    }
    await _preferences.resetAnnualReadingGoal();
  }
}
