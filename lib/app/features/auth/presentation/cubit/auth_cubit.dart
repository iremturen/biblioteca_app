import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/models/app_snack_bar_notice.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import 'auth_state.dart';

export 'auth_state.dart';

/// Giriş, kayıt, parola sıfırlama ve e-posta doğrulama işlemlerini yönetir.
class AuthCubit extends Cubit<AuthState> implements AppSnackBarHost {
  AuthCubit(this._authRepository, this._profileRepository)
    : super(const AuthState());

  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;

  final StreamController<AppSnackBarNotice?> _snackBarController =
      StreamController<AppSnackBarNotice?>.broadcast();
  Timer? _snackBarTimer;
  AppSnackBarNotice? _currentSnackBar;
  String _forgotPasswordEmail = '';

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
    final notice = AppSnackBarNotice(message: message, type: type);
    _currentSnackBar = notice;
    _snackBarController.add(notice);
    _snackBarTimer = Timer(const Duration(seconds: 2), dismissSnackBar);
  }

  @override
  void dismissSnackBar() {
    _snackBarTimer?.cancel();
    _snackBarTimer = null;
    _currentSnackBar = null;
    if (!_snackBarController.isClosed) _snackBarController.add(null);
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(passwordVisible: !state.passwordVisible));
  }

  void toggleConfirmPasswordVisibility() {
    emit(state.copyWith(confirmPasswordVisible: !state.confirmPasswordVisible));
  }

  Future<void> signIn({required String email, required String password}) async {
    if (state.isLoading) return;
    _setStatus(AuthStatus.loading);

    final result = await _authRepository.signIn(
      email: email,
      password: password,
    );
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        _setStatus(
          value.emailVerified
              ? AuthStatus.signInSuccess
              : AuthStatus.signInEmailNotVerified,
        );
      case Error(:final failure):
        _setFailure(AuthStatus.signInFailure, failure);
    }
  }

  Future<void> signUp({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
  }) async {
    if (state.isLoading) return;
    _setStatus(AuthStatus.loading);

    final signedUp = await _authRepository.signUp(
      email: email.trim(),
      password: password,
    );
    if (isClosed) return;
    if (signedUp case Error(:final failure)) {
      _setFailure(AuthStatus.signUpFailure, failure);
      return;
    }

    final created = await _profileRepository.createProfile(
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      username: username.trim(),
    );
    if (isClosed) return;
    if (created case Error(:final failure)) {
      await _authRepository.deleteCurrentUser();
      if (isClosed) return;
      _setFailure(AuthStatus.signUpFailure, failure);
      return;
    }

    await _authRepository.sendEmailVerification();
    if (isClosed) return;
    _setStatus(AuthStatus.signUpSuccess);
  }

  void onForgotPasswordEmailChanged(String email) {
    _forgotPasswordEmail = email;
  }

  Future<void> sendPasswordResetEmail() async {
    if (state.isLoading) return;
    _setStatus(AuthStatus.loading);

    final result = await _authRepository.sendPasswordResetEmail(
      _forgotPasswordEmail.trim(),
    );
    if (isClosed) return;

    switch (result) {
      case Success():
        _setStatus(AuthStatus.passwordResetSuccess);
      case Error(:final failure):
        _setFailure(AuthStatus.passwordResetFailure, failure);
    }
  }

  Future<void> sendVerificationEmail() async {
    if (state.isLoading) return;
    _setStatus(AuthStatus.loading);

    final result = await _authRepository.sendEmailVerification();
    if (isClosed) return;

    switch (result) {
      case Success():
        _setStatus(AuthStatus.verificationEmailSent);
      case Error(:final failure):
        _setFailure(AuthStatus.verificationFailure, failure);
    }
  }

  Future<void> checkEmailVerified() async {
    if (state.isLoading) return;
    _setStatus(AuthStatus.loading);

    final result = await _authRepository.checkEmailVerified();
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        _setStatus(value ? AuthStatus.verified : AuthStatus.notVerified);
      case Error(:final failure):
        _setFailure(AuthStatus.verificationFailure, failure);
    }
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
  }

  void _setStatus(AuthStatus status) {
    emit(state.copyWith(status: status, errorMessage: null));
  }

  void _setFailure(AuthStatus status, Failure failure) {
    emit(
      state.copyWith(status: status, errorMessage: FailureMessage.of(failure)),
    );
  }

  @override
  Future<void> close() async {
    dismissSnackBar();
    await _snackBarController.close();
    await super.close();
  }
}
