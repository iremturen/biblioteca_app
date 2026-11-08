import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/models/app_snack_bar_notice.dart';
import '../../../../common/constants/app_colors.dart';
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

  final GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();
  final TextEditingController signInEmailController = TextEditingController();
  final TextEditingController signInPasswordController =
      TextEditingController();

  final GlobalKey<FormState> forgotPasswordFormKey = GlobalKey<FormState>();
  final TextEditingController forgotPasswordEmailController =
      TextEditingController();

  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();
  final TextEditingController signUpFirstNameController =
      TextEditingController();
  final TextEditingController signUpLastNameController =
      TextEditingController();
  final TextEditingController signUpUsernameController =
      TextEditingController();
  final TextEditingController signUpEmailController = TextEditingController();
  final TextEditingController signUpPasswordController =
      TextEditingController();
  final TextEditingController signUpConfirmPasswordController =
      TextEditingController();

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

  void togglePasswordVisibility() {
    emit(state.copyWith(passwordVisible: !state.passwordVisible));
  }

  void toggleConfirmPasswordVisibility() {
    emit(state.copyWith(confirmPasswordVisible: !state.confirmPasswordVisible));
  }

  ({bool visible, IconData icon, VoidCallback toggle})
  passwordFieldPresentation({required bool isConfirm}) => isConfirm
      ? (
          visible: state.confirmPasswordVisible,
          icon: state.confirmPasswordVisible
              ? CupertinoIcons.eye_slash
              : CupertinoIcons.eye,
          toggle: toggleConfirmPasswordVisibility,
        )
      : (
          visible: state.passwordVisible,
          icon: state.passwordVisible
              ? CupertinoIcons.eye_slash
              : CupertinoIcons.eye,
          toggle: togglePasswordVisibility,
        );

  void setInitialVerificationError(String? message) {
    if (message == null || message.isEmpty) return;
    emit(state.copyWith(errorMessage: message));
  }

  Future<void> submitSignInForm() async {
    if (signInFormKey.currentState?.validate() != true) return;
    await signIn(
      email: signInEmailController.text.trim(),
      password: signInPasswordController.text,
    );
  }

  Future<void> submitSignUpForm() async {
    if (signUpFormKey.currentState?.validate() != true) return;
    await signUp(
      firstName: signUpFirstNameController.text,
      lastName: signUpLastNameController.text,
      username: signUpUsernameController.text,
      email: signUpEmailController.text,
      password: signUpPasswordController.text,
    );
  }

  Future<void> submitPasswordResetForm() async {
    if (forgotPasswordFormKey.currentState?.validate() != true) return;
    await sendPasswordResetEmail(forgotPasswordEmailController.text.trim());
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
      final cleanup = await _authRepository.deleteCurrentUser();
      if (isClosed) return;
      if (cleanup case Error()) {
        _setFailure(
          AuthStatus.signUpFailure,
          const AuthFailure(AuthFailureReason.accountCleanupFailed),
        );
        return;
      }
      _setFailure(AuthStatus.signUpFailure, failure);
      return;
    }

    final verification = await _authRepository.sendEmailVerification();
    if (isClosed) return;
    switch (verification) {
      case Success():
        _setStatus(AuthStatus.signUpSuccess);
      case Error(:final failure):
        _setFailure(AuthStatus.signUpVerificationEmailFailure, failure);
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    if (state.isLoading) return;
    _setStatus(AuthStatus.loading);

    final result = await _authRepository.sendPasswordResetEmail(email);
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
    if (state.isLoading) return;
    _setStatus(AuthStatus.loading);

    final result = await _authRepository.signOut();
    if (isClosed) return;

    switch (result) {
      case Success():
        _setStatus(AuthStatus.signOutSuccess);
      case Error(:final failure):
        _setFailure(AuthStatus.signOutFailure, failure);
    }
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
    signInEmailController.dispose();
    signInPasswordController.dispose();
    forgotPasswordEmailController.dispose();
    signUpFirstNameController.dispose();
    signUpLastNameController.dispose();
    signUpUsernameController.dispose();
    signUpEmailController.dispose();
    signUpPasswordController.dispose();
    signUpConfirmPasswordController.dispose();
    await _snackBarController.close();
    await super.close();
  }
}
