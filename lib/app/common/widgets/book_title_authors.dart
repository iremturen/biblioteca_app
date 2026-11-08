import 'package:flutter/material.dart';

import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_strings.dart';
import '../domain/models/book_summary.dart';

/// Displays a book title and its author names with shared overflow behavior.
class BookTitleAuthors extends StatelessWidget {
  const BookTitleAuthors({
    super.key,
    required this.book,
    required this.titleStyle,
    required this.authorStyle,
    required this.titleMaxLines,
    required this.spacing,
    this.onTitleTap,
  });

  final BookSummary book;
  final TextStyle titleStyle;
  final TextStyle authorStyle;
  final int titleMaxLines;
  final double spacing;
  final VoidCallback? onTitleTap;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: spacing,
    children: [
      InkWell(
        onTap: onTitleTap,
        child: CustomText(
          model: CustomTextModel(
            text: book.title,
            maxLines: titleMaxLines,
            overflow: TextOverflow.ellipsis,
            style: titleStyle,
          ),
        ),
      ),
      CustomText(
        model: CustomTextModel(
          text: book.authorNames.isEmpty
              ? AppStrings.exploreUnknownAuthor
              : book.authorNames.join(', '),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: authorStyle,
        ),
      ),
    ],
  );
}
