import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_border_width.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_field_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import 'app_dialog_actions.dart';
import 'app_dialog_shell.dart';
import 'custom_header.dart';

class BookNoteDialog extends StatelessWidget {
  const BookNoteDialog({
    super.key,
    required this.bookTitle,
    required this.maxLength,
    this.note,
  });

  final String bookTitle;
  final String? note;
  final int maxLength;

  static Future<String?> show(
    BuildContext context, {
    required String bookTitle,
    String? note,
    required int maxLength,
  }) => showDialog<String>(
    context: context,
    builder: (_) =>
        BookNoteDialog(bookTitle: bookTitle, note: note, maxLength: maxLength),
  );

  @override
  Widget build(BuildContext context) {
    var noteInput = note ?? '';
    return StatefulBuilder(
      builder: (context, setState) => AppDialogShell(
        children: [
          CustomHeader(
            title: AppStrings.libraryNoteTitle,
            subtitle: bookTitle,
            alignment: TextAlign.center,
            titleFontSize: Theme.of(context).textTheme.bodyMedium?.fontSize,
            titleFontWeight: AppFontWeight.medium.value,
            titleColor: AppColors.warmGray,
            subtitleFontSize: Theme.of(
              context,
            ).textTheme.headlineSmall?.fontSize,
            subtitleFontWeight: AppFontWeight.bold.value,
            subtitleColor: AppColors.charcoal,
          ),
          SizedBox(height: AppSpacing.large.value),
          CustomTextField(
            model: CustomTextFieldModel(
              initialValue: noteInput,
              minLines: AppSizes.noteFieldMinLines,
              maxLines: AppSizes.noteFieldMaxLines,
              maxLength: maxLength,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (value) => setState(() => noteInput = value),
              decoration: InputDecoration(
                hintText: AppStrings.libraryNoteHint,
                filled: true,
                fillColor: AppColors.background,
                alignLabelWithHint: true,
                contentPadding: EdgeInsets.all(AppSpacing.medium.value),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppBorderRadius.large.value,
                  ),
                  borderSide: const BorderSide(color: AppColors.borderGray),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppBorderRadius.large.value,
                  ),
                  borderSide: BorderSide(
                    color: AppColors.primary,
                    width: AppBorderWidth.normal.value,
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: CustomText(
              model: CustomTextModel(
                text: AppStrings.libraryNotePrivacy,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.warmGray),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.large.value),
          AppDialogActions(
            cancelLabel: AppStrings.libraryProgressCancel,
            confirmContent: const CustomText(
              model: CustomTextModel(text: AppStrings.libraryNoteSave),
            ),
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: () => Navigator.of(context).pop(noteInput.trim()),
          ),
        ],
      ),
    );
  }
}
