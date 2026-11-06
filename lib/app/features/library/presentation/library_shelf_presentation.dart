part of 'library_presentation_imports.dart';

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

extension LibraryFilterPresentation on LibraryFilter {
  String get displayName => switch (this) {
    LibraryFilter.all => AppStrings.libraryFilterAll,
    LibraryFilter.wantToRead => AppStrings.libraryFilterWantToRead,
    LibraryFilter.reading => AppStrings.libraryFilterReading,
    LibraryFilter.finished => AppStrings.libraryFilterFinished,
  };
}
