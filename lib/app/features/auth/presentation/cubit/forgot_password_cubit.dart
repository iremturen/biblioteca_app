import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/auth_repository.dart';

enum ForgotPasswordStatus { initial, loading, success, failure }

class ForgotPasswordState {
  const ForgotPasswordState({
    this.status = ForgotPasswordStatus.initial,
    this.errorMessage,
  });

  final ForgotPasswordStatus status;
  final String? errorMessage;

  bool get isLoading => status == ForgotPasswordStatus.loading;
}

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._authRepository)
    : super(const ForgotPasswordState());

  final AuthRepository _authRepository;

  Future<void> submit(String email) async {
    if (state.isLoading) return;
    emit(const ForgotPasswordState(status: ForgotPasswordStatus.loading));

    try {
      await _authRepository.sendPasswordResetEmail(email);
      emit(const ForgotPasswordState(status: ForgotPasswordStatus.success));
    } catch (error) {
      emit(
        ForgotPasswordState(
          status: ForgotPasswordStatus.failure,
          errorMessage: AuthErrorMapper.message(error),
        ),
      );
    }
  }
}
