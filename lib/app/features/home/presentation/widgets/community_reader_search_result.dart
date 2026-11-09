part of '../home_presentation_imports.dart';

class CommunityReaderSearchResult extends StatelessWidget {
  const CommunityReaderSearchResult({
    super.key,
    required this.reader,
    required this.displayName,
    required this.hasPhoto,
    required this.onTap,
  });

  final ReaderProfilePreview reader;
  final String displayName;
  final bool hasPhoto;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final photoBytes = reader.photoBytes;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: <bool, Widget Function()>{
        true: () => CircleAvatar(
          backgroundColor: AppColors.softSage,
          foregroundImage: MemoryImage(photoBytes!),
        ),
        false: () => const CircleAvatar(
          backgroundColor: AppColors.softSage,
          child: CustomIcon(model: CustomIconModel(icon: Icons.person)),
        ),
      }[hasPhoto]!(),
      title: CustomText(model: CustomTextModel(text: displayName)),
      subtitle: CustomText(
        model: CustomTextModel(
          text: '@${reader.username}',
          fontSize: AppFontSize.small.value,
          color: AppColors.warmGray,
        ),
      ),
      trailing: const CustomIcon(
        model: CustomIconModel(icon: Icons.chevron_right),
      ),
      onTap: onTap,
    );
  }
}
