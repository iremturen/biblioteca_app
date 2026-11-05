import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:biblioteca/app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:biblioteca/app/features/profile/domain/repositories/profile_repository.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockAuthRepository repository;
  late MockProfileRepository profileRepository;

  setUp(() {
    repository = MockAuthRepository();
    profileRepository = MockProfileRepository();
  });

  blocTest<AuthCubit, AuthState>(
    'sends a reset email',
    setUp: () {
      when(
        () => repository.sendPasswordResetEmail('ada@mail.com'),
      ).thenAnswer((_) async => const Success(Unit()));
    },
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) {
      cubit.onForgotPasswordEmailChanged('ada@mail.com');
      return cubit.sendPasswordResetEmail();
    },
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.passwordResetSuccess,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'shows an invalid email message',
    setUp: () {
      when(() => repository.sendPasswordResetEmail(any())).thenAnswer(
        (_) async => const Error(AuthFailure(AuthFailureReason.invalidEmail)),
      );
    },
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) {
      cubit.onForgotPasswordEmailChanged('ada');
      return cubit.sendPasswordResetEmail();
    },
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>()
          .having(
            (state) => state.status,
            'status',
            AuthStatus.passwordResetFailure,
          )
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.authErrorInvalidEmail,
          ),
    ],
  );
}
