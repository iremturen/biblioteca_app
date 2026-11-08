import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

enum SettingsStatus { initial, signingOut, signedOut, deletingAccount, failure }

enum SettingsOptionalInfoView { hidden, visible }

enum SettingsEmailVerificationView { verified, unverified }

enum SettingsDialogResultView { dismissed, confirmed }

/// Ayarlar ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class SettingsState with _$SettingsState {
  const SettingsState._();

  const factory SettingsState({
    @Default(SettingsStatus.initial) SettingsStatus status,
    String? errorMessage,
  }) = _SettingsState;

  bool get isSigningOut => status == SettingsStatus.signingOut;
  bool get isDeletingAccount => status == SettingsStatus.deletingAccount;
  bool get isSignedOut => status == SettingsStatus.signedOut;
  bool get isFailure => status == SettingsStatus.failure;
}
