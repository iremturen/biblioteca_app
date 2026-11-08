import '../../../core/constants/core_strings.dart';

abstract final class AppStrings {
  AppStrings._();

  static const appTitle = 'Biblioteca';
  static const navHome = 'Home';
  static const navExplore = 'Explore';
  static const navLibrary = 'My Library';
  static const navReviews = 'Reviews';
  static const navProfile = 'Profile';
  static const libraryTitle = 'My Library';
  static const libraryTotalBooks = 'Total Books';
  static const libraryReading = 'Reading';
  static const libraryFinished = 'Finished';
  static const libraryFilterAll = 'All';
  static const libraryFilterWantToRead = 'Want to Read';
  static const libraryFilterReading = 'Reading';
  static const libraryFilterFinished = 'Finished';
  static const librarySearchHint = 'Search your library';
  static const librarySearchEmpty = 'No books match your search.';
  static const libraryEmpty =
      'Your library is empty. Add books from their detail pages.';
  static const libraryFilterEmpty = 'No books in this shelf yet.';
  static const libraryProgressTitle = 'Reading progress';
  static const libraryProgressUpdate = 'Update progress';
  static const libraryProgressCurrentPage = 'Current page';
  static const libraryProgressTotalPages = 'Total pages';
  static const libraryProgressPageCountNotSet = 'Set page count';
  static const libraryProgressPagesUnit = 'pages';
  static const libraryProgressInvalid =
      'Enter a valid total and a current page within its range.';
  static const libraryProgressSave = 'Save';
  static const libraryProgressCancel = 'Cancel';
  static const libraryStartReading = 'Start reading';
  static const libraryFinishBook = 'Finish book';
  static const libraryRateBook = 'Rate book';
  static const libraryRatingTitle = 'Rate this book';
  static const libraryRatingPrompt = 'Tap a star to choose your rating';
  static const libraryRatingSave = 'Save rating';
  static const libraryAddNote = 'Add note';
  static const libraryEditNote = 'Edit note';
  static const libraryNoteTitle = 'Personal note';
  static const libraryNoteHint = 'Write a note about this book';
  static const libraryNotePrivacy =
      'Your note will be visible to other readers in the community.';
  static const libraryNoteSave = 'Save note';
  static const reviewTitle = 'Reviews & Notes';
  static const reviewSearchHint = 'Search books';
  static const reviewSearchEmpty = 'No matching reviews.';
  static const homeSocialFeedTitle = 'What readers are reading';
  static const homeSocialFeedMore = 'See more';
  static const reviewFeedEmpty = 'No reader reviews yet.';
  static const communityTitle = 'What readers are reading';
  static const communitySearchUsers = 'Search by username';
  static const communityNoUsers = 'No readers found.';
  static const communityLoadFailed = 'Could not load the community feed.';
  static const communityReaders = 'Readers';
  static const communityReviews = 'Reviews';
  static const reviewEmpty =
      'Books with your ratings or notes will appear here.';
  static const reviewEdit = 'Edit review';
  static const reviewEditRating = 'Edit rating';
  static const libraryCurrentlyReading = 'Currently Reading';
  static const libraryCurrentlyReadingEmpty =
      'Books you are currently reading will appear here.';
  static const librarySeeAll = 'See all';
  static const homeReadingGoalLabel = 'YOUR {year} READING GOAL';
  static const homeReadingGoalHeadline = 'Keep turning pages!';
  static const homeReadingGoalCompleted = 'books completed';
  static const homeReadingGoalRemaining = 'books to go!';
  static const homeReadingGoalHalfway = "You're halfway to your goal!";
  static const homeReadingGoalReached = 'You reached your goal!';
  static const libraryLoadFailed = 'Could not load your library.';
  static const libraryAddToLibrary = 'Add to My Library';
  static const libraryInMyLibrary = 'In My Library';
  static const libraryRemoveBook = 'Remove from My Library';
  static const profileDeleteReview = 'Delete review';
  static const profileDeleteReviewTitle = 'Delete this review?';
  static const profileDeleteReviewMessage =
      'Your rating and review will be removed. The book will stay in your library.';
  static const libraryShelfWantToRead = 'Want to Read';
  static const libraryShelfReading = 'Reading';
  static const libraryShelfFinished = 'Finished';
  static const libraryFinishedOn = 'Finished on';
  static const exploreTrendingTitle = 'Top 20 Trending Books';
  static const exploreTrendingDailyTitle = 'Top 20 Daily Books';
  static const exploreTrendingMonthlyTitle = 'Top 20 Monthly Books';
  static const exploreTrendingYearlyTitle = 'Top 20 Yearly Books';
  static const exploreTrendingFilterTrend = 'Trend';
  static const exploreTrendingFilterDaily = 'Daily';
  static const exploreTrendingFilterMonthly = 'Monthly';
  static const exploreTrendingFilterYearly = 'Yearly';
  static const exploreTrendingEmpty = 'No trending books right now.';
  static const exploreUnknownAuthor = 'Unknown author';
  static const explorePopularAuthorsTitle = 'Popular Authors';
  static const exploreCategoriesTitle = 'Categories';
  static const exploreCategoryBooksEmpty = 'No books found in this category.';
  static const exploreCategoryBooksFailed =
      'Could not load books. Please try again.';
  static const exploreCategoryFiction = 'FICTION';
  static const exploreCategoryNonfiction = 'NONFICTION';
  static const exploreCategorySelfHelp = 'SELF-HELP';
  static const exploreCategoryClassics = 'CLASSICS';
  static const exploreCategoryMystery = 'MYSTERY';
  static const exploreCategoryScienceFantasy = 'SCIENCE FICTION & FANTASY';
  static const exploreCategoryChildren = 'CHILDREN';
  static const exploreCategoryYoungAdult = 'YOUNG ADULT';
  static const exploreCategoryUnknown = 'CATEGORY';
  static const exploreUntitledBook = 'Untitled book';
  static const exploreSearchHint = 'Search books or authors';
  static const exploreSearchMinCharacters =
      'Enter at least 3 characters to search.';
  static const exploreSearchEmpty =
      'No books found. Check the spelling or try a broader title or author name.';
  static const exploreSearchFailed = 'Search failed. Please try again.';
  static const exploreSearchClear = 'Clear search';

