import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/expandable_text.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../cubit/book_detail_cubit.dart';
import '../cubit/book_detail_state.dart';
import 'book_detail_header.dart';
import 'book_detail_library_button.dart';
import 'book_detail_section.dart';
import 'book_detail_subjects.dart';
import 'more_books_by_author.dart';

class BookDetailContent extends StatelessWidget {
  const BookDetailContent({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onAuthorSelected,
  });

  final BookDetailState state;
  final VoidCallback onRetry;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    final summary = state.summary;
    final detail = state.detail;
    final authorNames = summary?.authorNames ?? const <String>[];
    final authorKeys = detail?.authorKeys.isNotEmpty == true
        ? detail!.authorKeys
        : summary?.authorKeys ?? const <String>[];
    final authors = [
      for (var index = 0; index < authorNames.length; index++)
        AuthorReference(
          authorId: index < authorKeys.length ? authorKeys[index] : '',
          name: authorNames[index],
        ),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        spacing: AppSpacing.medium.value,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BookDetailHeader(
            title: detail?.title.isNotEmpty == true
                ? detail!.title
                : summary?.title ?? AppStrings.exploreUntitledBook,
            authors: authors,
            onAuthorSelected: onAuthorSelected,
            coverUrl: detail?.coverUrl ?? summary?.coverUrl,
            firstPublishDate:
                detail?.firstPublishDate ??
                summary?.firstPublishYear?.toString(),
          ),
          if (summary != null || detail != null)
            BookDetailLibraryButton(summary: summary, detail: detail),
          if (state.status == BookDetailStatus.loading)
            Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          if (state.status == BookDetailStatus.failure)
            StatusMessage(
              message: state.errorMessage ?? AppStrings.bookDetailFailed,
              onRetry: onRetry,
            ),
          
          if (state.status == BookDetailStatus.success) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.large.value,
              children: [
                BookDetailSection(
                  title: AppStrings.bookDetailAbout,
                  child: ExpandableText(
                    text: detail?.description ??
                        AppStrings.bookDetailNoDescription,
                    maxLines: AppSizes.expandableTextPreviewMaxLines,
                    expanded: state.isDescriptionExpanded,
                    onExpandedChanged: (_) => context
                        .read<BookDetailCubit>()
                        .toggleDescription(),
                  ),
                ),
                BookDetailSubjects(subjects: detail?.subjects ?? const []),
                MoreBooksByAuthorButton(
                  authors: authors,
                  onAuthorSelected: onAuthorSelected,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
