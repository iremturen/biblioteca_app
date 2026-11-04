import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_routes.dart';
import '../domain/models/book_summary.dart';

extension BookNavigation on BuildContext {
  void openBookDetail(BookSummary book) {
    pushNamed<void>(
      AppRoutes.bookDetailName,
      pathParameters: {'workId': book.workId},
      extra: book,
    );
  }
}
