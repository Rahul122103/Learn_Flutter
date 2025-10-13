import 'package:flutter_test/flutter_test.dart';
import 'package:learn_flutter/app/app.dart';

void main() {
  testWidgets("test description", (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
  });
}
