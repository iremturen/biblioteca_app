import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/models/book_review.dart';

/// Kitap değerlendirme işlemlerini Firestore üzerinden yürütür.
class ReviewRemoteDataSource {
  const ReviewRemoteDataSource(this._auth, this._firestore);

  static const _usersCollection = 'users';
  static const _libraryCollection = 'library';
  static const _requestTimeout = Duration(seconds: 12);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Future<void> saveReview(BookReview review) async {
    if (review.rating == null && review.note == null) return;
    final rating = review.rating;
    if (rating != null && (rating < 1 || rating > 5)) {
      throw ArgumentError.value(rating, 'rating');
    }

    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    final note = review.note?.trim();
    final noteValue = note == null
        ? null
        : note.isEmpty
        ? FieldValue.delete()
        : note;
    final data = <String, Object?>{
      'updatedAt': FieldValue.serverTimestamp(),
      'rating': ?rating,
      'note': ?noteValue,
    };
    await _firestore
        .collection(_usersCollection)
        .doc(user.uid)
        .collection(_libraryCollection)
        .doc(review.workId)
        .update(data)
        .timeout(_requestTimeout);
  }
}
