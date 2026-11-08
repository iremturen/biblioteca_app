import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';
import '../dto/library_book_dto.dart';

/// Kullanıcının kitaplık kayıtlarına Firestore üzerinden erişir.
class LibraryRemoteDataSource {
  const LibraryRemoteDataSource(this._auth, this._firestore);

  static const _usersCollection = 'users';
  static const _libraryCollection = 'library';
  static const _requestTimeout = Duration(seconds: 12);

  final FirebaseAuth _auth;

  String? get currentUserId => _auth.currentUser?.uid;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _library {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    return _firestore
        .collection(_usersCollection)
        .doc(user.uid)
        .collection(_libraryCollection);
  }

  Future<List<LibraryBookDto>> loadBooks() async {
    final snapshot = await _library
        .orderBy('addedAt', descending: true)
        .get()
        .timeout(_requestTimeout);
    return snapshot.docs
        .map(
          (document) =>
              LibraryBookDto.fromFirestore(document.id, document.data()),
        )
        .where(
          (book) => book.book.workId.isNotEmpty && book.book.title.isNotEmpty,
        )
        .toList();
  }

  Future<List<LibraryBookDto>> loadBooksForUsername(String username) async {
    if (_auth.currentUser == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }
    final usernameSnapshot = await _firestore
        .collection('usernames')
        .doc(username.trim().toLowerCase())
        .get()
        .timeout(_requestTimeout);
    final userId = usernameSnapshot.data()?['uid'];
    if (userId is! String || userId.isEmpty) return const [];
    final snapshot = await _firestore
        .collection(_usersCollection)
        .doc(userId)
        .collection(_libraryCollection)
        .orderBy('addedAt', descending: true)
        .get()
        .timeout(_requestTimeout);
    return snapshot.docs
        .map(
          (document) =>
              LibraryBookDto.fromFirestore(document.id, document.data()),
        )
        .where(
          (book) => book.book.workId.isNotEmpty && book.book.title.isNotEmpty,
        )
        .toList();
  }

  Future<LibraryBookDto> saveBook(
    BookSummary book,
    LibraryShelfStatus shelf,
  ) async {
    final reference = _library.doc(book.workId);
    final existing = await reference.get().timeout(_requestTimeout);
    final existingData = existing.data();
    final existingBook = existingData == null
        ? null
        : LibraryBookDto.fromFirestore(book.workId, existingData);
    final currentPage = _pageForShelfChange(existingBook, shelf);
    final totalPages = existingBook?.totalPages;
    final progressPercent = _progressForShelfChange(
      existingBook,
      shelf,
      currentPage,
      totalPages,
    );
    final finishedAt = shelf == LibraryShelfStatus.finished
        ? existingBook?.finishedAt ?? DateTime.now()
        : null;
    final dto = LibraryBookDto.fromValues(
      book: book,
      shelf: shelf,
      progressPercent: progressPercent,
      currentPage: currentPage,
      totalPages: totalPages,
      finishedAt: finishedAt,
      rating: existingBook?.rating,
      note: existingBook?.note,
    );
    final data = dto.toFirestore();
    if (finishedAt != null && existingBook?.finishedAt == null) {
      data['finishedAt'] = FieldValue.serverTimestamp();
    } else if (finishedAt == null) {
      data['finishedAt'] = FieldValue.delete();
    }
    if (!existing.exists || existing.data()?['addedAt'] == null) {
      data['addedAt'] = FieldValue.serverTimestamp();
    }
    data['updatedAt'] = FieldValue.serverTimestamp();
    await reference.set(data, SetOptions(merge: true)).timeout(_requestTimeout);
    return dto;
  }

