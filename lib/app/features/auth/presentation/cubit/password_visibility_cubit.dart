import 'package:flutter_bloc/flutter_bloc.dart';

import 'password_visibility_state.dart';

export 'password_visibility_state.dart';

class PasswordVisibilityCubit extends Cubit<PasswordVisibilityState> {
  PasswordVisibilityCubit() : super(const PasswordVisibilityState());

  void togglePasswordVisibility() =>
      emit(state.copyWith(passwordVisible: !state.passwordVisible));

  void toggleConfirmPasswordVisibility() => emit(
    state.copyWith(confirmPasswordVisible: !state.confirmPasswordVisible),
  );
}
