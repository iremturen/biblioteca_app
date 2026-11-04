import '../../review/presentation/cubit/review_cubit.dart';
import 'cubit/library_cubit.dart';

class LibraryReviewActions {
  const LibraryReviewActions({
    required this.libraryCubit,
    required this.reviewCubit,
  });

  final LibraryCubit libraryCubit;
  final ReviewCubit reviewCubit;

  Future<void> saveRating(String workId, int rating) async {
    final saved = await reviewCubit.saveRating(workId, rating);
    if (saved && !libraryCubit.isClosed) {
      libraryCubit.updateBookRating(workId, rating);
    }
  }

  Future<void> saveNote(String workId, String note) async {
    final saved = await reviewCubit.saveNote(workId, note);
    if (saved && !libraryCubit.isClosed) {
      final normalizedNote = note.trim();
      libraryCubit.updateBookNote(
        workId,
        normalizedNote.isEmpty ? null : normalizedNote,
      );
    }
  }
}
