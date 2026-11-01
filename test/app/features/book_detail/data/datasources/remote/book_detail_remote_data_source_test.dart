import 'package:biblioteca/app/features/book_detail/data/datasources/remote/book_detail_remote_data_source.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads a work by its Open Library ID', () async {
    final requests = <RequestOptions>[];
    final dio = Dio(BaseOptions(baseUrl: 'https://openlibrary.org'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            requests.add(options);
            handler.resolve(
              Response<dynamic>(
                requestOptions: options,
                data: {
                  'title': 'Dune',
                  'description': 'A desert planet.',
                  'subjects': ['science fiction'],
                },
              ),
            );
          },
        ),
      );

    final book = await BookDetailRemoteDataSource(dio).loadBookDetail('OL1W');

    expect(requests.single.path, '/works/OL1W.json');
    expect(book.title, 'Dune');
    expect(book.description, 'A desert planet.');
  });
}
