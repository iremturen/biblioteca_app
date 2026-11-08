import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

/// Kimlik doğrulama akışları ve parola alanları için ortak durum.
enum AuthStatus {
  initial,
  loading,
  signInSuccess,
  signInEmailNotVerified,
  signInFailure,
  signUpSuccess,
  signUpFailure,
  signUpVerificationEmailFailure,
  signOutSuccess,
  signOutFailure,
  passwordResetSuccess,
  passwordResetFailure,
  verificationEmailSent,
  verified,
  notVerified,
  verificationFailure,
}

@freezed
abstract class AuthState with _$AuthState {
  const AuthState._();

  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    String? errorMessage,
    @Default(false) bool passwordVisible,
    @Default(false) bool confirmPasswordVisible,
  }) = _AuthState;

  bool get isLoading => status == AuthStatus.loading;
  bool get hasErrorMessage => errorMessage?.isNotEmpty == true;
}
