import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:biblioteca/app/features/auth/presentation/cubit/email_verification_cubit.dart';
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

  blocTest<EmailVerificationCubit, EmailVerificationState>(
    'sends the verification email',
    build: () => EmailVerificationCubit(repository),
    act: (cubit) => cubit.sendVerificationEmail(),
    expect: () => [
      isA<EmailVerificationState>().having(
        (state) => state.status,
        'status',
        EmailVerificationStatus.loading,
      ),
      isA<EmailVerificationState>().having(
        (state) => state.status,
        'status',
        EmailVerificationStatus.emailSent,
      ),
    ],
  );

  blocTest<EmailVerificationCubit, EmailVerificationState>(
    'reports that the email is still unverified',
    build: () => EmailVerificationCubit(repository),
    act: (cubit) => cubit.checkEmailVerified(),
    expect: () => [
      isA<EmailVerificationState>().having(
        (state) => state.status,
        'status',
        EmailVerificationStatus.loading,
      ),
      isA<EmailVerificationState>().having(
        (state) => state.status,
        'status',
        EmailVerificationStatus.notVerified,
      ),
    ],
  );

  blocTest<EmailVerificationCubit, EmailVerificationState>(
    'reports a verified email',
    setUp: () {
      when(
        () => repository.checkEmailVerified(),
      ).thenAnswer((_) async => const Success(true));
    },
    build: () => EmailVerificationCubit(repository),
    act: (cubit) => cubit.checkEmailVerified(),
    expect: () => [
      isA<EmailVerificationState>().having(
        (state) => state.status,
        'status',
        EmailVerificationStatus.loading,
      ),
      isA<EmailVerificationState>().having(
        (state) => state.status,
        'status',
        EmailVerificationStatus.verified,
      ),
    ],
  );

  blocTest<EmailVerificationCubit, EmailVerificationState>(
    'shows a failure when the email cannot be sent',
    setUp: () {
      when(
        () => repository.sendEmailVerification(),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => EmailVerificationCubit(repository),
    act: (cubit) => cubit.sendVerificationEmail(),
    expect: () => [
      isA<EmailVerificationState>().having(
        (state) => state.status,
        'status',
        EmailVerificationStatus.loading,
      ),
      isA<EmailVerificationState>()
          .having(
            (state) => state.status,
            'status',
            EmailVerificationStatus.failure,
          )
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.authErrorNetwork,
          ),
    ],
  );

  test('signs out', () async {
    final cubit = EmailVerificationCubit(repository);

    await cubit.signOut();

    verify(() => repository.signOut()).called(1);
    await cubit.close();
  });
}
