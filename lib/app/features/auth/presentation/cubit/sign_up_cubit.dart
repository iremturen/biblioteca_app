import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/auth_repository.dart';

enum SignUpStatus { initial, loading, success, failure }

class SignUpState {
  const SignUpState({this.status = SignUpStatus.initial, this.errorMessage});

  final SignUpStatus status;
  final String? errorMessage;

  bool get isLoading => status == SignUpStatus.loading;
}

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._authRepository) : super(const SignUpState());

  final AuthRepository _authRepository;

  Future<void> submit({required String email, required String password}) async {
    if (state.isLoading) return;

    emit(const SignUpState(status: SignUpStatus.loading));

    try {
      await _authRepository.signUp(email: email, password: password);
    } catch (error) {
      emit(
        SignUpState(
          status: SignUpStatus.failure,
          errorMessage: AuthErrorMapper.message(error),
        ),
      );
      return;
    }

    // Gönderim başarısız olsa da hesap oluştu; kullanıcı doğrulama sayfasından tekrar gönderebilir.
    try {
      await _authRepository.sendEmailVerification();
    } catch (_) {}

    emit(const SignUpState(status: SignUpStatus.success));
  }
}
