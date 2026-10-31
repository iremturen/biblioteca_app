import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../../library/presentation/widgets/library_book_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onSeeAllReading});

  final VoidCallback onSeeAllReading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          backgroundColor: theme.colorScheme.primary,
          actions: [
            CustomIcon(
              model: CustomIconModel(
                size: AppSizes.appBarNotificaitonIconSize,
                icon: CupertinoIcons.bell,
                color: theme.colorScheme.surface,
                tooltip: AppStrings.notifications,
                onPressed: () {},
              ),
            ),
          ],
          titleWidget: CustomText(
            model: CustomTextModel(
              text: AppStrings.appTitle,
              fontSize: AppFontSize.extraLarge.value,
              color: theme.colorScheme.surface,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<LibraryCubit, LibraryState>(
          builder: (context, state) {
            final readingBooks = state.currentlyReadingBooks.take(2).toList();
            return ListView(
              padding: EdgeInsets.fromLTRB(
                AppSizes.pagePadding,
                AppSizes.pagePadding,
                AppSizes.pagePadding,
                AppSizes.navBarContentClearance +
                    MediaQuery.viewPaddingOf(context).bottom,
              ),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      model: CustomTextModel(
                        text: AppStrings.libraryCurrentlyReading,
                        fontSize: AppFontSize.large.value,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: onSeeAllReading,
                      child: const CustomText(
                        model: CustomTextModel(text: AppStrings.librarySeeAll),
                      ),
                    ),
                  ],
                ),
                if (state.status == LibraryLoadStatus.loading &&
                    state.books.isEmpty)
                  const LinearProgressIndicator(
                    color: AppColors.primary,
                    backgroundColor: AppColors.softSage,
                  )
                else if (readingBooks.isEmpty &&
                    state.status == LibraryLoadStatus.failure)
                  StatusMessage(
                    message: state.errorMessage ?? AppStrings.libraryLoadFailed,
                    onRetry: context.read<LibraryCubit>().load,
                  )
                else if (readingBooks.isEmpty)
                  const StatusMessage(
                    message: AppStrings.libraryCurrentlyReadingEmpty,
                    messageColor: AppColors.warmGray,
                  )
                else
                  for (final book in readingBooks) ...[
                    SizedBox(height: AppSpacing.small.value),
                    LibraryBookCard(
                      book: book,
                      isBusy: state.isMutating,
                      onBookSelected: () => context.pushNamed<void>(
                        AppRoutes.bookDetailName,
                        pathParameters: {'workId': book.book.workId},
                        extra: book.book,
                      ),
                      onShelfSelected: (shelf) => context
                          .read<LibraryCubit>()
                          .updateShelf(book.book.workId, shelf),
                      onProgressSelected: (pages) => context
                          .read<LibraryCubit>()
                          .updateProgress(book.book.workId, pages.$1, pages.$2),
                      onRatingSelected: (_) {},
                      onNoteSelected: (_) {},
                      onRemove: () => context.read<LibraryCubit>().removeBook(
                        book.book.workId,
                      ),
                      showShelfActions: false,
                    ),
                  ],
              ],
            );
          },
        ),
      ),
    );
  }
}
