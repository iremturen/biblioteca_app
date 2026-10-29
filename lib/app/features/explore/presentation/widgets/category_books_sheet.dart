import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_border_width.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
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
import '../../domain/models/book_summary.dart';

class CategoryBooksSheet extends StatefulWidget {
  const CategoryBooksSheet({
    super.key,
    required this.title,
    required this.loadBooks,
  });

  final String title;
  final Future<Result<List<BookSummary>>> Function() loadBooks;

  @override
  State<CategoryBooksSheet> createState() => _CategoryBooksSheetState();
}

class _CategoryBooksSheetState extends State<CategoryBooksSheet> {
  late Future<Result<List<BookSummary>>> _booksFuture;

  @override
  void initState() {
    super.initState();
    _booksFuture = widget.loadBooks();
  }

  void _retry() {
    setState(() => _booksFuture = widget.loadBooks());
  }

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
                      text: widget.title,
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
            child: FutureBuilder<Result<List<BookSummary>>>(
              future: _booksFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return Center(
                    child: CustomLoading(
                      model: CustomLoadingModel(
                        size: AppLoadingSize.medium.value,
                        color: AppColors.primary,
                      ),
                    ),
                  );
                }
                final result = snapshot.data;
                if (result == null) return _buildFailure(null);
                return switch (result) {
                  Error(failure: final failure) => _buildFailure(
                    FailureMessage.of(failure),
                  ),
                  Success(value: final books) =>
                    books.isEmpty
                        ? Center(
                            child: CustomText(
                              model: CustomTextModel(
                                text: AppStrings.exploreCategoryBooksEmpty,
                                fontSize: AppFontSize.medium.value,
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.medium.value,
                            ),
                            itemCount: books.length,
                            separatorBuilder: (_, _) =>
                                Divider(height: AppBorderWidth.normal.value),
                            itemBuilder: (context, index) =>
                                _CategoryBookRow(book: books[index]),
                          ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFailure(String? message) => Center(
    child: Padding(
      padding: EdgeInsets.all(AppSpacing.large.value),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomText(
            model: CustomTextModel(
              text: message ?? AppStrings.exploreCategoryBooksFailed,
              fontSize: AppFontSize.medium.value,
              textAlign: TextAlign.center,
            ),
          ),
          TextButton(
            onPressed: _retry,
            child: CustomText(
              model: CustomTextModel(
                text: AppStrings.profileRetry,
                fontSize: AppFontSize.small.value,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _CategoryBookRow extends StatelessWidget {
  const _CategoryBookRow({required this.book});

  final BookSummary book;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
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
