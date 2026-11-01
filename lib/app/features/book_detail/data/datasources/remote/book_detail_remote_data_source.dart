import 'package:dio/dio.dart';

import '../../dto/book_detail_dto.dart';

/// Kitap detayı verilerini uzak servisten alır.
class BookDetailRemoteDataSource {
  const BookDetailRemoteDataSource(this._dio);

  final Dio _dio;

  /// Open Library Works endpoint'inden kitap ayrıntılarını alır.
  /// Redirect kayıtlarını `location` alanındaki work kimliğiyle bir kez izler.
  Future<BookDetailDto> loadBookDetail(String workId) async {
    final firstResponse = await _getWork(workId);
    final redirectId = _redirectWorkId(firstResponse);
    if (redirectId == null) {
      _validateWork(firstResponse);
      return BookDetailDto.fromResponse(workId, firstResponse);
    }

    final redirectedResponse = await _getWork(redirectId);
    _validateWork(redirectedResponse);
    final resolvedId =
        _workIdFromPath(redirectedResponse['key'] as String?) ?? redirectId;
    return BookDetailDto.fromResponse(resolvedId, redirectedResponse);
  }

  Future<Map<String, dynamic>> _getWork(String workId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/works/$workId.json',
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('Invalid work response');
    }
    return data;
  }

  void _validateWork(Map<String, dynamic> json) {
    if (json['title'] is! String) {
      throw const FormatException('Invalid work response');
    }
  }

  String? _redirectWorkId(Map<String, dynamic> json) {
    final type = json['type'];
    if (type is! Map<String, dynamic> ||
        type['key'] != '/type/redirect' ||
        json['location'] is! String) {
      return null;
    }
    return _workIdFromPath(json['location'] as String);
  }

  String? _workIdFromPath(String? path) {
    if (path == null) return null;
    final match = RegExp(r'/works/([^/]+)').firstMatch(path);
    return match?.group(1);
  }
}
