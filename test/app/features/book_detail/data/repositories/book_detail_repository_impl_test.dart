import 'dart:io';

import 'package:biblioteca/app/features/book_detail/data/datasources/book_detail_data_source.dart';
import 'package:biblioteca/app/features/book_detail/data/dto/book_detail_dto.dart';
import 'package:biblioteca/app/features/book_detail/data/repositories/book_detail_repository_impl.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../support/result_matchers.dart';

class MockBookDetailDataSource extends Mock implements BookDetailDataSource {}

void main() {
  late MockBookDetailDataSource dataSource;
  late BookDetailRepositoryImpl repository;

  const detail = BookDetailDto(
    workId: 'OL1W',
    title: 'Dune',
    description: 'Sand',
    subjects: ['fiction'],
    coverId: 7,
    authorKeys: ['OL1A'],
    firstPublishDate: '1965',
  );

  setUp(() {
    dataSource = MockBookDetailDataSource();
    repository = BookDetailRepositoryImpl(dataSource);
  });

  test('maps a book detail', () async {
    when(
      () => dataSource.loadBookDetail('OL1W'),
    ).thenAnswer((_) async => detail);

    final book = expectSuccess(await repository.loadBookDetail('OL1W'));

    expect(book.workId, 'OL1W');
    expect(book.description, 'Sand');
    expect(book.coverUrl, 'https://covers.openlibrary.org/b/id/7-M.jpg');
    expect(book.authorKeys, ['OL1A']);
  });

  test('maps connection and unknown Dio errors', () async {
    when(() => dataSource.loadBookDetail('OL1W')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/works/OL1W.json'),
        type: DioExceptionType.connectionTimeout,
      ),
    );
    expectFailure(
      await repository.loadBookDetail('OL1W'),
      isA<NetworkFailure>(),
    );

    when(() => dataSource.loadBookDetail('OL1W')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/works/OL1W.json'),
        type: DioExceptionType.unknown,
        error: const SocketException('offline'),
      ),
    );
    expectFailure(
      await repository.loadBookDetail('OL1W'),
      isA<NetworkFailure>(),
    );

    when(() => dataSource.loadBookDetail('OL1W')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/works/OL1W.json'),
        type: DioExceptionType.badResponse,
      ),
    );
    expectFailure(
      await repository.loadBookDetail('OL1W'),
      isA<UnknownFailure>(),
    );

    when(
      () => dataSource.loadBookDetail('OL1W'),
    ).thenThrow(const FormatException('bad'));
    expectFailure(
      await repository.loadBookDetail('OL1W'),
      isA<UnknownFailure>(),
    );
  });
}
