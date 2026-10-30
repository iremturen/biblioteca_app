import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';
import '../../domain/repositories/library_repository.dart';
import 'library_state.dart';

export 'library_state.dart';

class LibraryCubit extends Cubit<LibraryState> {
  LibraryCubit(this._repository) : super(const LibraryState());

  final LibraryRepository _repository;
  int _loadGeneration = 0;

  Future<void> load() async {
    final generation = ++_loadGeneration;
    emit(
      state.copyWith(
        status: LibraryLoadStatus.loading,
        clearErrorMessage: true,
      ),
    );
    final result = await _repository.loadBooks();
    if (isClosed || generation != _loadGeneration) return;

    switch (result) {
      case Success(value: final books):
        emit(
          state.copyWith(
            status: LibraryLoadStatus.success,
            books: books,
            isMutating: false,
            clearErrorMessage: true,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            status: LibraryLoadStatus.failure,
            errorMessage: FailureMessage.of(failure),
            isMutating: false,
          ),
        );
    }
  }

  void selectFilter(LibraryFilter filter) {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter));
  }

  Future<void> saveBook(BookSummary book, LibraryShelfStatus shelf) async {
    _loadGeneration++;
    emit(state.copyWith(isMutating: true, clearErrorMessage: true));
    final result = await _repository.saveBook(book, shelf);
    if (isClosed) return;

    switch (result) {
      case Success(value: final savedBook):
        final books = [
          savedBook,
          ...state.books.where((item) => item.book.workId != book.workId),
        ];
        emit(
          state.copyWith(
            status: LibraryLoadStatus.success,
            books: books,
            isMutating: false,
            clearErrorMessage: true,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> updateShelf(String workId, LibraryShelfStatus shelf) async {
    emit(state.copyWith(isMutating: true, clearErrorMessage: true));
    final result = await _repository.updateShelf(workId, shelf);
    if (isClosed) return;

    switch (result) {
      case Success(value: final updatedBook):
        emit(
          state.copyWith(
            books: [
              for (final item in state.books)
                if (item.book.workId == workId) updatedBook else item,
            ],
            isMutating: false,
            clearErrorMessage: true,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> updateProgress(
    String workId,
    int currentPage,
    int totalPages,
  ) async {
    emit(state.copyWith(isMutating: true, clearErrorMessage: true));
    final result = await _repository.updateProgress(
      workId,
      currentPage,
      totalPages,
    );
    if (isClosed) return;

    switch (result) {
      case Success(value: final updatedBook):
        emit(
          state.copyWith(
            books: [
              for (final item in state.books)
                if (item.book.workId == workId) updatedBook else item,
            ],
            isMutating: false,
            clearErrorMessage: true,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> removeBook(String workId) async {
    emit(state.copyWith(isMutating: true, clearErrorMessage: true));
    final result = await _repository.removeBook(workId);
    if (isClosed) return;

    switch (result) {
      case Success():
        emit(
          state.copyWith(
            books: state.books
                .where((item) => item.book.workId != workId)
                .toList(growable: false),
            isMutating: false,
            clearErrorMessage: true,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }
}
