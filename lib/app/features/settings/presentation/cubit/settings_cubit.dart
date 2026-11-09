import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/settings_repository.dart';
import 'package:biblioteca/app/features/profile/presentation/cubit/profile_state.dart';
import 'package:biblioteca/app/common/utils/format_date.dart';
import 'package:biblioteca/app/features/settings/presentation/settings_presentation_imports.dart';
import 'settings_state.dart';

export 'settings_state.dart';

/// Ayarlar ekranının işlemlerini ve state geçişlerini yönetir.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._settingsRepository) : super(const SettingsState());

  final SettingsRepository _settingsRepository;

  SettingsOptionalInfoView memberSinceView(DateTime? memberSince) =>
      memberSince == null
      ? SettingsOptionalInfoView.hidden
      : SettingsOptionalInfoView.visible;

  SettingsDialogResultView dialogResultView(bool? result) => result == true
      ? SettingsDialogResultView.confirmed
      : SettingsDialogResultView.dismissed;

  SettingsAccountInfoModel accountInfoFor(ProfileState profile) =>
      SettingsAccountInfoModel(
        emailVerificationView: profile.emailVerified
            ? SettingsEmailVerificationView.verified
            : SettingsEmailVerificationView.unverified,
        memberSinceView: memberSinceView(profile.memberSince),
        memberSinceLabel: profile.memberSince == null
            ? null
            : formatDate(profile.memberSince!),
      );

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
    if (password.isEmpty) {
      emit(
        const SettingsState(
          status: SettingsStatus.failure,
          errorMessage: AppStrings.settingsDeletePasswordRequired,
        ),
      );
      return;
    }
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
