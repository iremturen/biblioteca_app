import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:biblioteca/app/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository repository;

  setUp(() {
    repository = MockAuthRepository();
  });

  blocTest<ForgotPasswordCubit, ForgotPasswordState>(
    'sends a reset email',
    setUp: () {
      when(
        () => repository.sendPasswordResetEmail('ada@mail.com'),
      ).thenAnswer((_) async => const Success(Unit()));
    },
    build: () => ForgotPasswordCubit(repository),
    act: (cubit) => cubit.submit('ada@mail.com'),
    expect: () => [
      isA<ForgotPasswordState>().having(
        (state) => state.status,
        'status',
        ForgotPasswordStatus.loading,
      ),
      isA<ForgotPasswordState>().having(
        (state) => state.status,
        'status',
        ForgotPasswordStatus.success,
      ),
    ],
  );

  blocTest<ForgotPasswordCubit, ForgotPasswordState>(
    'shows an invalid email message',
    setUp: () {
      when(() => repository.sendPasswordResetEmail(any())).thenAnswer(
        (_) async => const Error(AuthFailure(AuthFailureReason.invalidEmail)),
      );
    },
    build: () => ForgotPasswordCubit(repository),
    act: (cubit) => cubit.submit('ada'),
    expect: () => [
      isA<ForgotPasswordState>().having(
        (state) => state.status,
        'status',
        ForgotPasswordStatus.loading,
      ),
      isA<ForgotPasswordState>()
          .having(
            (state) => state.status,
            'status',
            ForgotPasswordStatus.failure,
          )
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.authErrorInvalidEmail,
          ),
    ],
  );
}
