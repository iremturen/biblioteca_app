import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/photo_too_large_exception.dart';
import '../../../../../core/errors/username_taken_exception.dart';
import '../../domain/models/user_profile.dart';

class ProfileDataSource {
  ProfileDataSource(this._firebaseAuth, this._firestore);

  static const maxPhotoBytes = 400 * 1024;

  static const _usersCollection = 'users';
  static const _minUsernameLength = 3;
  static const _maxUsernameLength = 30;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection(_usersCollection);

  Future<UserProfile> loadProfile() async {
    final user = _requireUser();
    final snapshot = await _users.doc(user.uid).get();
    return _toProfile(user, snapshot.data() ?? const {});
  }

  Future<UserProfile> createProfile({
    required String firstName,
    required String lastName,
    required String username,
  }) async {
    final user = _requireUser();
    final trimmedUsername = username.trim();
    if (!_isUsable(trimmedUsername)) throw const UsernameTakenException();
    await _ensureUsernameAvailable(trimmedUsername, user.uid);

    await _users.doc(user.uid).set({
      'firstName': firstName.trim(),
      'lastName': lastName.trim(),
      'username': trimmedUsername,
      'createdAt': FieldValue.serverTimestamp(),
    });

    final snapshot = await _users.doc(user.uid).get();
    return _toProfile(user, snapshot.data() ?? const {});
  }

  Future<UserProfile> updateProfile({
    required String firstName,
    required String lastName,
    required String username,
  }) async {
    final user = _requireUser();
    final trimmedUsername = username.trim();
    if (!_isUsable(trimmedUsername)) throw const UsernameTakenException();
    await _ensureUsernameAvailable(trimmedUsername, user.uid);

    final userRef = _users.doc(user.uid);
    final snapshot = await userRef.get();
    final data = <String, dynamic>{
      'firstName': firstName.trim(),
      'lastName': lastName.trim(),
      'username': trimmedUsername,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (!snapshot.exists) {
      data['createdAt'] = FieldValue.serverTimestamp();
    }

    await userRef.set(data, SetOptions(merge: true));
    final updated = await userRef.get();
    return _toProfile(user, updated.data() ?? const {});
  }

  Future<UserProfile> updatePhoto(Uint8List bytes) async {
    if (bytes.length > maxPhotoBytes) throw const PhotoTooLargeException();

    final user = _requireUser();
    final userRef = _users.doc(user.uid);
    await userRef.set({
      'photoBase64': base64Encode(bytes),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    final snapshot = await userRef.get();
    return _toProfile(user, snapshot.data() ?? const {});
  }

  Future<void> deleteAccountData() async {
    final user = _requireUser();
    final userRef = _users.doc(user.uid);
    final snapshot = await userRef.get();
    if (snapshot.exists) await userRef.delete();
  }

  Future<void> _ensureUsernameAvailable(String username, String uid) async {
    final existing = await _users
        .where('username', isEqualTo: username)
        .limit(20)
        .get();
    final taken = existing.docs.any((document) => document.id != uid);
    if (taken) throw const UsernameTakenException();
  }

  User _requireUser() {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    return user;
  }

  UserProfile _toProfile(User user, Map<String, dynamic> data) {
    final username = (data['username'] as String?)?.trim() ?? '';
    final createdAt = data['createdAt'];

    return UserProfile(
      firstName: (data['firstName'] as String?)?.trim() ?? '',
      lastName: (data['lastName'] as String?)?.trim() ?? '',
      username: username,
      email: user.email ?? '',
      hasDisplayName: username.isNotEmpty,
      photoBytes: _decodePhoto(data['photoBase64']),
      emailVerified: user.emailVerified,
      memberSince: createdAt is Timestamp
          ? createdAt.toDate()
          : user.metadata.creationTime,
    );
  }

  Uint8List? _decodePhoto(Object? value) {
    if (value is! String || value.isEmpty) return null;
    try {
      return base64Decode(value);
    } catch (_) {
      return null;
    }
  }

  bool _isUsable(String value) {
    return value.length >= _minUsernameLength &&
        value.length <= _maxUsernameLength &&
        !value.contains('/');
  }
}
