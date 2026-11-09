import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import 'package:biblioteca/app/features/main/presentation/main_presentation_imports.dart';
import 'package:biblioteca/core/models/custom_bottom_nav_bar_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('nav labels stay on one line on a narrow screen', (tester) async {
    const surface = Size(209, 800);
    tester.view.physicalSize = surface;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomBottomNavBar(
            model: CustomBottomNavBarModel(
              items: MainNavItems.items,
              currentIndex: 2,
              onTap: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('My Library'), findsWidgets);
  });
}
