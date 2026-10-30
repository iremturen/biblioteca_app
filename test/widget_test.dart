import 'package:flutter_test/flutter_test.dart';

import 'package:biblioteca/app/app.dart';

void main() {
  test('application root can be constructed', () {
    expect(const App(), isA<App>());
  });
}
