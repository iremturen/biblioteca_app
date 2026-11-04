import 'dart:async';

import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/auth/domain/models/auth_user.dart';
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
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) => cubit.signIn(email: 'ada@mail.com', password: 'secret'),
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.signInSuccess,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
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
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) => cubit.signIn(email: 'ada@mail.com', password: 'secret'),
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.signInEmailNotVerified,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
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
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) => cubit.signIn(email: 'ada@mail.com', password: 'secret'),
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>()
          .having((state) => state.status, 'status', AuthStatus.signInFailure)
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
    final cubit = AuthCubit(repository, profileRepository);

    final first = cubit.signIn(email: 'ada@mail.com', password: 'secret');
    await cubit.signIn(email: 'ada@mail.com', password: 'secret');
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
