/// Kitap değerlendirme alanında kullanılan temel iş modelidir.
class BookReview {
  BookReview({required String workId, int? rating, String? note})
    : workId = workId.trim(),
      rating = rating,
      note = note {
    if (this.workId.isEmpty) {
      throw ArgumentError.value(workId, 'workId', 'Must not be empty.');
    }
    if (rating != null && (rating < 1 || rating > 5)) {
      throw ArgumentError.value(rating, 'rating', 'Must be between 1 and 5.');
    }
    if (note != null && note.length > maxNoteLength) {
      throw ArgumentError.value(
        note.length,
        'note',
        'Must not exceed $maxNoteLength characters.',
      );
    }
  }

  static const maxNoteLength = 1000;

  final String workId;
  final int? rating;
  final String? note;

  @override
  bool operator ==(Object other) {
    return other is BookReview &&
        other.workId == workId &&
        other.rating == rating &&
        other.note == note;
  }

  @override
  int get hashCode => Object.hash(workId, rating, note);
}
