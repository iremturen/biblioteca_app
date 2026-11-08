import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/library/domain/models/library_book.dart';
import 'package:biblioteca/app/features/library/domain/repositories/library_repository.dart';
import 'package:biblioteca/app/features/library/presentation/cubit/library_cubit.dart';
import 'package:biblioteca/app/features/library/presentation/library_presentation_imports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockLibraryRepository extends Mock implements LibraryRepository {}

void main() {
  testWidgets('finished book details fit beside the cover', (tester) async {
    final errors = <FlutterErrorDetails>[];
    final previous = FlutterError.onError;
    FlutterError.onError = errors.add;
    addTearDown(() => FlutterError.onError = previous);

    await tester.pumpWidget(
      BlocProvider(
        create: (_) => LibraryCubit(MockLibraryRepository()),
        child: MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 320,
                child: LibraryBookCardHeader(
                  book: LibraryBook(
                    book: const BookSummary(
                      workId: 'OL1W',
                      title: 'A long finished title that wraps',
                      authorNames: ['Frank Herbert'],
                    ),
                    shelf: LibraryShelfStatus.finished,
                    finishedAt: DateTime(2026, 1, 2),
                    rating: 5,
                  ),
                  shelfLabel: 'Finished',
                  shelfColor: Colors.amber,
                  onBookSelected: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(
      errors.where((error) => error.exceptionAsString().contains('overflowed')),
      isEmpty,
    );
  });

  testWidgets('library cards stay within a phone width', (tester) async {
    final errors = <FlutterErrorDetails>[];
    final previous = FlutterError.onError;
    FlutterError.onError = errors.add;
    addTearDown(() => FlutterError.onError = previous);

    Future<void> pumpCard(LibraryBook book) async {
      await tester.pumpWidget(
        BlocProvider(
          create: (_) => LibraryCubit(MockLibraryRepository()),
          child: MaterialApp(
            home: MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
              child: Scaffold(
                body: SizedBox(
                  width: 320,
                  child: LibraryBookCard(
                    book: book,
                    isBusy: false,
                    onBookSelected: () {},
                    onShelfSelected: (_) {},
                    onProgressSelected: (_) async => true,
                    onRatingSelected: (_) {},
                    onNoteSelected: (_) {},
                    onRemove: () {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    await pumpCard(
      LibraryBook(
        book: const BookSummary(
          workId: 'OL1W',
          title: 'A long finished title that wraps onto two lines',
          authorNames: ['Frank Herbert'],
        ),
        shelf: LibraryShelfStatus.finished,
        finishedAt: DateTime(2026, 1, 2),
        rating: 5,
        note: 'A short note',
      ),
    );
    await pumpCard(
      const LibraryBook(
        book: BookSummary(
          workId: 'OL2W',
          title: 'Dune',
          authorNames: ['Frank Herbert'],
        ),
        shelf: LibraryShelfStatus.reading,
        currentPage: 120,
        totalPages: 412,
      ),
    );

    FlutterError.onError = previous;
    final messages = errors.map((error) => error.toString()).toList();
    expect(messages, isEmpty, reason: messages.join('\n'));
  });
}
