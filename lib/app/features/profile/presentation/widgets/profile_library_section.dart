import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/navigation/book_navigation.dart';
import '../../../../common/widgets/book_cover.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../library/presentation/cubit/library_state.dart';

class ProfileLibrarySection extends StatelessWidget {
  const ProfileLibrarySection({super.key, required this.state});

  static const _shelves = <LibraryFilter>[
    LibraryFilter.wantToRead,
    LibraryFilter.reading,
    LibraryFilter.finished,
  ];

  final LibraryState state;

  static String _shelfLabel(LibraryFilter filter) => switch (filter) {
    LibraryFilter.wantToRead => AppStrings.libraryFilterWantToRead,
    LibraryFilter.reading => AppStrings.libraryFilterReading,
    LibraryFilter.finished => AppStrings.libraryFilterFinished,
    LibraryFilter.all => AppStrings.libraryFilterAll,
  };

  @override
  Widget build(BuildContext context) {
    final isLoading = state.status == LibraryLoadStatus.loading;
    final placeholder = <bool, Widget>{
      true: CustomLoading(
        model: CustomLoadingModel(
          size: AppLoadingSize.large.value,
          color: AppColors.primary,
        ),
      ),
      false: const CustomText(
        model: CustomTextModel(
          text: AppStrings.profileLibraryEmpty,
          color: AppColors.warmGray,
        ),
      ),
    }[isLoading]!;

    final shelves = <Widget>[
      for (final shelf in _shelves)
        _ShelfRow(label: _shelfLabel(shelf), books: state.booksFor(shelf)),
    ];

    return <bool, Widget>{
      true: Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: Center(child: placeholder),
      ),
      false: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.large.value,
        children: shelves,
      ),
    }[state.books.isEmpty]!;
  }
}

class _ShelfRow extends StatelessWidget {
  const _ShelfRow({required this.label, required this.books});

  static const _minTileWidth = 96.0;
  static const _maxTileWidth = 140.0;
  static const _tileWidthFactor = 0.28;
  static const _coverAspectRatio = 1.5;
  static const _textLineHeight = 1.4;

  final String label;
  final List<LibraryBook> books;

  @override
  Widget build(BuildContext context) {
    final edge = AppSpacing.large.value;
    final textScaler = MediaQuery.textScalerOf(context);
    final textHeight =
        textScaler.scale(AppFontSize.small.value) * _textLineHeight +
        textScaler.scale(AppFontSize.tiny.value) * _textLineHeight +
        AppSpacing.tiny.value;

    final list = LayoutBuilder(
      builder: (context, constraints) {
        final tileWidth = (constraints.maxWidth * _tileWidthFactor).clamp(
          _minTileWidth,
          _maxTileWidth,
        );
        final tileHeight =
            tileWidth * _coverAspectRatio + AppSpacing.small.value + textHeight;

        return SizedBox(
          height: tileHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: edge),
            itemCount: books.length,
            separatorBuilder: (_, _) =>
                SizedBox(width: AppSpacing.compact.value),
            itemBuilder: (context, index) => SizedBox(
              width: tileWidth,
              child: _LibraryBookTile(book: books[index]),
            ),
          ),
        );
      },
    );

    return <bool, Widget>{
      true: const SizedBox.shrink(),
      false: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.compact.value,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Row(
              spacing: AppSpacing.small.value,
              children: [
                CustomText(
                  model: CustomTextModel(
                    text: label,
                    fontSize: AppFontSize.medium.value,
                    fontWeight: AppFontWeight.bold.value,
                  ),
                ),
                CustomText(
                  model: CustomTextModel(
                    text: '${books.length}',
                    fontSize: AppFontSize.regular.value,
                    color: AppColors.warmGray,
                  ),
                ),
              ],
            ),
          ),
          list,
        ],
      ),
    }[books.isEmpty]!;
  }
}

class _LibraryBookTile extends StatelessWidget {
  const _LibraryBookTile({required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final summary = book.book;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.small.value,
      children: [
        Expanded(
          child: BookCover(
            imageUrl: summary.coverUrl,
            width: double.infinity,
            borderRadius: AppBorderRadius.medium.value,
            boxShadow: const [
              BoxShadow(
                color: AppColors.coverShadow,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
            onTap: () => context.openBookDetail(summary),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.tiny.value,
          children: [
            CustomText(
              model: CustomTextModel(
                text: summary.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontSize: AppFontSize.small.value,
                fontWeight: AppFontWeight.bold.value,
              ),
            ),
            CustomText(
              model: CustomTextModel(
                text: summary.authorNames.isEmpty
                    ? AppStrings.exploreUnknownAuthor
                    : summary.authorNames.join(', '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontSize: AppFontSize.tiny.value,
                color: AppColors.warmGray,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
