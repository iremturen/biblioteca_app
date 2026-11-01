import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/models/author.dart';
import '../../domain/models/author_works_page.dart';
import '../../domain/repositories/author_detail_repository.dart';
import '../datasources/author_detail_data_source.dart';

/// Yazar detayı verilerini data source katmanından alıp domain sonucuna dönüştürür.
class AuthorDetailRepositoryImpl implements AuthorDetailRepository {
  const AuthorDetailRepositoryImpl(this._dataSource);

  final AuthorDetailDataSource _dataSource;

  @override
  Future<Result<Author>> loadAuthor(String authorId) async {
    try {
      return Success((await _dataSource.loadAuthor(authorId)).toEntity());
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }

  @override
  Future<Result<AuthorWorksPage>> loadAuthorWorks(
    String authorId,
    int offset,
  ) async {
    try {
      return Success(
        (await _dataSource.loadAuthorWorks(authorId, offset)).toEntity(),
      );
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }
}
