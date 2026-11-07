import '../dto/book_detail_dto.dart';
import 'remote/book_detail_remote_data_source.dart';

/// Kitap detayı verilerini uzak kaynaktan alır.
class BookDetailDataSource {
  const BookDetailDataSource(this._remote);

  final BookDetailRemoteDataSource _remote;

  /// Kitap detayını her istekte API'den alır; eski cache verisi gösterilmez.
  Future<BookDetailDto> loadBookDetail(String workId) =>
      _remote.loadBookDetail(workId);
}
