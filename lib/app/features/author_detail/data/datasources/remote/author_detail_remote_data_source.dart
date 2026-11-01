import 'package:dio/dio.dart';

import '../../../../../common/utils/open_library_ids.dart';
import '../../dto/author_dto.dart';
import '../../dto/author_works_page_dto.dart';

/// Yazar detayı verilerini uzak servisten alır.
class AuthorDetailRemoteDataSource {
  const AuthorDetailRemoteDataSource(this._dio);

  static const worksPageSize = 20;

  final Dio _dio;

  Future<AuthorDto> loadAuthor(String authorId) async {
    final first = await _getAuthor(authorId);
    final redirectId = _redirectAuthorId(first);
    final data = redirectId == null ? first : await _getAuthor(redirectId);
    if (data['name'] is! String) {
      throw const FormatException('Invalid author response');
    }
    return AuthorDto.fromResponse(redirectId ?? authorId, data);
  }

  Future<Map<String, dynamic>> _getAuthor(String authorId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/authors/$authorId.json',
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('Invalid author response');
    }
    return data;
  }

  String? _redirectAuthorId(Map<String, dynamic> json) {
    final type = json['type'];
    if (type is! Map ||
        type['key'] != '/type/redirect' ||
        json['location'] is! String) {
      return null;
    }
    final location = OpenLibraryIds.withoutPrefix(
      json['location'] as String,
      OpenLibraryIds.authorPrefix,
    );
    final authorId = location.endsWith('.json')
        ? location.substring(0, location.length - '.json'.length)
        : location;
    if (authorId.isEmpty || authorId.contains('/')) return null;
    return authorId;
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
