import 'dart:typed_data';

import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/profile/domain/models/user_profile.dart';
import 'package:biblioteca/app/features/profile/domain/repositories/profile_repository.dart';
import 'package:biblioteca/app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:biblioteca/app/features/profile/data/services/reading_goal_preferences_service.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockPreferencesService extends Mock implements ReadingGoalPreferencesService {}

ProfileState _readyState(
  UserProfile value, {
  ProfileStatus status = ProfileStatus.ready,
  int formRevision = 1,
}) {
  return ProfileState.fromProfile(value, status: status).copyWith(
    formRevision: formRevision,
  );
}

void main() {
  late MockProfileRepository repository;
  late MockPreferencesService preferences;

  final profile = UserProfile(
    firstName: 'Irem',
    lastName: 'Turen',
    username: 'iremturen',
    email: 'irem@mail.com',
    hasDisplayName: true,
    photoBytes: Uint8List.fromList(const [1, 2, 3]),
    emailVerified: true,
    memberSince: DateTime.utc(2026, 1, 2),
    annualReadingGoal: ReadingGoalConstants.defaultAnnualBookGoal,
  );

  setUpAll(() {
    registerFallbackValue(Uint8List(0));
  });

  setUp(() {
    repository = MockProfileRepository();
    preferences = MockPreferencesService();
    when(
      () => preferences.annualReadingGoal,
    ).thenReturn(ReadingGoalConstants.defaultAnnualBookGoal);
    when(
      () => preferences.setAnnualReadingGoal(any()),
    ).thenAnswer((_) async {});
    when(
      () => repository.loadProfile(),
    ).thenAnswer((_) async => Success(profile));
    when(() => repository.cachedProfile(any())).thenReturn(null);
  });

  blocTest<ProfileCubit, ProfileState>(
    'emits ready when the profile loads',
    build: () => ProfileCubit(repository, preferences),
    expect: () => [_readyState(profile)],
  );

  blocTest<ProfileCubit, ProfileState>(
    'emits an error message when the profile fails to load',
    setUp: () {
      when(
        () => repository.loadProfile(),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => ProfileCubit(repository, preferences),
    expect: () => [
      const ProfileState(
        status: ProfileStatus.failure,
        errorMessage: AppStrings.authErrorNetwork,
      ),
    ],
  );

  blocTest<ProfileCubit, ProfileState>(
    'does not save an unchanged profile',
    build: () => ProfileCubit(repository, preferences),
    act: (cubit) async {
      await Future<void>.delayed(Duration.zero);
      await cubit.saveProfile(
        firstName: profile.firstName,
        lastName: profile.lastName,
        username: profile.username,
        bio: profile.bio,
      );
    },
    expect: () => [_readyState(profile)],
    verify: (_) {
      verifyNever(
        () => repository.updateProfile(
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          username: any(named: 'username'),
          bio: any(named: 'bio'),
        ),
      );
    },
  );

  blocTest<ProfileCubit, ProfileState>(
    'saves when the username changes',
    setUp: () {
      when(
        () => repository.updateProfile(
          firstName: profile.firstName,
          lastName: profile.lastName,
          username: 'yeniad',
          bio: profile.bio,
        ),
      ).thenAnswer((_) async => Success(profile.copyWithUsername('yeniad')));
    },
    build: () => ProfileCubit(repository, preferences),
    act: (cubit) async {
      await Future<void>.delayed(Duration.zero);
      await cubit.saveProfile(
        firstName: profile.firstName,
        lastName: profile.lastName,
        username: 'yeniad',
        bio: profile.bio,
      );
    },
    expect: () => [
      _readyState(profile),
      _readyState(profile).copyWith(status: ProfileStatus.saving),
      _readyState(
        profile.copyWithUsername('yeniad'),
        status: ProfileStatus.saved,
        formRevision: 2,
      ),
    ],
  );

  blocTest<ProfileCubit, ProfileState>(
    'shows an error when the username is taken',
    setUp: () {
      when(
        () => repository.updateProfile(
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          username: any(named: 'username'),
          bio: any(named: 'bio'),
        ),
      ).thenAnswer((_) async => const Error(UsernameTakenFailure()));
    },
    build: () => ProfileCubit(repository, preferences),
    act: (cubit) async {
      await Future<void>.delayed(Duration.zero);
      await cubit.saveProfile(
        firstName: profile.firstName,
        lastName: profile.lastName,
        username: 'dolu',
        bio: profile.bio,
      );
    },
    expect: () => [
      _readyState(profile),
      _readyState(profile).copyWith(status: ProfileStatus.saving),
      _readyState(profile).copyWith(
        status: ProfileStatus.failure,
        errorMessage: AppStrings.usernameTaken,
      ),
    ],
  );

  blocTest<ProfileCubit, ProfileState>(
    'updates the profile when a photo is saved',
    setUp: () {
      when(() => repository.updatePhoto(any())).thenAnswer(
        (_) async => Success(
          UserProfile(
            firstName: profile.firstName,
            lastName: profile.lastName,
            username: profile.username,
            email: profile.email,
            hasDisplayName: profile.hasDisplayName,
            photoBytes: Uint8List.fromList(const [9]),
            emailVerified: profile.emailVerified,
            memberSince: profile.memberSince,
          ),
        ),
      );
    },
    build: () => ProfileCubit(repository, preferences),
    act: (cubit) async {
      await Future<void>.delayed(Duration.zero);
      await cubit.uploadPhoto(Uint8List.fromList(const [9]));
    },
    expect: () => [
      _readyState(profile),
      _readyState(profile).copyWith(
        status: ProfileStatus.uploadingPhoto,
        photoBytes: Uint8List.fromList(const [9]),
      ),
      _readyState(
        UserProfile(
          firstName: profile.firstName,
          lastName: profile.lastName,
          username: profile.username,
          email: profile.email,
          hasDisplayName: profile.hasDisplayName,
          photoBytes: Uint8List.fromList(const [9]),
          emailVerified: profile.emailVerified,
          memberSince: profile.memberSince,
        ),
        status: ProfileStatus.saved,
        formRevision: 2,
      ),
    ],
  );

  blocTest<ProfileCubit, ProfileState>(
    'rejects a photo that is too large',
    setUp: () {
      when(
        () => repository.updatePhoto(any()),
      ).thenAnswer((_) async => const Error(PhotoTooLargeFailure()));
    },
    build: () => ProfileCubit(repository, preferences),
    act: (cubit) async {
      await Future<void>.delayed(Duration.zero);
      final saved = await cubit.uploadPhoto(Uint8List.fromList(const [9]));
      expect(saved, isFalse);
    },
    expect: () => [
      _readyState(profile),
      _readyState(profile).copyWith(
        status: ProfileStatus.uploadingPhoto,
        photoBytes: Uint8List.fromList(const [9]),
      ),
      _readyState(profile).copyWith(
        status: ProfileStatus.failure,
        errorMessage: AppStrings.profilePhotoTooLarge,
      ),
    ],
  );

  blocTest<ProfileCubit, ProfileState>(
    'shows the signed-in account goal',
    setUp: () {
      when(() => preferences.readingGoalForUser('user-b')).thenReturn(12);
      when(
        () => preferences.setReadingGoalForUser(any(), any()),
      ).thenAnswer((_) async {});
      when(() => repository.loadProfile()).thenAnswer(
        (_) async => Success(
          UserProfile(
            firstName: profile.firstName,
            lastName: profile.lastName,
            username: profile.username,
            email: profile.email,
            hasDisplayName: profile.hasDisplayName,
            annualReadingGoal: 40,
          ),
        ),
      );
    },
    build: () => ProfileCubit(repository, preferences, userId: 'user-b'),
    expect: () => [
      _readyState(
        UserProfile(
          firstName: profile.firstName,
          lastName: profile.lastName,
          username: profile.username,
          email: profile.email,
          hasDisplayName: profile.hasDisplayName,
          annualReadingGoal: 40,
        ),
      ),
    ],
    verify: (_) {
      verify(() => preferences.setReadingGoalForUser('user-b', 40)).called(1);
      verifyNever(() => repository.updateAnnualReadingGoal(any()));
      verifyNever(() => preferences.setAnnualReadingGoal(any()));
    },
  );

  blocTest<ProfileCubit, ProfileState>(
    'uses the default goal when the account has none',
    setUp: () {
      when(() => preferences.readingGoalForUser('user-b')).thenReturn(12);
      when(
        () => preferences.setReadingGoalForUser(any(), any()),
      ).thenAnswer((_) async {});
      final account = UserProfile(
        firstName: profile.firstName,
        lastName: profile.lastName,
        username: profile.username,
        email: profile.email,
        hasDisplayName: profile.hasDisplayName,
      );
      when(
        () => repository.loadProfile(),
      ).thenAnswer((_) async => Success(account));
      when(
        () => repository.updateAnnualReadingGoal(
          ReadingGoalConstants.defaultAnnualBookGoal,
        ),
      ).thenAnswer(
        (_) async => Success(
          UserProfile(
            firstName: account.firstName,
            lastName: account.lastName,
            username: account.username,
            email: account.email,
            hasDisplayName: account.hasDisplayName,
            annualReadingGoal: ReadingGoalConstants.defaultAnnualBookGoal,
          ),
        ),
      );
    },
    build: () => ProfileCubit(repository, preferences, userId: 'user-b'),
    expect: () => [
      _readyState(
        UserProfile(
          firstName: profile.firstName,
          lastName: profile.lastName,
          username: profile.username,
          email: profile.email,
          hasDisplayName: profile.hasDisplayName,
        ),
      ),
      _readyState(
        UserProfile(
          firstName: profile.firstName,
          lastName: profile.lastName,
          username: profile.username,
          email: profile.email,
          hasDisplayName: profile.hasDisplayName,
          annualReadingGoal: ReadingGoalConstants.defaultAnnualBookGoal,
        ),
        formRevision: 2,
      ),
    ],
    verify: (_) {
      verify(
        () => repository.updateAnnualReadingGoal(
          ReadingGoalConstants.defaultAnnualBookGoal,
        ),
      ).called(1);
      verify(
        () => preferences.setReadingGoalForUser(
          'user-b',
          ReadingGoalConstants.defaultAnnualBookGoal,
        ),
      ).called(1);
      verifyNever(() => preferences.setAnnualReadingGoal(12));
    },
  );

  blocTest<ProfileCubit, ProfileState>(
    'shows the cached profile and keeps it when refresh fails',
    setUp: () {
      when(() => repository.cachedProfile('user-b')).thenReturn(profile);
      when(() => preferences.readingGoalForUser('user-b')).thenReturn(12);
      when(
        () => repository.loadProfile(),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => ProfileCubit(repository, preferences, userId: 'user-b'),
    expect: () => <ProfileState>[],
    verify: (cubit) {
      expect(cubit.state.status, ProfileStatus.ready);
      expect(cubit.state.firstName, profile.firstName);
      expect(cubit.state.email, profile.email);
    },
  );

  test('does not upload an empty photo', () async {
    final cubit = ProfileCubit(repository, preferences);
    await Future<void>.delayed(Duration.zero);

    final saved = await cubit.uploadPhoto(Uint8List(0));

    expect(saved, isFalse);
    expect(cubit.state, _readyState(profile));
    verifyNever(() => repository.updatePhoto(any()));
    await cubit.close();
  });
}

extension on UserProfile {
  UserProfile copyWithUsername(String username) {
    return UserProfile(
      firstName: firstName,
      lastName: lastName,
      username: username,
      email: email,
      hasDisplayName: hasDisplayName,
      photoBytes: photoBytes,
      emailVerified: emailVerified,
      memberSince: memberSince,
      annualReadingGoal: annualReadingGoal,
    );
  }
}
