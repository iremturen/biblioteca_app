import 'package:flutter/material.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../review/domain/models/reader_profile_preview.dart';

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
          child: Icon(Icons.person),
        ),
      }[hasPhoto]!(),
      title: Text(displayName),
      subtitle: Text('@${reader.username}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
