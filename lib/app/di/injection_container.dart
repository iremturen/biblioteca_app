import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/preferences_service.dart';
import '../features/onboarding/presentation/cubit/onboarding_cubit.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  getIt.registerSingleton<PreferencesService>(
    PreferencesService(getIt<SharedPreferences>()),
  );
  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(getIt<PreferencesService>()),
  );
}
