import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/status_message.dart';
import '../../domain/models/book_summary.dart';
import '../cubit/explore_cubit.dart';

class CategoryBooksSheet extends StatelessWidget {
  const CategoryBooksSheet({
    super.key,
    required this.title,
    required this.subjectKeys,
    required this.onBookSelected,
  });

  final String title;
  final List<String> subjectKeys;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FractionallySizedBox(
      heightFactor: AppSizes.exploreCategorySheetHeightFactor,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(AppSpacing.medium.value),
            child: Row(
              children: [
                Expanded(
                  child: CustomText(
                    model: CustomTextModel(
                      text: title,
                      fontSize: AppFontSize.large.value,
                      fontWeight: AppFontWeight.bold.value,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const CustomIcon(
                    model: CustomIconModel(
                      icon: Icons.close,
                      color: AppColors.charcoal,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<ExploreCubit, ExploreState>(
              builder: (context, state) => switch (state.categoryBooksStatus) {
                ExploreCategoryBooksStatus.initial ||
                ExploreCategoryBooksStatus.loading => Center(
                  child: CustomLoading(
                    model: CustomLoadingModel(
                      size: AppLoadingSize.medium.value,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                ExploreCategoryBooksStatus.success => ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.medium.value,
                  ),
                  itemCount: state.categoryBooks.length,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (context, index) => _CategoryBookRow(
                    book: state.categoryBooks[index],
                    onTap: () => onBookSelected(state.categoryBooks[index]),
                  ),
                ),
                ExploreCategoryBooksStatus.empty => const StatusMessage(
                  message: AppStrings.exploreCategoryBooksEmpty,
                ),
                ExploreCategoryBooksStatus.failure => StatusMessage(
                  message:
                      state.categoryBooksErrorMessage ??
                      AppStrings.exploreCategoryBooksFailed,
                  onRetry: () => context.read<ExploreCubit>().loadCategoryBooks(
                    subjectKeys,
                  ),
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryBookRow extends StatelessWidget {
  const _CategoryBookRow({required this.book, required this.onTap});

  final BookSummary book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(vertical: AppSpacing.small.value),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(AppBorderRadius.small.value),
        child: SizedBox(
          width: AppSizes.exploreCategoryBookCoverWidth,
          height: AppSizes.exploreCategoryBookCoverHeight,
          child: book.coverUrl == null
              ? _coverPlaceholder(theme)
              : CachedNetworkImage(
                  imageUrl: book.coverUrl!,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => _coverPlaceholder(theme),
                ),
        ),
      ),
      title: CustomText(
        model: CustomTextModel(
          text: book.title,
          maxLines: AppSizes.exploreCategoryBookTitleMaxLines,
          overflow: TextOverflow.ellipsis,
          fontSize: AppFontSize.medium.value,
          fontWeight: AppFontWeight.medium.value,
        ),
      ),
      subtitle: CustomText(
        model: CustomTextModel(
          text: book.authorNames.isEmpty
              ? AppStrings.exploreUnknownAuthor
              : book.authorNames.join(', '),
          maxLines: AppSizes.exploreBookTitleMaxLines,
          overflow: TextOverflow.ellipsis,
          fontSize: AppFontSize.small.value,
          color: AppColors.warmGray,
        ),
      ),
    );
  }

  Widget _coverPlaceholder(ThemeData theme) => CustomContainer(
    model: CustomContainerModel(
      color: theme.colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: CustomIcon(
        model: CustomIconModel(
          icon: Icons.menu_book,
          size: AppSizes.exploreCategoryImagePlaceholderIconSize,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}
