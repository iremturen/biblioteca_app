import 'package:biblioteca/app/features/author_detail/data/datasources/author_detail_data_source.dart';
import 'package:biblioteca/app/features/author_detail/data/dto/author_dto.dart';
import 'package:biblioteca/app/features/author_detail/data/dto/author_works_page_dto.dart';
import 'package:biblioteca/app/features/author_detail/data/repositories/author_detail_repository_impl.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../support/result_matchers.dart';

class MockAuthorDetailDataSource extends Mock
    implements AuthorDetailDataSource {}

void main() {
  late MockAuthorDetailDataSource dataSource;
  late AuthorDetailRepositoryImpl repository;

  const author = AuthorDto(
    authorId: 'OL1A',
    name: 'Frank Herbert',
    bio: 'Novelist',
    hasPhoto: true,
  );
  const works = AuthorWorksPageDto(
    books: [
      AuthorWorkDto(
        workId: 'OL1W',
        title: 'Dune',
        authorId: 'OL1A',
        coverId: 7,
        firstPublishYear: 1965,
      ),
    ],
    nextOffset: 20,
    hasMore: false,
  );

  setUp(() {
    dataSource = MockAuthorDetailDataSource();
    repository = AuthorDetailRepositoryImpl(dataSource);
  });

  test('maps an author and a works page', () async {
    when(() => dataSource.loadAuthor('OL1A')).thenAnswer((_) async => author);
    when(
      () => dataSource.loadAuthorWorks('OL1A', 0),
    ).thenAnswer((_) async => works);

    final loaded = expectSuccess(await repository.loadAuthor('OL1A'));
    final page = expectSuccess(await repository.loadAuthorWorks('OL1A', 0));

    expect(loaded.name, 'Frank Herbert');
    expect(loaded.photoUrl, 'https://covers.openlibrary.org/a/olid/OL1A-M.jpg');
    expect(page.books.single.workId, 'OL1W');
    expect(
      page.books.single.coverUrl,
      'https://covers.openlibrary.org/b/id/7-M.jpg',
    );
    expect(page.nextOffset, 20);
    expect(page.hasMore, isFalse);
  });

  test('returns a network failure when either request fails', () async {
    when(() => dataSource.loadAuthor('OL1A')).thenThrow(Exception('offline'));
    when(
      () => dataSource.loadAuthorWorks('OL1A', 20),
    ).thenThrow(const FormatException('bad'));

    expectFailure(await repository.loadAuthor('OL1A'), isA<NetworkFailure>());
    expectFailure(
      await repository.loadAuthorWorks('OL1A', 20),
      isA<NetworkFailure>(),
    );
  });
}
