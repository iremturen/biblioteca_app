import 'package:firebase_auth/firebase_auth.dart';

class SettingsDataSource {
  SettingsDataSource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }

  Future<void> deleteAccount() {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    return user.delete();
  }
}
