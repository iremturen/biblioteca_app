part of '../review_presentation_imports.dart';

class ReviewBookActions extends StatelessWidget {
  const ReviewBookActions({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onEditNote,
    required this.onEditRating,
    required this.onDelete,
  });

  final LibraryBook book;
  final bool isBusy;
  final VoidCallback onEditNote;
  final VoidCallback onEditRating;
  final VoidCallback onDelete;

  static const double _menuWidth = AppSizes.reviewOptionsMenuWidth;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReviewCubit>();
    return LiquidGlassMenu(
      menuWidth: _menuWidth,
      alignment: AlignmentDirectional.bottomEnd,
      alignmentOffset: const Offset(-_menuWidth, 0),
      menuChildren: [
        ...cubit.ratingMenuItems(book, isBusy, onEditRating),
        LiquidGlassMenuItem(
          label: cubit.noteMenuLabel(book),
          icon: CupertinoIcons.pencil,
          onPressed: isBusy ? null : onEditNote,
        ),
        LiquidGlassMenuItem(
          label: AppStrings.profileDeleteReview,
          icon: CupertinoIcons.trash,
          onPressed: isBusy ? null : onDelete,
        ),
      ],
      triggerBuilder: (context, controller) => IconButton(
        tooltip: AppStrings.reviewEdit,
        onPressed: cubit.menuToggleAction(isBusy, controller),
        icon: const CustomIcon(
          model: CustomIconModel(icon: CupertinoIcons.ellipsis_vertical),
        ),
        color: AppColors.charcoal,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
