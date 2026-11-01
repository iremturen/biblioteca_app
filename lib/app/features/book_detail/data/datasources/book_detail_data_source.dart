import 'package:dio/dio.dart';

import '../dto/book_detail_dto.dart';
import 'local/book_detail_local_data_source.dart';
import 'remote/book_detail_remote_data_source.dart';

/// Kitap detayı verilerine ait yerel ve uzak kaynakları bir araya getirir.
class BookDetailDataSource {
  const BookDetailDataSource(this._remote, this._local);

  final BookDetailRemoteDataSource _remote;
  final BookDetailLocalDataSource _local;

  Future<BookDetailDto> loadBookDetail(String workId) async {
    final cached = _local.read(workId);
    if (cached != null &&
        cached.isFresh(BookDetailLocalDataSource.cacheDuration)) {
      return cached.value;
    }

    try {
      final detail = await _remote.loadBookDetail(workId);
      await _local.write(workId, detail);
      return detail;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel || cached == null) rethrow;
      return cached.value;
    } on FormatException {
      if (cached == null) rethrow;
      return cached.value;
    }
  }
}
