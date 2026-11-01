import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/repositories/auth_repository.dart';
import 'email_verification_state.dart';

export 'email_verification_state.dart';

/// Kimlik doğrulama ekranının işlemlerini ve state geçişlerini yönetir.
class EmailVerificationCubit extends Cubit<EmailVerificationState> {
  EmailVerificationCubit(this._authRepository)
    : super(const EmailVerificationState());

  final AuthRepository _authRepository;

  Future<void> sendVerificationEmail() async {
    if (state.isLoading) return;
    emit(const EmailVerificationState(status: EmailVerificationStatus.loading));

    final result = await _authRepository.sendEmailVerification();
    switch (result) {
      case Success():
        emit(
          const EmailVerificationState(
            status: EmailVerificationStatus.emailSent,
          ),
        );
      case Error(:final failure):
        _emitFailure(failure);
    }
  }

  Future<void> checkEmailVerified() async {
    if (state.isLoading) return;
    emit(const EmailVerificationState(status: EmailVerificationStatus.loading));

    final result = await _authRepository.checkEmailVerified();
    switch (result) {
      case Success(:final value):
        emit(
          EmailVerificationState(
            status: value
                ? EmailVerificationStatus.verified
                : EmailVerificationStatus.notVerified,
          ),
        );
      case Error(:final failure):
        _emitFailure(failure);
    }
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
  }

  void _emitFailure(Failure failure) {
    emit(
      EmailVerificationState(
        status: EmailVerificationStatus.failure,
        errorMessage: FailureMessage.of(failure),
      ),
    );
  }
}
