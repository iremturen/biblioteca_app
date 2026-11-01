import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/utils/json_values.dart';
import '../../domain/models/book_search_page.dart';
import 'trending_book_dto.dart';

part 'book_search_page_dto.freezed.dart';
part 'book_search_page_dto.g.dart';

List<TrendingBookDto> _trendingBooks(Object? raw) {
  if (raw is! List) return const [];
  return raw
      .whereType<Map<String, dynamic>>()
      .map(TrendingBookDto.fromJson)
      .where((book) => book.key.isNotEmpty && book.title.isNotEmpty)
      .toList();
}

/// Keşif verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class BookSearchPageDto with _$BookSearchPageDto {
  const BookSearchPageDto._();

  const factory BookSearchPageDto({
    @JsonKey(name: 'numFound', fromJson: intOrZero) @Default(0) int totalCount,
    @JsonKey(name: 'docs', fromJson: _trendingBooks)
    @Default([])
    List<TrendingBookDto> books,
  }) = _BookSearchPageDto;

  factory BookSearchPageDto.fromJson(Map<String, dynamic> json) =>
      _$BookSearchPageDtoFromJson(json);

  BookSearchPage toEntity() => BookSearchPage(
    totalCount: totalCount,
    books: books.map((book) => book.toEntity()).toList(),
  );
}
