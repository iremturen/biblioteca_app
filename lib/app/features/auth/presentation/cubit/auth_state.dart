/// Kimlik doğrulama akışları ve parola alanları için ortak durum.
enum AuthStatus {
  initial,
  loading,
  signInSuccess,
  signInEmailNotVerified,
  signInFailure,
  signUpSuccess,
  signUpFailure,
  passwordResetSuccess,
  passwordResetFailure,
  verificationEmailSent,
  verified,
  notVerified,
  verificationFailure,
}

class AuthState {
  final AuthStatus status;
  final String? errorMessage;
  final bool passwordVisible;
  final bool confirmPasswordVisible;

  const AuthState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.passwordVisible = false,
    this.confirmPasswordVisible = false,
  });

  bool get isLoading => status == AuthStatus.loading;

  AuthState copyWith({
    AuthStatus? status,
    String? errorMessage,
    bool clearErrorMessage = false,
    bool? passwordVisible,
    bool? confirmPasswordVisible,
  }) {
    return AuthState(
      status: status ?? this.status,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
      passwordVisible: passwordVisible ?? this.passwordVisible,
      confirmPasswordVisible:
          confirmPasswordVisible ?? this.confirmPasswordVisible,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthState &&
          other.status == status &&
          other.errorMessage == errorMessage &&
          other.passwordVisible == passwordVisible &&
          other.confirmPasswordVisible == confirmPasswordVisible;

  @override
  int get hashCode => Object.hash(
    status,
    errorMessage,
    passwordVisible,
    confirmPasswordVisible,
  );
}
