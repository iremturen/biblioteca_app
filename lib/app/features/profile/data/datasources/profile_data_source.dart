import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/photo_too_large_exception.dart';
import '../../../../../core/errors/username_taken_exception.dart';
import '../../domain/models/user_profile.dart';

/// Profil işlemlerini Firebase Auth ve Firestore üzerinden yürütür.
class ProfileDataSource {
  ProfileDataSource(this._firebaseAuth, this._firestore);

  static const maxPhotoBytes = 400 * 1024;

  static const _usersCollection = 'users';
  static const _usernamesCollection = 'usernames';
  static const _libraryCollection = 'library';
  static const _publicReviewsCollection = 'book_reviews';
  static const _reviewSubcollection = 'reviews';
  static const _accountDeletionBatchSize = 400;
  static const _reviewSyncBatchSize = 450;
  static const _accountDeletionTimeout = Duration(seconds: 15);
  static const _minUsernameLength = 3;
  static const _maxUsernameLength = 30;
  static const maxBioLength = 160;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  String? get currentUserId => _firebaseAuth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection(_usersCollection);

  Future<UserProfile> loadProfile() async {
    final user = _requireUser();
    final userRef = _users.doc(user.uid);
    var snapshot = await userRef.get();
    final data = snapshot.data() ?? const <String, dynamic>{};
    final username =
        (data['usernameDisplay'] as String?)?.trim() ??
        (data['username'] as String?)?.trim() ??
        '';
    if (snapshot.exists && username.isNotEmpty) {
      final usernameKey = username.trim().toLowerCase();
      final needsIndexRepair =
          data['username'] != usernameKey ||
          data['usernameLower'] != usernameKey;
      if (needsIndexRepair) {
        try {
          await _ensureUsernameIndex(userRef, username, user.uid);
          snapshot = await userRef.get();
        } on FirebaseException catch (error) {
          if (error.code != 'permission-denied') rethrow;
        }
      }
    }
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
    final profileRef = _users.doc(user.uid);
    final usernameKey = trimmedUsername.toLowerCase();
    final usernameRef = _usernameRef(usernameKey);
    await _firestore.runTransaction((transaction) async {
      final usernameSnapshot = await transaction.get(usernameRef);
      final usernameOwner = usernameSnapshot.data()?['uid'];
      if (usernameSnapshot.exists && usernameOwner != user.uid) {
        throw const UsernameTakenException();
      }
      transaction.set(profileRef, {
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'username': usernameKey,
        'usernameLower': usernameKey,
        'usernameDisplay': trimmedUsername,
        'createdAt': FieldValue.serverTimestamp(),
      });
      transaction.set(usernameRef, {'uid': user.uid});
    });

    final snapshot = await _users.doc(user.uid).get();
    return _toProfile(user, snapshot.data() ?? const {});
  }

