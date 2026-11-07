part of '../author_detail_presentation_imports.dart';

class AuthorWorksListModel {
  const AuthorWorksListModel({
    required this.books,
    required this.authorName,
    required this.errorMessage,
    required this.worksView,
    required this.footerView,
  });

  final List<BookSummary> books;
  final String authorName;
  final String? errorMessage;
  final AuthorWorksView worksView;
  final AuthorWorksFooterView footerView;
}
