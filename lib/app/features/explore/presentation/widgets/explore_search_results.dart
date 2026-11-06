import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/book_list_card.dart';
import '../../../../common/widgets/scroll_to_top_button.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../cubit/explore_cubit.dart';

class ExploreSearchResults extends StatelessWidget {
  const ExploreSearchResults({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onLoadMore,
    required this.onBookSelected,
  });

  final ExploreState state;
  final VoidCallback onRetry;
  final VoidCallback onLoadMore;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) => <ExploreSearchView, Widget>{
    ExploreSearchView.idle: _message(AppStrings.exploreSearchMinCharacters),
    ExploreSearchView.loading: _loading(context),
    ExploreSearchView.empty: _message(AppStrings.exploreSearchEmpty),
    ExploreSearchView.failure: _message(
      state.searchErrorMessage ?? AppStrings.exploreSearchFailed,
      onRetry: onRetry,
    ),
    ExploreSearchView.success: _results(context),
  }[state.searchView]!;

  Widget _results(BuildContext context) {
    final cubit = context.read<ExploreCubit>();
    final scrollController = cubit.searchResultsScrollController;
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: cubit.onSearchScroll,
          child: ListView.builder(
            controller: scrollController,
            padding: EdgeInsets.only(
              left: AppSpacing.medium.value,
              right: AppSpacing.medium.value,
              bottom:
                  AppSizes.navBarContentClearance +
                  MediaQuery.viewPaddingOf(context).bottom,
            ),
            itemCount: state.searchListItemCount,
            itemBuilder: (context, index) =>
                <ExploreSearchListItemView, Widget>{
                  ExploreSearchListItemView.book: BookListCard(
                    book:
                        state.searchBookAt(index) ??
                        const BookSummary(
                          workId: '',
                          title: '',
                          authorNames: [],
                        ),
                    onTap: () => onBookSelected(state.searchBooks[index]),
                  ),
                  ExploreSearchListItemView.loadingFooter: _loading(
                    context,
                    compact: true,
                  ),
                  ExploreSearchListItemView.errorFooter: Center(
                    child: CustomTextButton(
                      model: CustomTextButtonModel(
                        text: AppStrings.profileRetry,
                        onPressed: onLoadMore,
                        fontSize: AppFontSize.small.value,
                      ),
                    ),
                  ),
                }[state.searchListItemView(index)]!,
          ),
        ),
        Positioned(
          right: AppSpacing.large.value,
          bottom:
              AppSizes.navBarContentClearance +
              MediaQuery.viewPaddingOf(context).bottom,
          child: ScrollToTopButton(onPressed: cubit.scrollSearchToTop),
        ),
      ],
    );
  }

  Widget _loading(BuildContext context, {bool compact = false}) {
    final size = <bool, double>{
      true: AppLoadingSize.small.value,
      false: AppLoadingSize.medium.value,
    }[compact]!;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: CustomLoading(
          model: CustomLoadingModel(size: size, color: AppColors.primary),
        ),
      ),
    );
  }

  Widget _message(String message, {VoidCallback? onRetry}) {
    return StatusMessage(
      message: message,
      onRetry: onRetry,
      messageColor: AppColors.warmGray,
    );
  }
}
