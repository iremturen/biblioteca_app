import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../common/navigation/book_navigation.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_scaffold.dart';
import '../../../../common/widgets/custom_search_bar.dart';
import '../../domain/models/explore_category.dart';
import '../constants/explore_categories.dart';
import '../cubit/explore_cubit.dart';
import '../widgets/category_books_results.dart';

class CategoryBooksPage extends StatelessWidget {
  const CategoryBooksPage({super.key, required this.category});

  final ExploreCategory category;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          title: exploreCategoryTitle(category.id),
          centerTitle: true,
          showBackButton: true,
          showDivider: true,
        ),
      ),
      body: Center(
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.medium.value,
                  AppSpacing.small.value,
                  AppSpacing.medium.value,
                  AppSpacing.small.value,
                ),
                child: BlocBuilder<ExploreCubit, ExploreState>(
                  builder: (context, state) {
                    final cubit = context.read<ExploreCubit>();
                    return CustomSearchBar(
                      controller: cubit.searchController,
                      focusNode: cubit.searchFocusNode,
                      hasFocus: state.searchHasFocus,
                      hasText: state.searchHasText,
                      verticalPadding: AppSpacing.small.value,
                      onChanged: cubit.onCategorySearchChanged,
                      onClear: cubit.clearCategorySearch,
                    );
                  },
                ),
              ),
              Expanded(
                child: CategoryBooksResults(
                  category: category,
                  onBookSelected: context.openBookDetail,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
