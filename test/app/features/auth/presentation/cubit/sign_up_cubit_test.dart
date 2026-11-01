import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/auth/domain/models/auth_user.dart';
import 'package:biblioteca/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:biblioteca/app/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:biblioteca/app/features/profile/domain/models/user_profile.dart';
import 'package:biblioteca/app/features/profile/domain/repositories/profile_repository.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockAuthRepository authRepository;
  late MockProfileRepository profileRepository;

  const user = AuthUser(id: '1', email: 'ada@mail.com', emailVerified: false);
  const profile = UserProfile(
    firstName: 'Ada',
    lastName: 'Lovelace',
    username: 'ada',
    email: 'ada@mail.com',
    hasDisplayName: true,
  );

  setUp(() {
    authRepository = MockAuthRepository();
    profileRepository = MockProfileRepository();
    when(
      () => authRepository.signUp(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => const Success(user));
    when(
      () => profileRepository.createProfile(
        firstName: any(named: 'firstName'),
        lastName: any(named: 'lastName'),
        username: any(named: 'username'),
      ),
    ).thenAnswer((_) async => const Success(profile));
    when(
      () => authRepository.sendEmailVerification(),
    ).thenAnswer((_) async => const Success(Unit()));
    when(
      () => authRepository.deleteCurrentUser(),
    ).thenAnswer((_) async => const Success(Unit()));
  });

  blocTest<SignUpCubit, SignUpState>(
    'creates the profile and sends a verification email',
    build: () => SignUpCubit(authRepository, profileRepository),
    act: (cubit) => cubit.submit(
      firstName: 'Ada',
      lastName: 'Lovelace',
      username: 'ada',
      email: 'ada@mail.com',
      password: 'secret',
    ),
    expect: () => [
      isA<SignUpState>().having(
        (state) => state.status,
        'status',
        SignUpStatus.loading,
      ),
      isA<SignUpState>().having(
        (state) => state.status,
        'status',
        SignUpStatus.success,
      ),
    ],
    verify: (_) {
      verify(
        () => profileRepository.createProfile(
          firstName: 'Ada',
          lastName: 'Lovelace',
          username: 'ada',
        ),
      ).called(1);
      verify(() => authRepository.sendEmailVerification()).called(1);
      verifyNever(() => authRepository.deleteCurrentUser());
    },
  );

  blocTest<SignUpCubit, SignUpState>(
    'stops when the account cannot be created',
    setUp: () {
      when(
        () => authRepository.signUp(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async => const Error(AuthFailure(AuthFailureReason.emailInUse)),
      );
    },
    build: () => SignUpCubit(authRepository, profileRepository),
    act: (cubit) => cubit.submit(
      firstName: 'Ada',
      lastName: 'Lovelace',
      username: 'ada',
      email: 'ada@mail.com',
      password: 'secret',
    ),
    expect: () => [
      isA<SignUpState>().having(
        (state) => state.status,
        'status',
        SignUpStatus.loading,
      ),
      isA<SignUpState>()
          .having((state) => state.status, 'status', SignUpStatus.failure)
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.authErrorEmailInUse,
          ),
    ],
    verify: (_) {
      verifyNever(
        () => profileRepository.createProfile(
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          username: any(named: 'username'),
        ),
      );
    },
  );

  blocTest<SignUpCubit, SignUpState>(
    'deletes the fresh account when the profile cannot be saved',
    setUp: () {
      when(
        () => profileRepository.createProfile(
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          username: any(named: 'username'),
        ),
      ).thenAnswer((_) async => const Error(PermissionDeniedFailure()));
    },
    build: () => SignUpCubit(authRepository, profileRepository),
    act: (cubit) => cubit.submit(
      firstName: 'Ada',
      lastName: 'Lovelace',
      username: 'ada',
      email: 'ada@mail.com',
      password: 'secret',
    ),
    expect: () => [
      isA<SignUpState>().having(
        (state) => state.status,
        'status',
        SignUpStatus.loading,
      ),
      isA<SignUpState>()
          .having((state) => state.status, 'status', SignUpStatus.failure)
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.profilePermissionDenied,
          ),
    ],
    verify: (_) {
      verify(() => authRepository.deleteCurrentUser()).called(1);
      verifyNever(() => authRepository.sendEmailVerification());
    },
  );

  blocTest<SignUpCubit, SignUpState>(
    'deletes the fresh account when the username is taken',
    setUp: () {
      when(
        () => profileRepository.createProfile(
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          username: any(named: 'username'),
        ),
      ).thenAnswer((_) async => const Error(UsernameTakenFailure()));
    },
    build: () => SignUpCubit(authRepository, profileRepository),
    act: (cubit) => cubit.submit(
      firstName: 'Ada',
      lastName: 'Lovelace',
      username: 'ada',
      email: 'ada@mail.com',
      password: 'secret',
    ),
    expect: () => [
      isA<SignUpState>().having(
        (state) => state.status,
        'status',
        SignUpStatus.loading,
      ),
      isA<SignUpState>()
          .having((state) => state.status, 'status', SignUpStatus.failure)
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.usernameTaken,
          ),
    ],
    verify: (_) {
      verify(() => authRepository.deleteCurrentUser()).called(1);
      verifyNever(() => authRepository.sendEmailVerification());
    },
  );
}
