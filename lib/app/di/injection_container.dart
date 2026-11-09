part of 'injection_container_imports.dart';

final GetIt getIt = GetIt.instance;

const _installationInitializedKey = 'installationInitialized';

Future<void> setupDependencies() async {
  // Yerel ayarları ve önbelleği başlat.
  final sharedPreferences = await SharedPreferences.getInstance();
  final onboardingPreferences = OnboardingPreferencesService(sharedPreferences);
  final readingGoalPreferences = ReadingGoalPreferencesService(
    sharedPreferences,
  );
  await _discardOrphanedAuthSession(sharedPreferences, onboardingPreferences);

  await Hive.initFlutter();
  final apiCacheBox = await Hive.openBox<String>('api_cache');
  final retiredAuthorCacheKeys = apiCacheBox.keys
      .whereType<String>()
      .where(
        (key) =>
            key.startsWith('author_detail_') || key.startsWith('author_works_'),
      )
      .toList();
  await apiCacheBox.deleteAll(retiredAuthorCacheKeys);

  getIt.registerLazySingleton<JsonCacheStore>(
    () => JsonCacheStore(apiCacheBox),
  );
  getIt.registerSingleton<OnboardingPreferencesService>(onboardingPreferences);
  getIt.registerSingleton<ReadingGoalPreferencesService>(
    readingGoalPreferences,
  );

  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  // Kullanıcının kitaplığı veri katmanlarını kaydet.
  getIt.registerLazySingleton<LibraryRemoteDataSource>(
    () => LibraryRemoteDataSource(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );
  getIt.registerLazySingleton<LibraryLocalDataSource>(
    () => LibraryLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(
      getIt<LibraryRemoteDataSource>(),
      getIt<LibraryLocalDataSource>(),
    ),
  );

  // Profil ve kimlik doğrulama katmanlarını birbirine bağla.
  getIt.registerLazySingleton<ProfileDataSource>(
    () => ProfileDataSource(getIt<FirebaseAuth>(), getIt<FirebaseFirestore>()),
  );
  getIt.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      getIt<ProfileDataSource>(),
      getIt<ProfileLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<FirebaseAuthDataSource>(
    () => FirebaseAuthDataSource(getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<FirebaseAuthDataSource>(),
      getIt<ProfileRepository>(),
      libraryRepository: getIt<LibraryRepository>(),
    ),
  );
  // Ekranlarda kullanılacak Cubit'leri kaydet.
  getIt.registerSingleton<ProfileCubit>(
    ProfileCubit(
      getIt<ProfileRepository>(),
      getIt<ReadingGoalPreferencesService>(),
      userId: getIt<AuthRepository>().currentUser?.id,
    ),
  );

  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(
      getIt<OnboardingPreferencesService>(),
      getIt<ReadingGoalPreferencesService>(),
    ),
  );
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<AuthRepository>(), getIt<ProfileRepository>()),
  );
  getIt.registerFactoryParam<MainNavigationCubit, LibraryCubit, void>(
    (libraryCubit, _) => MainNavigationCubit(libraryCubit),
  );

  // Explore için HTTP istemcisini ve veri katmanlarını kaydet.
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://openlibrary.org',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: kIsWeb ? null : const Duration(seconds: 10),
        headers: {
          if (!kIsWeb)
            'User-Agent':
                'Biblioteca/1.0 (72929400+iremturen@users.noreply.github.com)',
        },
      ),
    );
    dio.interceptors.add(OpenLibraryRateLimitInterceptor());
    return dio;
  });
  getIt.registerLazySingleton<ExploreDataSource>(
    () => ExploreDataSource(
      getIt<ExploreRemoteDataSource>(),
      getIt<ExploreLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<ExploreRemoteDataSource>(
    () => ExploreRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<ExploreLocalDataSource>(
    () => ExploreLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<ExploreRepository>(
    () => ExploreRepositoryImpl(getIt<ExploreDataSource>()),
  );
  getIt.registerFactory<ExploreCubit>(
    () => ExploreCubit(getIt<ExploreRepository>()),
  );

  // Kitap detayı veri katmanlarını kaydet.
  getIt.registerLazySingleton<BookDetailRemoteDataSource>(
    () => BookDetailRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<BookDetailDataSource>(
    () => BookDetailDataSource(getIt<BookDetailRemoteDataSource>()),
  );
  getIt.registerLazySingleton<BookDetailRepository>(
    () => BookDetailRepositoryImpl(getIt<BookDetailDataSource>()),
  );
  getIt.registerFactory<BookDetailCubit>(
    () => BookDetailCubit(
      getIt<BookDetailRepository>(),
      getIt<ReviewRepository>(),
    ),
  );

  // Yazar detayı veri katmanlarını kaydet.
  getIt.registerLazySingleton<AuthorDetailRemoteDataSource>(
    () => AuthorDetailRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<AuthorDetailDataSource>(
    () => AuthorDetailDataSource(getIt<AuthorDetailRemoteDataSource>()),
  );
  getIt.registerLazySingleton<AuthorDetailRepository>(
    () => AuthorDetailRepositoryImpl(getIt<AuthorDetailDataSource>()),
  );
  getIt.registerFactoryParam<AuthorDetailCubit, AuthorReference, void>(
    (reference, _) =>
        AuthorDetailCubit(getIt<AuthorDetailRepository>(), reference),
  );

  getIt.registerFactory<LibraryCubit>(
    () => LibraryCubit(
      getIt<LibraryRepository>(),
      userIds: getIt<AuthRepository>().userIds,
    ),
  );

  // Kitap değerlendirmeleri veri katmanlarını kaydet.
  getIt.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSource(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );
  getIt.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(getIt<ReviewRemoteDataSource>()),
  );
  getIt.registerFactoryParam<CommunityCubit, ReaderProfilePreview?, void>(
    (profile, _) => CommunityCubit(
      getIt<ReviewRepository>(),
      getIt<LibraryRepository>(),
      profile,
    ),
  );
  getIt.registerFactory<ReviewCubit>(
    () => ReviewCubit(getIt<ReviewRepository>()),
  );

  // Ayarlar veri katmanlarını kaydet.
  getIt.registerLazySingleton<SettingsDataSource>(
    () => SettingsDataSource(getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(
      getIt<SettingsDataSource>(),
      getIt<ProfileRepository>(),
      getIt<ReadingGoalPreferencesService>(),
      libraryRepository: getIt<LibraryRepository>(),
    ),
  );
  getIt.registerFactory<SettingsCubit>(
    () => SettingsCubit(getIt<SettingsRepository>()),
  );
}

Future<void> _discardOrphanedAuthSession(
  SharedPreferences sharedPreferences,
  OnboardingPreferencesService onboardingPreferences,
) async {
  final installationInitialized =
      sharedPreferences.getBool(_installationInitializedKey) ?? false;
  if (installationInitialized) return;

  // Yeniden kurulumda kalmış olabilecek eski oturumu temizle.
  if (!onboardingPreferences.onboardingCompleted) {
    if (FirebaseAuth.instance.currentUser != null) {
      await FirebaseAuth.instance.signOut();
    }
    await sharedPreferences.clear();
  }
  await sharedPreferences.setBool(_installationInitializedKey, true);
}
