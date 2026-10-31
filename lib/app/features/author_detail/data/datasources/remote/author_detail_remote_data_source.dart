import 'package:dio/dio.dart';

import '../../dto/author_dto.dart';
import '../../dto/author_works_page_dto.dart';

class AuthorDetailRemoteDataSource {
  const AuthorDetailRemoteDataSource(this._dio);

  static const worksPageSize = 20;

  final Dio _dio;

  Future<AuthorDto> loadAuthor(String authorId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/authors/$authorId.json',
    );
    final data = response.data;
    if (data == null || data['name'] is! String) {
      throw const FormatException('Invalid author response');
    }
    return AuthorDto.fromResponse(authorId, data);
  }

  Future<AuthorWorksPageDto> loadAuthorWorks(
    String authorId,
    int offset,
  ) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/authors/$authorId/works.json',
      queryParameters: {'limit': worksPageSize, 'offset': offset},
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('Invalid author works response');
    }
    return AuthorWorksPageDto.fromResponse(authorId, offset, data);
  }
}
