part of '../common_widgets_imports.dart';

class ReadingGoalNumberField extends StatelessWidget {
  const ReadingGoalNumberField({
    super.key,
    required this.input,
    required this.inputRevision,
    required this.onChanged,
  });

  final String input;
  final int inputRevision;
  final ValueChanged<String> onChanged;

  static OutlineInputBorder _border(BorderSide side) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
    borderSide: side,
  );

  @override
  Widget build(BuildContext context) => SizedBox(
    width: AppSizes.readingGoalFieldWidth,
    child: CustomTextField(
      key: ValueKey(inputRevision),
      model: CustomTextFieldModel(
        initialValue: input,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.done,
        textAlign: TextAlign.center,
        maxLength: AppSizes.readingGoalFieldMaxLength,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: onChanged,
        textAlignVertical: TextAlignVertical.center,
        textStyle: TextStyle(
          fontSize: AppSizes.readingGoalNumberFontSize,
          fontWeight: AppFontWeight.bold.value,
          color: AppColors.charcoal,
          height: AppSizes.readingGoalNumberLineHeight,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.searchField,
          counterText: '',
          contentPadding: EdgeInsets.symmetric(
            vertical: AppSpacing.small.value,
          ),
          border: _border(BorderSide.none),
          enabledBorder: _border(BorderSide.none),
          focusedBorder: _border(const BorderSide(color: AppColors.primary)),
        ),
      ),
    ),
  );
}
