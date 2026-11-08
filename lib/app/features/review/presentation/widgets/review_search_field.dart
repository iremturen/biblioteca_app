part of '../review_presentation_imports.dart';

class ReviewSearchField extends StatelessWidget {
  const ReviewSearchField({super.key, required this.cubit});

  final ReviewCubit cubit;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.large.value,
      AppSpacing.medium.value,
      AppSpacing.large.value,
      0,
    ),
    child: CustomSearchBar(
      model: CustomSearchBarModel(
        controller: cubit.searchController,
        focusNode: cubit.searchFocusNode,
        hasFocus: cubit.state.searchHasFocus,
        hasText: cubit.state.searchHasText,
        hintText: AppStrings.reviewSearchHint,
        onChanged: cubit.updateSearchQuery,
        onClear: cubit.clearSearch,
      ),
    ),
  );
}
