import 'package:biblioteca/app/features/explore/data/datasources/remote/explore_remote_data_source.dart';
import 'package:biblioteca/app/features/explore/domain/constants/explore_search_config.dart';
import 'package:biblioteca/app/features/explore/domain/models/trending_period.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Dio dio;
  late ExploreRemoteDataSource dataSource;
  final requests = <RequestOptions>[];

  setUp(() {
    requests.clear();
    dio = Dio(BaseOptions(baseUrl: 'https://openlibrary.org'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            requests.add(options);
            final data = options.path.startsWith('/subjects/')
                ? {
                    'work_count': 25,
                    'works': [
                      {
                        'key': '/works/OL1W',
                        'title': 'Dune',
                        'authors': [
                          {'name': 'Frank Herbert', 'key': '/authors/OL2A'},
                        ],
                      },
                    ],
                  }
                : {
                    'numFound': 40,
                    'docs': [
                      {
                        'key': '/works/OL1W',
                        'title': 'Dune',
                        'author_name': ['Frank Herbert'],
                      },
                    ],
                  };
            handler.resolve(
              Response<dynamic>(requestOptions: options, data: data),
            );
          },
        ),
      );
    dataSource = ExploreRemoteDataSource(dio);
  });

  test('sends search page, language preference, and page size', () async {
    await dataSource.searchBooks('dune', 2);

    final request = requests.single;
    expect(request.path, '/search.json');
    expect(request.queryParameters, containsPair('q', 'dune'));
    expect(request.queryParameters, containsPair('lang', 'tr'));
    expect(request.queryParameters, containsPair('page', 2));
    expect(
      request.queryParameters,
      containsPair('limit', ExploreSearchConfig.pageSize),
    );
    expect(request.cancelToken, isNotNull);
  });

  test('requests trending results with the case query and sort', () async {
    await dataSource.loadTrendingBooks(TrendingPeriod.trend);

    final request = requests.single;
    expect(request.path, '/search.json');
    expect(request.queryParameters['q'], 'trending_z_score:{0 TO *]');
    expect(request.queryParameters, containsPair('sort', 'trending'));
    expect(request.queryParameters, containsPair('limit', 20));
  });

  test('sends subject offset and subject page size', () async {
    final page = await dataSource.loadSubjectBooks('fantasy', 12);

    final request = requests.single;
    expect(request.path, '/subjects/fantasy.json');
    expect(request.queryParameters, containsPair('offset', 12));
    expect(
      request.queryParameters,
      containsPair('limit', ExploreSearchConfig.subjectPageSize),
    );
    expect(page.nextOffset, 13);
    expect(page.hasMore, isTrue);
  });

  test('cancels and releases the active search token', () async {
    await dataSource.searchBooks('dune', 1);
    final token = requests.single.cancelToken!;

    dataSource.cancelSearch();

    expect(token.isCancelled, isTrue);
  });
}
