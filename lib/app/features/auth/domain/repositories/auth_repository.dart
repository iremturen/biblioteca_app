import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<UserCredential> signIn({
    required String email,
    required String password,
  });

  Future<UserCredential> signUp({
    required String email,
    required String password,
  });

  Future<void> sendEmailVerification();

  Future<bool> checkEmailVerified();

  Future<void> sendPasswordResetEmail(String email);

  Future<void> signOut();

  Future<void> deleteCurrentUser();

  User? get currentUser;
}
