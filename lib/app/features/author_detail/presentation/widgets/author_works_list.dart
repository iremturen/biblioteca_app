import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../models/author_works_list_model.dart';
import 'author_works_content.dart';

class AuthorWorksList {
  const AuthorWorksList({
    required this.model,
    required this.onRetry,
    required this.onRetryMore,
    required this.onBookSelected,
  });

  final AuthorWorksListModel model;
  final VoidCallback onRetry;
  final VoidCallback onRetryMore;
  final ValueChanged<BookSummary> onBookSelected;

  List<Widget> slivers() => [
    SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.small.value),
        child: CustomText(
          model: CustomTextModel(
            text: AppStrings.authorWorksTitle,
            fontSize: AppFontSize.large.value,
            fontWeight: AppFontWeight.bold.value,
          ),
        ),
      ),
    ),
    ...AuthorWorksContent(
      model: model,
      onRetry: onRetry,
      onRetryMore: onRetryMore,
      onBookSelected: onBookSelected,
    ).slivers(),
  ];
}
