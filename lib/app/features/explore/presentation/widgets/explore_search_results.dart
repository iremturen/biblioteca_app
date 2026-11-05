import 'package:flutter/material.dart';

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
import '../cubit/explore_state.dart';

class ExploreSearchResults extends StatefulWidget {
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
  State<ExploreSearchResults> createState() => _ExploreSearchResultsState();
}

class _ExploreSearchResultsState extends State<ExploreSearchResults> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return switch (widget.state.searchStatus) {
      ExploreSearchStatus.idle => _message(
        AppStrings.exploreSearchMinCharacters,
      ),
      ExploreSearchStatus.waiting ||
      ExploreSearchStatus.loading => _loading(context),
      ExploreSearchStatus.empty => _message(AppStrings.exploreSearchEmpty),
      ExploreSearchStatus.failure => _message(
        widget.state.searchErrorMessage ?? AppStrings.exploreSearchFailed,
        onRetry: widget.onRetry,
      ),
      ExploreSearchStatus.success => _results(context),
    };
  }

  Widget _results(BuildContext context) {
    final state = widget.state;
    final hasFooter = state.isLoadingMore || state.loadMoreError;
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollUpdateNotification &&
                notification.metrics.axis == Axis.vertical &&
                notification.metrics.extentAfter <
                    AppSizes.exploreSearchPaginationThreshold) {
              widget.onLoadMore();
            }
            return false;
          },
          child: ListView.builder(
            controller: _scrollController,
            padding: EdgeInsets.only(
              left: AppSpacing.medium.value,
              right: AppSpacing.medium.value,
              bottom:
                  AppSizes.navBarContentClearance +
                  MediaQuery.viewPaddingOf(context).bottom,
            ),
            itemCount: state.searchBooks.length + (hasFooter ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= state.searchBooks.length) {
                if (state.isLoadingMore) {
                  return _loading(context, compact: true);
                }
                return Center(
                  child: CustomTextButton(
                    model: CustomTextButtonModel(
                      text: AppStrings.profileRetry,
                      onPressed: widget.onLoadMore,
                      fontSize: AppFontSize.small.value,
                    ),
                  ),
                );
              }
              final book = state.searchBooks[index];
              return BookListCard(
                book: book,
                onTap: () => widget.onBookSelected(book),
              );
            },
          ),
        ),
        Positioned(
          right: AppSpacing.large.value,
          bottom:
              AppSizes.navBarContentClearance +
              MediaQuery.viewPaddingOf(context).bottom,
          child: ScrollToTopButton(
            onPressed: () {
              if (!_scrollController.hasClients) return;
              _scrollController.animateTo(
                0,
                duration: const Duration(
                  milliseconds: AppSizes.scrollToTopAnimationMilliseconds,
                ),
                curve: Curves.easeOutCubic,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _loading(BuildContext context, {bool compact = false}) {
    final size = compact
        ? AppLoadingSize.small.value
        : AppLoadingSize.medium.value;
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
