import 'package:flutter_bloc/flutter_bloc.dart';

enum SignUpStatus { initial, loading, success, failure }

class SignUpState {
  const SignUpState({this.status = SignUpStatus.initial, this.errorMessage});

  final SignUpStatus status;
  final String? errorMessage;

  bool get isLoading => status == SignUpStatus.loading;
}

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(const SignUpState());

  Future<void> submit({required String email, required String password}) async {
    if (state.isLoading) return;
    emit(const SignUpState(status: SignUpStatus.loading));
    // Firebase auth repository sonraki adımda buraya bağlanacak.
    emit(const SignUpState(status: SignUpStatus.success));
  }
}
