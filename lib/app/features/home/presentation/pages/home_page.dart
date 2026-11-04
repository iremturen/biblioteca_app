import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_scaffold.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../widgets/annual_reading_goal_card.dart';
import '../widgets/home_currently_reading_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onSeeAllReading});

  final VoidCallback onSeeAllReading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScaffold(
      constrainBody: true,
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          backgroundColor: theme.colorScheme.primary,
          centerTitle: true,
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
          builder: (context, libraryState) {
            final currentYear = DateTime.now().year;
            final booksCompleted = libraryState.finishedBooksInYear(
              currentYear,
            );

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.large.value,
                AppSpacing.large.value,
                AppSpacing.large.value,
                AppSizes.navBarContentClearance +
                    MediaQuery.viewPaddingOf(context).bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.large.value,
                children: [
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, profileState) => AnnualReadingGoalCard(
                      goal: profileState.annualReadingGoal,
                      booksCompleted: booksCompleted,
                      year: currentYear,
                    ),
                  ),
                  HomeCurrentlyReadingSection(
                    state: libraryState,
                    onSeeAll: onSeeAllReading,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
