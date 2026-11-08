abstract final class AppRoutes {
  AppRoutes._();

  static const home = '/';
  static const community = '/readers';
  static const readerProfile = '/readers/:username';
  static const onboarding = '/onboarding';
  static const readingGoalSetup = '/reading-goal';
  static const welcome = '/welcome';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const emailVerification = '/email-verification';
  static const forgotPassword = '/forgot-password';
  static const settings = '/settings';
  static const editProfile = '/settings/edit-profile';
  static const termsOfUse = '/terms-of-use';
  static const privacyPolicy = '/privacy-policy';
  static const helpCenter = '/help-center';
  static const contact = '/contact';
  static const bookDetail = '/books/:workId';
  static const bookDetailName = 'bookDetail';
  static const exploreCategoryBooks = '/explore/categories/:categoryId';
  static const exploreCategoryBooksName = 'exploreCategoryBooks';
  static const authorDetail = '/authors/:authorId';
  static const authorDetailName = 'authorDetail';
}