  Future<UserProfile> updateProfile({
    required String firstName,
    required String lastName,
    required String username,
    String? bio,
  }) async {
    final user = _requireUser();
    final trimmedUsername = username.trim();
    if (!_isUsable(trimmedUsername)) throw const UsernameTakenException();
    final userRef = _users.doc(user.uid);
    final usernameKey = trimmedUsername.toLowerCase();
    final nextUsernameRef = _usernameRef(usernameKey);
    String? oldUsername;
    await _firestore.runTransaction((transaction) async {
      final profileSnapshot = await transaction.get(userRef);
      final currentData = profileSnapshot.data() ?? const <String, dynamic>{};
      oldUsername =
          (currentData['usernameDisplay'] as String?) ??
          (currentData['username'] as String?);
      final currentUsername =
          (currentData['usernameLower'] as String?) ??
          (currentData['username'] as String? ?? '').toLowerCase();
      final currentUsernameRef = currentUsername.isEmpty
          ? null
          : _firestore.collection(_usernamesCollection).doc(currentUsername);
      final nextUsernameSnapshot = await transaction.get(nextUsernameRef);
      final currentUsernameSnapshot =
          currentUsernameRef == null ||
              currentUsernameRef.path == nextUsernameRef.path
          ? null
          : await transaction.get(currentUsernameRef);

      final usernameOwner = nextUsernameSnapshot.data()?['uid'];
      if (nextUsernameSnapshot.exists && usernameOwner != user.uid) {
        throw const UsernameTakenException();
      }

      transaction.set(userRef, {
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'username': usernameKey,
        'usernameLower': usernameKey,
        'usernameDisplay': trimmedUsername,
        if (bio != null) 'bio': bio.trim(),
        if (!profileSnapshot.exists) 'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      transaction.set(nextUsernameRef, {'uid': user.uid});
      if (currentUsernameRef != null &&
          currentUsernameRef.path != nextUsernameRef.path &&
          currentUsernameSnapshot?.data()?['uid'] == user.uid) {
        transaction.delete(currentUsernameRef);
      }
    });
    final updated = await userRef.get();
    final data = updated.data() ?? const <String, dynamic>{};
    await _syncPublicReviewProfiles(
      user.uid,
      oldUsername: oldUsername,
      profileData: data,
    );
    return _toProfile(user, data);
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
    final data = snapshot.data() ?? const <String, dynamic>{};
    await _syncPublicReviewProfiles(user.uid, profileData: data);
    return _toProfile(user, data);
  }

  Future<void> _syncPublicReviewProfiles(
    String userId, {
    String? oldUsername,
    required Map<String, dynamic> profileData,
  }) async {
    final reviews = _firestore.collectionGroup(_reviewSubcollection);
    final references = <String, DocumentReference<Map<String, dynamic>>>{};
    final authoredReviews = await reviews
        .where('authorId', isEqualTo: userId)
        .get();
    for (final review in authoredReviews.docs) {
      if (_isPublicReviewByUser(review, userId)) {
        references[review.reference.path] = review.reference;
      }
    }

    final username = oldUsername?.trim();
    if (username != null && username.isNotEmpty) {
      final legacyReviews = await reviews
          .where('username', isEqualTo: username)
          .get();
      for (final review in legacyReviews.docs) {
        if (_isPublicReviewByUser(review, userId)) {
          references[review.reference.path] = review.reference;
        }
      }
    }

    if (references.isEmpty) return;
    final displayName =
        '${profileData['firstName'] ?? ''} ${profileData['lastName'] ?? ''}'
            .trim();
    final reviewProfile = <String, Object?>{
      'authorId': userId,
      'username':
          profileData['usernameDisplay'] ?? profileData['username'] ?? '',
      'displayName': displayName,
      'photoBase64': profileData['photoBase64'],
    };
    final reviewReferences = references.values.toList(growable: false);
    for (
      var start = 0;
      start < reviewReferences.length;
      start += _reviewSyncBatchSize
    ) {
      final batch = _firestore.batch();
      final batchEnd = start + _reviewSyncBatchSize;
      final end = batchEnd < reviewReferences.length
          ? batchEnd
          : reviewReferences.length;
      for (final reference in reviewReferences.sublist(start, end)) {
        batch.set(reference, reviewProfile, SetOptions(merge: true));
      }
      await batch.commit();
    }
  }

  bool _isPublicReviewByUser(
    QueryDocumentSnapshot<Map<String, dynamic>> review,
    String userId,
  ) =>
      review.id == userId &&
      review.reference.parent.parent?.parent.id == _publicReviewsCollection;

  Future<UserProfile> updateAnnualReadingGoal(int goal) async {
    final user = _requireUser();
    final userRef = _users.doc(user.uid);
    await userRef.set({
      'annualReadingGoal': goal,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    final snapshot = await userRef.get();
    return _toProfile(user, snapshot.data() ?? const {});
  }

  Future<void> deleteAccountData() async {
    final user = _requireUser();
    final userRef = _users.doc(user.uid);
    final libraryRef = userRef.collection(_libraryCollection);

    while (true) {
      final books = await libraryRef
          .limit(_accountDeletionBatchSize)
          .get()
          .timeout(_accountDeletionTimeout);
      if (books.docs.isEmpty) break;

      final batch = _firestore.batch();
      for (final book in books.docs) {
        batch.delete(book.reference);
      }
      await batch.commit().timeout(_accountDeletionTimeout);
    }

    final profileSnapshot = await userRef.get().timeout(
      _accountDeletionTimeout,
    );
    final username =
        (profileSnapshot.data()?['usernameLower'] as String?) ??
        (profileSnapshot.data()?['username'] as String? ?? '').toLowerCase();
    final usernameRef = username.isEmpty
        ? null
        : _firestore.collection(_usernamesCollection).doc(username);
    final usernameSnapshot = usernameRef == null
        ? null
        : await usernameRef.get().timeout(_accountDeletionTimeout);
    final batch = _firestore.batch();
    var hasPendingDeletes = false;
    if (usernameRef != null && usernameSnapshot?.exists == true) {
      batch.delete(usernameRef);
      hasPendingDeletes = true;
    }
    if (profileSnapshot.exists) {
      batch.delete(userRef);
      hasPendingDeletes = true;
    }
    if (hasPendingDeletes) {
      await batch.commit().timeout(_accountDeletionTimeout);
    }
  }

  DocumentReference<Map<String, dynamic>> _usernameRef(String username) =>
      _firestore
          .collection(_usernamesCollection)
          .doc(username.trim().toLowerCase());

  Future<void> _ensureUsernameIndex(
    DocumentReference<Map<String, dynamic>> userRef,
    String username,
    String uid,
  ) async {
    final usernameKey = username.trim().toLowerCase();
    final usernameRef = _usernameRef(usernameKey);
    await _firestore.runTransaction((transaction) async {
      final profileSnapshot = await transaction.get(userRef);
      if (!profileSnapshot.exists ||
          ((profileSnapshot.data()?['usernameDisplay'] as String?)?.trim() ??
                  (profileSnapshot.data()?['username'] as String?)?.trim()) !=
              username) {
        return;
      }
      final usernameSnapshot = await transaction.get(usernameRef);
      final usernameOwner = usernameSnapshot.data()?['uid'];
      if (usernameSnapshot.exists && usernameOwner != uid) {
        throw const UsernameTakenException();
      }
      transaction.set(userRef, {
        'username': usernameKey,
        'usernameLower': usernameKey,
        'usernameDisplay': username,
      }, SetOptions(merge: true));
      transaction.set(usernameRef, {'uid': uid});
    });
  }

  User _requireUser() {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    return user;
  }

  UserProfile _toProfile(User user, Map<String, dynamic> data) {
    final username =
        (data['usernameDisplay'] as String?)?.trim() ??
        (data['username'] as String?)?.trim() ??
        '';
    final createdAt = data['createdAt'];

    return UserProfile(
      firstName: (data['firstName'] as String?)?.trim() ?? '',
      lastName: (data['lastName'] as String?)?.trim() ?? '',
      username: username,
      email: user.email ?? '',
      hasDisplayName: username.isNotEmpty,
      bio: (data['bio'] as String?)?.trim() ?? '',
      photoBytes: _decodePhoto(data['photoBase64']),
      emailVerified: user.emailVerified,
      memberSince: createdAt is Timestamp
          ? createdAt.toDate()
          : user.metadata.creationTime,
      annualReadingGoal: _toInt(data['annualReadingGoal']),
    );
  }

  int? _toInt(Object? value) => value is num ? value.toInt() : null;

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
