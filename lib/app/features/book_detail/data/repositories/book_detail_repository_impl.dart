import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/models/book_detail.dart';
import '../../domain/repositories/book_detail_repository.dart';
import '../datasources/book_detail_data_source.dart';

class BookDetailRepositoryImpl implements BookDetailRepository {
  const BookDetailRepositoryImpl(this._dataSource);

  final BookDetailDataSource _dataSource;

  @override
  Future<Result<BookDetail>> loadBookDetail(String workId) async {
    try {
      final dto = await _dataSource.loadBookDetail(workId);
      return Success(dto.toEntity());
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }
}
