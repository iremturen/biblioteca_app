import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import 'package:biblioteca/core/constants/device_size_constants.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/utils/app_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('text scale stays at 1 and the app bar spans the screen', (
    tester,
  ) async {
    const surface = Size(1200, 800);
    tester.view.physicalSize = surface;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 47);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPadding);

    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: AppFrame.lockTextScale(
              child: child ?? const SizedBox.shrink(),
            ),
          );
        },
        home: const CustomScaffold(
          constrainBody: true,
          appBar: CustomAppBar(
            model: CustomAppBarModel(
              title: CustomAppBarTitle(text: 'Biblioteca'),
            ),
          ),
          body: SizedBox(key: Key('shelf'), width: double.infinity),
        ),
      ),
    );

    expect(
      MediaQuery.textScalerOf(
        tester.element(find.byKey(const Key('shelf'))),
      ).scale(1),
      1,
    );
    final appBar = tester.getRect(find.byType(AppBar));
    expect(appBar.left, 0);
    expect(appBar.width, surface.width);
    expect(appBar.height, greaterThan(kToolbarHeight));

    expect(
      tester.getSize(find.byKey(const Key('shelf'))).width,
      DeviceSizeConstants.maxContentWidth,
    );
  });

  testWidgets('debug banner stays off', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        debugShowCheckedModeBanner: AppFrame.showDebugBanner,
        home: SizedBox.shrink(),
      ),
    );

    expect(find.byType(Banner), findsNothing);
  });
}
