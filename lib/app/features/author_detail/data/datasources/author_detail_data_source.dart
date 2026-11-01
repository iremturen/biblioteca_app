import 'package:dio/dio.dart';

import '../dto/author_dto.dart';
import '../dto/author_works_page_dto.dart';
import 'local/author_detail_local_data_source.dart';
import 'remote/author_detail_remote_data_source.dart';

/// Yazar detayı verilerine ait yerel ve uzak kaynakları bir araya getirir.
class AuthorDetailDataSource {
  const AuthorDetailDataSource(this._remote, this._local);

  final AuthorDetailRemoteDataSource _remote;
  final AuthorDetailLocalDataSource _local;

  Future<AuthorDto> loadAuthor(String authorId) async {
    final cached = _local.readAuthor(authorId);
    if (cached != null &&
        cached.isFresh(AuthorDetailLocalDataSource.cacheDuration)) {
      return cached.value;
    }
    try {
      final author = await _remote.loadAuthor(authorId);
      await _local.writeAuthor(author);
      return author;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel || cached == null) rethrow;
      return cached.value;
    } on FormatException {
      if (cached == null) rethrow;
      return cached.value;
    }
  }

  Future<AuthorWorksPageDto> loadAuthorWorks(
    String authorId,
    int offset,
  ) async {
    final cached = _local.readWorks(authorId, offset);
    if (cached != null &&
        cached.isFresh(AuthorDetailLocalDataSource.cacheDuration)) {
      return cached.value;
    }
    try {
      final page = await _remote.loadAuthorWorks(authorId, offset);
      await _local.writeWorks(authorId, offset, page);
      return page;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel || cached == null) rethrow;
      return cached.value;
    } on FormatException {
      if (cached == null) rethrow;
      return cached.value;
    }
  }
}
