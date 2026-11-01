import 'package:biblioteca/app/features/author_detail/data/datasources/remote/author_detail_remote_data_source.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads an author and requests the requested works offset', () async {
    final requests = <RequestOptions>[];
    final dio = Dio(BaseOptions(baseUrl: 'https://openlibrary.org'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            requests.add(options);
            final data = options.path.endsWith('/works.json')
                ? {
                    'entries': [
                      {'key': '/works/OL1W', 'title': 'A Wizard of Earthsea'},
                    ],
                    'links': {'next': '/authors/OL2A/works.json?offset=21'},
                  }
                : {'name': 'Ursula K. Le Guin', 'bio': 'American author.'};
            handler.resolve(
              Response<dynamic>(requestOptions: options, data: data),
            );
          },
        ),
      );
    final dataSource = AuthorDetailRemoteDataSource(dio);

    final author = await dataSource.loadAuthor('OL2A');
    final works = await dataSource.loadAuthorWorks('OL2A', 20);

    expect(requests[0].path, '/authors/OL2A.json');
    expect(author.name, 'Ursula K. Le Guin');
    expect(requests[1].path, '/authors/OL2A/works.json');
    expect(requests[1].queryParameters, containsPair('limit', 20));
    expect(requests[1].queryParameters, containsPair('offset', 20));
    expect(works.nextOffset, 21);
    expect(works.hasMore, isTrue);
  });
}
