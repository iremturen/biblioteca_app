import 'package:biblioteca/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:biblioteca/app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:biblioteca/app/features/profile/domain/repositories/profile_repository.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockAuthRepository authRepository;
  late MockProfileRepository profileRepository;

  setUp(() {
    authRepository = MockAuthRepository();
    profileRepository = MockProfileRepository();
  });

  blocTest<AuthCubit, AuthState>(
    'toggles each password field on its own',
    build: () => AuthCubit(authRepository, profileRepository),
    act: (cubit) {
      cubit.togglePasswordVisibility();
      cubit.togglePasswordVisibility();
      cubit.toggleConfirmPasswordVisibility();
    },
    expect: () => [
      isA<AuthState>()
          .having((state) => state.passwordVisible, 'passwordVisible', isTrue)
          .having(
            (state) => state.confirmPasswordVisible,
            'confirmPasswordVisible',
            isFalse,
          ),
      isA<AuthState>().having(
        (state) => state.passwordVisible,
        'passwordVisible',
        isFalse,
      ),
      isA<AuthState>().having(
        (state) => state.confirmPasswordVisible,
        'confirmPasswordVisible',
        isTrue,
      ),
    ],
  );
}