  static const bookDetailAbout = 'About this book';
  static const bookDetailReviews = 'Readers’ reviews';
  static const bookDetailSubjects = 'Subjects';
  static const bookDetailAuthors = 'Authors';
  static const bookDetailShowAllAuthors = 'View all';
  static const bookDetailShowAllMoreByAuthors = 'View all';
  static const bookDetailAllMoreByAuthorsTitle = 'More books by these authors';
  static const bookDetailShowAllSubjects = 'View all';
  static const bookDetailNoDescription = 'No description available.';
  static const bookDetailNoSubjects = 'No subjects listed.';
  static const bookDetailPublished = 'First published';
  static const bookDetailFailed = 'Could not load book details.';
  static const authorDetailFailed = 'Could not load author details.';
  static const authorAbout = 'About';
  static const authorNoBiography = 'No biography available.';
  static const authorBorn = 'Born';
  static const authorDied = 'Died';
  static const authorWorksTitle = 'Books by this author';
  static const authorWorksEmpty = 'No works found for this author.';
  static const authorUnknown = 'Author';
  static const bookDetailMoreByAuthor = 'More books by';
  static const readAll = 'Read all';
  static const showLess = 'Show less';
  static const close = 'Close';

  static const profileTitle = 'Profile';
  static const profileBio = 'Bio';
  static const profileBioHint = 'Tell readers a little about yourself';
  static const profileReviewCount = 'Reviews';
  static const profileBookCount = 'Books';
  static const profileGoalProgress = '{finished} / {goal} books read in {year}';
  static const profileGoalReached = 'Goal reached: {finished} books in {year}';
  static const profileLibrary = 'Library';
  static const profileLibraryEmpty = 'No books in your library yet.';
  static const profileReviewsEmpty = 'No reviews yet.';
  static const profileUsername = 'Username';
  static const profileUsernameHint = 'Your username';
  static const profileEmailLocked = 'Email address cannot be changed.';
  static const profileSave = 'Save';
  static const profileUpdated = 'Your profile was updated.';
  static const profileChangePhoto = 'Change profile photo';
  static const profilePhotoGallery = 'Choose from gallery';
  static const profilePhotoCamera = 'Take a photo';
  static const profilePhotoPickFailed = 'Could not select a photo.';
  static const profilePhotoUploadFailed =
      'Could not upload the photo. Please try again.';
  static const profilePhotoTooLarge = CoreStrings.profilePhotoTooLarge;
  static const profileEmailVerified = 'Email verified';
  static const profileEmailNotVerified = 'Email not verified';
  static const profileMemberSince = 'Member since';
  static const profileAnnualReadingGoal = 'Annual reading goal';
  static const profileAnnualReadingGoalValue = '{count} books this year';
  static const profileReadingGoalUpdated = 'Your reading goal was updated.';
  static const profileReadingGoalDialogTitle = 'Set your reading goal';

  static const settingsTitle = 'Settings';
  static const settingsHelpCenter = 'Help Center';
  static const settingsTerms = 'Terms of Use';
  static const settingsPrivacyPolicy = 'Privacy Policy';
  static const settingsContact = 'Contact';
  static const settingsSignOut = 'Sign Out';
  static const settingsDeleteAccount = 'Delete Account';
  static const settingsDeleteAccountTitle = 'Delete your account?';
  static const settingsDeleteAccountMessage =
      'Your account will be permanently deleted. This cannot be undone.';
  static const settingsDeleteAccountConfirm = 'Delete';
  static const settingsDeletePasswordTitle = 'Confirm your password';
  static const settingsDeletePasswordHint = 'Password';
  static const settingsDeletePasswordRequired =
      'Enter your password to delete your account.';
  static const settingsCancel = 'Cancel';
  static const settingsEditProfile = 'Edit Profile';

