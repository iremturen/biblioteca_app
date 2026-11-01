import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/settings_repository.dart';
import 'settings_state.dart';

export 'settings_state.dart';

/// Ayarlar ekranının işlemlerini ve state geçişlerini yönetir.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._settingsRepository) : super(const SettingsState());

  final SettingsRepository _settingsRepository;

  Future<void> signOut() async {
    if (state.isSigningOut) return;
    emit(const SettingsState(status: SettingsStatus.signingOut));

    try {
      await _settingsRepository.signOut();
      emit(const SettingsState(status: SettingsStatus.signedOut));
    } catch (error) {
      emit(
        SettingsState(
          status: SettingsStatus.failure,
          errorMessage: AuthErrorMapper.message(error),
        ),
      );
    }
  }

  Future<void> deleteAccount({required String password}) async {
    if (state.isSigningOut || state.isDeletingAccount) return;
    emit(const SettingsState(status: SettingsStatus.deletingAccount));

    try {
      await _settingsRepository.deleteAccount(password: password);
      emit(const SettingsState(status: SettingsStatus.signedOut));
    } catch (error) {
      emit(
        SettingsState(
          status: SettingsStatus.failure,
          errorMessage: AuthErrorMapper.message(error),
        ),
      );
    }
  }
}
