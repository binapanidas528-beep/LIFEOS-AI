import 'package:flutter_test/flutter_test.dart';
import 'package:lifeos_ai/main.dart';

void main() {
  testWidgets('LIFEOS AI app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LifeOSApp());

    expect(find.byType(LifeOSApp), findsOneWidget);
  });
}
