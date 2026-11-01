import 'package:firebase_auth/firebase_auth.dart';

/// Kimlik doğrulama işlemlerini Firebase servisinden yürütür.
class FirebaseAuthDataSource {
  FirebaseAuthDataSource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) {
    return _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> sendEmailVerification() {
    return _requireUser().sendEmailVerification();
  }

  Future<bool> reloadAndCheckEmailVerified() async {
    final user = _requireUser();
    await user.reload();
    return _firebaseAuth.currentUser?.emailVerified ?? false;
  }

  Future<void> sendPasswordResetEmail(String email) {
    return _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  User _requireUser() {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    return user;
  }

  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }

  Future<void> deleteCurrentUser() {
    return _requireUser().delete();
  }

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<String?> get userIds =>
      _firebaseAuth.authStateChanges().map((user) => user?.uid);
}
