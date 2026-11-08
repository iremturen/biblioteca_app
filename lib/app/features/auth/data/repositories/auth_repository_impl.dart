import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../../library/domain/repositories/library_repository.dart';
import '../../domain/models/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_data_source.dart';

/// Kimlik doğrulama verilerini data source katmanından alıp domain sonucuna dönüştürür.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(
    this._dataSource,
    this._profiles, {
    this.libraryRepository,
  });

  final FirebaseAuthDataSource _dataSource;
  final ProfileRepository _profiles;
  final LibraryRepository? libraryRepository;

  @override
  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
  }) {
    return _guard(() async {
      final credential = await _dataSource.signIn(
        email: email,
        password: password,
      );
      return _requireAuthUser(credential.user);
    });
  }

  @override
  Future<Result<AuthUser>> signUp({
    required String email,
    required String password,
  }) {
    return _guard(() async {
      final credential = await _dataSource.signUp(
        email: email,
        password: password,
      );
      return _requireAuthUser(credential.user);
    });
  }

  @override
  Future<Result<Unit>> sendEmailVerification() {
    return _guard(() async {
      await _dataSource.sendEmailVerification();
      return const Unit();
    });
  }

  @override
  Future<Result<bool>> checkEmailVerified() {
    return _guard(_dataSource.reloadAndCheckEmailVerified);
  }

  @override
  Future<Result<Unit>> sendPasswordResetEmail(String email) {
    return _guard(() async {
      await _dataSource.sendPasswordResetEmail(email);
      return const Unit();
    });
  }

  @override
  Future<Result<Unit>> signOut() {
    return _guard(() async {
      final userId = _dataSource.currentUser?.uid;
      await _dataSource.signOut();
      if (userId != null) {
        await _profiles.clearCachedProfile(userId);
        await libraryRepository?.clearCachedBooks(userId);
      }
      return const Unit();
    });
  }

  @override
  Future<Result<Unit>> deleteCurrentUser() {
    return _guard(() async {
      await _dataSource.deleteCurrentUser();
      return const Unit();
    });
  }

  @override
  AuthUser? get currentUser {
    final user = _dataSource.currentUser;
    if (user == null) return null;
    return _toAuthUser(user);
  }

  @override
  Stream<String?> get userIds => _dataSource.userIds;

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success<T>(await action());
    } on FirebaseAuthException catch (error) {
      return Error<T>(_mapAuth(error));
    } catch (_) {
      return Error<T>(const UnknownFailure());
    }
  }

  Failure _mapAuth(FirebaseAuthException error) {
    return switch (error.code) {
      'invalid-email' => const AuthFailure(AuthFailureReason.invalidEmail),
      'user-disabled' => const AuthFailure(AuthFailureReason.userDisabled),
      'user-not-found' || 'wrong-password' || 'invalid-credential' =>
        const AuthFailure(AuthFailureReason.invalidCredential),
      'email-already-in-use' => const AuthFailure(AuthFailureReason.emailInUse),
      'weak-password' => const AuthFailure(AuthFailureReason.weakPassword),
      'too-many-requests' => const AuthFailure(
        AuthFailureReason.tooManyRequests,
      ),
      'requires-recent-login' => const AuthFailure(
        AuthFailureReason.requiresRecentLogin,
      ),
      'network-request-failed' => const NetworkFailure(),
      'no-current-user' => const UnauthenticatedFailure(),
      _ => const UnknownFailure(),
    };
  }

  AuthUser _requireAuthUser(User? user) {
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    return _toAuthUser(user);
  }

  AuthUser _toAuthUser(User user) {
    return AuthUser(
      id: user.uid,
      email: user.email ?? '',
      emailVerified: user.emailVerified,
    );
  }
}
