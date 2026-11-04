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
    when(
      () => repository.sendEmailVerification(),
    ).thenAnswer((_) async => const Success(Unit()));
    when(
      () => repository.checkEmailVerified(),
    ).thenAnswer((_) async => const Success(false));
    when(
      () => repository.signOut(),
    ).thenAnswer((_) async => const Success(Unit()));
  });

  blocTest<AuthCubit, AuthState>(
    'sends the verification email',
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) => cubit.sendVerificationEmail(),
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.verificationEmailSent,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'reports that the email is still unverified',
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) => cubit.checkEmailVerified(),
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.notVerified,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'reports a verified email',
    setUp: () {
      when(
        () => repository.checkEmailVerified(),
      ).thenAnswer((_) async => const Success(true));
    },
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) => cubit.checkEmailVerified(),
    expect: () => [
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.loading,
      ),
      isA<AuthState>().having(
        (state) => state.status,
        'status',
        AuthStatus.verified,
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'shows a failure when the email cannot be sent',
    setUp: () {
      when(
        () => repository.sendEmailVerification(),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => AuthCubit(repository, profileRepository),
    act: (cubit) => cubit.sendVerificationEmail(),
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
            AuthStatus.verificationFailure,
          )
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.authErrorNetwork,
          ),
    ],
  );

  test('signs out', () async {
    final cubit = AuthCubit(repository, profileRepository);

    await cubit.signOut();

    verify(() => repository.signOut()).called(1);
    await cubit.close();
  });
}
