import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_routes.dart';
import '../../features/explore/domain/models/explore_category.dart';

extension ExploreNavigation on BuildContext {
  void openExploreCategory(ExploreCategory category) {
    pushNamed<void>(
      AppRoutes.exploreCategoryBooksName,
      pathParameters: {'categoryId': category.id},
    );
  }
}
