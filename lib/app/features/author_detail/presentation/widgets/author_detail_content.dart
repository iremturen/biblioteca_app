import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/navigation/book_navigation.dart';
import '../models/author_works_list_model.dart';
import '../cubit/author_detail_cubit.dart';
import '../cubit/author_detail_state.dart';
import 'author_summary.dart';
import 'author_works_list.dart';

class AuthorDetailContent extends StatelessWidget {
  final AuthorDetailState state;
  final ScrollController scrollController;

  const AuthorDetailContent({
    super.key,
    required this.state,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthorDetailCubit>();
    final author = state.author;
    final authorName = author?.name.isNotEmpty == true
        ? author!.name
        : state.reference.name;

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollUpdateNotification &&
            notification.metrics.axis == Axis.vertical &&
            notification.metrics.extentAfter <
                AppSizes.authorWorksPaginationThreshold) {
          cubit.loadMoreWorks();
        }
        return false;
      },
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.large.value,
              AppSpacing.large.value,
              AppSpacing.large.value,
              AppSizes.navBarContentClearance +
                  MediaQuery.viewPaddingOf(context).bottom,
            ),
            sliver: SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: AuthorSummary(
                    state: state,
                    onRetry: cubit.retryAuthor,
                    onBioExpanded: cubit.toggleBioExpanded,
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(
                    top: AppSpacing.extraLarge.value,
                  ),
                  sliver: SliverMainAxisGroup(
                    slivers: AuthorWorksList(
                      model: AuthorWorksListModel(
                        books: state.works,
                        authorName: authorName,
                        isLoading: state.isLoadingWorks,
                        isLoadingMore: state.isLoadingMore,
                        hasReachedEnd: state.hasReachedEnd,
                        errorMessage: state.worksErrorMessage,
                      ),
                      onRetry: cubit.retryWorks,
                      onRetryMore: cubit.loadMoreWorks,
                      onBookSelected: (book) => context.openBookDetail(
                        BookSummary(
                          workId: book.workId,
                          title: book.title,
                          authorNames: [authorName],
                          authorKeys: [state.reference.authorId],
                          coverUrl: book.coverUrl,
                          firstPublishYear: book.firstPublishYear,
                        ),
                      ),
                    ).slivers(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
}
}
