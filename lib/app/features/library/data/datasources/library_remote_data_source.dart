import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';
import '../dto/library_book_dto.dart';

class LibraryRemoteDataSource {
  const LibraryRemoteDataSource(this._auth, this._firestore);

  static const _usersCollection = 'users';
  static const _libraryCollection = 'library';

  final FirebaseAuth _auth;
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
    final snapshot = await _library.orderBy('addedAt', descending: true).get();
    return snapshot.docs
        .map((document) => LibraryBookDto.fromFirestore(
              document.id,
              document.data(),
            ))
        .where((book) => book.book.workId.isNotEmpty && book.book.title.isNotEmpty)
        .toList();
  }

  Future<LibraryBookDto> saveBook(
    BookSummary book,
    LibraryShelfStatus shelf,
  ) async {
    final reference = _library.doc(book.workId);
    final existing = await reference.get();
    final dto = LibraryBookDto.fromValues(book, shelf);
    final data = dto.toFirestore();
    if (!existing.exists || existing.data()?['addedAt'] == null) {
      data['addedAt'] = FieldValue.serverTimestamp();
    }
    data['updatedAt'] = FieldValue.serverTimestamp();
    await reference.set(data, SetOptions(merge: true));
    return dto;
  }

  Future<LibraryBookDto> updateShelf(
    String workId,
    LibraryShelfStatus shelf,
  ) async {
    final reference = _library.doc(workId);
    final snapshot = await reference.get();
    final data = snapshot.data();
    if (data == null) throw StateError('Book is not in the library');
    await reference.update({
      'shelf': shelf.name,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return LibraryBookDto.fromFirestore(workId, {...data, 'shelf': shelf.name});
  }

  Future<void> removeBook(String workId) => _library.doc(workId).delete();
}
