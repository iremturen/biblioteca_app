import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/book_review.dart';
import '../../domain/models/book_review_post.dart';

/// Kitap değerlendirme işlemlerini Firestore üzerinden yürütür.
class ReviewRemoteDataSource {
  ReviewRemoteDataSource(this._auth, this._firestore);

  static const _usersCollection = 'users';
  static const _libraryCollection = 'library';
  static const _publicReviewsCollection = 'book_reviews';
  static const _requestTimeout = Duration(seconds: 12);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final Map<int, DocumentSnapshot<Map<String, dynamic>>> _reviewFeedCursors = {};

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
    final libraryRef = _firestore
        .collection(_usersCollection)
        .doc(user.uid)
        .collection(_libraryCollection)
        .doc(review.workId);
    await libraryRef.update(data).timeout(_requestTimeout);
    final snapshot = await libraryRef.get().timeout(_requestTimeout);
    final profile = await _firestore
        .collection(_usersCollection)
        .doc(user.uid)
        .get()
        .timeout(_requestTimeout);
    final libraryData = snapshot.data() ?? const <String, dynamic>{};
    final profileData = profile.data() ?? const <String, dynamic>{};
    final savedRating = libraryData['rating'];
    final savedNote = (libraryData['note'] as String?)?.trim();
    final postRef = _firestore
        .collection(_publicReviewsCollection)
        .doc(review.workId)
        .collection('reviews')
        .doc(user.uid);
    if ((savedRating is! num) && (savedNote == null || savedNote.isEmpty)) {
      await _deletePublicPost(postRef);
      return;
    }
    final reviewData = {
      'authorId': user.uid,
      'workId': review.workId,
      // Library documents store book metadata as top-level fields, not in a
      // nested `book` map. Public review documents use the nested shape.
      'book': {
        'workId': libraryData['workId'] ?? review.workId,
        'title': libraryData['title'] ?? '',
        'authorNames': libraryData['authorNames'] ?? const <String>[],
        'authorKeys': libraryData['authorKeys'] ?? const <String>[],
        'coverUrl': libraryData['coverUrl'],
        'firstPublishYear': libraryData['firstPublishYear'],
      },
      'rating': savedRating,
      'note': savedNote,
      'username':
          profileData['usernameDisplay'] ?? profileData['username'] ?? '',
      'displayName':
          '${profileData['firstName'] ?? ''} ${profileData['lastName'] ?? ''}'
              .trim(),
      'photoBase64': profileData['photoBase64'],
      'updatedAt': FieldValue.serverTimestamp(),
    };
    // A review is only considered saved after its public, book-keyed copy is
    // written. Do not hide permission errors here: otherwise the private
    // library update succeeds and makes the UI look saved while other readers
    // can never find this review.
    await postRef.set(reviewData).timeout(_requestTimeout);
  }

  Future<void> deleteReview(String workId) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    await _firestore
        .collection(_usersCollection)
        .doc(user.uid)
        .collection(_libraryCollection)
        .doc(workId)
        .update({
          'rating': FieldValue.delete(),
          'note': FieldValue.delete(),
          'updatedAt': FieldValue.serverTimestamp(),
        })
        .timeout(_requestTimeout);
    await _deletePublicPost(
      _firestore
          .collection(_publicReviewsCollection)
          .doc(workId)
          .collection('reviews')
          .doc(user.uid),
    );
  }

  Future<void> _deletePublicPost(
    DocumentReference<Map<String, dynamic>> reference,
  ) async {
    await reference.delete().timeout(_requestTimeout);
  }

  Future<List<BookReviewPost>> loadBookReviews(String workId) async {
    final snapshot = await _firestore
        .collection(_publicReviewsCollection)
        .doc(workId)
        .collection('reviews')
        .orderBy('updatedAt', descending: true)
        .get()
        .timeout(_requestTimeout);
    return [for (final document in snapshot.docs) ?_toPost(document.data())];
  }

  Future<List<BookReviewPost>> loadReviewFeed() async {
    final snapshot = await _firestore
        .collectionGroup('reviews')
        .orderBy('updatedAt', descending: true)
        .limit(40)
        .get()
        .timeout(_requestTimeout);
    return [for (final document in snapshot.docs) ?_toPost(document.data())];
  }

  Future<List<BookReviewPost>> loadReviewFeedPage({
    required int offset,
    required int limit,
  }) async {
    if (offset == 0) _reviewFeedCursors.clear();
    Query<Map<String, dynamic>> query = _firestore
        .collectionGroup('reviews')
        .orderBy('updatedAt', descending: true);
    final cursor = _reviewFeedCursors[offset];
    if (offset > 0 && cursor == null) return const [];
    if (cursor != null) query = query.startAfterDocument(cursor);
    final snapshot = await query
        .limit(limit)
        .get()
        .timeout(_requestTimeout);
    if (snapshot.docs.isNotEmpty) {
      _reviewFeedCursors[offset + snapshot.docs.length] = snapshot.docs.last;
    }
    return [
      for (final document in snapshot.docs)
        if (document.reference.parent.parent?.parent.id ==
            _publicReviewsCollection)
          ?_toPost(document.data()),
    ];
  }

  Future<List<BookReviewPost>> loadUserReviews(String username) async {
    final snapshot = await _firestore
        .collectionGroup('reviews')
        .where('username', isEqualTo: username)
        .get()
        .timeout(_requestTimeout);
    return [
      for (final document in snapshot.docs)
        if (document.reference.parent.parent?.parent.id ==
            _publicReviewsCollection)
          ?_toPost(document.data()),
    ];
  }

  Stream<List<BookReviewPost>> watchReviewFeed() {
    late final StreamController<List<BookReviewPost>> controller;
    StreamSubscription<User?>? authSubscription;
    StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
    reviewSubscription;
    var generation = 0;
    var wasAuthenticated = false;

    controller = StreamController<List<BookReviewPost>>(
      onListen: () {
        // The app creates its root CommunityCubit before login finishes.
        // Wait for Firebase Auth's initial state before opening a query that
        // Firestore rules only allow for signed-in users.
        authSubscription = _auth.authStateChanges().listen(
          (user) {
            final currentGeneration = ++generation;
            unawaited(reviewSubscription?.cancel());
            reviewSubscription = null;
            if (user == null) {
              if (wasAuthenticated && !controller.isClosed) {
                controller.add(const []);
              }
              wasAuthenticated = false;
              return;
            }

            wasAuthenticated = true;
            reviewSubscription = _firestore
                .collectionGroup('reviews')
                .orderBy('updatedAt', descending: true)
                .limit(40)
                .snapshots()
                .listen(
                  (snapshot) {
                    if (currentGeneration != generation ||
                        controller.isClosed) {
                      return;
                    }
                    controller.add([
                      for (final document in snapshot.docs)
                        if (document.reference.parent.parent?.parent.id ==
                            _publicReviewsCollection)
                          ?_toPost(document.data()),
                    ]);
                  },
                  onError: (Object error, StackTrace stackTrace) {
                    if (currentGeneration == generation &&
                        !controller.isClosed) {
                      controller.addError(error, stackTrace);
                    }
                  },
                );
          },
          onError: (Object error, StackTrace stackTrace) {
            if (!controller.isClosed) controller.addError(error, stackTrace);
          },
        );
      },
      onCancel: () async {
        generation++;
        await authSubscription?.cancel();
        await reviewSubscription?.cancel();
      },
    );
    return controller.stream;
  }

  BookReviewPost? _toPost(Map<String, dynamic> data) {
    final rawBook = data['book'];
    // Older public posts may have been saved with a null `book` field. Keep
    // them visible using the available work id; detail UI supplies its book
    // metadata as a fallback.
    final bookData = rawBook is Map
        ? Map<String, dynamic>.from(rawBook)
        : const <String, dynamic>{};
    final nestedWorkId = bookData['workId'];
    final rootWorkId = data['workId'];
    final workId = nestedWorkId is String
        ? nestedWorkId
        : rootWorkId is String
        ? rootWorkId
        : '';
    if (workId.isEmpty) return null;
    final rawAuthorNames = bookData['authorNames'];
    final rawAuthorKeys = bookData['authorKeys'];
    final rawCoverUrl = bookData['coverUrl'];
    final summary = BookSummary(
      workId: workId,
      title: bookData['title'] is String ? bookData['title'] as String : '',
      authorNames: rawAuthorNames is List
          ? rawAuthorNames.whereType<String>().toList()
          : const [],
      authorKeys: rawAuthorKeys is List
          ? rawAuthorKeys.whereType<String>().toList()
          : const [],
      coverUrl: rawCoverUrl is String ? rawCoverUrl : null,
      firstPublishYear: bookData['firstPublishYear'] is num
          ? (bookData['firstPublishYear'] as num).toInt()
          : null,
    );
    final ratingValue = data['rating'];
    final rawBase64Photo = data['photoBase64'];
    final base64Photo = rawBase64Photo is String ? rawBase64Photo : null;
    final rawUsername = data['username'];
    final rawDisplayName = data['displayName'];
    return BookReviewPost(
      book: summary,
      username: rawUsername is String ? rawUsername : '',
      displayName: rawDisplayName is String ? rawDisplayName : '',
      photoBytes: base64Photo == null || base64Photo.isEmpty
          ? null
          : _decode(base64Photo),
      rating: ratingValue is num ? ratingValue.toInt() : null,
      note: data['note'] is String ? data['note'] as String : null,
    );
  }

  Uint8List? _decode(String value) {
    try {
      return Uint8List.fromList(base64Decode(value));
    } catch (_) {
      return null;
    }
  }
}
