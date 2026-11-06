import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/settings/domain/repositories/settings_repository.dart';
import 'package:biblioteca/app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository repository;

  setUp(() {
    repository = MockSettingsRepository();
    when(() => repository.signOut()).thenAnswer((_) async {});
    when(
      () => repository.deleteAccount(password: any(named: 'password')),
    ).thenAnswer((_) async {});
  });

  blocTest<SettingsCubit, SettingsState>(
    'signs out',
    build: () => SettingsCubit(repository),
    act: (cubit) => cubit.signOut(),
    expect: () => const [
      SettingsState(status: SettingsStatus.signingOut),
      SettingsState(status: SettingsStatus.signedOut),
    ],
  );

  blocTest<SettingsCubit, SettingsState>(
    'shows the auth message when sign-out fails',
    setUp: () {
      when(
        () => repository.signOut(),
      ).thenThrow(FirebaseAuthException(code: 'network-request-failed'));
    },
    build: () => SettingsCubit(repository),
    act: (cubit) => cubit.signOut(),
    expect: () => [
      const SettingsState(status: SettingsStatus.signingOut),
      isA<SettingsState>()
          .having((state) => state.status, 'status', SettingsStatus.failure)
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.authErrorNetwork,
          ),
    ],
  );

  blocTest<SettingsCubit, SettingsState>(
    'deletes the account',
    build: () => SettingsCubit(repository),
    act: (cubit) => cubit.deleteAccount(password: 'secret'),
    expect: () => const [
      SettingsState(status: SettingsStatus.deletingAccount),
      SettingsState(status: SettingsStatus.signedOut),
    ],
    verify: (_) {
      verify(() => repository.deleteAccount(password: 'secret')).called(1);
    },
  );

  blocTest<SettingsCubit, SettingsState>(
    'asks for a password before deleting the account',
    build: () => SettingsCubit(repository),
    act: (cubit) => cubit.deleteAccount(password: ''),
    expect: () => const [
      SettingsState(
        status: SettingsStatus.failure,
        errorMessage: AppStrings.settingsDeletePasswordRequired,
      ),
    ],
    verify: (_) {
      verifyNever(
        () => repository.deleteAccount(password: any(named: 'password')),
      );
    },
  );

  blocTest<SettingsCubit, SettingsState>(
    'shows a permission error when deletion fails',
    setUp: () {
      when(
        () => repository.deleteAccount(password: any(named: 'password')),
      ).thenThrow(const PermissionDeniedFailure());
    },
    build: () => SettingsCubit(repository),
    act: (cubit) => cubit.deleteAccount(password: 'secret'),
    expect: () => [
      const SettingsState(status: SettingsStatus.deletingAccount),
      isA<SettingsState>()
          .having((state) => state.status, 'status', SettingsStatus.failure)
          .having(
            (state) => state.errorMessage,
            'errorMessage',
            AppStrings.profilePermissionDenied,
          ),
    ],
  );
}
