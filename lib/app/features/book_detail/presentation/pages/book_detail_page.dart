import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/liquid_glass_menu.dart';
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
    return CustomScaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: BlocBuilder<BookDetailCubit, BookDetailState>(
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
                onAuthorSelected: (author) =>
                    _openAuthorDetail(context, author),
              );
            },
          ),
        ),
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

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  final book = detail == null
                      ? summary!
                      : detail.toSummary(carried: summary);

                  return LiquidGlassMenu(
                    menuWidth: AppSizes.bookDetailShelfMenuWidth,
                    menuChildren: [
                      for (final shelf in LibraryShelfStatus.values)
                        LiquidGlassMenuItem(
                          label: _shelfLabel(shelf),
                          onPressed: libraryState.isMutating
                              ? null
                              : () => context.read<LibraryCubit>().saveBook(
                                  book,
                                  shelf,
                                ),
                        ),
                    ],
                    triggerBuilder: (context, controller) => SizedBox(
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
                                CustomIcon(
                                  model: CustomIconModel(
                                    icon: savedBook == null
                                        ? Icons.bookmark_add_outlined
                                        : Icons.bookmark_added_outlined,
                                    color: AppColors.white,
                                  ),
                                ),
                                CustomText(
                                  model: CustomTextModel(
                                    text: savedBook == null
                                        ? AppStrings.libraryAddToLibrary
                                        : '${AppStrings.libraryInMyLibrary} · ${_shelfLabel(savedBook.shelf)}',
                                    color: AppColors.white,
                                  ),
                                ),
                                const CustomIcon(
                                  model: CustomIconModel(
                                    icon: Icons.keyboard_arrow_down_rounded,
                                    color: AppColors.white,
                                  ),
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.large.value,
                children: [
                  BookDetailSection(
                    title: AppStrings.bookDetailAbout,
                    child: ExpandableText(
                      text:
                          detail?.description ??
                          AppStrings.bookDetailNoDescription,
                      expanded: state.isDescriptionExpanded,
                      onExpandedChanged: (_) =>
                          context.read<BookDetailCubit>().toggleDescription(),
                    ),
                  ),
                  BookDetailSubjects(subjects: subjects),
                  MoreBooksByAuthorButton(
                    authors: authors,
                    onAuthorSelected: onAuthorSelected,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _shelfLabel(LibraryShelfStatus shelf) => switch (shelf) {
    LibraryShelfStatus.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading => AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished => AppStrings.libraryShelfFinished,
  };
}
