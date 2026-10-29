import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final FirebaseAuthDataSource _dataSource;

  @override
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _dataSource.signIn(email: email, password: password);
  }

  @override
  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) {
    return _dataSource.signUp(email: email, password: password);
  }

  @override
  Future<void> sendEmailVerification() {
    return _dataSource.sendEmailVerification();
  }

  @override
  Future<bool> checkEmailVerified() {
    return _dataSource.reloadAndCheckEmailVerified();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) {
    return _dataSource.sendPasswordResetEmail(email);
  }

  @override
  Future<void> signOut() {
    return _dataSource.signOut();
  }

  @override
  Future<void> deleteCurrentUser() {
    return _dataSource.deleteCurrentUser();
  }

  @override
  User? get currentUser => _dataSource.currentUser;
}
