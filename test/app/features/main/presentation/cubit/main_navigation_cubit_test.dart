import 'package:biblioteca/app/features/library/presentation/cubit/library_cubit.dart';
import 'package:biblioteca/app/features/main/presentation/cubit/main_navigation_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockLibraryCubit extends Mock implements LibraryCubit {}

void main() {
  late MockLibraryCubit libraryCubit;

  setUp(() {
    libraryCubit = MockLibraryCubit();
    when(
      () => libraryCubit.state,
    ).thenReturn(const LibraryState(status: LibraryLoadStatus.success));
    when(() => libraryCubit.load()).thenAnswer((_) async {});
  });

  blocTest<MainNavigationCubit, MainTab>(
    'keeps the current tab when it is selected again',
    build: () => MainNavigationCubit(libraryCubit),
    act: (cubit) => cubit.selectTab(0),
    expect: () => const <MainTab>[],
  );

  blocTest<MainNavigationCubit, MainTab>(
    'selects another tab',
    build: () => MainNavigationCubit(libraryCubit),
    act: (cubit) => cubit.selectTab(2),
    expect: () => const [MainTab.library],
    verify: (_) => verifyNever(() => libraryCubit.load()),
  );
}
