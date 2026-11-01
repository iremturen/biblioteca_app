import 'package:biblioteca/app/features/book_detail/data/dto/book_detail_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizes Open Library text objects and work fields', () {
    final book = BookDetailDto.fromResponse('OL1W', {
      'title': 'Dune',
      'description': {'type': '/type/text', 'value': 'A desert planet.'},
      'subjects': [' Science Fiction ', '', 4],
      'authors': [
        {
          'author': {'key': '/authors/OL2A'},
        },
      ],
      'covers': [0, 123],
      'first_publish_date': '1965',
    }).toEntity();

    expect(book.workId, 'OL1W');
    expect(book.description, 'A desert planet.');
    expect(book.subjects, ['Science Fiction']);
    expect(book.authorKeys, ['OL2A']);
    expect(book.coverUrl, contains('/b/id/123-M.jpg'));
    expect(book.firstPublishDate, '1965');
  });

  test('accepts a plain text description and missing optional fields', () {
    final book = BookDetailDto.fromResponse('OL1W', {
      'title': 'Dune',
      'description': 'A desert planet.',
    }).toEntity();

    expect(book.description, 'A desert planet.');
    expect(book.subjects, isEmpty);
    expect(book.authorKeys, isEmpty);
    expect(book.coverUrl, isNull);
  });
}
