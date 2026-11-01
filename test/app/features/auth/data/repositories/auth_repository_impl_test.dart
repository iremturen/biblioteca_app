import 'package:biblioteca/app/features/auth/data/datasources/firebase_auth_data_source.dart';
import 'package:biblioteca/app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:biblioteca/app/features/auth/domain/models/auth_user.dart';
import 'package:biblioteca/app/features/profile/domain/repositories/profile_repository.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../support/result_matchers.dart';

class MockFirebaseAuthDataSource extends Mock
    implements FirebaseAuthDataSource {}

class MockUserCredential extends Mock implements UserCredential {}

class MockUser extends Mock implements User {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockFirebaseAuthDataSource dataSource;
  late MockProfileRepository profiles;
  late AuthRepositoryImpl repository;

  setUp(() {
    dataSource = MockFirebaseAuthDataSource();
    profiles = MockProfileRepository();
    repository = AuthRepositoryImpl(dataSource, profiles);
    when(() => profiles.clearCachedProfile(any())).thenAnswer((_) async {});
  });

  test('maps a signed-in Firebase user to AuthUser', () async {
    final credential = MockUserCredential();
    final user = MockUser();
    when(() => credential.user).thenReturn(user);
    when(() => user.uid).thenReturn('user-1');
    when(() => user.email).thenReturn(null);
    when(() => user.emailVerified).thenReturn(false);
    when(
      () => dataSource.signIn(email: 'ada@mail.com', password: 'secret'),
    ).thenAnswer((_) async => credential);

    final signedIn = expectSuccess(
      await repository.signIn(email: 'ada@mail.com', password: 'secret'),
    );

    expect(signedIn.id, 'user-1');
    expect(signedIn.email, isEmpty);
    expect(signedIn.emailVerified, isFalse);
  });

  test('maps a missing Firebase user to an unauthenticated failure', () async {
    final credential = MockUserCredential();
    when(() => credential.user).thenReturn(null);
    when(
      () => dataSource.signUp(email: 'ada@mail.com', password: 'secret'),
    ).thenAnswer((_) async => credential);

    expectFailure(
      await repository.signUp(email: 'ada@mail.com', password: 'secret'),
      isA<UnauthenticatedFailure>(),
    );
  });

  test('maps Firebase auth codes', () async {
    const reasons = {
      'invalid-email': AuthFailureReason.invalidEmail,
      'user-disabled': AuthFailureReason.userDisabled,
      'user-not-found': AuthFailureReason.invalidCredential,
      'wrong-password': AuthFailureReason.invalidCredential,
      'invalid-credential': AuthFailureReason.invalidCredential,
      'email-already-in-use': AuthFailureReason.emailInUse,
      'weak-password': AuthFailureReason.weakPassword,
      'too-many-requests': AuthFailureReason.tooManyRequests,
      'requires-recent-login': AuthFailureReason.requiresRecentLogin,
    };

    for (final entry in reasons.entries) {
      when(
        () => dataSource.sendPasswordResetEmail('ada@mail.com'),
      ).thenThrow(FirebaseAuthException(code: entry.key));

      expectFailure(
        await repository.sendPasswordResetEmail('ada@mail.com'),
        isA<AuthFailure>().having(
          (failure) => failure.reason,
          'reason',
          entry.value,
        ),
      );
    }
  });

  test('maps network, signed-out, and unknown auth errors', () async {
    when(
      () => dataSource.signOut(),
    ).thenThrow(FirebaseAuthException(code: 'network-request-failed'));
    expectFailure(await repository.signOut(), isA<NetworkFailure>());
    verifyNever(() => profiles.clearCachedProfile(any()));

    when(
      () => dataSource.deleteCurrentUser(),
    ).thenThrow(FirebaseAuthException(code: 'no-current-user'));
    expectFailure(
      await repository.deleteCurrentUser(),
      isA<UnauthenticatedFailure>(),
    );

    when(
      () => dataSource.sendEmailVerification(),
    ).thenThrow(FirebaseAuthException(code: 'unexpected'));
    expectFailure(
      await repository.sendEmailVerification(),
      isA<UnknownFailure>(),
    );

    when(
      () => dataSource.reloadAndCheckEmailVerified(),
    ).thenThrow(Exception('offline'));
    expectFailure(await repository.checkEmailVerified(), isA<UnknownFailure>());
  });

  test('returns the verification flag and the current user', () async {
    final user = MockUser();
    when(() => user.uid).thenReturn('user-1');
    when(() => user.email).thenReturn('ada@mail.com');
    when(() => user.emailVerified).thenReturn(true);
    when(() => dataSource.currentUser).thenReturn(user);
    when(
      () => dataSource.reloadAndCheckEmailVerified(),
    ).thenAnswer((_) async => true);
    when(() => dataSource.signOut()).thenAnswer((_) async {});

    expect(expectSuccess(await repository.checkEmailVerified()), isTrue);
    expect(expectSuccess(await repository.signOut()), const Unit());
    verify(() => profiles.clearCachedProfile('user-1')).called(1);
    expect(
      repository.currentUser,
      predicate<AuthUser>(
        (current) =>
            current.id == 'user-1' &&
            current.email == 'ada@mail.com' &&
            current.emailVerified,
      ),
    );

    when(() => dataSource.currentUser).thenReturn(null);
    expect(repository.currentUser, isNull);
  });
}
