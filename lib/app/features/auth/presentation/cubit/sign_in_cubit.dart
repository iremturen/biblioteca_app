import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/auth_repository.dart';

enum SignInStatus { initial, loading, success, emailNotVerified, failure }

class SignInState {
  const SignInState({this.status = SignInStatus.initial, this.errorMessage});

  final SignInStatus status;
  final String? errorMessage;

  bool get isLoading => status == SignInStatus.loading;
}

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this._authRepository) : super(const SignInState());

  final AuthRepository _authRepository;

  Future<void> submit({required String email, required String password}) async {
    if (state.isLoading) return;

    emit(const SignInState(status: SignInStatus.loading));

    try {
      final credential = await _authRepository.signIn(
        email: email,
        password: password,
      );
      final verified = credential.user?.emailVerified ?? false;

      emit(
        SignInState(
          status: verified
              ? SignInStatus.success
              : SignInStatus.emailNotVerified,
        ),
      );
    } catch (error) {
      emit(
        SignInState(
          status: SignInStatus.failure,
          errorMessage: AuthErrorMapper.message(error),
        ),
      );
    }
  }
}
