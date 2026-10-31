import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../cubit/book_detail_cubit.dart';
import '../cubit/book_detail_state.dart';
import '../widgets/book_detail_header.dart';
import '../widgets/book_detail_section.dart';
import '../widgets/book_detail_subjects.dart';
import '../../../../common/widgets/expandable_text.dart';
import '../widgets/more_books_by_author_button.dart';

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({super.key, required this.workId, this.summary});

  final String workId;
  final BookSummary? summary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: BlocBuilder<BookDetailCubit, BookDetailState>(
        builder: (context, state) {
          if (state.summary == null &&
              state.status == BookDetailStatus.loading) {
            return Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.large.value,
                  color: AppColors.primary,
                ),
              ),
            );
          }
          if (state.summary == null &&
              state.status == BookDetailStatus.failure) {
            return StatusMessage(
              message: state.errorMessage ?? AppStrings.bookDetailFailed,
              onRetry: () => _load(context),
            );
          }
          return _BookDetailContent(
            state: state,
            onRetry: () => _load(context),
            onAuthorSelected: (author) => _openAuthorDetail(context, author),
          );
        },
      ),
    );
  }

  void _load(BuildContext context) {
    context.read<BookDetailCubit>().load(workId, summary: summary);
  }

  void _openAuthorDetail(BuildContext context, AuthorReference author) {
    context.pushNamed<void>(
      AppRoutes.authorDetailName,
      pathParameters: {'authorId': author.authorId},
      extra: author,
    );
  }
}

class _BookDetailContent extends StatelessWidget {
  const _BookDetailContent({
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
    final title = detail?.title.isNotEmpty == true
        ? detail!.title
        : summary?.title ?? AppStrings.exploreUntitledBook;
    final subjects = detail?.subjects ?? const <String>[];
    final firstPublishDate =
        detail?.firstPublishDate ?? summary?.firstPublishYear?.toString();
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

    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      children: [
        BookDetailHeader(
          title: title,
          authors: authors,
          onAuthorSelected: onAuthorSelected,
          coverUrl: detail?.coverUrl ?? summary?.coverUrl,
          firstPublishDate: firstPublishDate,
        ),
        if (summary != null || detail != null) ...[
          SizedBox(height: AppSpacing.medium.value),
          BlocBuilder<LibraryCubit, LibraryState>(
            builder: (context, libraryState) {
              final bookId = summary?.workId ?? detail!.workId;
              LibraryBook? savedBook;
              for (final libraryBook in libraryState.books) {
                if (libraryBook.book.workId == bookId) {
                  savedBook = libraryBook;
                  break;
                }
              }
              final book =
                  summary ??
                  BookSummary(
                    workId: detail!.workId,
                    title: detail.title,
                    authorNames: authorNames,
                    authorKeys: detail.authorKeys,
                    coverUrl: detail.coverUrl,
                    firstPublishYear: int.tryParse(
                      detail.firstPublishDate?.substring(0, 4) ?? '',
                    ),
                  );

              return MenuAnchor(
                style: const MenuStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.transparent),
                  shadowColor: WidgetStatePropertyAll(Colors.transparent),
                  elevation: WidgetStatePropertyAll(0),
                  padding: WidgetStatePropertyAll(EdgeInsets.zero),
                ),
                menuChildren: [
                  DecoratedBox(
                    position: DecorationPosition.foreground,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppBorderRadius.extraLarge.value,
                      ),
                      border: Border.all(
                        color: AppColors.borderGray.withValues(alpha: 0.8),
                        width: 0.8,
                      ),
                    ),
                    child: LiquidGlassLite(
                      shape: LiquidGlassShape.continuousRoundedRectangle(
                        cornerRadius: AppBorderRadius.extraLarge.value,
                      ),
                      specular: const LiquidGlassLight.specular(
                        thickness: 6,
                        intensity: 1.35,
                        color: Colors.white,
                      ),
                      glow: const LiquidGlassLight.glow(
                        thickness: 12,
                        intensity: 0.7,
                        color: Colors.white,
                      ),
                      borderAlpha: 0.9,
                      blur: 18,
                      magnification: 1.04,
                      color: const Color(0x99FCFBF7),
                      child: SizedBox(
                        width: 220,
                        child: Padding(
                          padding: EdgeInsets.all(AppSpacing.tiny.value),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (final shelf in LibraryShelfStatus.values)
                                _ShelfMenuButton(
                                  label: _shelfLabel(shelf),
                                  onPressed: libraryState.isMutating
                                      ? null
                                      : () => context
                                            .read<LibraryCubit>()
                                            .saveBook(book, shelf),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                builder: (context, controller, child) => SizedBox(
                  width: double.infinity,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(
                      AppBorderRadius.large.value,
                    ),
                    onTap: libraryState.isMutating
                        ? null
                        : () => controller.isOpen
                              ? controller.close()
                              : controller.open(),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(
                          AppBorderRadius.large.value,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.medium.value,
                          vertical: AppSpacing.small.value,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: AppSpacing.small.value,
                          children: [
                            Icon(
                              savedBook == null
                                  ? Icons.bookmark_add_outlined
                                  : Icons.bookmark_added_outlined,
                              color: AppColors.white,
                            ),
                            Text(
                              savedBook == null
                                  ? AppStrings.libraryAddToLibrary
                                  : '${AppStrings.libraryInMyLibrary} · ${_shelfLabel(savedBook.shelf)}',
                              style: const TextStyle(color: AppColors.white),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: AppColors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
        if (state.status == BookDetailStatus.loading) ...[
          SizedBox(height: AppSpacing.large.value),
          Center(
            child: CustomLoading(
              model: CustomLoadingModel(
                size: AppLoadingSize.small.value,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
        if (state.status == BookDetailStatus.failure) ...[
          SizedBox(height: AppSpacing.medium.value),
          StatusMessage(
            message: state.errorMessage ?? AppStrings.bookDetailFailed,
            onRetry: onRetry,
          ),
        ],
        if (state.status == BookDetailStatus.success) ...[
          SizedBox(height: AppSpacing.large.value),
          BookDetailSection(
            title: AppStrings.bookDetailAbout,
            child: ExpandableText(
              text: detail?.description ?? AppStrings.bookDetailNoDescription,
            ),
          ),
          SizedBox(height: AppSpacing.large.value),
          BookDetailSubjects(subjects: subjects),
          SizedBox(height: AppSpacing.large.value),
          MoreBooksByAuthorButton(
            authors: authors,
            onAuthorSelected: onAuthorSelected,
          ),
        ],
      ],
    );
  }

  String _shelfLabel(LibraryShelfStatus shelf) => switch (shelf) {
    LibraryShelfStatus.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading => AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished => AppStrings.libraryShelfFinished,
  };
}

class _ShelfMenuButton extends StatelessWidget {
  const _ShelfMenuButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => MenuItemButton(
    onPressed: onPressed,
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(38)),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
      ),
      foregroundColor: const WidgetStatePropertyAll(AppColors.charcoal),
      textStyle: WidgetStatePropertyAll(
        Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: AppFontSize.regular.value,
          fontWeight: AppFontWeight.medium.value,
        ),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        ),
      ),
    ),
    child: Align(alignment: Alignment.centerLeft, child: Text(label)),
  );
}
