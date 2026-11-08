import '../../../core/constants/app_spacing.dart';

abstract final class AppSizes {
  AppSizes._();

  static const double buttonHeight = 52;

  static const double onboardingAnimationHeightFactor = 0.6;
  static const double onboardingAnimationMinHeight = 160;
  static const double onboardingAnimationMaxHeight = 460;
  static const double onboardingAnimationVisibleFactor = 0.85;
  static const double onboardingSubtitleLineHeight = 1.5;

  static const double welcomeIllustrationWidthFactor = 0.78;
  static const double welcomeIllustrationMinHeight = 240;
  static const double welcomeIllustrationMaxHeight = 340;
  static const double welcomeIllustrationCircleFactor = 0.84;
  static const double welcomeTransparentLogoScale = 1.22;
  static const double welcomeIllustrationVisibleFactor = 0.73;

  static const double welcomeBrandDisplayFontSize = 38;

  static const double welcomeOrTextOpacity = 0.48;

  static const double welcomeContentMaxWidth = 420;
  static const double welcomeTermsOpacity = 0.58;

  static const double authFormMaxWidth = 420;
  static const double emailVerificationIconSize = 96;

  static const double navBarHeight = 68;
  static final double navBarContentClearance =
      navBarHeight + AppSpacing.compact.value + AppSpacing.medium.value;
  static const double navBarInactiveOpacity = 0.55;
  static const double navBarPillBlur = 3;
  static const double navBarRefractionIndex = 1.015;

  static const double homeGoalTrackOpacity = 0.28;
  static const int homeCurrentlyReadingBookLimit = 1;
  static const int homeSocialFeedVisiblePostCount = 3;
  static const double homeSocialFeedCardWidth = 300;
  static const int communityFeedPageSize = 20;
  static const double communityLoadMoreThreshold = 500;
  static const int homeSocialFeedTitleLineCount = 2;
  static const int homeSocialFeedCardHorizontalInsetCount = 2;
  static const int homeSocialFeedCardVerticalSpacingCount = 4;
  static const int homeSocialFeedNoteVerticalInsetCount = 2;

  static const double bookCoverPlaceholderIconSize = 36;

  static const int libraryBookTitleMaxLines = 2;
  static const double exploreTrendingCardWidth = 136;
  static const double exploreTrendingCoverHeight = 184;
  static const double exploreTrendingSectionHeight = 260;
  static const int exploreBookTitleMaxLines = 1;
  static const double exploreSearchPaginationThreshold = 240;
  static const double explorePopularAuthorAvatarSize = 78;
  static const double explorePopularAuthorItemWidth = 96;
  static const double explorePopularAuthorSectionHeight = 140;
  static const int exploreAuthorNameMaxLines = 2;
  static const double exploreCategoryCardAspectRatio = 1.65;
  static const int exploreCategoryTitleMaxLines = 2;
  static const double exploreCategoryBookGridAspectRatio = 0.58;
  static const int exploreCategoryBookTitleMaxLines = 2;
  static const double bookListCoverWidth = 72;
  static const double bookListCoverHeight = 102;
  static const int bookListTitleMaxLines = 2;
  static const int bookListAuthorMaxLines = 1;

  static const double categoryCardHeight = 100;
  static const double categoryCardIllustrationSize = 52;
  static const double exploreCategoryBookCoverAspectRatio = 0.72;

  static const double searchGlassRefractionIndex = 1.015;
  static const int searchFocusAnimationMilliseconds = 180;
  static const int scrollToTopAnimationMilliseconds = 350;

  static const double bookDetailCoverWidth = 140;
  static const double bookDetailCoverHeight = 210;
  static const int bookDetailTitleMaxLines = 5;
  static const int bookDetailVisibleSubjects = 8;
  static const double bookDetailShelfMenuWidth = 220;

  static const double authorPhotoSize = 112;
  static const double authorWorksPaginationThreshold = 240;

  static const int expandableTextPreviewMaxLines = 6;
  static const double expandableTextLineHeight = 1.5;

  static const double libraryListCoverWidth = 96;
  static const double libraryListCoverHeight = 144;

  static const double libraryCardElevation = 2;
  static const double libraryActionButtonHeight = 40;
  static const double libraryOptionsMenuWidth = 208;
  static const double libraryMenuButtonSize = 36;

  static const double libraryProgressButtonSize = 44;

  static const double reviewCoverWidth = 52;
  static const double reviewCoverHeight = 74;
  static const double reviewCardElevation = 1;
  static const double reviewNoteLineHeight = 1.25;
  static const int reviewNoteMaxLines = 2;
  static const double reviewOptionsMenuWidth = 184;
  static const double ratingStarSize = 34;
  static const int ratingStarCount = 5;
  static const int ratingAnimationMilliseconds = 180;
  static const int noteFieldMinLines = 4;
  static const int noteFieldMaxLines = 7;

  static const double readingGoalNumberFontSize = 44;
  static const double readingGoalBookWidth = 54;
  static const double readingGoalBookHeight = 72;
  static const double readingGoalFieldWidth = 112;
  static const double readingGoalNumberLineHeight = 1.1;
  static const int readingGoalFieldMaxLength = 3;
  static const double readingGoalBookTilt = 0.14;
  static const double readingGoalSpineWidth = 7;
  static const double readingGoalBookmarkHeight = 22;

  static const double profileAvatarSize = 96;
  static const double profilePhotoMaxWidth = 720;
  static const int profilePhotoQuality = 55;
  static const double profileScrimOpacity = 0.4;

  static const double profileCardIconSize = 22;
  static const double profileCardIconBoxSize = 40;

  static const double dialogMaxWidth = 380;

  static const double menuSpecularThickness = 6;
  static const double menuSpecularIntensity = 1.35;
  static const double menuMagnification = 1.04;
  static const double menuItemHeight = 38;

  static const double menuSurfaceSpecularThickness = 7;
  static const double menuSurfaceSpecularIntensity = 1.7;
  static const double menuSurfaceRefractionIndex = 1.12;
  static const double menuSurfaceMagnification = 1.05;
  static const double menuSurfaceBlur = 20;
}
