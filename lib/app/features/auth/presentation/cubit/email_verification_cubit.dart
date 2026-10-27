import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/auth_repository.dart';

enum EmailVerificationStatus {
  initial,
  loading,
  emailSent,
  verified,
  notVerified,
  failure,
}

class EmailVerificationState {
  const EmailVerificationState({
    this.status = EmailVerificationStatus.initial,
    this.errorMessage,
  });

  final EmailVerificationStatus status;
  final String? errorMessage;

  bool get isLoading => status == EmailVerificationStatus.loading;
}

class EmailVerificationCubit extends Cubit<EmailVerificationState> {
  EmailVerificationCubit(this._authRepository)
    : super(const EmailVerificationState());

  final AuthRepository _authRepository;

  Future<void> sendVerificationEmail() async {
    if (state.isLoading) return;
    emit(const EmailVerificationState(status: EmailVerificationStatus.loading));

    try {
      await _authRepository.sendEmailVerification();
      emit(
        const EmailVerificationState(status: EmailVerificationStatus.emailSent),
      );
    } catch (error) {
      _emitFailure(error);
    }
  }

  Future<void> checkEmailVerified() async {
    if (state.isLoading) return;
    emit(const EmailVerificationState(status: EmailVerificationStatus.loading));

    try {
      final verified = await _authRepository.checkEmailVerified();
      emit(
        EmailVerificationState(
          status: verified
              ? EmailVerificationStatus.verified
              : EmailVerificationStatus.notVerified,
        ),
      );
    } catch (error) {
      _emitFailure(error);
    }
  }

  Future<void> signOut() => _authRepository.signOut();

  void _emitFailure(Object error) {
    emit(
      EmailVerificationState(
        status: EmailVerificationStatus.failure,
        errorMessage: AuthErrorMapper.message(error),
      ),
    );
  }
}
