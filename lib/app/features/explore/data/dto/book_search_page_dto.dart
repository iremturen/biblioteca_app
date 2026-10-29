import '../../domain/constants/explore_search_config.dart';
import '../../domain/models/book_search_page.dart';
import 'trending_book_dto.dart';

class BookSearchPageDto {
  const BookSearchPageDto({required this.totalCount, required this.books});

  final int totalCount;
  final List<TrendingBookDto> books;

  factory BookSearchPageDto.fromJson(Map<String, dynamic> json) {
    final rawBooks = json['docs'];
    final rawTotal = json['numFound'] ?? json['num_found'];
    return BookSearchPageDto(
      totalCount: rawTotal is num
          ? rawTotal.toInt()
          : ExploreSearchConfig.emptyTotalCount,
      books: rawBooks is List
          ? rawBooks
                .whereType<Map<String, dynamic>>()
                .map(TrendingBookDto.fromJson)
                .where((book) => book.key.isNotEmpty && book.title.isNotEmpty)
                .toList()
          : const [],
    );
  }

  BookSearchPage toEntity() => BookSearchPage(
    totalCount: totalCount,
    books: books.map((book) => book.toEntity()).toList(),
  );

  Map<String, dynamic> toJson() => {
    'numFound': totalCount,
    'docs': books
        .map(
          (book) => {
            'key': book.key,
            'title': book.title,
            'author_name': book.authorNames,
            'author_key': book.authorKeys,
            'cover_i': book.coverId,
            'first_publish_year': book.firstPublishYear,
          },
        )
        .toList(),
  };
}
