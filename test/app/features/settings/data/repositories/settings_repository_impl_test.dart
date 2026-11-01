import 'package:biblioteca/app/features/profile/domain/repositories/profile_repository.dart';
import 'package:biblioteca/app/features/settings/data/datasources/settings_data_source.dart';
import 'package:biblioteca/app/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:biblioteca/app/features/profile/data/services/reading_goal_preferences_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSettingsDataSource extends Mock implements SettingsDataSource {}

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockPreferencesService extends Mock implements ReadingGoalPreferencesService {}

void main() {
  late MockSettingsDataSource dataSource;
  late MockProfileRepository profileRepository;
  late MockPreferencesService preferences;
  late SettingsRepositoryImpl repository;

  setUp(() {
    dataSource = MockSettingsDataSource();
    profileRepository = MockProfileRepository();
    preferences = MockPreferencesService();
    repository = SettingsRepositoryImpl(
      dataSource,
      profileRepository,
      preferences,
    );
    when(() => dataSource.signOut()).thenAnswer((_) async {});
    when(
      () => dataSource.reauthenticateForAccountDeletion(any()),
    ).thenAnswer((_) async {});
    when(() => dataSource.deleteAccount()).thenAnswer((_) async {});
    when(
      () => profileRepository.deleteAccountData(),
    ).thenAnswer((_) async => const Success(Unit()));
    when(() => dataSource.currentUserId).thenReturn('user-1');
    when(
      () => preferences.clearReadingGoalForUser(any()),
    ).thenAnswer((_) async {});
    when(() => preferences.resetAnnualReadingGoal()).thenAnswer((_) async {});
    when(
      () => profileRepository.clearCachedProfile(any()),
    ).thenAnswer((_) async {});
  });

  test('signs out and deletes the cached profile', () async {
    await repository.signOut();

    verifyInOrder([
      () => dataSource.signOut(),
      () => profileRepository.clearCachedProfile('user-1'),
    ]);
  });

  test('deletes profile data before the auth account', () async {
    await repository.deleteAccount(password: 'secret');

    verifyInOrder([
      () => dataSource.reauthenticateForAccountDeletion('secret'),
      () => profileRepository.deleteAccountData(),
      () => dataSource.deleteAccount(),
      () => preferences.clearReadingGoalForUser('user-1'),
      () => profileRepository.clearCachedProfile('user-1'),
      () => preferences.resetAnnualReadingGoal(),
    ]);
  });

  test('stops account deletion when profile data cannot be removed', () async {
    when(
      () => profileRepository.deleteAccountData(),
    ).thenAnswer((_) async => const Error(PermissionDeniedFailure()));

    await expectLater(
      repository.deleteAccount(password: 'secret'),
      throwsA(isA<PermissionDeniedFailure>()),
    );

    verifyNever(() => dataSource.deleteAccount());
    verifyNever(() => preferences.resetAnnualReadingGoal());
  });
}
