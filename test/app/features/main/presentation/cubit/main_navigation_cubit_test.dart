import 'package:biblioteca/app/features/main/presentation/cubit/main_navigation_cubit.dart';
import 'package:bloc_test/bloc_test.dart';

void main() {
  blocTest<MainNavigationCubit, int>(
    'keeps the current tab when it is selected again',
    build: MainNavigationCubit.new,
    act: (cubit) => cubit.selectTab(0),
    expect: () => const <int>[],
  );

  blocTest<MainNavigationCubit, int>(
    'selects another tab',
    build: MainNavigationCubit.new,
    act: (cubit) => cubit.selectTab(2),
    expect: () => const [2],
  );
}