  static const onboardingTitleBrand = 'Biblioteca';
  static const onboardingTitleSuffix = ' welcomes you';
  static const onboardingSubtitle =
      'Discover books, build your shelves, and track your reading.';
  static const onboardingReadingGoalDescription =
      'How many books would you like to finish this year?';
  static const onboardingReadingGoalBooks = 'books';
  static const readingGoalWelcome = 'Welcome to Biblioteca';
  static const readingGoalContinue = 'Continue';
  static const readingGoalStepLabel = 'PERSONALIZE YOUR READING YEAR';
  static const readingGoalCardLabel = 'YOUR ANNUAL TARGET';
  static const readingGoalInvalid = 'Enter a number from 1 to 365.';
  static const readingGoalCanChangeLater =
      'You can change your goal anytime from your profile.';
  static const decreaseReadingGoal = 'Decrease reading goal';
  static const increaseReadingGoal = 'Increase reading goal';
  static const getStarted = 'Get started';

  static const welcomeTitle = 'Biblioteca';
  static const welcomeHeadline = 'Find your next favorite story.';
  static const welcomeSubtitle =
      'Explore books, keep your reading organized, and make every page count.';
  static const welcomeOr = 'OR';
  static const welcomeTermsPrefix = 'By continuing, you agree to the ';
  static const welcomeTerms = 'Terms of Use';
  static const welcomeTermsJoin = ' and ';
  static const welcomePrivacy = 'Privacy Policy';
  static const welcomeTermsSuffix = '.';
  static const signUp = 'Sign Up';
  static const signIn = 'Sign In';

  static const signInTitle = 'Welcome';
  static const signInSubtitle = 'Sign in and keep reading.';
  static const signUpTitle = 'Create an account';
  static const signUpSubtitle = 'Sign up to start your shelves.';
  static const firstName = 'First name';
  static const firstNameHint = 'Your first name';
  static const lastName = 'Last name';
  static const lastNameHint = 'Your last name';
  static const email = 'Email';
  static const emailHint = 'name@email.com';
  static const password = 'Password';
  static const passwordHint = 'Enter your password';
  static const confirmPassword = 'Confirm password';
  static const confirmPasswordHint = 'Enter your password again';
  static const forgotPassword = 'Forgot password';
  static const dontHaveAccount = "Don't have an account?";
  static const alreadyHaveAccount = 'Already have an account?';

  static const verifyEmailTitle = 'Verify your email';
  static const verifyEmailInstructions =
      'Tap the link we sent to the address below to activate your account.';
  static const sendVerificationEmail = 'Resend verification email';
  static const checkVerification = 'I verified it';
  static const verificationEmailSent = 'Verification email sent.';
  static const emailNotVerified = 'Email is not verified yet.';
  static const backToSignIn = 'Back to sign in';

  static const forgotPasswordTitle = 'Forgot your password?';
  static const forgotPasswordSubtitle =
      'Enter your email and we will send you a reset link.';
  static const sendResetLink = 'Send reset link';
  static const resetLinkSent = 'A password reset link was sent to your email.';

  static const authErrorInvalidEmail = CoreStrings.authErrorInvalidEmail;
  static const authErrorUserDisabled = CoreStrings.authErrorUserDisabled;
  static const authErrorInvalidCredential =
      CoreStrings.authErrorInvalidCredential;
  static const authErrorEmailInUse = CoreStrings.authErrorEmailInUse;
  static const authErrorWeakPassword = CoreStrings.authErrorWeakPassword;
  static const authErrorTooManyRequests = CoreStrings.authErrorTooManyRequests;
  static const authErrorNetwork = CoreStrings.authErrorNetwork;
  static const authErrorRequiresRecentLogin =
      CoreStrings.authErrorRequiresRecentLogin;
  static const authErrorUnknown = CoreStrings.authErrorUnknown;

  static const emailRequired = CoreStrings.emailRequired;
  static const emailInvalid = CoreStrings.emailInvalid;
  static const passwordRequired = CoreStrings.passwordRequired;
  static const passwordTooShort = CoreStrings.passwordTooShort;
  static const confirmPasswordRequired = CoreStrings.confirmPasswordRequired;
  static const passwordsDoNotMatch = CoreStrings.passwordsDoNotMatch;
  static const firstNameRequired = CoreStrings.firstNameRequired;
  static const lastNameRequired = CoreStrings.lastNameRequired;
  static const nameTooLong = CoreStrings.nameTooLong;
  static const usernameRequired = CoreStrings.usernameRequired;
  static const usernameTooShort = CoreStrings.usernameTooShort;
  static const usernameTooLong = CoreStrings.usernameTooLong;
  static const usernameInvalid = CoreStrings.usernameInvalid;
  static const usernameTaken = CoreStrings.usernameTaken;
  static const ratingStar = '★';
  static const ratingOutOfFive = '{rating}/5';
  static const ratingOutOfFiveSpaced = '{rating} / 5';
  static const percentValue = '{value}%';
  static const profileRetry = 'Try again';
  static const profilePermissionDenied = CoreStrings.profilePermissionDenied;
}
