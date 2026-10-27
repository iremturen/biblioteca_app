import 'package:flutter_bloc/flutter_bloc.dart';

enum SignInStatus { initial, loading, success, failure }

class SignInState {
  const SignInState({this.status = SignInStatus.initial, this.errorMessage});

  final SignInStatus status;
  final String? errorMessage;

  bool get isLoading => status == SignInStatus.loading;
}

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(const SignInState());

  Future<void> submit({required String email, required String password}) async {
    if (state.isLoading) return;
    emit(const SignInState(status: SignInStatus.loading));
    // Firebase auth repository sonraki adımda buraya bağlanacak.
    emit(const SignInState(status: SignInStatus.success));
  }
}
