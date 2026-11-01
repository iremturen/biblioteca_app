import '../../../../../core/errors/result.dart';
import '../models/auth_user.dart';

abstract class AuthRepository {
  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
  });

  Future<Result<AuthUser>> signUp({
    required String email,
    required String password,
  });

  Future<Result<Unit>> sendEmailVerification();

  Future<Result<bool>> checkEmailVerified();

  Future<Result<Unit>> sendPasswordResetEmail(String email);

  Future<Result<Unit>> signOut();

  Future<Result<Unit>> deleteCurrentUser();

  AuthUser? get currentUser;

  /// Emits the signed-in user id, then again whenever the account changes.
  Stream<String?> get userIds;
}
