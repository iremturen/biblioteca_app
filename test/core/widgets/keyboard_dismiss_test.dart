import 'package:biblioteca/core/widgets/keyboard_dismiss.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tapping outside a field closes the keyboard', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: KeyboardDismiss(
          child: Scaffold(
            body: Column(
              children: [
                TextField(),
                SizedBox(height: 80, width: 200),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tapAt(const Offset(20, 200));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isFalse);
  });
}
