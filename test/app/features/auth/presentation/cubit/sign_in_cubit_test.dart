import 'dart:async';

import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/auth/domain/models/auth_user.dart';
import 'package:biblioteca/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:biblioteca/app/features/auth/presentation/cubit/sign_in_cubit.dart';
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

  blocTest<SignInCubit, SignInState>(
    'signs in a verified user',
    setUp: () {
      when(
        () => repository.signIn(email: 'ada@mail.com', password: 'secret'),
      ).thenAnswer(
        (_) async => const Success(
          AuthUser(id: '1', email: 'ada@mail.com', emailVerified: true),
        ),
      );
    },
    build: () => SignInCubit(repository),
    act: (cubit) => cubit.submit(email: 'ada@mail.com', password: 'secret'),
    expect: () => [
      isA<SignInState>().having(
        (state) => state.status,
        'status',
        SignInStatus.loading,
      ),
      isA<SignInState>().having(
        (state) => state.status,
        'status',
        SignInStatus.success,
      ),
    ],
  );

  blocTest<SignInCubit, SignInState>(
    'asks an unverified user to confirm the email',
    setUp: () {
      when(
        () => repository.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async => const Success(
          AuthUser(id: '1', email: 'ada@mail.com', emailVerified: false),
        ),
      );
    },
    build: () => SignInCubit(repository),
    act: (cubit) => cubit.submit(email: 'ada@mail.com', password: 'secret'),
    expect: () => [
      isA<SignInState>().having(
        (state) => state.status,
        'status',
        SignInStatus.loading,
      ),
      isA<SignInState>().having(
        (state) => state.status,
        'status',
        SignInStatus.emailNotVerified,
      ),
    ],
  );

  blocTest<SignInCubit, SignInState>(
    'shows the auth failure message',
    setUp: () {
      when(
        () => repository.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async =>
            const Error(AuthFailure(AuthFailureReason.invalidCredential)),
      );
    },
    build: () => SignInCubit(repository),
    act: (cubit) => cubit.submit(email: 'ada@mail.com', password: 'secret'),
    expect: () => [
      isA<SignInState>().having(
        (state) => state.status,
        'status',
        SignInStatus.loading,
      ),
      isA<SignInState>()
          .having((state) => state.status, 'status', SignInStatus.failure)
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.authErrorInvalidCredential,
          ),
    ],
  );

  test('ignores a second submit while the first is running', () async {
    final gate = Completer<Result<AuthUser>>();
    when(
      () => repository.signIn(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) => gate.future);
    final cubit = SignInCubit(repository);

    final first = cubit.submit(email: 'ada@mail.com', password: 'secret');
    await cubit.submit(email: 'ada@mail.com', password: 'secret');
    gate.complete(
      const Success(
        AuthUser(id: '1', email: 'ada@mail.com', emailVerified: true),
      ),
    );
    await first;

    verify(
      () => repository.signIn(email: 'ada@mail.com', password: 'secret'),
    ).called(1);
    await cubit.close();
  });
}
