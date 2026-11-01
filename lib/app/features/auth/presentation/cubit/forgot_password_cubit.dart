import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/repositories/auth_repository.dart';
import 'forgot_password_state.dart';

export 'forgot_password_state.dart';

/// Kimlik doğrulama ekranının işlemlerini ve state geçişlerini yönetir.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._authRepository)
    : super(const ForgotPasswordState());

  final AuthRepository _authRepository;

  Future<void> submit(String email) async {
    if (state.isLoading) return;
    emit(const ForgotPasswordState(status: ForgotPasswordStatus.loading));

    final result = await _authRepository.sendPasswordResetEmail(email);
    switch (result) {
      case Success():
        emit(const ForgotPasswordState(status: ForgotPasswordStatus.success));
      case Error(:final failure):
        emit(
          ForgotPasswordState(
            status: ForgotPasswordStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }
}
