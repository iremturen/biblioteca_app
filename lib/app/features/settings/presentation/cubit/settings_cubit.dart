import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/models/app_snack_bar_notice.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/settings_repository.dart';
import 'package:biblioteca/app/features/profile/presentation/cubit/profile_state.dart';
import 'package:biblioteca/app/common/utils/format_date.dart';
import '../models/settings_account_info_model.dart';
import 'settings_state.dart';

export 'settings_state.dart';

/// Ayarlar ekranının işlemlerini ve state geçişlerini yönetir.
class SettingsCubit extends Cubit<SettingsState> implements AppSnackBarHost {
  final StreamController<AppSnackBarNotice?> _snackBarController =
      StreamController<AppSnackBarNotice?>.broadcast();
  Timer? _snackBarTimer;
  AppSnackBarNotice? _currentSnackBar;

  @override
  Stream<AppSnackBarNotice?> get snackBarStream => _snackBarController.stream;

  @override
  AppSnackBarNotice? get currentSnackBar => _currentSnackBar;

  @override
  void showSnackBar(
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    _snackBarTimer?.cancel();
    final (color, icon) = _snackBarAppearance(type);
    final notice = AppSnackBarNotice(
      message: message,
      type: type,
      color: color,
      icon: icon,
    );
    _currentSnackBar = notice;
    _snackBarController.add(notice);
    _snackBarTimer = Timer(const Duration(seconds: 2), dismissSnackBar);
  }

  (Color, IconData) _snackBarAppearance(AppSnackBarType type) => switch (type) {
    AppSnackBarType.info => (AppColors.charcoal, Icons.info_outline),
    AppSnackBarType.success => (AppColors.primary, Icons.check_circle_outline),
    AppSnackBarType.error => (AppColors.terracotta, Icons.error_outline),
  };

  @override
  void dismissSnackBar() {
    _snackBarTimer?.cancel();
    _snackBarTimer = null;
    _currentSnackBar = null;
    if (!_snackBarController.isClosed) _snackBarController.add(null);
  }

  @override
  Future<void> close() async {
    dismissSnackBar();
    await _snackBarController.close();
    await super.close();
  }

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