  Future<LibraryBookDto> updateShelf(
    String workId,
    LibraryShelfStatus shelf,
  ) async {
    final reference = _library.doc(workId);
    final snapshot = await reference.get().timeout(_requestTimeout);
    final data = snapshot.data();
    if (data == null) throw StateError('Book is not in the library');
    final existingBook = LibraryBookDto.fromFirestore(workId, data);
    final currentPage = _pageForShelfChange(existingBook, shelf);
    final totalPages = existingBook.totalPages;
    final progressPercent = _progressForShelfChange(
      existingBook,
      shelf,
      currentPage,
      totalPages,
    );
    final finishedAt = shelf == LibraryShelfStatus.finished
        ? existingBook.finishedAt ?? DateTime.now()
        : null;
    await reference
        .update({
          'shelf': shelf.name,
          'progressPercent': progressPercent,
          'currentPage': currentPage,
          'finishedAt': finishedAt == null
              ? FieldValue.delete()
              : existingBook.finishedAt == null
              ? FieldValue.serverTimestamp()
              : finishedAt,
          'updatedAt': FieldValue.serverTimestamp(),
        })
        .timeout(_requestTimeout);
    return LibraryBookDto.fromFirestore(workId, {
      ...data,
      'shelf': shelf.name,
      'progressPercent': progressPercent,
      'currentPage': currentPage,
      'finishedAt': finishedAt,
    });
  }

  Future<LibraryBookDto> updateProgress(
    String workId,
    int currentPage,
    int totalPages,
  ) async {
    if (totalPages <= 0) throw ArgumentError.value(totalPages, 'totalPages');
    final page = currentPage.clamp(0, totalPages).toInt();
    final percent = (page * 100 / totalPages).floor();
    final reference = _library.doc(workId);
    final snapshot = await reference.get().timeout(_requestTimeout);
    final data = snapshot.data();
    if (data == null) throw StateError('Book is not in the library');
    final existingBook = LibraryBookDto.fromFirestore(workId, data);
    final isFinished = page == totalPages;
    final shelf = isFinished
        ? LibraryShelfStatus.finished
        : LibraryShelfStatus.reading;
    final finishedAt = isFinished
        ? existingBook.finishedAt ?? DateTime.now()
        : null;
    await reference
        .update({
          'shelf': shelf.name,
          'progressPercent': percent,
          'currentPage': page,
          'totalPages': totalPages,
          'finishedAt': finishedAt == null
              ? FieldValue.delete()
              : existingBook.finishedAt == null
              ? FieldValue.serverTimestamp()
              : finishedAt,
          'updatedAt': FieldValue.serverTimestamp(),
        })
        .timeout(_requestTimeout);
    return LibraryBookDto.fromFirestore(workId, {
      ...data,
      'shelf': shelf.name,
      'progressPercent': percent,
      'currentPage': page,
      'totalPages': totalPages,
      'finishedAt': finishedAt,
    });
  }

  Future<void> removeBook(String workId) =>
      _library.doc(workId).delete().timeout(_requestTimeout);

  int _pageForShelfChange(
    LibraryBookDto? currentBook,
    LibraryShelfStatus newShelf,
  ) {
    if (newShelf == LibraryShelfStatus.finished) {
      return currentBook?.totalPages ?? currentBook?.currentPage ?? 0;
    }
    if (newShelf == LibraryShelfStatus.wantToRead ||
        currentBook?.shelf == LibraryShelfStatus.finished) {
      return 0;
    }
    return currentBook?.currentPage ?? 0;
  }

  int _progressForShelfChange(
    LibraryBookDto? currentBook,
    LibraryShelfStatus newShelf,
    int currentPage,
    int? totalPages,
  ) {
    if (newShelf == LibraryShelfStatus.finished) return 100;
    if (newShelf == LibraryShelfStatus.wantToRead) return 0;
    if (totalPages != null && totalPages > 0) {
      return (currentPage.clamp(0, totalPages) * 100 / totalPages)
          .floor()
          .clamp(0, 99)
          .toInt();
    }
    if (currentBook?.shelf == LibraryShelfStatus.finished) return 0;
    return (currentBook?.progressPercent ?? 0).clamp(0, 99).toInt();
  }
}
