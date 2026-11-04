import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_routes.dart';
import '../../features/author_detail/domain/models/author_reference.dart';

extension AuthorNavigation on BuildContext {
  void openAuthorDetail(AuthorReference author) {
    pushNamed<void>(
      AppRoutes.authorDetailName,
      pathParameters: {'authorId': author.authorId},
      extra: author,
    );
  }
}
