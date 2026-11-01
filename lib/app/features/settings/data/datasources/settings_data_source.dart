import 'package:firebase_auth/firebase_auth.dart';

/// Hesap ayarları için Firebase Auth işlemlerini sağlar.
class SettingsDataSource {
  SettingsDataSource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  String? get currentUserId => _firebaseAuth.currentUser?.uid;

  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }

  Future<void> reauthenticateForAccountDeletion(String password) async {
    final user = _firebaseAuth.currentUser;
    final email = user?.email;
    if (user == null || email == null || email.isEmpty) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    final credential = EmailAuthProvider.credential(
      email: email,
      password: password,
    );
    await user.reauthenticateWithCredential(credential);
  }

  Future<void> deleteAccount() {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    return user.delete();
  }
}
