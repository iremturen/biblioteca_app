import '../dto/author_dto.dart';
import '../dto/author_works_page_dto.dart';
import 'remote/author_detail_remote_data_source.dart';

/// Yazar detayı verilerini uzak kaynaktan alır.
class AuthorDetailDataSource {
  const AuthorDetailDataSource(this._remote);

  final AuthorDetailRemoteDataSource _remote;

  Future<AuthorDto> loadAuthor(String authorId) => _remote.loadAuthor(authorId);

  Future<AuthorWorksPageDto> loadAuthorWorks(String authorId, int offset) =>
      _remote.loadAuthorWorks(authorId, offset);
}
