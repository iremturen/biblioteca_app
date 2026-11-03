import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/author_reference.dart';
import '../cubit/author_detail_cubit.dart';
import '../cubit/author_detail_state.dart';
import '../widgets/author_bio_section.dart';
import '../widgets/author_profile_header.dart';
import '../widgets/author_works_list.dart';

class AuthorDetailPage extends StatelessWidget {
  const AuthorDetailPage({super.key, required this.reference});

  final AuthorReference reference;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: Center(
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: BlocBuilder<AuthorDetailCubit, AuthorDetailState>(
            builder: (context, state) {
              if (state.author == null &&
                  state.status == AuthorDetailStatus.loading) {
                return Center(
                  child: CustomLoading(
                    model: CustomLoadingModel(
                      size: AppLoadingSize.large.value,
                      color: AppColors.primary,
                    ),
                  ),
                );
              }
              if (state.author == null &&
                  state.status == AuthorDetailStatus.failure) {
                return StatusMessage(
                  message: state.errorMessage ?? AppStrings.authorDetailFailed,
                  onRetry: () =>
                      context.read<AuthorDetailCubit>().retryAuthor(),
                );
              }
              return _AuthorDetailContent(state: state);
            },
          ),
        ),
      ),
    );
  }
}

class _AuthorDetailContent extends StatelessWidget {
  const _AuthorDetailContent({required this.state});

  final AuthorDetailState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthorDetailCubit>();
    final author = state.author;
    final displayedAuthorName = author?.name.isNotEmpty == true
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.large.value,
                    children: [
                      AuthorProfileHeader(
                        reference: state.reference,
                        author: author,
                      ),
                      if (state.status == AuthorDetailStatus.failure)
                        StatusMessage(
                          message:
                              state.errorMessage ??
                              AppStrings.authorDetailFailed,
                          onRetry: cubit.retryAuthor,
                        )
                      else
                        AuthorBioSection(
                          bio: author?.bio,
                          isExpanded: state.isBioExpanded,
                          onExpandedChanged: (_) => cubit.toggleBioExpanded(),
                          birthDate: author?.birthDate,
                          deathDate: author?.deathDate,
                        ),
                      CustomText(
                        model: CustomTextModel(
                          text: AppStrings.authorWorksTitle,
                          fontSize: AppFontSize.large.value,
                          fontWeight: AppFontWeight.bold.value,
                        ),
                      ),
                    ],
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(top: AppSpacing.small.value),
                  sliver: SliverMainAxisGroup(
                    slivers: AuthorWorksList(
                      books: state.works,
                      authorName: displayedAuthorName,
                      isLoading: state.isLoadingWorks,
                      isLoadingMore: state.isLoadingMore,
                      hasReachedEnd: state.hasReachedEnd,
                      errorMessage: state.worksErrorMessage,
                      onRetry: cubit.retryWorks,
                      onRetryMore: cubit.loadMoreWorks,
                      onBookSelected: (book) => _openBookDetail(
                        context,
                        book,
                        state.reference,
                        displayedAuthorName,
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

  void _openBookDetail(
    BuildContext context,
    BookSummary book,
    AuthorReference author,
    String authorName,
  ) {
    context.pushNamed<void>(
      AppRoutes.bookDetailName,
      pathParameters: {'workId': book.workId},
      extra: BookSummary(
        workId: book.workId,
        title: book.title,
        authorNames: [authorName],
        authorKeys: [author.authorId],
        coverUrl: book.coverUrl,
        firstPublishYear: book.firstPublishYear,
      ),
    );
  }
}
