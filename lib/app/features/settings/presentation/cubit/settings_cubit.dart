import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/settings_repository.dart';

enum SettingsStatus { initial, signingOut, signedOut, deletingAccount, failure }

class SettingsState {
  const SettingsState({
    this.status = SettingsStatus.initial,
    this.errorMessage,
  });

  final SettingsStatus status;
  final String? errorMessage;

  bool get isSigningOut => status == SettingsStatus.signingOut;
  bool get isDeletingAccount => status == SettingsStatus.deletingAccount;
}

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
