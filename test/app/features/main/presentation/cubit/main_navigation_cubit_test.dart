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

  blocTest<MainNavigationCubit, int>(
    'keeps the current tab when it is selected again',
    build: MainNavigationCubit.new,
    act: (cubit) => cubit.selectTab(0, libraryCubit: libraryCubit),
    expect: () => const <int>[],
  );

  blocTest<MainNavigationCubit, int>(
    'selects another tab',
    build: MainNavigationCubit.new,
    act: (cubit) => cubit.selectTab(2, libraryCubit: libraryCubit),
    expect: () => const [2],
    verify: (_) => verifyNever(() => libraryCubit.load()),
  );
}
