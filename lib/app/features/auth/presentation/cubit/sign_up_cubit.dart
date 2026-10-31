import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import 'sign_up_state.dart';

export 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._authRepository, this._profileRepository)
    : super(const SignUpState());

  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;

  Future<void> submit({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
  }) async {
    if (state.isLoading) return;

    emit(const SignUpState(status: SignUpStatus.loading));

    final signedUp = await _authRepository.signUp(
      email: email,
      password: password,
    );
    if (signedUp case Error(:final failure)) {
      emit(
        SignUpState(
          status: SignUpStatus.failure,
          errorMessage: FailureMessage.of(failure),
        ),
      );
      return;
    }

    final created = await _profileRepository.createProfile(
      firstName: firstName,
      lastName: lastName,
      username: username,
    );
    if (created case Error(:final failure)) {
      if (failure is UsernameTakenFailure) await _deleteFreshAccount();
      emit(
        SignUpState(
          status: SignUpStatus.failure,
          errorMessage: FailureMessage.of(failure),
        ),
      );
      return;
    }

    await _authRepository.sendEmailVerification();

    emit(const SignUpState(status: SignUpStatus.success));
  }

  Future<void> _deleteFreshAccount() async {
    await _authRepository.deleteCurrentUser();
  }
}
