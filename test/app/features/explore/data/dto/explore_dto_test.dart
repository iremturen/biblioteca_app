import 'package:biblioteca/app/features/author_detail/data/dto/author_works_page_dto.dart';
import 'package:biblioteca/app/features/explore/data/dto/book_search_page_dto.dart';
import 'package:biblioteca/app/features/explore/data/dto/subject_book_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('subject pagination DTO', () {
    test('advances the offset and reports more results from work_count', () {
      final page = SubjectBooksPageDto.fromResponse(12, 12, {
        'work_count': 25,
        'works': [
          {
            'key': '/works/OL1W',
            'title': 'Dune',
            'authors': [
              {'name': 'Frank Herbert', 'key': '/authors/OL2A'},
            ],
            'cover_id': 123,
          },
        ],
      });

      expect(page.nextOffset, 13);
      expect(page.hasMore, isTrue);
      expect(page.books.single.toEntity().workId, 'OL1W');
      expect(page.books.single.toEntity().authorKeys, ['OL2A']);
    });
  });

  group('author works pagination DTO', () {
    test('uses the response next link and entry count for offset', () {
      final page = AuthorWorksPageDto.fromResponse('OL2A', 20, {
        'entries': [
          {
            'key': '/works/OL1W',
            'title': 'Dune',
            'covers': [0, 123],
            'first_publish_year': 1965,
          },
        ],
        'links': {'next': '/authors/OL2A/works.json?limit=20&offset=21'},
      });

      expect(page.nextOffset, 21);
      expect(page.hasMore, isTrue);
      expect(page.toEntity().books.single.authorKeys, ['OL2A']);
    });
  });

  test('maps search paging data and skips malformed records', () {
    final page = BookSearchPageDto.fromJson({
      'numFound': 21,
      'docs': [
        {
          'key': '/works/OL1W',
          'title': 'Dune',
          'author_name': ['Frank Herbert'],
          'author_key': ['OL2A'],
          'cover_i': 123,
        },
        {'title': ''},
      ],
    }).toEntity();

    expect(page.totalCount, 21);
    expect(page.books, hasLength(1));
    expect(page.books.single.workId, 'OL1W');
    expect(page.books.single.authorKeys, ['OL2A']);
  });
}
