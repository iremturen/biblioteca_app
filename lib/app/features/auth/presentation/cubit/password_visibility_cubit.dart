import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordVisibilityState {
  const PasswordVisibilityState({
    this.passwordVisible = false,
    this.confirmPasswordVisible = false,
  });

  final bool passwordVisible;
  final bool confirmPasswordVisible;

  PasswordVisibilityState copyWith({
    bool? passwordVisible,
    bool? confirmPasswordVisible,
  }) {
    return PasswordVisibilityState(
      passwordVisible: passwordVisible ?? this.passwordVisible,
      confirmPasswordVisible:
          confirmPasswordVisible ?? this.confirmPasswordVisible,
    );
  }
}

class PasswordVisibilityCubit extends Cubit<PasswordVisibilityState> {
  PasswordVisibilityCubit() : super(const PasswordVisibilityState());

  void togglePasswordVisibility() =>
      emit(state.copyWith(passwordVisible: !state.passwordVisible));

  void toggleConfirmPasswordVisibility() => emit(
    state.copyWith(confirmPasswordVisible: !state.confirmPasswordVisible),
  );
}
