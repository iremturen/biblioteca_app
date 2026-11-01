import 'package:biblioteca/app/features/auth/domain/models/auth_user.dart';
import 'package:biblioteca/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:biblioteca/app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:biblioteca/app/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:biblioteca/app/features/profile/domain/models/user_profile.dart';
import 'package:biblioteca/app/features/profile/domain/repositories/profile_repository.dart';
import 'package:biblioteca/core/constants/reading_goal_constants.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:biblioteca/core/services/preferences_service.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPreferencesService extends Mock implements PreferencesService {}

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockPreferencesService preferences;
  late MockAuthRepository authRepository;
  late MockProfileRepository profileRepository;

  setUp(() {
    preferences = MockPreferencesService();
    when(
      () => preferences.annualReadingGoal,
    ).thenReturn(ReadingGoalConstants.defaultAnnualBookGoal);
    when(() => preferences.onboardingCompleted).thenReturn(false);
    when(
      () => preferences.setAnnualReadingGoal(any()),
    ).thenAnswer((_) async {});
    when(
      () => preferences.setOnboardingCompleted(any()),
    ).thenAnswer((_) async {});
  });

  blocTest<OnboardingCubit, OnboardingState>(
    'asks for onboarding when it has not been completed',
    build: () => OnboardingCubit(preferences),
    act: (cubit) => cubit.checkOnboardingStatus(),
    expect: () => [
      isA<OnboardingLoading>(),
      isA<OnboardingRequired>().having(
        (state) => state.annualReadingGoal,
        'annualReadingGoal',
        ReadingGoalConstants.defaultAnnualBookGoal,
      ),
    ],
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'skips onboarding when it is already complete',
    setUp: () {
      when(() => preferences.onboardingCompleted).thenReturn(true);
    },
    build: () => OnboardingCubit(preferences),
    act: (cubit) => cubit.checkOnboardingStatus(),
    expect: () => [isA<OnboardingLoading>(), isA<OnboardingCompleted>()],
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'clamps the reading goal and ignores an invalid typed value',
    build: () => OnboardingCubit(preferences),
    act: (cubit) async {
      await cubit.chooseAnnualReadingGoal(0);
      await cubit.updateAnnualReadingGoalInput('0');
      await cubit.getStarted();
    },
    verify: (cubit) {
      verify(() => preferences.setAnnualReadingGoal(1)).called(1);
      verifyNever(() => preferences.setOnboardingCompleted(any()));
      expect(cubit.state, isA<OnboardingRequired>());
      expect(cubit.state.annualReadingGoalInput, '0');
      expect(cubit.state.hasValidAnnualGoalInput, isFalse);
    },
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'stores a typed goal and completes onboarding',
    build: () => OnboardingCubit(preferences),
    act: (cubit) async {
      await cubit.updateAnnualReadingGoalInput('12');
      await cubit.getStarted();
    },
    verify: (cubit) {
      verify(() => preferences.setAnnualReadingGoal(12)).called(2);
      verify(() => preferences.setOnboardingCompleted(true)).called(1);
      expect(cubit.state, isA<OnboardingCompleted>());
      expect(cubit.state.annualReadingGoal, 12);
    },
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'saves the chosen goal on the signed-in account',
    setUp: () {
      final auth = MockAuthRepository();
      final profiles = MockProfileRepository();
      when(() => auth.currentUser).thenReturn(
        const AuthUser(
          id: 'user-1',
          email: 'irem@mail.com',
          emailVerified: true,
        ),
      );
      when(() => profiles.updateAnnualReadingGoal(12)).thenAnswer(
        (_) async => const Success(
          UserProfile(
            firstName: 'Irem',
            lastName: 'Turen',
            username: 'iremturen',
            email: 'irem@mail.com',
            hasDisplayName: true,
            annualReadingGoal: 12,
          ),
        ),
      );
      when(
        () => preferences.setReadingGoalForUser(any(), any()),
      ).thenAnswer((_) async {});
      authRepository = auth;
      profileRepository = profiles;
    },
    build: () => OnboardingCubit(
      preferences,
      authRepository: authRepository,
      profileRepository: profileRepository,
      rememberDeviceGoal: false,
    ),
    act: (cubit) async {
      await cubit.updateAnnualReadingGoalInput('12');
      await cubit.getStarted();
    },
    verify: (cubit) {
      verify(() => profileRepository.updateAnnualReadingGoal(12)).called(1);
      verify(() => preferences.setReadingGoalForUser('user-1', 12)).called(1);
      verify(() => preferences.setOnboardingCompleted(true)).called(1);
      expect(cubit.state, isA<OnboardingCompleted>());
      expect(cubit.state.annualReadingGoal, 12);
    },
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'keeps setup open when the account goal cannot be saved',
    setUp: () {
      final auth = MockAuthRepository();
      final profiles = MockProfileRepository();
      when(() => auth.currentUser).thenReturn(
        const AuthUser(
          id: 'user-1',
          email: 'irem@mail.com',
          emailVerified: true,
        ),
      );
      when(
        () => profiles.updateAnnualReadingGoal(any()),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
      authRepository = auth;
      profileRepository = profiles;
    },
    build: () => OnboardingCubit(
      preferences,
      authRepository: authRepository,
      profileRepository: profileRepository,
      rememberDeviceGoal: false,
    ),
    act: (cubit) async {
      await cubit.updateAnnualReadingGoalInput('12');
      await cubit.getStarted();
    },
    verify: (cubit) {
      verifyNever(() => preferences.setOnboardingCompleted(any()));
      verifyNever(() => preferences.setReadingGoalForUser(any(), any()));
      expect(cubit.state, isA<OnboardingError>());
    },
  );

  blocTest<OnboardingCubit, OnboardingState>(
    'reports a preferences failure',
    setUp: () {
      when(() => preferences.onboardingCompleted).thenThrow(Exception('disk'));
    },
    build: () => OnboardingCubit(preferences),
    act: (cubit) => cubit.checkOnboardingStatus(),
    expect: () => [isA<OnboardingLoading>(), isA<OnboardingError>()],
  );
}
