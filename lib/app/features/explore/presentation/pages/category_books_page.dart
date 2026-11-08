import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../common/navigation/book_navigation.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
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
          title: CustomAppBarTitle(text: exploreCategoryTitle(category.id)),

          centerTitle: true,

          leading: const CustomAppBarBackButton(),

          bottom: const CustomAppBarDivider(),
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
                      model: CustomSearchBarModel(
                        controller: cubit.searchController,
                        focusNode: cubit.searchFocusNode,
                        hasFocus: state.searchHasFocus,
                        hasText: state.searchHasText,
                        verticalPadding: AppSpacing.small.value,
                        onChanged: cubit.onCategorySearchChanged,
                        onClear: cubit.clearCategorySearch,
                      ),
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
