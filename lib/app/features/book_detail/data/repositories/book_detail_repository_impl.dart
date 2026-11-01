import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/models/book_detail.dart';
import '../../domain/repositories/book_detail_repository.dart';
import '../datasources/book_detail_data_source.dart';

/// Kitap detayı verilerini data source katmanından alıp domain sonucuna dönüştürür.
class BookDetailRepositoryImpl implements BookDetailRepository {
  const BookDetailRepositoryImpl(this._dataSource);

  final BookDetailDataSource _dataSource;

  @override
  Future<Result<BookDetail>> loadBookDetail(String workId) async {
    try {
      final dto = await _dataSource.loadBookDetail(workId);
      return Success(dto.toEntity());
    } on DioException catch (error) {
      return Error(_failureFromDioException(error));
    } catch (_) {
      return const Error(UnknownFailure());
    }
  }

  Failure _failureFromDioException(DioException error) => switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.connectionError => const NetworkFailure(),
    DioExceptionType.unknown when error.error is SocketException =>
      const NetworkFailure(),
    _ => const UnknownFailure(),
  };
}
