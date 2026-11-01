import 'dart:typed_data';

import 'package:biblioteca/app/features/profile/data/datasources/local/profile_local_data_source.dart';
import 'package:biblioteca/app/features/profile/data/datasources/profile_data_source.dart';
import 'package:biblioteca/app/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:biblioteca/app/features/profile/domain/models/user_profile.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/photo_too_large_exception.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:biblioteca/core/errors/username_taken_exception.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../support/result_matchers.dart';

class MockProfileDataSource extends Mock implements ProfileDataSource {}

class MockProfileLocalDataSource extends Mock
    implements ProfileLocalDataSource {}

void main() {
  late MockProfileDataSource dataSource;
  late MockProfileLocalDataSource local;
  late ProfileRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(
      const UserProfile(
        firstName: '',
        lastName: '',
        username: '',
        email: '',
        hasDisplayName: false,
      ),
    );
  });

  const profile = UserProfile(
    firstName: 'Ada',
    lastName: 'Lovelace',
    username: 'ada',
    email: 'ada@mail.com',
    hasDisplayName: true,
  );

  setUp(() {
    dataSource = MockProfileDataSource();
    local = MockProfileLocalDataSource();
    repository = ProfileRepositoryImpl(dataSource, local);
    when(() => dataSource.currentUserId).thenReturn('user-1');
    when(() => local.write(any(), any())).thenAnswer((_) async {});
    when(() => local.delete(any())).thenAnswer((_) async {});
  });

  test('returns the loaded profile and stores it for that account', () async {
    when(() => dataSource.loadProfile()).thenAnswer((_) async => profile);

    expect(expectSuccess(await repository.loadProfile()).username, 'ada');
    verify(() => local.write('user-1', profile)).called(1);
  });

  test('creates a profile and deletes account data', () async {
    when(
      () => dataSource.createProfile(
        firstName: 'Ada',
        lastName: 'Lovelace',
        username: 'ada',
      ),
    ).thenAnswer((_) async => profile);
    when(() => dataSource.deleteAccountData()).thenAnswer((_) async {});

    expect(
      expectSuccess(
        await repository.createProfile(
          firstName: 'Ada',
          lastName: 'Lovelace',
          username: 'ada',
        ),
      ).email,
      'ada@mail.com',
    );
    expect(expectSuccess(await repository.deleteAccountData()), const Unit());
  });

  test('maps profile exceptions', () async {
    when(
      () => dataSource.updateProfile(
        firstName: 'Ada',
        lastName: 'Lovelace',
        username: 'taken',
      ),
    ).thenThrow(const UsernameTakenException());
    expectFailure(
      await repository.updateProfile(
        firstName: 'Ada',
        lastName: 'Lovelace',
        username: 'taken',
      ),
      isA<UsernameTakenFailure>(),
    );

    final bytes = Uint8List.fromList(const [1]);
    when(
      () => dataSource.updatePhoto(bytes),
    ).thenThrow(const PhotoTooLargeException());
    expectFailure(
      await repository.updatePhoto(bytes),
      isA<PhotoTooLargeFailure>(),
    );

    when(
      () => dataSource.updateAnnualReadingGoal(12),
    ).thenThrow(FirebaseAuthException(code: 'no-current-user'));
    expectFailure(
      await repository.updateAnnualReadingGoal(12),
      isA<UnauthenticatedFailure>(),
    );

    when(() => dataSource.loadProfile()).thenThrow(
      FirebaseException(plugin: 'cloud_firestore', code: 'permission-denied'),
    );
    expectFailure(
      await repository.loadProfile(),
      isA<PermissionDeniedFailure>(),
    );

    when(() => dataSource.loadProfile()).thenThrow(
      FirebaseException(plugin: 'cloud_firestore', code: 'unavailable'),
    );
    expectFailure(await repository.loadProfile(), isA<NetworkFailure>());

    when(() => dataSource.loadProfile()).thenThrow(Exception('broken'));
    expectFailure(await repository.loadProfile(), isA<UnknownFailure>());
  });
}
