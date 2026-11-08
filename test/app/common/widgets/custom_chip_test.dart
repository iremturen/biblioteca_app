import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a long label stays inside the chip', (tester) async {
    final errors = <FlutterErrorDetails>[];
    final previous = FlutterError.onError;
    FlutterError.onError = errors.add;
    addTearDown(() => FlutterError.onError = previous);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: CustomChip(
              model: CustomChipModel(
                label:
                    'Hogwarts School of Witchcraft and Wizardry (Imaginary organization)',
              ),
            ),
          ),
        ),
      ),
    );

    FlutterError.onError = previous;
    expect(
      errors.where((error) => error.exceptionAsString().contains('overflowed')),
      isEmpty,
    );
    expect(find.textContaining('Hogwarts'), findsOneWidget);
  });

  testWidgets('a short label can sit in a horizontal scroller', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: CustomChip(model: CustomChipModel(label: 'Finished')),
          ),
        ),
      ),
    );

    expect(find.text('Finished'), findsOneWidget);
  });
}
