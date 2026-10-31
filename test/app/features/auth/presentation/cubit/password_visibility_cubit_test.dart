import 'package:biblioteca/app/features/auth/presentation/cubit/password_visibility_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  blocTest<PasswordVisibilityCubit, PasswordVisibilityState>(
    'toggles each password field on its own',
    build: PasswordVisibilityCubit.new,
    act: (cubit) {
      cubit.togglePasswordVisibility();
      cubit.togglePasswordVisibility();
      cubit.toggleConfirmPasswordVisibility();
    },
    expect: () => [
      isA<PasswordVisibilityState>()
          .having((state) => state.passwordVisible, 'passwordVisible', isTrue)
          .having(
            (state) => state.confirmPasswordVisible,
            'confirmPasswordVisible',
            isFalse,
          ),
      isA<PasswordVisibilityState>().having(
        (state) => state.passwordVisible,
        'passwordVisible',
        isFalse,
      ),
      isA<PasswordVisibilityState>().having(
        (state) => state.confirmPasswordVisible,
        'confirmPasswordVisible',
        isTrue,
      ),
    ],
  );
}
