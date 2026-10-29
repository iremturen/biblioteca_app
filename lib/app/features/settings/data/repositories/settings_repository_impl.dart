import '../../../../../core/errors/result.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._dataSource, this._profileRepository);

  final SettingsDataSource _dataSource;
  final ProfileRepository _profileRepository;

  @override
  Future<void> signOut() => _dataSource.signOut();

  @override
  Future<void> deleteAccount() async {
    final deleted = await _profileRepository.deleteAccountData();
    if (deleted case Error(:final failure)) throw failure;
    await _dataSource.deleteAccount();
  }
}
