import '../../../../../core/errors/result.dart';
import '../models/author.dart';
import '../models/author_works_page.dart';

/// Yazar detayı verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class AuthorDetailRepository {
  Future<Result<Author>> loadAuthor(String authorId);

  Future<Result<AuthorWorksPage>> loadAuthorWorks(String authorId, int offset);
}
