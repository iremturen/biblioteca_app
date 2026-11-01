import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/repositories/auth_repository.dart';
import 'sign_in_state.dart';

export 'sign_in_state.dart';

/// Kimlik doğrulama ekranının işlemlerini ve state geçişlerini yönetir.
class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this._authRepository) : super(const SignInState());

  final AuthRepository _authRepository;

  Future<void> submit({required String email, required String password}) async {
    if (state.isLoading) return;

    emit(const SignInState(status: SignInStatus.loading));

    final result = await _authRepository.signIn(
      email: email,
      password: password,
    );
    switch (result) {
      case Success(:final value):
        emit(
          SignInState(
            status: value.emailVerified
                ? SignInStatus.success
                : SignInStatus.emailNotVerified,
          ),
        );
      case Error(:final failure):
        emit(
          SignInState(
            status: SignInStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }
}
