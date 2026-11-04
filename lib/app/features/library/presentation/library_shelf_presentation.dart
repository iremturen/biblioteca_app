import 'package:flutter/material.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/app_strings.dart';
import '../domain/models/library_book.dart';

extension LibraryShelfPresentation on LibraryShelfStatus {
  String get displayName => switch (this) {
    LibraryShelfStatus.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading => AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished => AppStrings.libraryShelfFinished,
  };

  Color get displayColor => switch (this) {
    LibraryShelfStatus.wantToRead => AppColors.terracotta,
    LibraryShelfStatus.reading => AppColors.primary,
    LibraryShelfStatus.finished => AppColors.mustardGold,
  };
}
