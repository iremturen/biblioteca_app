import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('search hint and typed text share the icon center', (
    tester,
  ) async {
    final controller = TextEditingController();
    final focusNode = FocusNode();
    var hasText = false;
    late StateSetter updateSearchModel;
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(visualDensity: VisualDensity.compact),
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              updateSearchModel = setState;
              return CustomSearchBar(
                model: CustomSearchBarModel(
                  controller: controller,
                  focusNode: focusNode,
                  hasFocus: false,
                  hasText: hasText,
                  onChanged: (value) =>
                      setState(() => hasText = value.isNotEmpty),
                  onClear: () => setState(() {
                    controller.clear();
                    hasText = false;
                  }),
                ),
              );
            },
          ),
        ),
      ),
    );

    final bar = tester.getRect(find.byType(CustomSearchBar));
    final icon = tester.getRect(find.byIcon(CupertinoIcons.search));
    final hint = tester.getRect(find.text(AppStrings.exploreSearchHint));
    expect((hint.center.dy - bar.center.dy).abs(), lessThan(1));
    expect((icon.center.dy - bar.center.dy).abs(), lessThan(1));

    await tester.enterText(find.byType(TextField), 'Dune');
    updateSearchModel(() => hasText = true);
    await tester.pump();

    final typed = tester.getRect(find.text('Dune'));
    final clear = tester.getRect(
      find.byIcon(CupertinoIcons.clear_circled_solid),
    );
    final iconAfter = tester.getRect(find.byIcon(CupertinoIcons.search));
    expect((typed.center.dy - iconAfter.center.dy).abs(), lessThan(1));
    expect((clear.center.dy - typed.center.dy).abs(), lessThan(1));
  });
}
