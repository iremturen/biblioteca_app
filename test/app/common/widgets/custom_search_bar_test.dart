import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/custom_search_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('search hint and typed text share the icon center', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(visualDensity: VisualDensity.compact),
        home: const Scaffold(body: CustomSearchBar(onChanged: _noop)),
      ),
    );

    final bar = tester.getRect(find.byType(CustomSearchBar));
    final icon = tester.getRect(find.byIcon(CupertinoIcons.search));
    final hint = tester.getRect(find.text(AppStrings.exploreSearchHint));
    expect((hint.center.dy - bar.center.dy).abs(), lessThan(1));
    expect((icon.center.dy - bar.center.dy).abs(), lessThan(1));

    await tester.enterText(find.byType(TextField), 'Dune');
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

void _noop(String _) {}
