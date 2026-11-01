import '../../../../../core/errors/result.dart';
import '../models/auth_user.dart';

/// Kimlik doğrulama verilerine erişim işlemlerinin sözleşmesini tanımlar.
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

  /// Oturumdaki kullanıcı kimliğini ve hesap değiştikçe yeni kimliği yayınlar.
  Stream<String?> get userIds;
}
